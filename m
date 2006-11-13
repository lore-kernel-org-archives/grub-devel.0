Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GjjOQ-0008Pj-0n
	for mharc-grub-devel@gnu.org; Mon, 13 Nov 2006 16:31:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GjjOO-0008PW-AI
	for grub-devel@gnu.org; Mon, 13 Nov 2006 16:31:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GjjOL-0008Oh-Ux
	for grub-devel@gnu.org; Mon, 13 Nov 2006 16:30:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GjjOL-0008Oe-Ow
	for grub-devel@gnu.org; Mon, 13 Nov 2006 16:30:57 -0500
Received: from [80.239.54.98] (helo=kunder.interhost.no)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GjjOL-0000q8-Ii
	for grub-devel@gnu.org; Mon, 13 Nov 2006 16:30:57 -0500
Received: from [193.71.127.102] (helo=[10.10.10.248])
	by kunder.interhost.no with esmtpsa (TLSv1:DHE-RSA-AES256-SHA:256)
	(Exim 4.63) (envelope-from <ace@sannes.org>) id 1GjjPP-0007qk-54
	for grub-devel@gnu.org; Mon, 13 Nov 2006 22:32:03 +0100
Message-ID: <4558E3F5.8050601@sannes.org>
Date: Mon, 13 Nov 2006 22:30:29 +0100
From: =?ISO-8859-1?Q?Asbj=F8rn_Sannes?= <ace@sannes.org>
User-Agent: Thunderbird 1.5.0.8 (X11/20061111)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
Subject: Editing while booting 1.95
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
X-List-Received-Date: Mon, 13 Nov 2006 21:31:00 -0000

Trying out 1.95 I hit a problem, it seems that if I edit any text with 
'e'dit while booting it won't load the initrd image.. So, I noticed this 
when removing vga=1 in the linux line there..

Anyways, when it doesn't work (I have edited something on boot) the 
kernel says (typed, probably errors):
VFS: Cannot open root device "neutron/root" or unknown-block(0,0)
Please append a correct "root=" boot option
Kernel Panic - not syncing: VFS: Unable to mount root fs on 
unkown-block(0,0)

Initrd isn't loaded before the kernel panic, so I'm guessing that is the 
problem.

menu.cfg:

set timeout=10
set default=0

menuentry "Gentoo Linux Default" {
       set root=(neutron-boot)
       linux /vmlinuz dolvm2 root=/dev/neutron/root ramdisk=16384 vga=1
       initrd /initramfs-genkernel-x86_64-2.6.18-gentoo-r1
}


got a couple of more menuentries, but they are more or less the same.

About my setup, amd64 computer .. actually, if you need any information 
just ask :)

oh, I'm using lvm and it works, except if I have a lvm mirror volume .. 
then I have to use either mirror and not the device itself, anyone know 
if it is going to be supported?

Mvh,
Asbjørn Sannes



