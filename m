Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGrLY-0005lC-49
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2009 04:54:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGrLV-0005iI-HG
	for grub-devel@gnu.org; Sat, 05 Dec 2009 04:54:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGrLR-0005gA-TY
	for grub-devel@gnu.org; Sat, 05 Dec 2009 04:54:33 -0500
Received: from [199.232.76.173] (port=41385 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGrLR-0005ft-PM
	for grub-devel@gnu.org; Sat, 05 Dec 2009 04:54:29 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:47022
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NGrLR-0008KR-61
	for grub-devel@gnu.org; Sat, 05 Dec 2009 04:54:29 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 8F787288F2FE0
	for <grub-devel@gnu.org>; Sat,  5 Dec 2009 10:54:26 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id DC5D01A9DF; Sat,  5 Dec 2009 09:54:36 +0000 (GMT)
Date: Sat, 5 Dec 2009 09:54:36 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091205095436.GA29725@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Grub2 hanging in (my) qemu
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 05 Dec 2009 09:54:33 -0000


Hello,

Doing some tests in Grub2 and my qemu (same environtment than some days
ago): when I move the cursor down in the main menu Grub2 hangs.

First revision that this happens is 1907 Itth the patch:
---
2009-12-02  Robert Millan  <rmh.grub@aybabtu.com>

        Use the same reboot approach on i386 coreboot and qemu as we do on
        BIOS.
---

I'm using Debian with qemu 0.10.6-1. Grub2 boots, loads the menu and when I
move the highlighted menu entry just hangs. Or if I wait the timeout and tries
to load something hangs too, without pressing keys.

Thanks,

-- 
Carles Pina i Estany
	http://pinux.info


