Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EOCqH-0007lJ-QZ
	for mharc-grub-devel@gnu.org; Sat, 08 Oct 2005 07:26:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EOCqB-0007jH-63
	for grub-devel@gnu.org; Sat, 08 Oct 2005 07:26:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EOCq7-0007if-I6
	for grub-devel@gnu.org; Sat, 08 Oct 2005 07:26:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EOCq4-0007iR-Dz
	for grub-devel@gnu.org; Sat, 08 Oct 2005 07:26:05 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EOCq4-0005R4-D3
	for grub-devel@gnu.org; Sat, 08 Oct 2005 07:26:04 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id A1F678E93
	for <grub-devel@gnu.org>; Sat,  8 Oct 2005 13:26:03 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 22082-07 for <grub-devel@gnu.org>;
	Sat,  8 Oct 2005 13:26:03 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id BCE3A8E7F
	for <grub-devel@gnu.org>; Sat,  8 Oct 2005 13:26:02 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 7E8C0C045
	for <grub-devel@gnu.org>; Sat,  8 Oct 2005 13:26:02 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20051008123135.29b91d63.dr@jones.dk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 08 Oct 2005 13:26:01 +0200
In-Reply-To: <20051008123135.29b91d63.dr@jones.dk> (Jonas Smedegaard's message
	of "Sat, 8 Oct 2005 12:31:35 +0200")
Message-ID: <874q7s9rna.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: affs "misspelled" as xfs in recent CVS commit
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
X-List-Received-Date: Sat, 08 Oct 2005 11:26:15 -0000

Jonas Smedegaard <dr@jones.dk> writes:

Hi,

> Grabbed a snapshot of GRUB2 today to test build for Debian on PowerPC,
> and discovered what seems to be simple error when enabling the affs
> code for powerpc: the affs entries in conf/powerpc*.rmk mentions xfs
> instead of affs.

Thanks for spotting this stupid mistake.  I fixed the typo and it
should work again.

Thanks,
Marco



