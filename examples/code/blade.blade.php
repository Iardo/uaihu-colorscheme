{{-- comment --}}
@extends('layouts.app')

@section('title', 'Users')

@section('content')
    <h1 class="{{ $active ? 'active' : '' }}">{{ $title }}</h1>
    {!! $raw_html !!}
    <p>{{ __('messages.welcome', ['name' => $user->name]) }}</p>

    @if (count($users) > 1)
        <b>Many</b>
    @elseif (count($users) === 1)
        <b>One</b>
    @else
        <b>None</b>
    @endif

    @foreach ($users as $user)
        @continue($user->age < 18)
        <li>{{ $loop->iteration }}: {{ $user->name }} @{{ not_rendered }}</li>
    @empty
        <li>No users</li>
    @endforeach

    @auth
        <a href="{{ route('profile', ['id' => $user->id]) }}">Profile</a>
    @endauth

    @include('partials.footer', ['year' => 2024])
    <x-alert type="error" :message="$message" class="mt-4" />
    @php
        $total = collect($users)->sum('age');
    @endphp
    @push('scripts')
        <script>const total = @json($total);</script>
    @endpush
    @can('update', $post) <button wire:click="save">Save</button> @endcan
@endsection
