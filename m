Received: from list by monty-python.gnu.org with archive (Exim 4.34)
	id 1BOITW-0008L0-BS
	for mharc-grub-devel@gnu.org; Thu, 13 May 2004 11:50:22 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.34)
	id 1BOITS-0008JW-Ub
	for grub-devel@gnu.org; Thu, 13 May 2004 11:50:19 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.34)
	id 1BOIJ4-00051Z-7D
	for grub-devel@gnu.org; Thu, 13 May 2004 11:40:06 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BOIGj-0004Fp-H8
	for grub-devel@gnu.org; Thu, 13 May 2004 11:37:09 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 964368B23
	for <grub-devel@gnu.org>; Thu, 13 May 2004 17:36:35 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 22096-10 for <grub-devel@gnu.org>;
	Thu, 13 May 2004 17:36:33 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id BDCDA87BE
	for <grub-devel@gnu.org>; Thu, 13 May 2004 17:36:33 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 5F754C048
	for <grub-devel@gnu.org>; Thu, 13 May 2004 16:36:33 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: grub-devel@gnu.org
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 13 May 2004 17:38:46 +0200
Message-ID: <87ekpoe3qx.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: UFS support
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
X-List-Received-Date: Thu, 13 May 2004 15:50:20 -0000

Hi,

Just to to prevent someone else will do the same (and thus double)
work.

I am working on UFS/UFS2 support for GRUB 2 (and it is almost
finished).  After that I will work on some other filesystems:

- minixfs
- hfs / hfs+
- jfs
- reiserfs (3 and 4)
- xfs
- bfs
- ext3
(most likely inn that order)

Jeroen is working on iso9660fs now, so I will not do that.

If I do not send any email about this, please assume I am working on
it.  But if someone else wants to work on one of these things please
tell me.

All these filesystems will be written from scratch (because I want to
learn about the filesystems and I just like doing this work -- a lot).

If I forgot to mention one important filesystem, please tell me.
Requests for less important are of course welcome, but do not expect
anything.

Thanks,
Marco



