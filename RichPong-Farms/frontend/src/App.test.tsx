import React from 'react';
import { render, screen } from '@testing-library/react';
import App from './App';

const mockFetch = jest.fn();

beforeEach(() => {
  mockFetch.mockResolvedValue({
    ok: true,
    json: async () => ({ cached: true, message: 'API is running' }),
  });
  global.fetch = mockFetch;
});

afterEach(() => {
  jest.resetAllMocks();
});

test('renders API response', async () => {
  render(<App />);

  expect(screen.getByText(/welcome codegenitor/i)).toBeInTheDocument();
  expect(await screen.findByText(/cached: true/i)).toBeInTheDocument();
  expect(screen.getByText(/message: API is running/i)).toBeInTheDocument();
});
