<!-- comment -->
<script lang="ts">
  import { onMount } from "svelte";
  import Card from "./Card.svelte";

  export let title: string;
  export let count = 3;

  const MAX_COUNT = 10;
  let items: string[] = ["a", "b", "c"];
  let input_value = "";

  $: doubled = count * 2;
  $: if (count > MAX_COUNT) {
    console.log("big");
  }

  onMount(() => {
    const timer = setInterval(() => (count += 1), 1000);
    return () => clearInterval(timer);
  });

  function add_item() {
    items = [...items, input_value];
  }
</script>

<h1 class:active={count > 1} id="main">{title.toUpperCase()}</h1>
<p>{@html "<b>raw</b>"} {doubled} {`template ${count}`}</p>

{#if items.length > 1 && count}
  <b>Many</b>
{:else if items.length === 1}
  <b>One</b>
{:else}
  <b>None</b>
{/if}

<ul>
  {#each items as item, index (item)}
    <li on:click={() => (count = index)}>{index}: {item}</li>
  {:else}
    <li>Empty</li>
  {/each}
</ul>

{#await fetch("/api") then response}{response.status}{:catch error}{error.message}{/await}

<input bind:value={input_value} on:keydown|preventDefault={add_item} disabled />
<Card {title} on:select let:detail><slot name="extra" /></Card>

<style lang="scss">
  h1 { color: #3498db; &.active { opacity: 0.5; } }
  :global(body) { margin: 0; }
</style>
