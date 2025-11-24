import request from 'supertest';
import app from '../src/server';

describe('REST API', () => {
  it('should return health check', async () => {
    const response = await request(app)
      .get('/health')
      .expect(200);

    expect(response.body.status).toBe('ok');
  });

  it('should get programs', async () => {
    const response = await request(app)
      .get('/api/programs')
      .expect(200);

    expect(response.body.programs).toBeDefined();
  });

  it('should create program', async () => {
    const response = await request(app)
      .post('/api/programs')
      .send({
        name: 'Test Program',
        platform: 'HACKERONE',
        url: 'https://example.com'
      })
      .expect(201);

    expect(response.body.program).toBeDefined();
  });
});

