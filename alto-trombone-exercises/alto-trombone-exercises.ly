\version "2.26.0"
\pointAndClickOff

\include "_positions.ly"

%% Concert pitch, bass clef, like the tenor trombone music she'll read
%% in band.  The alto's own usual clef is "alto"; change this to
%% reprint the whole sheet in it.
exerciseClef = "bass"

\paper {
  #(set-paper-size "letter")
  top-margin = 12\mm
  bottom-margin = 10\mm
  left-margin = 15\mm
  right-margin = 15\mm
  %% each exercise starts its own line; a long one wraps, a short one
  %% stays short instead of being stretched across the page
  ragged-right = ##t
  score-system-spacing.padding = #4
}

\header {
  title = "Alto Trombone Exercises"
  subtitle = "concert pitch · positions under the notes"
  tagline = \revisionInfo
}

\layout {
  \positionLayout
  indent = 0
  \context {
    \Score
    \omit BarNumber
  }
}

%% One \score per exercise.  Copy a block, give it a new piece name and
%% notes; \withPositions numbers every note (write  -6  on a note to
%% ask for an alternate position instead).

\score {
  \header { piece = "1. Long tones in 1st position" }
  \withPositions \relative c {
    \clef #exerciseClef
    \key ees \major
    \time 4/4
    ees1 | r1 | bes'1 | r1 | ees1 | r1 | bes1 | r1 | ees,1 \bar "|."
  }
  \layout { }
  \midi { \tempo 4 = 72 }
}

\score {
  \header { piece = "2. Scale down from low E-flat" }
  \withPositions \relative c {
    \clef #exerciseClef
    \key ees \major
    \time 4/4
    ees2 r | d2 r | c2 r | bes2 r | c2 r | d2 r | ees1 \bar "|."
  }
  \layout { }
  \midi { \tempo 4 = 72 }
}

\score {
  \header { piece = "3. Scale down from B-flat" }
  \withPositions \relative c {
    \clef #exerciseClef
    \key ees \major
    \time 4/4
    bes'2 r | aes2 r | g2 r | f2 r | g2 r | aes2 r | bes1 \bar "|."
  }
  \layout { }
  \midi { \tempo 4 = 72 }
}

\score {
  \header { piece = "4. This Little Light of Mine (just the notes)" }
  \withPositions \fixed c {
    \clef #exerciseClef
    \key ees \major
    \time 4/4
    %% each phrase in half notes, with a rest to breathe at its end
    %% the phrases come in pairs, one pair to a line, then the
    %% closing three together on the last line
    bes,2 c | ees2 r | g2 f | ees2 r | \break
    c2 d | ees2 r | ees2 c | bes,2 r | \break
    bes,2 c | ees2 r | g2 f | ees2 r | \break
    ees2 f | g2 r | aes2 g | f2 r | g2 f | ees2 r \bar "|."
  }
  \layout { }
  \midi { \tempo 4 = 72 }
}
