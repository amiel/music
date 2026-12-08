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
  %% the revision on the foot of both pages, and no page numbers: they
  %% are the two sides of one sheet
  print-page-number = ##f
  oddFooterMarkup = \markup \fill-line { \revisionInfo }
  evenFooterMarkup = \markup \fill-line { \revisionInfo }
}

\header {
  title = "Alto Trombone Exercises"
  subtitle = "concert pitch · positions under the notes"
  tagline = ##f
}

\layout {
  \positionLayout
  indent = 0
  \context {
    \Score
    \omit BarNumber
  }
}

%% Two pages, to print back to back: the exercises with positions, then
%% the same exercises without, for once the slide comes from memory.
%% \withPositions reads show-positions as each page is read in.

\bookpart {
  \include "_exercises.ly"
}

#(set! show-positions #f)

\bookpart {
  \header { subtitle = "concert pitch" }
  \include "_exercises.ly"
}
