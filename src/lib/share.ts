export const sharedIdeaRoute = '/ideia/:ideaId'

export function sharedIdeaUrl(id: string) {
  return new URL(`/ideia/${encodeURIComponent(id)}/`, window.location.origin).href
}
