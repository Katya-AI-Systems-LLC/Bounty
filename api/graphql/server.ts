/**
 * GraphQL Server для Bug Bounty Hunter
 */

import { ApolloServer } from 'apollo-server-express';
import express from 'express';
import { readFileSync } from 'fs';
import { join } from 'path';
import { resolvers } from './resolvers/resolvers';

const typeDefs = readFileSync(
  join(__dirname, '../schema.graphql'),
  'utf-8',
);

const server = new ApolloServer({
  typeDefs,
  resolvers,
  context: ({ req }) => {
    // Получение токена из заголовков
    const token = req.headers.authorization || '';
    return { token };
  },
});

const app = express();

async function startServer() {
  await server.start();
  server.applyMiddleware({ app, path: '/graphql' });

  const PORT = process.env.PORT || 4000;
  app.listen(PORT, () => {
    console.log(`GraphQL Server running on http://localhost:${PORT}/graphql`);
  });
}

startServer().catch(console.error);

