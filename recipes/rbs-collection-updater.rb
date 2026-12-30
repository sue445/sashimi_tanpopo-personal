require_relative "../misc/util"

update_file ".github/workflows/rbs-collection-updater.yml" do |content|
  yaml = <<~YAML
    name: rbs-collection-updater

    on:
      schedule:
        - cron: "0 0 1 * *" # Run monthly
      workflow_dispatch:

    jobs:
      build:
        uses: sue445/workflows/.github/workflows/rbs-collection-updater.yml@main
        with:
          repo-name: #{params[:repo_name]}
          client-id: ${{ vars.GH_APP_CLIENT_ID }}
          assignees: sue445
          auto-merge: true
  YAML

  if File.exist?(".tool-versions") && File.read(".tool-versions").match?(/^ruby /)
    yaml << indent(<<~YAML, 6)
      ruby-version: .tool-versions
    YAML
  end

  yaml << indent(<<~YAML, 4)
    secrets:
      private-key: ${{ secrets.GH_APP_PRIVATE_KEY }}
      slack-webhook: ${{ secrets.SLACK_WEBHOOK }}
  YAML

  content.replace(yaml)
end
