Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CsNso-0008Ok-OU
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2005 11:13:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CsNsl-0008NT-0x
	for grub-devel@gnu.org; Sat, 22 Jan 2005 11:13:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsNsk-0008NA-8U
	for grub-devel@gnu.org; Sat, 22 Jan 2005 11:13:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsNqm-0007yg-5Z
	for grub-devel@gnu.org; Sat, 22 Jan 2005 11:11:00 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsMyX-0000UK-46
	for grub-devel@gnu.org; Sat, 22 Jan 2005 10:14:57 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP
	id E878DA2A4; Sat, 22 Jan 2005 16:13:51 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024)
	with ESMTP id 16317-07; Sat, 22 Jan 2005 16:13:49 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 2F75DA1ED; Sat, 22 Jan 2005 16:13:49 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id C32B5C048; Sat, 22 Jan 2005 16:13:48 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050122143259.GA19529@openbios.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 22 Jan 2005 15:13:37 +0000
In-Reply-To: <20050122143259.GA19529@openbios.org> (Stefan Reinauer's
	message of "Sat, 22 Jan 2005 15:32:59 +0100")
Message-ID: <87oefh5wf2.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Cc: duwe@suse.de
Subject: Re: building grub on AMD64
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
X-List-Received-Date: Sat, 22 Jan 2005 16:13:03 -0000

Stefan Reinauer <stepan@openbios.org> writes:

> with the attached patch grub2 can be built on AMD64 systems. 
> It is not completely clean I would say, but it solves the problem with
> minimum impact. 
> Please dont tare my head off ;-) 
>
> It is necessary to call autoconf before the code can be used.

Cool.  It looks fine to me, but I have little knowledge of the build
process, unfortunately.  I hope someone with more clue about autoconf
have a look.

Thanks,
Marco



