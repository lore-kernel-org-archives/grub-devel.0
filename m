Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BjfVq-0003dX-0Y
	for mharc-grub-devel@gnu.org; Sun, 11 Jul 2004 10:41:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BjfVo-0003dQ-D7
	for grub-devel@gnu.org; Sun, 11 Jul 2004 10:41:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BjfVl-0003dE-O4
	for grub-devel@gnu.org; Sun, 11 Jul 2004 10:41:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BjfVl-0003dB-La
	for grub-devel@gnu.org; Sun, 11 Jul 2004 10:41:01 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BjfTQ-0008VY-7E
	for grub-devel@gnu.org; Sun, 11 Jul 2004 10:38:36 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id BBFB78B39
	for <grub-devel@gnu.org>; Sun, 11 Jul 2004 16:38:34 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 03021-07; Sun, 11 Jul 2004 16:38:33 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 5554D86FB; Sun, 11 Jul 2004 16:38:33 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id 39B6CC045; Sun, 11 Jul 2004 15:38:33 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87vfgyjzp4.fsf@yahoo.it> <871xjmmb81.fsf@marco.marco-g.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 11 Jul 2004 16:38:45 +0200
In-Reply-To: <871xjmmb81.fsf@marco.marco-g.com> (Marco Gerards's message of
	"Thu, 08 Jul 2004 23:37:50 +0200")
Message-ID: <87brimsj62.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Cc: 
Subject: Re: PPC porting status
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
X-List-Received-Date: Sun, 11 Jul 2004 14:41:04 -0000

Marco Gerards <metgerards@student.han.nl> writes:

> - There are bugs in the partition support:
>   I fixed them and I will soon put the changes in CVS

The fixes are committed.

> - There are some bugs that can crash grubof.  Perhaps the patches I
>   mentioned above will fix this.

It does not crash anymore for me.  I just committed a patch to fix
some problems.

Now I will try to put in the linux loader ASAP.

--
Marco



