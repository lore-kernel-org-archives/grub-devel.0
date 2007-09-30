Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ic3zh-0005D3-RQ
	for mharc-grub-devel@gnu.org; Sun, 30 Sep 2007 14:58:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ic3zg-0005CE-9h
	for grub-devel@gnu.org; Sun, 30 Sep 2007 14:58:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ic3zd-0005C2-W0
	for grub-devel@gnu.org; Sun, 30 Sep 2007 14:58:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ic3zd-0005Bz-O4
	for grub-devel@gnu.org; Sun, 30 Sep 2007 14:58:17 -0400
Received: from mail.gmx.net ([213.165.64.20])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <dn.tlp@gmx.net>) id 1Ic3zd-00029u-Ba
	for grub-devel@gnu.org; Sun, 30 Sep 2007 14:58:17 -0400
Received: (qmail invoked by alias); 30 Sep 2007 18:58:15 -0000
Received: from 77-56-83-245.dclient.hispeed.ch (EHLO radix.peter.home)
	[77.56.83.245]
	by mail.gmx.net (mp036) with SMTP; 30 Sep 2007 20:58:15 +0200
X-Authenticated: #228032
X-Provags-ID: V01U2FsdGVkX1+z1eBYkj2zXd7cPZZku8UhfYYW/u2pRHpIougLnq
	EndoyvEzzdzIwX
Date: Sun, 30 Sep 2007 20:58:15 +0200
From: Simon Peter <dn.tlp@gmx.net>
To: grub-devel@gnu.org
Message-Id: <20070930205815.a66835e2.dn.tlp@gmx.net>
X-Mailer: Sylpheed 2.4.4 (GTK+ 2.10.13; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Y-GMX-Trusted: 0
X-Detected-Kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: GRUB2 Multiboot and 64bit OSes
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
X-List-Received-Date: Sun, 30 Sep 2007 18:58:20 -0000

Hi,

is it true that GRUB2 multiboot, while supporting ELF64 images, does
not switch to long mode on its own, before booting the kernel image?

Thanks,
Simon


