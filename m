Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D5pX0-0006aS-UM
	for mharc-grub-devel@gnu.org; Mon, 28 Feb 2005 13:22:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D5pWv-0006Tw-U3
	for grub-devel@gnu.org; Mon, 28 Feb 2005 13:22:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D5pWo-0006QE-O9
	for grub-devel@gnu.org; Mon, 28 Feb 2005 13:22:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D5pWo-0006PJ-Eo
	for grub-devel@gnu.org; Mon, 28 Feb 2005 13:21:58 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D5pIN-0004uq-WA
	for grub-devel@gnu.org; Mon, 28 Feb 2005 13:07:04 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id AE2C88AFF
	for <grub-devel@gnu.org>; Mon, 28 Feb 2005 19:05:16 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 25753-04 for <grub-devel@gnu.org>;
	Mon, 28 Feb 2005 19:05:14 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 8FE658907
	for <grub-devel@gnu.org>; Mon, 28 Feb 2005 19:05:14 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 4CFDBC065
	for <grub-devel@gnu.org>; Mon, 28 Feb 2005 19:05:10 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200502272256.59221.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 28 Feb 2005 19:05:14 +0100
In-Reply-To: <200502272256.59221.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 27 Feb 2005 22:56:59 +0100")
Message-ID: <87mztor25h.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: grub-emu on ppc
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
X-List-Received-Date: Mon, 28 Feb 2005 18:22:08 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> Currently grub-emu is compiled with PC-specific files even on PowerPC. 
> Is this good?

It is using biosdisk, etc.  AFAIK it does not contain i386 specific
code.  I know it looks awkward, but this works and I didn't want to
move the file around yet without notice.  But I think we can, no?

Thanks,
Marco




