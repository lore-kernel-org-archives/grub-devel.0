Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgirG-0004hr-JZ
	for mharc-grub-devel@gnu.org; Thu, 27 Aug 2009 13:33:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgirD-0004f4-Uw
	for grub-devel@gnu.org; Thu, 27 Aug 2009 13:33:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mgir9-0004a3-48
	for grub-devel@gnu.org; Thu, 27 Aug 2009 13:33:55 -0400
Received: from [199.232.76.173] (port=36566 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mgir8-0004Zj-Re
	for grub-devel@gnu.org; Thu, 27 Aug 2009 13:33:50 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:61962)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Mgir8-0001xD-9S
	for grub-devel@gnu.org; Thu, 27 Aug 2009 13:33:50 -0400
Received: from [85.180.4.234] (e180004234.adsl.alicedsl.de [85.180.4.234])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0MKt72-1Mgir60lAM-000CWc; Thu, 27 Aug 2009 19:33:48 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Thu, 27 Aug 2009 19:33:47 +0200
Message-Id: <1251394427.2664.28.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.91 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/qjrEvHSzTxtG8WcdLEUl8nlpXCPsBfQanaUA
	FbX2mF6/dSf7XJFKfzqpum27fBG57xd5uR4+atmFvSp9Uodpo+
	OURFV16NCXJvHtA5sy+wIfkbfCYHaWX
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: [Fwd: Bug#543950: grub-pc(GNU/kFreeBSD): wrong root fs type]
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
X-List-Received-Date: Thu, 27 Aug 2009 17:33:56 -0000

Seems like the ufs split breaks seting the root for FreeBSD:

-------- Weitergeleitete Nachricht --------
> Von: Aurelien Jarno <aurel32@debian.org>
> Reply-to: Aurelien Jarno <aurel32@debian.org>, 543950@bugs.debian.org
> An: Debian Bug Tracking System <submit@bugs.debian.org>
> Betreff: Bug#543950: grub-pc(GNU/kFreeBSD): wrong root fs type
> Datum: Fri, 28 Aug 2009 01:32:28 +0200
> 
> Package: grub-pc
> Version: 1.96+20090826-3
> Severity: important
> User: debian-bsd@lists.debian.org
> 
> Starting with version 1.96+20090826-3, update-grub uses the wrong fs type
> for the root file system on GNU/kFreeBSD. It uses ufs2 instead of ufs as 
> shown below:
> 
> Version 1.96+20090808-1:
> 	set FreeBSD.vfs.root.mountfrom=ufs:/dev/ad0s1a
> 
> Version 1.96+20090826-3:
> 	set FreeBSD.vfs.root.mountfrom=ufs2:/dev/ad0s1a
> 
> This prevents the system to boot.



-- 
Felix Zielcke
Proud Debian Maintainer



