Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ItjM8-0002Wa-9x
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 07:34:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ItjM6-0002WS-Sh
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:34:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ItjM5-0002Tg-2c
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:34:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ItjM4-0002TS-Qx
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:34:28 -0500
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1ItjM4-0003Or-FH
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:34:28 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id lAICYQr4063200
	for <grub-devel@gnu.org>; Sun, 18 Nov 2007 13:34:27 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20071118104737.GA8445@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 18 Nov 2007 13:35:22 +0100
In-Reply-To: <20071118104737.GA8445@thorin> (Robert Millan's message of "Sun, 
	18 Nov 2007 11:47:38 +0100")
Message-ID: <87mytbpw8l.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: objcopy fix (for x86_64)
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
X-List-Received-Date: Sun, 18 Nov 2007 12:34:31 -0000

Robert Millan <rmh@aybabtu.com> writes:

> This prevents objcopy from copying sections other than .text during the
> ./configure absolute address test.  On i386, our conftest only has .text
> and .comment (which is skipped), but on x86_64 there's an additional
> .eh_frame section which isn't skipped unless you tell it to.
>
> Just one step further towards x86_64 grub ;-)
>
> Comments?
>
> -- 
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call, if you are unable to speak?
> (as seen on /.)
>
>
> 	* aclocal.m4 (grub_PROG_OBJCOPY_ABSOLUTE): Pass `--only-section=.text'
> 	to objcopy.

Looks fine to me.

--
Marco



