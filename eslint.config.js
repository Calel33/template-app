const js = require('@eslint/js');
const tsPlugin = require('@typescript-eslint/eslint-plugin');
const tsParser = require('@typescript-eslint/parser');
const sonarjs = require('eslint-plugin-sonarjs');
const boundaries = require('eslint-plugin-boundaries');

module.exports = [
  {
    ignores: ['node_modules', '.next', 'out', 'dist'],
    settings: {
      'boundaries/elements': [
        {
          type: 'ui',
          pattern: 'components/**',
        },
        {
          type: 'hooks',
          pattern: 'hooks/**',
        },
        {
          type: 'utils',
          pattern: 'lib/**',
        },
        {
          type: 'pages',
          pattern: 'app/**',
        },
        {
          type: 'backend',
          pattern: 'convex/**',
        },
      ],
      'boundaries/ignore': ['node_modules', '.next'],
    },
  },
  {
    files: ['**/*.{ts,tsx,js,jsx}'],
    languageOptions: {
      parser: tsParser,
      parserOptions: {
        ecmaVersion: 'latest',
        sourceType: 'module',
        ecmaFeatures: {
          jsx: true,
        },
      },
    },
    plugins: {
      '@typescript-eslint': tsPlugin,
      sonarjs,
      boundaries,
    },
    rules: {
      ...js.configs.recommended.rules,
      ...tsPlugin.configs.recommended.rules,
      '@typescript-eslint/naming-convention': [
        'warn',
        {
          selector: 'default',
          format: ['camelCase'],
          leadingUnderscore: 'allow',
          trailingUnderscore: 'allow',
        },
        {
          selector: 'variable',
          format: ['camelCase', 'UPPER_CASE', 'PascalCase'],
          leadingUnderscore: 'allow',
          trailingUnderscore: 'allow',
        },
        {
          selector: 'parameter',
          format: ['camelCase'],
          leadingUnderscore: 'allow',
          trailingUnderscore: 'allow',
        },
        {
          selector: 'function',
          format: ['camelCase', 'PascalCase'],
        },
        {
          selector: 'typeLike',
          format: ['PascalCase'],
        },
        {
          selector: 'enumMember',
          format: ['PascalCase', 'UPPER_CASE'],
        },
      ],
      'sonarjs/cognitive-complexity': ['warn', 12],
      'max-lines': ['warn', { max: 500, skipBlankLines: true, skipComments: true }],
      'no-warning-comments': [
        'warn',
        {
          terms: ['TODO', 'FIXME', 'HACK', 'BUG'],
          location: 'start',
        },
      ],
      'boundaries/no-unknown': ['warn'],
      'boundaries/no-unknown-files': ['warn'],
      'boundaries/dependencies': [
        'warn',
        {
          default: 'disallow',
          rules: [
            {
              from: ['ui'],
              allow: ['ui', 'utils'],
            },
            {
              from: ['hooks'],
              allow: ['utils', 'hooks'],
            },
            {
              from: ['pages'],
              allow: ['ui', 'hooks', 'utils', 'backend'],
            },
            {
              from: ['backend'],
              allow: ['backend', 'utils'],
            },
            {
              from: ['utils'],
              allow: ['utils'],
            },
          ],
        },
      ],
    },
  },
];
