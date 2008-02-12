Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOqaQ-0004Bx-N9
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2008 03:33:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOqaO-0004Bn-Ge
	for grub-devel@gnu.org; Tue, 12 Feb 2008 03:33:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOqaN-0004BU-3R
	for grub-devel@gnu.org; Tue, 12 Feb 2008 03:33:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOqaM-0004BR-UC
	for grub-devel@gnu.org; Tue, 12 Feb 2008 03:33:50 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fpiat@bigfoot.com>) id 1JOqaM-0000i7-Eh
	for grub-devel@gnu.org; Tue, 12 Feb 2008 03:33:50 -0500
Received: from smtp8-g19.free.fr ([212.27.42.65])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fpiat@bigfoot.com>) id 1JOqaH-0005B8-HI
	for grub-devel@gnu.org; Tue, 12 Feb 2008 03:33:45 -0500
Received: from smtp8-g19.free.fr (localhost [127.0.0.1])
	by smtp8-g19.free.fr (Postfix) with ESMTP id D506017F580
	for <grub-devel@gnu.org>; Tue, 12 Feb 2008 09:32:03 +0100 (CET)
Received: from [192.168.0.20] (klabs.be [82.224.65.140])
	by smtp8-g19.free.fr (Postfix) with ESMTP id A1BFF17F57B
	for <grub-devel@gnu.org>; Tue, 12 Feb 2008 09:32:03 +0100 (CET)
From: Franklin PIAT <fpiat@bigfoot.com>
To: GRUB Dev Mailing List <grub-devel@gnu.org>
Content-Type: text/plain
Date: Tue, 12 Feb 2008 09:32:03 +0100
Message-Id: <1202805123.5459.23.camel@solid.paris.klabs.be>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: comments about /etc/default/grub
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
X-List-Received-Date: Tue, 12 Feb 2008 08:33:52 -0000

Since the file /etc/default/grub really is about configuring update-grub
behaviour, couldn't it be renamed /etc/update-grub.conf ?
(It should be possible to source both, for transition)

The variable GRUB_DEFAULT seems to be counted from 0 currently. Couldn't
it be changed to count from 1.
(I can't think of any clever way to make a transition, though)


Could we add some comments, within /etc/default/grub (especially
GRUB_CMDLINE_LINUX, since many people will use it).


# This file is sourced by update-grub, and its variables are propagated
# to its childs in /etc/grub.d/

# Default menuentry to boot (counted from 0)
GRUB_DEFAULT=0

# Menu timeout. (GRUB_DEFAULT is booted after timeout)
GRUB_TIMEOUT=5
GRUB_DISTRIBUTOR=Debian

# Parameter(s) to be appended to all Linux kernel entries 
#GRUB_CMDLINE_LINUX=


Thanks,

Franklin



