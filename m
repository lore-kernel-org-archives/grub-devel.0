Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJlDJ-0008SX-2m
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 02:49:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJlDH-0008SL-Fa
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:48:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJlDF-0008S6-0c
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:48:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJlDE-0008S3-R6
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:48:56 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fpiat@bigfoot.com>) id 1JJlDE-0004NO-HA
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:48:56 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fpiat@bigfoot.com>) id 1JJlCZ-0003zB-Au
	for grub-devel@gnu.org; Tue, 29 Jan 2008 02:48:15 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id CAADE17F55E
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 08:46:32 +0100 (CET)
Received: from [192.168.0.20] (klabs.be [82.224.65.140])
	by smtp8-g19.free.fr (Postfix) with ESMTP id 9ADB917F50E
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 08:46:32 +0100 (CET)
From: Franklin PIAT <fpiat@bigfoot.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Tue, 29 Jan 2008 08:46:32 +0100
Message-Id: <1201592792.6241.17.camel@solid.paris.klabs.be>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: grub-emu screen is black.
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
X-List-Received-Date: Tue, 29 Jan 2008 07:48:59 -0000

Hello,

I'm not sure if you are aware of this behaviour when a grub.cfg is
present : 

When I start grub-emu, only "GNU GRUB  version 1.95" is shown. The
menu isn't displayed (I have to press "c" then "esc" twice).

Even worse, If I set "set color_normal=white/black", grub-emu is
completely black  (I have to press "c" then "esc" twice).

grub version : Debian/sid's grub-pc_1.95+20080128-1_i386.deb

Franklin.



