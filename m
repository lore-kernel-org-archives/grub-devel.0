Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hl8st-0007Nw-AX
	for mharc-grub-devel@gnu.org; Mon, 07 May 2007 15:28:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hl8sr-0007MQ-QH
	for grub-devel@gnu.org; Mon, 07 May 2007 15:28:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hl8sq-0007KJ-BZ
	for grub-devel@gnu.org; Mon, 07 May 2007 15:28:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hl8sq-0007KG-5f
	for grub-devel@gnu.org; Mon, 07 May 2007 15:28:32 -0400
Received: from smtp-vbr5.xs4all.nl ([194.109.24.25])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1Hl8lp-0004Tn-B7
	for grub-devel@gnu.org; Mon, 07 May 2007 15:21:17 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr5.xs4all.nl (8.13.8/8.13.8) with ESMTP id l47IjWfh012493
	for <grub-devel@gnu.org>; Mon, 7 May 2007 20:45:36 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200705061558.l46Fw22b030347@correoredir01.dinaserver.com>
	<46859.193.144.12.226.1178548798.squirrel@correo.ensanjose.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 07 May 2007 20:45:43 +0200
In-Reply-To: <46859.193.144.12.226.1178548798.squirrel@correo.ensanjose.net>
	(adrian15@raulete.net's message of "Mon, 7 May 2007 16:39:58 +0200
	(CEST)")
Message-ID: <87ps5cmq08.fsf@xs4all.nl>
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
X-List-Received-Date: Mon, 07 May 2007 19:28:34 -0000

"adrian15" <adrian15@raulete.net> writes:

>> Ah yes, I forgot to mention we're planning a big migration :-).  Here are
>> the
>> details:
>>
>>   http://wiki.debian.org/GrubTransition
>>
>> --
>> Robert Millan
>
>>
>>CDROM support. Not really important since Debian isn't using GRUB for CD
>>boot atm, but it might be an interesting option for lenny.
>>
>>    * 64-bit detection on x86: needed for multi-arch DVDs.
>
>   In my opinnion Grub2 should be also used for cd boot. To boot from cd I
> mean. This will make Grub2 the live cd standard boot loader and would
> led us to find more bugs that only the ones that appear when you boot
> from a hard disk.

Yeah.

>   As long as I know Grub2 boot from a cd is not being developed yet (see
> http://lists.gnu.org/archive/html/grub-devel/2007-04/msg00053.html )
>
>   We will have to wait for it or code it. :)

Isn't this part of the SoC project too?

--
Marco



