Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B4S34-0004SA-Vf
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2004 17:01:02 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B4S33-0004Rr-IZ
	for grub-devel@gnu.org; Fri, 19 Mar 2004 17:01:01 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B4S2X-0004Jv-RV
	for grub-devel@gnu.org; Fri, 19 Mar 2004 17:01:00 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1B4S2X-0004Jj-Kr
	for grub-devel@gnu.org; Fri, 19 Mar 2004 17:00:29 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 6D0E38579
	for <grub-devel@gnu.org>; Fri, 19 Mar 2004 23:00:31 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 29085-02 for <grub-devel@gnu.org>;
	Fri, 19 Mar 2004 23:00:30 +0100 (CET)
Received: from mail.han.nl (mail.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 5F30E8558
	for <grub-devel@gnu.org>; Fri, 19 Mar 2004 23:00:30 +0100 (CET)
Received: from marco.marco-g.com (1Cust102.tnt37.rtm1.nld.da.uu.net
	[213.116.168.102]) by mail.han.nl (Postfix) with ESMTP id 402D7C045
	for <grub-devel@gnu.org>; Fri, 19 Mar 2004 23:00:23 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <405B68BD.6050305@ciam.ru>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 19 Mar 2004 23:01:57 +0100
In-Reply-To: <405B68BD.6050305@ciam.ru> (Sergey Matveychuk's message of
	"Sat, 20 Mar 2004 00:40:13 +0300")
Message-ID: <87ekrocx7u.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: GRUB2: booting Linux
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
X-List-Received-Date: Fri, 19 Mar 2004 22:01:02 -0000

Sergey Matveychuk <sem@ciam.ru> writes:

> OK. I've fixed my problem with dd. GRUB2 boots well. But how can I
> boot Linux now? There is no 'kernel' command. And 'load' command too.
>
> chainloader +1 said:
> error: invalid signature
>
> With chainloader I can boot only WinXP. Nether Linux nor FreeBSD.

There is the "linux" command.  You just have to build in the loader.
And of course you need rescue mode, just like you used it for the
chainloader.

--
Marco



