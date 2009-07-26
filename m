Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MV0Jk-0004E5-Uh
	for mharc-grub-devel@gnu.org; Sun, 26 Jul 2009 05:46:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MV0Jh-0004B5-QS
	for grub-devel@gnu.org; Sun, 26 Jul 2009 05:46:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MV0Jc-00047T-Cu
	for grub-devel@gnu.org; Sun, 26 Jul 2009 05:46:52 -0400
Received: from [199.232.76.173] (port=59844 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MV0Jb-00047Q-VS
	for grub-devel@gnu.org; Sun, 26 Jul 2009 05:46:48 -0400
Received: from mail-yx0-f172.google.com ([209.85.210.172]:50422)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kevmitch@gmail.com>) id 1MV0Jb-0005LA-Ep
	for grub-devel@gnu.org; Sun, 26 Jul 2009 05:46:47 -0400
Received: by yxe2 with SMTP id 2so4797270yxe.14
	for <grub-devel@gnu.org>; Sun, 26 Jul 2009 02:46:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=P0nEr1vmVcgNC1IcoC7ecZIesA0mnB7q2qiNlgw9de8=;
	b=KNztPwewBugH6G2YaXeR/XeKRVCfdhz8CqBDm4jdR7tSt0jJwvGfd+4WwcWkbAY61i
	dH+OLBFxx2NYtprrSWXKg0S+0wOle/pZSqXW3gJwywohcVGcKLfCo0IhMk29gMvKT33p
	6QJnH7dngqPnj67VJ2nnDS0ajU4sEQ6GoAAug=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=dY74XpNWhs5+ugOQccOaNWUZvFf6D0zla0cRlecaUBktIFX4QyGy9LxDI2hdJjKEsD
	ejH/3Y6YwmLaCWRG/o3IENokvioTI/fWyp+Z31DBIy3q4yCYfJPhe3xTqZU5qiF2amtF
	qJSWQjklszD385zFNZ0FLcS9n6zeCeAkgBhpQ=
MIME-Version: 1.0
Received: by 10.231.14.4 with SMTP id e4mr1704235iba.33.1248601606065; Sun, 26 
	Jul 2009 02:46:46 -0700 (PDT)
Date: Sun, 26 Jul 2009 02:46:46 -0700
Message-ID: <1ecf80920907260246n2f7c06b9m747357d25031db12@mail.gmail.com>
From: Kevin Mitchell <kevmitch@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: update-grub and grub-probe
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
X-List-Received-Date: Sun, 26 Jul 2009 09:46:54 -0000

I have found the update-grub process to be excruciatingly slow on at
least two SATA systems. On my older system with a VIA
VT82C586A/B/VT82C686/A/B/VT823x/A/C PIPC Bus Master IDE, controller
things seem to work quite nicely.

One of the SATA systems is a Thinkpad T60 laptop with a 82801GBM/GHM
(ICH7 Family) SATA AHCI Controller, the other is a server with a 3ware
8506-4LP 4 port RAID controller runing raid10 so you could say that
the problem spans a decent spectrum. Other than the IDE/SATA
distinction between the working/not working as nicely cases, the two
SATA systems are using XFS file systems wheras the IDE system is using
Reiser. There is a Debian bug #508834
http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=508834 in which I and
at least one other user have experienced this problem. To sumarize,
the problematic area seems to be at util/grub-probe.c:368
grub_init_all ()

Without understanding what exactly this problem is, or how to solve it
on a fundamental level, it does seem kind of silly that grub-probe
gets called so many times during the update-grub process. Each time it
is called it must go through the grub_init_all () again which even in
the best of circumstances can't be that efficient. One obvious problem
seems to be that grub-probe can only process one query at a time. As a
result there are several places in the update-grub code path where
grub-probe is called in rapid succession to obtain different pieces of
information about the same device.

The less trivial problem is there are a lot of circumstances in which
grub-probe is called to get the same information about the same device
more than once in an update-grub run. The problem is that in most
cases this is being done because in general, these could in fact be
different devices based on your configuration. There would therefore
need to be some kind of caching mechanism to store information already
gathered and then some way of determining if a given grub-probe target
had already been probed.

I was thinking of trying to see if I couldn't improve the efficiency
of the update-grub process, but I wanted to hear from the pros if
there are any caveats or deliberate design decisions that have been
made in this area.

Kevin


