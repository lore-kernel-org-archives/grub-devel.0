Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERFpZ-0003gB-Bb
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2005 17:14:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERFpX-0003g5-P8
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:14:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERFpX-0003fq-91
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:14:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERFpX-0003fm-4U
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:14:07 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ERFpX-0008Ui-1r
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:14:07 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 6A7DE835B
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 23:12:02 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 21372-06 for <grub-devel@gnu.org>;
	Sun, 16 Oct 2005 23:11:59 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 721A78346
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 23:11:59 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 36F9CC04A
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 23:11:59 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200510152015.33096.okuji@enbug.org>
	<c7dddeaa0510151557q6286bbe2h765a3ddee01bc8d4@mail.gmail.com>
	<873bn1heag.fsf@student.han.nl>
	<a6265da20510161217o25c1fc0ye27325b3190e0c13@mail.gmail.com>
	<c7dddeaa0510161228m1b4c8977hb80e4b50dda692a0@mail.gmail.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 16 Oct 2005 23:12:09 +0200
In-Reply-To: <c7dddeaa0510161228m1b4c8977hb80e4b50dda692a0@mail.gmail.com>
	(Cyril Plisko's message of "Sun, 16 Oct 2005 21:28:29 +0200")
Message-ID: <87zmp99nfa.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [SFS breaks PPC build] Re: GRUB 1.91 is released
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
X-List-Received-Date: Sun, 16 Oct 2005 21:14:07 -0000

Cyril Plisko <cyril.plisko@gmail.com> writes:

>> > I just committed the regenerated powerpc-ieee1275.mk to CVS.
>> >
>>
>> Does this mean that I can pull a new download from CVS and then build
>> on PowerPC without issue now ?
>>
>
> Should work [it did for me :) on Peg with Gentoo]

How does it work for you on your pegasos and what kind of pegasos do
you have?  We receive quite little feedback and I don't know many
people using GRUB 2 on the pegasos.  So I'm quite interested in bug
reports, missing features, etc. (also for other systems of course)

Thanks,
Marco



