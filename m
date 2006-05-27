Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fjxc6-0000sy-Bd
	for mharc-grub-devel@gnu.org; Sat, 27 May 2006 08:09:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fjxc4-0000qg-8Q
	for grub-devel@gnu.org; Sat, 27 May 2006 08:09:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fjxc1-0000nx-89
	for grub-devel@gnu.org; Sat, 27 May 2006 08:09:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fjxc0-0000nV-Mc
	for grub-devel@gnu.org; Sat, 27 May 2006 08:09:44 -0400
Received: from [194.109.24.33] (helo=smtp-vbr13.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fjxh7-0005cI-2t
	for grub-devel@gnu.org; Sat, 27 May 2006 08:15:01 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr13.xs4all.nl (8.13.6/8.13.6) with ESMTP id k4RC9cqM089104
	for <grub-devel@gnu.org>; Sat, 27 May 2006 14:09:40 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <001d01c6816d$b59929d0$0b00a8c0@yoda>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sat, 27 May 2006 14:12:30 +0200
In-Reply-To: <001d01c6816d$b59929d0$0b00a8c0@yoda> (Eric =?iso-8859-1?Q?Sa?=
	=?iso-8859-1?Q?lom=E9's?= message of "Sat, 27 May 2006 11:12:42 +0200")
Message-ID: <87d5dzfyz5.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: RE : Roboot's BOF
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
X-List-Received-Date: Sat, 27 May 2006 12:09:49 -0000

Eric Salom=E9 <esalome@ctx.net> writes:

> But there is more than that. In fact my belief is there is a life before
> booting OS, and a life after the OS gives up (on user=92s request or when
> it can=92t go on any more (windows=92 blue screen)). A life full of many
> things to do:
> -         boot an (other) OS
> -         connect to the net to request for Roboot=92s Web assistance
> -         partition disks and other flavours
> -         examine current configuration, diagnostic misfits
> -         add a new OS in the PC=20
> -         advertise central server of boot events
> -         look for email incoming and decide not to boot if there=92s
> nothing new
> -         have a calculator, play cards, etc.

Personally, I do not see how this will add anything to what GRUB 2 is
capable of, or what we planned to change in GRUB.  With the scripting
support planned (and partially implemented), you can do most of these
things.  Some other more fancy things can be done by writing a module
in C or whatever.  Please tell me if I misunderstood your goals.

It would be easy to add a command to GRUB 2 that makes it possible to
parse other languages.  What you need is a new parser.  You could
create some new AST nodes or so and add all this to GRUB 2 from within
your module.  All this should integrate quite well.  This way, you
would be able to create new commands, functions, etc in another
language.

Personally I prefer to see an add-in module, even one maintained
outside of GRUB, than a complete fork.  But you would have to keep in
mind that we can make interface changes when we see the need for this.

> I don't know what Marco, Yoshinori and others would like to do for Grub
> 3 to X, so I just ask.

First I would like to see GRUB 2 being finished.  It is not there
yet. :-)

--
Marco



