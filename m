Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XuiX1-0003Ux-38
	for mharc-grub-devel@gnu.org; Sat, 29 Nov 2014 08:57:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44524)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kuleshovmail@gmail.com>) id 1XuhuJ-00030V-17
	for grub-devel@gnu.org; Sat, 29 Nov 2014 08:17:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kuleshovmail@gmail.com>) id 1XuhuI-0004Nf-7G
	for grub-devel@gnu.org; Sat, 29 Nov 2014 08:17:50 -0500
Received: from mail-ob0-x22b.google.com ([2607:f8b0:4003:c01::22b]:57285)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kuleshovmail@gmail.com>) id 1XuhuI-0004NP-2K
	for grub-devel@gnu.org; Sat, 29 Nov 2014 08:17:50 -0500
Received: by mail-ob0-f171.google.com with SMTP id uz6so6085630obc.30
	for <grub-devel@gnu.org>; Sat, 29 Nov 2014 05:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=Eo6ddwNx4yufCq+a18kYQcr2fIsoW88n+2UQySoGpTY=;
	b=qASsQy4VKHgCLG+Mxe31NzMoXfXIbSsrXqaOdsjr6d8VFU9zrjfYPj73A6m2lIAUyn
	Iy5ASDIo608N1lnahfzEgTr4qBy9roC+dzKC6dPR0DOUSnoxL/AyE09euxT7R7r1Oqxl
	mCfN7PywWedy8r2gWc3QhGpJa3/EtDf+sT9b684Pl9fDGrU93/CK85bOUgzbaCN6dzuF
	S4iBv4EoBmN5aNhAYvz/aw5xGf8Utq+Cn9Xjb6plp2DsMPMwkCDbGtqS9HzyZUyTQXy8
	vuM/oJCVYrJ5vOAoJsqg90bVsLsiNai1qpEO7PGGb3wTgU3XvZTZy6YeWhzAlkgA2vsR
	A3sA==
MIME-Version: 1.0
X-Received: by 10.60.94.73 with SMTP id da9mr30722691oeb.10.1417267069298;
	Sat, 29 Nov 2014 05:17:49 -0800 (PST)
Received: by 10.182.26.42 with HTTP; Sat, 29 Nov 2014 05:17:49 -0800 (PST)
Date: Sat, 29 Nov 2014 19:17:49 +0600
Message-ID: <CANCZXo51eE6BWHS-7DKKZWtzLLHrWW=wAN2rAN3apFw_4hZqcA@mail.gmail.com>
Subject: Where grub finishes to work and jump to operating system
From: Alexander Kuleshov <kuleshovmail@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22b
X-Mailman-Approved-At: Sat, 29 Nov 2014 08:57:49 -0500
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
X-List-Received-Date: Sat, 29 Nov 2014 13:17:51 -0000

Hello All,

I'm reading grub2 source code and trying to understand where it jumps
to linux code? Is it grub_relocator32_boot/grub_relocator16_boot or
something else?

Thank you.

