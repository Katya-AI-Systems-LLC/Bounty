import { graphql } from 'graphql';
import { schema } from '../src/schema';

describe('GraphQL API', () => {
  it('should query programs', async () => {
    const query = `
      query {
        programs {
          id
          name
          platform
        }
      }
    `;

    const result = await graphql({ schema, source: query });
    expect(result.data).toBeDefined();
    expect(result.data?.programs).toBeDefined();
  });

  it('should create report', async () => {
    const mutation = `
      mutation {
        createReport(input: {
          title: "Test Report"
          description: "Test Description"
          severity: HIGH
          programId: "123"
        }) {
          id
          title
          severity
        }
      }
    `;

    const result = await graphql({ schema, source: mutation });
    expect(result.data).toBeDefined();
    expect(result.data?.createReport).toBeDefined();
  });
});

