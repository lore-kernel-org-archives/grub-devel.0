Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4XLv-0004Bd-TD
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 04:31:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4XLt-0004BJ-Rd
	for grub-devel@gnu.org; Fri, 06 Jun 2008 04:31:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4XLs-0004B7-Bt
	for grub-devel@gnu.org; Fri, 06 Jun 2008 04:31:13 -0400
Received: from [199.232.76.173] (port=45268 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4XLs-0004B4-8S
	for grub-devel@gnu.org; Fri, 06 Jun 2008 04:31:12 -0400
Received: from mx19.lb01.inode.at ([62.99.145.21]:26268 helo=mx.inode.at)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <cs@gup.uni-linz.ac.at>)
	id 1K4XLr-00052P-Ir
	for grub-devel@gnu.org; Fri, 06 Jun 2008 04:31:11 -0400
Received: from [83.65.55.34] (port=11348 helo=[192.168.0.11])
	by smartmx-19.inode.at with esmtpa (Exim 4.50) id 1K4XLj-0004q0-9X
	for grub-devel@gnu.org; Fri, 06 Jun 2008 10:31:03 +0200
Message-ID: <4848F5C6.1060706@gup.uni-linz.ac.at>
Date: Fri, 06 Jun 2008 10:31:02 +0200
From: Christian Schaubschlaeger <cs@gup.uni-linz.ac.at>
User-Agent: Thunderbird 2.0.0.14 (X11/20080508)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Grub-2 Multiboot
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
X-List-Received-Date: Fri, 06 Jun 2008 08:31:14 -0000

Good morning,

I'm using grub-1.96. Today I tried to boot grub with grub itself
using the multiboot mechanism. For that I made this entry in
grub.cfg:

menuentry "GRUB"
{
	multiboot (hd0,1)/boot/kernel.exec
}

where kernel.exec is the grub-2 binary (including the multiboot header)
which can be found in the grub-2 source directory after building grub.

Now when I try to boot this, I get the following error message:

error: segment doesn't fit in memory reserved for the OS (0x8200 < 0x100000)

In kern/i386/pc/startup.S the multiboot header is defined, along with this
comment:

/*
 * Support for booting GRUB from a Multiboot boot loader (e.g. GRUB itself).
 * This uses the a.out kludge to load raw binary to the area starting at 1MB,
 * and relocates itself after loaded.
 */

which made me think that it should be possible to boot grub with grub.
Am I doing something wrong?

Thanks in advance,
Christian



