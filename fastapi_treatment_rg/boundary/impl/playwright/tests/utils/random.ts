export const randomEmail = () =>
  `test_${Math.random().toString(36).substring(7)}@example.com`;

export const randomPassword = () =>
  `Pw_${Math.random().toString(36).substring(2)}9aA!`;

export const randomItemTitle = () =>
  `Item ${Math.random().toString(36).substring(7)}`;

export const randomItemDescription = () =>
  `Description ${Math.random().toString(36).substring(7)}`;
