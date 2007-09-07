Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ITcxF-00082H-Ts
	for mharc-grub-devel@gnu.org; Fri, 07 Sep 2007 08:28:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ITcxE-00081f-6Y
	for grub-devel@gnu.org; Fri, 07 Sep 2007 08:28:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ITcxC-000811-J1
	for Grub-devel@gnu.org; Fri, 07 Sep 2007 08:28:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ITcxC-00080y-Bw
	for Grub-devel@gnu.org; Fri, 07 Sep 2007 08:28:54 -0400
Received: from vms042pub.verizon.net ([206.46.252.42])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vze26m98@optonline.net>) id 1ITcxB-0004rq-7O
	for Grub-devel@gnu.org; Fri, 07 Sep 2007 08:28:53 -0400
Received: from spinoza.myhome.westell.com ([162.83.149.117])
	by vms042.mailsrvcs.net
	(Sun Java System Messaging Server 6.2-6.01 (built Apr  3 2006))
	with ESMTPA id <0JNZ00EIMZZMPXW2@vms042.mailsrvcs.net> for
	Grub-devel@gnu.org; Fri, 07 Sep 2007 07:28:34 -0500 (CDT)
Date: Fri, 07 Sep 2007 08:28:34 -0400
From: Charles Turner <vze26m98@optonline.net>
To: Grub-devel@gnu.org
Message-id: <20070907082834619024.250426d7@optonline.net>
MIME-version: 1.0
X-Mailer: GyazMail version 1.5.5
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
X-Detected-Kernel: Solaris 9.1
Cc: 
Subject: error: "no free pages available"?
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
X-List-Received-Date: Fri, 07 Sep 2007 12:28:56 -0000

Hi all-

After many years as a happy Linux-PPC user, I'm really working to get 
Debian running on my Mac Mini. It's a new Core 2 Duo machine.

I'm trying to install Debian Lenny on an external USB disk (30gb) and 
have tried quite a few combinations. The most recent and successful is 
this:

Get latest Grub2 from CVS and build on Debian Lenny running in VMware 
Fusion. Make grub.efi as per the Grub Wiki's "TestingOnEFI" page, with 
the addition of ext2 and linux modules to the image.

Partition the disk via OSX DiskUtility to have a 1gb HFS+ volume on the 
GPT, the rest free space. Install grub.efi as per the wiki page and 
bless.

Boot a recent (09/2007) Debian i386 Lenny netinst CD, chosen because I 
believe the EFI support is  on by default in the kernel. Partition and 
install a basic system in the free space. Don't install Grub via the 
installer.

Reboot holding down the option key, "EFI Boot" USB volume appears, 
select and get Grub2 shell prompt. Enter:

linux (hd0,3)/boot/vmlinuz-2.6.21-2-686

which returns:

[Linux-EFI, setup=0x1e00, size=0x142490]

and then:

initrd (hd0,3)/boot/initrd.img-2.6.21-2-686

which returns:

error: no free pages available

. . .

Could someone amplify on the significance of this message? I'm not sure 
where to go with this bit of information.

Thanks in advance, Charles Turner




