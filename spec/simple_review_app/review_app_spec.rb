# frozen_string_literal: true

$LOAD_PATH.unshift File.join(File.dirname(__FILE__), '..', '..', 'lib')
require 'zaru'
require 'simple_review_app/review_app'

describe SimpleReviewApp::ReviewApp do
  describe '#name' do
    it 'sanitizes the pull request user login and branch with Zaru' do
      pull_request = double(user_login: 'SomeUser', branch: 'feature/branch')
      review_app = described_class.new(pull_request: pull_request)
      expect(review_app.send(:name)).to eq('someuser-featurebranch')
    end

    it 'downcases the sanitized name' do
      pull_request = double(user_login: 'ChrisBr', branch: 'bar')
      review_app = described_class.new(pull_request: pull_request)
      expect(review_app.send(:name)).to eq('chrisbr-bar')
    end
  end
end
