Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HkNLa-0008HU-Br
	for mharc-grub-devel@gnu.org; Sat, 05 May 2007 12:43:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HkNLY-0008EW-Ag
	for grub-devel@gnu.org; Sat, 05 May 2007 12:43:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HkNLX-0008EG-I6
	for grub-devel@gnu.org; Sat, 05 May 2007 12:43:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HkNLX-0008ED-D0
	for grub-devel@gnu.org; Sat, 05 May 2007 12:42:59 -0400
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1HkNEl-0006LR-Dd
	for grub-devel@gnu.org; Sat, 05 May 2007 12:35:59 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id l45GZvOR017117
	for <grub-devel@gnu.org>; Sat, 5 May 2007 18:35:58 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20070505163013.GA13246@aragorn>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 05 May 2007 18:36:03 +0200
In-Reply-To: <20070505163013.GA13246@aragorn> (Robert Millan's message of
	"Sat, 5 May 2007 18:30:14 +0200")
Message-ID: <87bqgzns7g.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: pretty colors in gfxterm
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
X-List-Received-Date: Sat, 05 May 2007 16:43:01 -0000

Robert Millan <rmh@aybabtu.com> writes:

Hi Robert,

> Is it possible to archieve a similar effect to what "color cyan/blue white/blue"
> does in grub legacy, but with grub2 gfxterm?

You could implement a color command, which does the same as the color
command in GRUB Legacy.  All terminals have support for the color
command.  Although I am not really sure if it is completely compatible
with what you are used to.

Although, it would be better to implement what Okuji proposed a while
ago.  Are you willing to work on this?  It might be fun to do so :-).

> This setup has been the default in debian for a while, and we need to provide
> something similar if we don't want our users to miss the "blue thingy" during
> the big migration we're planning.
>
> Ah yes, I forgot to mention we're planning a big migration :-).  Here are the
> details:
>
>   http://wiki.debian.org/GrubTransition

If having a color command means that GRUB 2 will be used more, I am
willing to add such command.  Okuji, do you object?  But I am only
willing to add this if the Debian people ensure me that they will
switch to whatever fancy graphics system we implement in the future,
when it is ready ;-).

--
Marco




