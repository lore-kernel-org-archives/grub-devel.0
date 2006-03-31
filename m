Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPFrx-0004Xn-QF
	for mharc-grub-devel@gnu.org; Fri, 31 Mar 2006 04:24:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPFrv-0004W1-N9
	for grub-devel@gnu.org; Fri, 31 Mar 2006 04:24:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPFrt-0004Uf-3a
	for grub-devel@gnu.org; Fri, 31 Mar 2006 04:24:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPFrt-0004Uc-1P
	for grub-devel@gnu.org; Fri, 31 Mar 2006 04:24:33 -0500
Received: from [194.109.24.24] (helo=smtp-vbr4.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FPFuF-0001Pf-Dc
	for grub-devel@gnu.org; Fri, 31 Mar 2006 04:26:59 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr4.xs4all.nl (8.13.6/8.13.6) with ESMTP id k2V9OUhG062417
	for <grub-devel@gnu.org>; Fri, 31 Mar 2006 11:24:31 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <548022359.20060331085212@opanki.ru>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Fri, 31 Mar 2006 11:25:11 +0200
In-Reply-To: <548022359.20060331085212@opanki.ru> (Sergey Ya. Korshunoff's
	message of "Fri, 31 Mar 2006 08:52:12 +0400")
Message-ID: <874q1fj79k.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: grub 1.93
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
X-List-Received-Date: Fri, 31 Mar 2006 09:24:35 -0000

"Sergey Ya. Korshunoff" <seyko@opanki.ru> writes:

Hi,

> 1) current version of GRUB2 (1.93 from CVS) reports about pointer misaligment and hangs
> (no any text menu posiible). Any plans to fix this? (I use x86 hardware).
>
>    Yes, it is because of grub.cfg from 1.92 (old menu stile).
>    While there is no support for this style in current GRUB2?
>    Read all non empty lines after this command and execute them.
>    Is is hard to implement?

The syntax changed.

> 2) cursor keys do not work in menu (can not move selection bar). But
> keys work in edit menu mode.

Weird.  Is this on the PC?  Does GRUB Legacy work?

>      Is there plans to add ^N ^P ^A ^D (or some other like this) as navigation keys?

There are some navigation keys, but I can not remember which they are.

> 3) long menu lines (linux .......................... with parameters)
> are truncated (but it is possible to add more chars in edit mode)

Oh, I will have a look at this.  IIRC the limit is 255 characters.

> 4) default 1
>    This command do not select right menu item as in 1.92 (always 0)

Hm, I will look into this.

As you noticed the syntax changes might have broken some things.  I
will have a look at all of this after my exams (I hope...).  Please
tell me the things that don't work correctly so I can fix those
issues.

--
Marco



