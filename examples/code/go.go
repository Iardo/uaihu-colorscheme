// comment
/* block comment */
package main

import (
	"errors"
	"fmt"
	"sync"
)

const MAX_COUNT = 10

type Color int

const (
	Red Color = iota
	Green
	Blue
)

type Speaker interface {
	Speak() string
}

type Animal struct {
	Name string `json:"name"`
	Age  int    `json:"age,omitempty"`
}

func (a *Animal) Speak() string {
	return fmt.Sprintf("%s says hello", a.Name)
}

func Map[T, U any](items []T, fn func(T) U) []U {
	result := make([]U, 0, len(items))
	for _, item := range items {
		result = append(result, fn(item))
	}
	return result
}

func divide(a, b float64) (float64, error) {
	if b == 0 {
		return 0, errors.New("division by zero")
	}
	return a / b, nil
}

func main() {
	var group sync.WaitGroup
	channel := make(chan int, MAX_COUNT)
	animal := &Animal{Name: "Rex", Age: 3}
	raw := `raw "string" \n`
	letter := 'a'
	ratio := 3.14e-2
	values := map[string][]int{"key": {1, 2, 3}}

	group.Add(1)
	go func() {
		defer group.Done()
		channel <- len(values)
	}()
	group.Wait()

	switch value := <-channel; {
	case value > 5 && animal != nil:
		fmt.Println(animal.Speak(), raw, letter, ratio)
	default:
		if _, err := divide(1, 0); err != nil {
			panic(err)
		}
	}

	for index := 0; index < MAX_COUNT; index++ {
		select {
		case result := <-channel:
			_ = result
		default:
			continue
		}
	}
}
