Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CudOp-0003MQ-9Z
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2005 16:11:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CudHT-0000PM-Pl
	for grub-devel@gnu.org; Fri, 28 Jan 2005 16:03:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CudHJ-0000Hg-2R
	for grub-devel@gnu.org; Fri, 28 Jan 2005 16:03:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CudHH-0000FT-9X
	for grub-devel@gnu.org; Fri, 28 Jan 2005 16:03:39 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Cucu7-00056W-2I
	for grub-devel@gnu.org; Fri, 28 Jan 2005 15:39:43 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 1AD34A92E
	for <grub-devel@gnu.org>; Fri, 28 Jan 2005 21:35:35 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 22256-10 for <grub-devel@gnu.org>;
	Fri, 28 Jan 2005 21:35:33 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 2AB2EA8A9
	for <grub-devel@gnu.org>; Fri, 28 Jan 2005 21:35:33 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 0A4F7C045
	for <grub-devel@gnu.org>; Fri, 28 Jan 2005 21:35:28 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200501281959.56531.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 28 Jan 2005 20:35:09 +0000
In-Reply-To: <200501281959.56531.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 28 Jan 2005 19:59:56 +0100")
Message-ID: <87llad1ede.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Emulation and cross-development for PowerPC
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
X-List-Received-Date: Fri, 28 Jan 2005 21:11:23 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> http://www-106.ibm.com/developerworks/library/pa-emulation.html
>
> Good article. I wish he would mention GRUB 2 next time. ;)

:)

For GRUB 2 development I have used psim for a while, but it became too
complex and psim can not be used anymore.  PearPC can not run GRUB 2,
unfortunately.  It would be nice if someone could figure out why...

Has anyone ever tried running GRUB in Qemu?  It would be nice if that
worked...

Thanks,
Marco



