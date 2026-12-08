\version "2.26.0"

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%  Slide positions for an E-flat alto trombone
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%%  Music is written at concert pitch.  \withPositions prints the slide
%%  position under every note, the way method books do and the way
%%  fingerings sit on piano music.
%%
%%  In 1st position the alto plays the overtones of E-flat; each
%%  position further out lowers everything a half step, down to 7th.
%%  For each note we pick the lowest-numbered (shortest) position that
%%  reaches it, skipping the out-of-tune 7th partial -- the same rule
%%  that gives the usual "primary" positions on tenor trombone.
%%
%%  To ask for an alternate position, write it on the note yourself
%%  like a fingering:   bes-6   or   a'-7
%%  A note that already has a number is left alone.
%%
%%  A note tied from the one before it gets no number, since the slide
%%  doesn't move.

%% The open (1st position) overtones of the alto, in semitones from
%% middle C: E-flat (2nd partial), B-flat, E-flat, G, B-flat, [7th
%% skipped], E-flat, F, G.  The pedal E-flat is left out on purpose.
#(define alto-open-partials '(-9 -2 3 7 10 15 17 19))

#(define (alto-primary-position pitch)
   (let* ((p (ly:pitch-semitones pitch))
          (choices
           (filter (lambda (pos) (<= 1 pos 7))
                   (map (lambda (open) (+ 1 (- open p)))
                        alto-open-partials))))
     (if (null? choices) #f (apply min choices))))

#(define (has-fingering? note)
   (any (lambda (a) (music-is-of-type? a 'fingering-event))
        (ly:music-property note 'articulations)))

#(define (has-tie? note)
   (any (lambda (a) (music-is-of-type? a 'tie-event))
        (ly:music-property note 'articulations)))

%% Set by the sheet that includes this file; #f prints the same music
%% with no numbers at all (hand-written alternates are dropped too).
#(define show-positions #t)

#(define (strip-positions! music)
   (for-some-music
    (lambda (m)
      (if (music-is-of-type? m 'note-event)
          (begin
            (ly:music-set-property!
             m 'articulations
             (remove (lambda (a) (music-is-of-type? a 'fingering-event))
                     (ly:music-property m 'articulations)))
            #t)
          #f))
    music)
   music)

withPositions =
#(define-music-function (music) (ly:music?)
   (if (not show-positions)
       (strip-positions! music)
   (let ((tied-in #f))
     (for-some-music
      (lambda (m)
        (if (music-is-of-type? m 'note-event)
            (let ((pos (alto-primary-position (ly:music-property m 'pitch))))
              (if (and pos (not tied-in) (not (has-fingering? m)))
                  (ly:music-set-property!
                   m 'articulations
                   (append (ly:music-property m 'articulations)
                           (list (make-music 'FingeringEvent 'digit pos)))))
              (set! tied-in (has-tie? m))
              #t)
            #f))
      music)
     music)))

%% Positions sit in an even row under the staff, like a line of tab,
%% instead of bobbing up and down with the noteheads.
positionLayout = \layout {
  \context {
    \Voice
    \override Fingering.direction = #DOWN
    \override Fingering.staff-padding = #1.5
    \override Fingering.font-size = #0
    \override Fingering.font-encoding = #'latin1
    \override Fingering.font-series = #'bold
    %% circled, so they read as positions rather than counts or chords
    \override Fingering.stencil =
      #(lambda (grob)
         (circle-stencil (ly:text-interface::print grob) 0.1 0.25))
  }
}

%% Printed at the foot of the sheet, so copies on the stand can be
%% told apart.
date = #(strftime "%Y-%m-%d" (localtime (current-time)))
revisionInfo = \markup { \concat { "Revision " \date } }
