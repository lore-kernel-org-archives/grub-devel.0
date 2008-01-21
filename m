Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JGuSv-00004t-2F
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 06:05:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JGuSs-0008Uk-LY
	for grub-devel@gnu.org; Mon, 21 Jan 2008 06:05:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JGuSq-0008TH-RZ
	for grub-devel@gnu.org; Mon, 21 Jan 2008 06:05:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JGuSq-0008TA-Ib
	for grub-devel@gnu.org; Mon, 21 Jan 2008 06:05:16 -0500
Received: from smtp-vbr3.xs4all.nl ([194.109.24.23])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JGuSp-0001d9-Fe
	for grub-devel@gnu.org; Mon, 21 Jan 2008 06:05:15 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr3.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0LB5DGk029144
	for <grub-devel@gnu.org>; Mon, 21 Jan 2008 12:05:14 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1200761788.2836.0.camel@beppo>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 21 Jan 2008 12:06:25 +0100
In-Reply-To: <1200761788.2836.0.camel@beppo> (Fabian Greffrath's message of
	"Sat, 19 Jan 2008 17:56:28 +0100")
Message-ID: <87lk6jwi8e.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: How to return control to GRUB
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
X-List-Received-Date: Mon, 21 Jan 2008 11:05:19 -0000

Fabian Greffrath <fabian.greffrath@web.de> writes:

Hi,

> I take care of the Debian package 'grub-invaders'. This is a multiboot
> compliant kernel-game that resembles Space Invaders, but I guess you
> knew that already.
>
> One thing that annoys me about the game is, that you cannot return to
> the GRUB menu. The only chance to leave the game is rebooting the
> machine.

[...]

Officially, this is not possible, if you want to do something like
"return to GRUB".  Before a multiboot kernel is started, the state of
GRUB 2 is destroyed.

One solution might be switching back to real-mode, making sure the
computer is in a normal state (graphics, IRQs, memory, hardware, etc).
In that case you can just load GRUB 2 from disk and jump to it.

An alternative solution is, if the license for the game is GPLv3,
making it a GRUB 2 module ;-)

--
Marco



