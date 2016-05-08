Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1azShB-0004Ls-Vw
	for mharc-grub-devel@gnu.org; Sun, 08 May 2016 13:40:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55438)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1azSh9-0004Gs-58
	for grub-devel@gnu.org; Sun, 08 May 2016 13:40:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1azSh3-0008VR-2g
	for grub-devel@gnu.org; Sun, 08 May 2016 13:40:41 -0400
Received: from smtpgw.dds.nl ([91.142.252.201]:45931 helo=smtp1.dds.nl)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1azSh2-0008VJ-Rx
	for grub-devel@gnu.org; Sun, 08 May 2016 13:40:36 -0400
Received: from webmail.dds.nl (app1.dds.nl [81.21.136.61])
	by smtp1.dds.nl (Postfix) with ESMTP id 4602B7F891
	for <grub-devel@gnu.org>; Sun,  8 May 2016 19:40:34 +0200 (CEST)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Sun, 08 May 2016 19:40:34 +0200
From: Dryden Personalis <list@xenhideout.nl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Install to LVM PVs
In-Reply-To: <f4fb4e60a6b6a1488d919ca9fbae4e44@dds.nl>
References: <baeaa6d800c3efa6c1557cae48caa0f2@dds.nl>
	<572ED720.30800@gmail.com> <572EFD18.5070009@gmail.com>
	<f4fb4e60a6b6a1488d919ca9fbae4e44@dds.nl>
Message-ID: <8aa3e267d375b285866c98abffcb7eb9@dds.nl>
X-Sender: list@xenhideout.nl
User-Agent: Roundcube Webmail/1.1.5
X-Virus-Scanned: clamav-milter 0.99.1 at smtp1
X-Virus-Status: Clean
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 91.142.252.201
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 08 May 2016 17:40:44 -0000

Dryden Personalis schreef op 08-05-2016 19:16:

> I just wasted 2 hours trying to get GRUB_UTIL to work and failing.

I am just not always that brilliant.

Why on earth is that flag in there? If you enable it, stuff won't 
compile anymore. And I merely needed to turn on verbose output for 
grub-install :p. Not that it would have helped much, but at least 
troubleshooting would have been faster.

Omg. I blame the heat. Trying to get a system working that already works 
just fine.

:( :P.

