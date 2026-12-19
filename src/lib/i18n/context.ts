import type { Translator } from './index'
import { getContext, setContext } from 'svelte'
import { translator } from './index'

/**
 * Set by the root layout. Never a module global: one prerender process renders
 * many locales. Read it at component init, where `getContext` is legal.
 */
export interface I18n extends Translator {
  /** This page's path in source form, no locale prefix: `/download`. */
  path: string
}

const KEY = Symbol('rox.i18n')

export function setI18n(locale: string, path: string): I18n {
  const value: I18n = { ...translator(locale), path }
  setContext(KEY, value)
  return value
}

export function i18n(): I18n {
  const value = getContext<I18n | undefined>(KEY)
  if (!value)
    throw new Error('i18n() outside the root layout, or called after init')
  return value
}
