update_file ".github/workflows/dependabot-manager.yml" do |content|
  content.replace(<<~YAML)
    name: dependabot-manager

    on:
      pull_request:
        types:
          - opened
          - synchronize # PR branch is rebased

    jobs:
      dependabot-auto-merge:
        uses: sue445/workflows/.github/workflows/dependabot-auto-merge.yml@main
        with:
          client-id: ${{ vars.GH_APP_CLIENT_ID }}
          repo-name: #{params[:repo_name]}
        secrets:
          # TODO: Set secrets to Dependabot secrets
          private-key: ${{ secrets.GH_APP_PRIVATE_KEY }}
          slack-webhook: ${{ secrets.SLACK_WEBHOOK }}

      dependabot-security-alert:
        uses: sue445/workflows/.github/workflows/dependabot-security-alert.yml@main
        with:
          client-id: ${{ vars.GH_APP_CLIENT_ID }}
          repo-name: #{params[:repo_name]}
        secrets:
          # TODO: Set secrets to Dependabot secrets
          private-key: ${{ secrets.GH_APP_PRIVATE_KEY }}
          slack-webhook: ${{ secrets.SLACK_WEBHOOK }}
  YAML
end
