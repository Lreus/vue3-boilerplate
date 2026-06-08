import { mount } from '@vue/test-utils'
import { describe, expect, it } from 'vitest'

import HelloWorld from '../HelloWorld.vue'

describe('HelloWorld', () => {
  it('renders the provided message', () => {
    const wrapper = mount(HelloWorld, {
      props: {
        msg: 'Ready for tests',
      },
    })

    expect(wrapper.get('h1').text()).toBe('Ready for tests')
  })
})
