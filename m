Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B41BJ-0002u5-0L
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2004 12:19:45 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B41B9-0002sS-F4
	for grub-devel@gnu.org; Thu, 18 Mar 2004 12:19:35 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B41Ab-0002cu-Sl
	for grub-devel@gnu.org; Thu, 18 Mar 2004 12:19:34 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1B41Aa-0002bk-Dc
	for grub-devel@gnu.org; Thu, 18 Mar 2004 12:19:00 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id AFA788B75
	for <grub-devel@gnu.org>; Thu, 18 Mar 2004 18:16:37 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 16401-03 for <grub-devel@gnu.org>;
	Thu, 18 Mar 2004 18:16:35 +0100 (CET)
Received: from mail.han.nl (mail.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id AC9808B5D
	for <grub-devel@gnu.org>; Thu, 18 Mar 2004 18:16:35 +0100 (CET)
Received: from marco.marco-g.com (1Cust116.tnt38.rtm1.nld.da.uu.net
	[213.116.170.116]) by mail.han.nl (Postfix) with ESMTP id 8D221C045
	for <grub-devel@gnu.org>; Thu, 18 Mar 2004 18:16:28 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4059603F.2080507@ciam.ru> <200403181334.28323.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 18 Mar 2004 18:18:00 +0100
In-Reply-To: <200403181334.28323.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Thu, 18 Mar 2004 13:34:28 +0100")
Message-ID: <87brmu3whj.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: GRUB2 hangs on boot from floppy
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Mar 2004 17:19:43 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

>> It looks like dd can't write full core.img? Why?
>> How can I fix it?
>
> Apparently, dd fails in your environment. Doesn't your FreeBSD support 
> seeking on a floppy device?

That would be weird, but it looks like it.

Sergey, can you write to a file first and write that file to disk?

--
Marco



