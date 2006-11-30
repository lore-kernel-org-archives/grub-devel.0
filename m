Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gprlb-0006aA-Gk
	for mharc-grub-devel@gnu.org; Thu, 30 Nov 2006 14:40:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GprlW-0006YN-Sa
	for grub-devel@gnu.org; Thu, 30 Nov 2006 14:40:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GprlU-0006Vw-T0
	for grub-devel@gnu.org; Thu, 30 Nov 2006 14:40:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GprlU-0006Vt-Pk
	for grub-devel@gnu.org; Thu, 30 Nov 2006 14:40:12 -0500
Received: from [194.109.24.22] (helo=smtp-vbr2.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GprlU-0003Ix-Hd
	for grub-devel@gnu.org; Thu, 30 Nov 2006 14:40:12 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id kAUJe8UM062000
	for <grub-devel@gnu.org>; Thu, 30 Nov 2006 20:40:09 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1164913211.4067.46.camel@diesel>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 30 Nov 2006 20:50:47 +0100
In-Reply-To: <1164913211.4067.46.camel@diesel> (Hollis Blanchard's message of
	"Thu, 30 Nov 2006 13:00:11 -0600")
Message-ID: <87k61c3e94.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: grub2 accessibility: beeps
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 30 Nov 2006 19:40:15 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> One topic that I've heard a lot about in the past few weeks is
> accessibility in grub2. Blind users, who otherwise have various devices
> like screen readers and brail TTYs, need to be able to interact with the
> bootloader.

Agreed.

> This can be as simple as using the PC speaker to beep when GRUB starts,
> and also to beep differently (e.g. different pitch, or different number
> of beeps) when highlighting different menu entries.

Right.

> Thanks to Vincent, we already have a PC speaker driver (cool!). However,
> we lack the ability to trigger it when switching menu entries (without
> selecting one). The problem boils down to this:
>         menuentry "foo" {
>         	linux foo
>         }
>
> The commands inside the menuentry block are only executed when the entry
> is selected, not highlighted. Perhaps the menuentry command could be
> extended to take an optional beep argument:
>         menuentry "foo" <pitch> <duration> {
>         	linux foo
>         }

I don't like this.  One reason is that this is hard to implement.  The
other is it is very specific and I am afraid "menuentry" becomes very
bloated.

> But wouldn't it be better to have something more general? Something like
>         menuentry {
>         	title "foo"
>         	beep pitch duration
>         }
>         {
>         	linux foo
>         }

Perhaps, I was thinking about something like:

menuentry "foo" --beep=pitch,duration

In that case it looks like a command.

Actually, what I would prefer is something hooks.  It would be nice if
the C code in GRUB and perhaps also scripts can be hooked anywhere.
We have to be very careful about this, so perhaps limit the sets of
commands that can be used this way.  But I think it will make GRUB
more flexible while it is not too much effort.

I am thinking of the following functions:

One to install a hook:
grub_err_t grub_hook_register (const char *name, (*hook) (...));

To trigger the hook (for example, when the user types something,
selects another menu entry, etc.
void grub_hook_call (const char *name, ...);

How to pass arguments to functions and to scripts is something that we
have to think about.  For example, scripting functions have to get
strings, while in other cases we just want to deal with regular
function calls.  Perhaps a printf-like mechanism can help us with
this.

In that case your problem can be solved by using:

function handlemenu {
  beep depending on menuentry selected, the index is passed to this function
}

hook --install --hook=select-menu-entry --function=handlemenu

...

--
Marco



