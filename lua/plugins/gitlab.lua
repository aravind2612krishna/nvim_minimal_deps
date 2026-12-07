return {
    {
        "harrisoncramer/gitlab.nvim",
        tag = "v3.3.11",
        dependencies = {
            "MunifTanjim/nui.nvim",
            "nvim-lua/plenary.nvim",
            "sindrets/diffview.nvim",
            "stevearc/dressing.nvim",  -- Recommended but not required. Better UI for pickers.
            "nvim-tree/nvim-web-devicons", -- Recommended but not required. Icons in discussion tree.
        },

        build = function() require("gitlab.server").build(true) end, -- Builds the Go binary
        keys = {
            {
                "glc",
                function() require("gitlab").choose_merge_request() end,
                mode = "n",
                desc = "Choose review",
            },
            {
                "glS",
                function() require("gitlab").review() end,
                mode = "n",
                desc = "Open review",
            },
            {
                "glU",
                function()
                    require("gitlab").choose_merge_request { reviewer_username = "aravk_altair", open_reviewer = true }
                end,
                mode = "n",
                desc = "Choose aravk_altair MRs",
            },
            {
                "gla",
                function() require("gitlab").choose_merge_request { reviewer_username = "aravk_altair", state = "all", open_reviewer = true } end,
                mode = "n",
                desc = "Choose aravk_altair MRs",
            },
        },
        config = function(opts)
            require("gitlab").setup {
                debug = {
                    go_request = true,
                    go_response = true,
                    gitlab_request = true, -- Requests to/from Gitlab
                    gitlab_response = true,
                },
                log_path = vim.fn.stdpath "cache" .. "/gitlab.nvim.log", -- Log path for the Go server
                reviewer_settings = {
                    diffview = {
                        imply_local = true,
                    },
                },
                auth_provider = function()
                    local credential = vim.system({ "git", "credential", "fill" }, {
                        stdin = "protocol=https\nhost=gitlab.com\n\n",
                        text = true,
                    }):wait()

                    if credential.code ~= 0 then
                        local err = "Failed to retrieve GitLab credentials: " .. credential.stderr
                        vim.notify(err, vim.log.levels.ERROR)
                        return nil, nil, err
                    end

                    local token = credential.stdout:match("\npassword=([^\n]+)")
                    if not token then
                        local err = "Git credential manager returned no GitLab password"
                        vim.notify(err, vim.log.levels.ERROR)
                        return nil, nil, err
                    end

                    return token, "https://gitlab.com", nil
                end,
                discussion_sign_and_diagnostic = {
                    skip_resolved_discussion = true,
                    skip_old_revision_discussion = false,
                },
                discussion_tree = { -- The discussion tree that holds all comments
                    position = "top", -- "top", "right", "bottom" or "left"
                    tree_type = "by_file_name",
                },
            }
        end,
    },
    {
        "emrearmagan/atlas.nvim",
        dir = vim.fn.expand("~/src/atlas.nvim"),
        cmd = "Atlas",
        dependencies = {
            "nvim-tree/nvim-web-devicons", -- optional but recommended
            -- "esmuellert/codediff.nvim",    -- optional (PullRequest diff)
            -- "sindrets/diffview.nvim", -- optional; or "dlyongemallo/diffview-plus.nvim"
        },
        opts = {
            -- See Configuration below
            ---@type AtlasConfig
            ---@type AtlasGitLabConfig
            providers = {
                gitlab = {
                    base_url = "https://gitlab.com",
                    -- Personal Access Token with `api` scope:
                    -- https://docs.gitlab.com/ee/user/profile/personal_access_tokens.html
                    token = (function()
                        local credential = vim.system({ "git", "credential", "fill" }, {
                            stdin = "protocol=https\nhost=gitlab.com\n\n",
                            text = true,
                        }):wait()

                        if credential.code ~= 0 then
                            vim.notify("Failed to retrieve GitLab credentials: " .. credential.stderr,
                                vim.log.levels.ERROR)
                            return nil
                        end

                        local token = credential.stdout:match("\npassword=([^\n]+)")
                        if not token then
                            vim.notify("Git credential manager returned no GitLab password", vim.log.levels.ERROR)
                        end
                        return token
                    end)(),
                    cache_ttl = 300, -- Set to 0 to disable caching.
                },
            },
            pulls = {
                repo_config = {
                    paths = {
                        ["altairengineering/modvis/hwx/hwdesktop"] = "/work/repos/main/hwdesktop/",
                        ["altairengineering/modvis/devops/localdevtools"] = "/work/repos/localdevtools/",
                    },
                },
                ---@type AtlasGitLabPullsConfig
                gitlab = {
                    ---@type AtlasGitLabPullsViewConfig[]
                    views = {
                        {
                            name = "Waiting for review",
                            key = "1",
                            scope = "reviews_for_me",
                            state = "opened", -- "opened", "closed", "merged", or "all".
                            -- review_states = { "UNREVIEWED", "REVIEW_STARTED" },
                            current_repo = true, -- Limit this view to the local repository.
                        },
                        {
                            name = "My MRs",
                            key = "2",
                            layout = "grouped", -- "compact", "grouped", or "plain"
                            scope = "created_by_me",
                            -- current_repo = true, -- Limit this view to the local repository.
                        },
                        -- Projects directly in this group
                        {
                            name = "GitLab Org",
                            key = "O",
                            group = "altairengineering",
                        },
                    },

                    bookmarks = {
                        key   = "S",      -- default
                        label = "Search", -- default
                        items = {
                            ["Reviewing"]    = { scope = "reviews_for_me" },
                            ["Created by me"] = { scope = "created_by_me" },
                        },
                    },
                },
            },
            diff = {
                open_cmd = "AtlasDiff", -- CodeDiff, DiffviewOpen or AtlasDiff or auto
                lsp = {
                    enabled = true,
                },
            },
            keymaps = {
                pulls = {
                    open_diff = "gd",
                    checkout = "gc",
                    open_repository = "o",
                    edit_pr = "ge",
                    review = {
                        show_details = "K", -- File/commit details.
                        toggle_file_reviewed = "-",
                        approve = "<leader>ga",
                        request_changes = "<leader>gr",
                        submit_review = "<leader>gs",
                        add_task = "<leader>t",
                        comment_templates = "gT",
                        toggle_resolved = "x",
                        next_comment = "]gc",
                        prev_comment = "[gc",
                        next_note = "]n",
                        prev_note = "[n",
                        add_comment = "c",
                        submit_comment = "C",
                        add_suggestion = "s",
                        submit_suggestion = "S",
                        add_note = "<leader>n",
                        view = {
                            external_help = "gA", -- External diff viewer help.
                            toggle_review_panel = "gR",
                            toggle_detail_panel = "gD",
                            toggle_comments = "gH",
                        },
                        explorer = {
                            toggle_commits = "gC",
                            next_unreviewed_file = "]u",
                            prev_unreviewed_file = "[u",
                            find_file = "<leader>f",
                        },
                    },
                },
            },
        },
        config = function(_, opts)
            require("atlas").setup(opts)

            local core = require("atlas.pulls.providers.gitlab").capabilities.core
            local client = require("atlas.providers.gitlab.client")
            local mapper = require("atlas.pulls.providers.gitlab.api.mapper")
            local fetch_by_refs = core.fetch_by_refs

            -- GitLab can return null GraphQL diffRefs even when REST has valid refs.
            core.fetch_by_refs = function(refs, fetch_opts, on_done)
                local requests = require("atlas.core.requests").new()
                requests.run(function(done)
                    return fetch_by_refs(refs, fetch_opts, done)
                end, function(pulls, err)
                    if err or not pulls then
                        on_done(nil, err or "Unable to load GitLab merge requests")
                        return
                    end

                    local starts = {}
                    for index, pr in ipairs(pulls) do
                        if pr.destination.commit_hash == "" or pr.source.commit_hash == "" then
                            starts[tostring(index)] = function(done)
                                local endpoint = string.format("/projects/%s/merge_requests/%d",
                                    client.url_encode(pr.repo_full_name), pr.id)
                                return client.request("GET", endpoint, nil, function(raw, request_err)
                                    if request_err then
                                        done(nil, request_err)
                                        return
                                    end
                                    local hydrated = mapper.to_pull_request(raw)
                                    if not hydrated or hydrated.destination.commit_hash == ""
                                        or hydrated.source.commit_hash == "" then
                                        done(nil, "GitLab REST response is missing merge request diff refs")
                                        return
                                    end
                                    done(hydrated, nil)
                                end)
                            end
                        end
                    end

                    requests.all(starts, function(hydrated, errors)
                        for _, request_err in pairs(errors) do
                            on_done(nil, request_err)
                            return
                        end
                        for index, pr in pairs(hydrated) do
                            local pull = pulls[tonumber(index)]
                            pull.destination.commit_hash = pr.destination.commit_hash
                            pull.source.commit_hash = pr.source.commit_hash
                            pull.diff_refs = pr.diff_refs
                        end
                        on_done(pulls, nil)
                    end)
                end)
                return requests
            end
        end
    },
}
