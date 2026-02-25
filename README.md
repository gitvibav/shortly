# Shortly - URL Shortener

A simple and fast URL shortening service built with Ruby on Rails.

## Features

- Create short URLs from long URLs
- Automatic redirection to original URLs
- Rate limiting to prevent abuse
- URL validation
- Click tracking
- Expiration support for URLs

## Requirements

- Ruby 3.0+
- Rails 8.1.2
- PostgreSQL (or other supported database)

## Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd shortly
```

2. Install dependencies:
```bash
bundle install
```

3. Set up the database:
```bash
rails db:create
rails db:migrate
```

4. Start the server:
```bash
rails server
```

## API Usage

### Create a Short URL

```bash
curl -X POST http://localhost:3000/short_urls \
  -H "Content-Type: application/json" \
  -d '{"original_url":"https://google.com"}'
```

Response:
```json
{
  "short_url": "http://localhost:3000/abc123"
}
```

### Redirect to Original URL

Simply visit the short URL in your browser or make a GET request:
```bash
curl http://localhost:3000/abc123
```

## Rate Limiting

The application implements rate limiting using Rack::Attack:
- 100 requests per minute per IP for redirect requests
- Additional limits can be configured in `config/initializers/rack_attack.rb`

## Configuration

### Database Configuration

Update `config/database.yml` with your database credentials.

### Environment Variables

Key environment variables:
- `RAILS_ENV`: Rails environment (development, test, production)
- `DATABASE_URL`: Database connection string

## Testing

Run the test suite:
```bash
rails test
```

## Deployment

### Production Deployment

1. Set environment variables
2. Precompile assets:
```bash
rails assets:precompile
```

3. Run migrations:
```bash
rails db:migrate RAILS_ENV=production
```

4. Start the server in production mode:
```bash
rails server -e production
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## License

This project is licensed under the MIT License.
