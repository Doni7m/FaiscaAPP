export const questionnaireVersion = 1

export const traits = [
  { name: 'Extroversão', description: 'Disposição para participar e conversar em grupo.' },
  { name: 'Amabilidade', description: 'Atenção aos sentimentos e às experiências de outras pessoas.' },
  { name: 'Organização', description: 'Preferência por ordem e por resolver tarefas logo.' },
  { name: 'Estabilidade emocional', description: 'Tendência a se perceber com tranquilidade no dia a dia.' },
  { name: 'Imaginação', description: 'Facilidade para imaginar e interesse por ideias abstratas.' },
] as const

// Mini-IPIP em PT-BR. Os itens de neuroticismo foram invertidos para exibir estabilidade emocional.
// https://www.ipip.ori.org/MiniIPIPKey.htm
export const statements = [
  { trait: 0, direction: 1, text: 'Sou a alma da festa.' },
  { trait: 1, direction: 1, text: 'Sou solidário com o que as outras pessoas sentem.' },
  { trait: 2, direction: 1, text: 'Faço minhas tarefas logo.' },
  { trait: 3, direction: -1, text: 'Meu humor muda com frequência.' },
  { trait: 4, direction: 1, text: 'Tenho uma imaginação bem vívida.' },
  { trait: 0, direction: -1, text: 'Não falo muito.' },
  { trait: 1, direction: -1, text: 'Não me interesso pelos problemas dos outros.' },
  { trait: 2, direction: -1, text: 'Costumo esquecer de colocar as coisas de volta no lugar.' },
  { trait: 3, direction: 1, text: 'Costumo ficar relaxado.' },
  { trait: 4, direction: -1, text: 'Ideias abstratas despertam pouco interesse em mim.' },
  { trait: 0, direction: 1, text: 'Em festas, converso com várias pessoas diferentes.' },
  { trait: 1, direction: 1, text: 'Sinto as emoções dos outros.' },
  { trait: 2, direction: 1, text: 'Gosto de ordem.' },
  { trait: 3, direction: -1, text: 'Fico chateado com facilidade.' },
  { trait: 4, direction: -1, text: 'Tenho dificuldade para entender ideias abstratas.' },
  { trait: 0, direction: -1, text: 'Costumo ficar em segundo plano.' },
  { trait: 1, direction: -1, text: 'Tenho pouco interesse pelas outras pessoas.' },
  { trait: 2, direction: -1, text: 'Costumo deixar as coisas bagunçadas.' },
  { trait: 3, direction: 1, text: 'Raramente me sinto para baixo.' },
  { trait: 4, direction: -1, text: 'Tenho pouca imaginação.' },
] as const

export const genderOptions = [
  ['woman', 'Mulher'], ['man', 'Homem'], ['nonbinary', 'Pessoa não binária'], ['other', 'Outra identidade'],
] as const

export const sexOptions = [
  ['female', 'Feminino'], ['male', 'Masculino'], ['other', 'Outro registro'],
] as const

export type GenderIdentity = typeof genderOptions[number][0]
export type SexAtBirth = typeof sexOptions[number][0]
export type TraitScores = [number, number, number, number, number]

export interface Personalization {
  version: number
  scores: TraitScores | null
  gender: GenderIdentity | null
  sex: SexAtBirth | null
}

export function isTraitScores(scores: unknown): scores is TraitScores {
  return Array.isArray(scores) && scores.length === traits.length
    && scores.every(score => Number.isInteger(score) && score >= 0 && score <= 16)
}

export function scorePersonality(answers: readonly number[]): TraitScores | null {
  if (answers.length !== statements.length) return null
  const scores: TraitScores = [0, 0, 0, 0, 0]
  for (const [index, item] of statements.entries()) {
    const answer = answers[index]
    if (!Number.isInteger(answer) || answer < 1 || answer > 5) return null
    scores[item.trait] += item.direction === 1 ? answer - 1 : 5 - answer
  }
  return scores
}

export function skippedPersonality(): Personalization {
  return { version: questionnaireVersion, scores: null, gender: null, sex: null }
}
