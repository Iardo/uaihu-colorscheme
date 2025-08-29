<!-- comment -->
<script setup lang="ts">
import { ref, computed, onMounted, watch } from "vue";
import Card from "./Card.vue";

interface Props {
  title: string;
  count?: number;
}

const props = withDefaults(defineProps<Props>(), { count: 3 });
const emit = defineEmits<{ (event: "select", id: number): void }>();

const MAX_COUNT = 10;
const items = ref<string[]>(["a", "b", "c"]);
const input_value = ref("");
const doubled = computed(() => props.count * 2);

watch(doubled, (new_value, old_value) => {
  if (new_value > MAX_COUNT) console.log(`big ${old_value}`);
});

onMounted(() => console.log("mounted"));

function add_item() {
  items.value.push(input_value.value);
  emit("select", items.value.length);
}
</script>

<template>
  <div id="main" :class="{ active: count > 1 }" @click.prevent="add_item">
    <h1>{{ title.toUpperCase() }} {{ doubled }}</h1>
    <p v-html="'<b>raw</b>'"></p>

    <b v-if="items.length > 1 && count">Many</b>
    <b v-else-if="items.length === 1">One</b>
    <b v-else>None</b>

    <ul>
      <li v-for="(item, index) in items" :key="item" v-show="index > 0">{{ index }}: {{ item }}</li>
    </ul>

    <input v-model.trim="input_value" :disabled="!count" placeholder="Type" />
    <Card v-bind="props" @select="emit('select', $event)">
      <template #extra="{ detail }">{{ detail }}</template>
    </Card>
  </div>
</template>

<style scoped lang="scss">
#main { color: #3498db; &.active { opacity: 0.5; } }
:deep(.inner) { margin: 0; }
</style>
