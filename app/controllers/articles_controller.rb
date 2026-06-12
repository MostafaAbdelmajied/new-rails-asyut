class ArticlesController < ApplicationController
    def index
        # @articles = Article.all  # no database connection
        @articles = [
            {id: 1, title: "First Article"},
            {id: 2, title: "Second Article"}
        ]
    end

end