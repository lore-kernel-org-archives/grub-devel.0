Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZsWEp-0003zK-8O
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2015 09:30:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54246)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <whitebox@nefkom.net>) id 1ZsQBQ-0004rq-L2
	for grub-devel@gnu.org; Sat, 31 Oct 2015 03:02:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <whitebox@nefkom.net>) id 1ZsQBN-0008PS-Et
	for grub-devel@gnu.org; Sat, 31 Oct 2015 03:02:36 -0400
Received: from mail-out.m-online.net ([212.18.0.10]:51221)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <whitebox@nefkom.net>)
	id 1ZsQBN-0008Oy-8F; Sat, 31 Oct 2015 03:02:33 -0400
Received: from frontend01.mail.m-online.net (unknown [192.168.8.182])
	by mail-out.m-online.net (Postfix) with ESMTP id 3nnrzn1NtBz3hk9g;
	Sat, 31 Oct 2015 08:02:28 +0100 (CET)
Received: from localhost (dynscan1.mnet-online.de [192.168.6.68])
	by mail.m-online.net (Postfix) with ESMTP id 3nnrzm4cHqzvh2Z;
	Sat, 31 Oct 2015 08:02:28 +0100 (CET)
X-Virus-Scanned: amavisd-new at mnet-online.de
Received: from mail.mnet-online.de ([192.168.8.182])
	by localhost (dynscan1.mail.m-online.net [192.168.6.68]) (amavisd-new,
	port 10024)
	with ESMTP id oxaq8jZfst4p; Sat, 31 Oct 2015 08:02:27 +0100 (CET)
X-Auth-Info: 565WI0sOFvGxkjLt2sJ9JHXjRcQb4DFa35Tm+01IMdoqXeeo08Exm6oBI4JH2Hj0
Received: from igel.home (ppp-93-104-62-118.dynamic.mnet-online.de
	[93.104.62.118]) by mail.mnet-online.de (Postfix) with ESMTPA;
	Sat, 31 Oct 2015 08:02:27 +0100 (CET)
Received: by igel.home (Postfix, from userid 1000)
	id 1CD632C3E1C; Sat, 31 Oct 2015 08:02:27 +0100 (CET)
From: Andreas Schwab <schwab@linux-m68k.org>
To: Kaz Kylheku <kaz@kylheku.com>
Subject: Re: [Savannah-users] Anonymous commit (empty Author and Committer)
References: <56337DF8.5050802@gmail.com> <5633CDCD.10004@gmail.com>
	<5633CE60.8060907@gmail.com> <5633D0C7.2020709@gmail.com>
	<20151030205955.GC21923@csclub.uwaterloo.ca>
	<0eb2d04aed9a93b38867292bfa6c55f6@mail.kylheku.com>
X-Yow: ..I just walked into th' HOUSE OF REPRESENTATIVES with fourteen WET
	DOLPHINS and an out-of-date MARRIAGE MANUAL...
Date: Sat, 31 Oct 2015 08:02:27 +0100
In-Reply-To: <0eb2d04aed9a93b38867292bfa6c55f6@mail.kylheku.com> (Kaz
	Kylheku's message of "Fri, 30 Oct 2015 14:45:24 -0700")
Message-ID: <871tcbwmf0.fsf@igel.home>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/24.5 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 212.18.0.10
X-Mailman-Approved-At: Sat, 31 Oct 2015 09:30:29 -0400
Cc: The development of GNU GRUB <grub-devel@gnu.org>, savannah-users@gnu.org,
	savannah-users-bounces+kaz=kylheku.com@gnu.org, git@vger.kernel.org,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 31 Oct 2015 07:02:37 -0000

Kaz Kylheku <kaz@kylheku.com> writes:

> Nope. They will have a git in which that commit looks like their own
> local work. *Someone* will inadvertently do a "git push" to blast out
> their changes based on that deleted commit, thereby causing it to
> reappear.

Not if another one pushes something different in the mean time.

Andreas.

-- 
Andreas Schwab, schwab@linux-m68k.org
GPG Key fingerprint = 58CA 54C7 6D53 942B 1756  01D3 44D5 214B 8276 4ED5
"And now for something completely different."

