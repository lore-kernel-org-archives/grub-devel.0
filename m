Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUh42-0007zr-0B
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 08:08:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUh41-0007zm-6Y
	for grub-devel@gnu.org; Sun, 17 Aug 2008 08:08:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUh40-0007zX-JS
	for grub-devel@gnu.org; Sun, 17 Aug 2008 08:08:52 -0400
Received: from [199.232.76.173] (port=51557 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUh40-0007zU-GH
	for grub-devel@gnu.org; Sun, 17 Aug 2008 08:08:52 -0400
Received: from hoboi3bl4.telenet-ops.be ([195.130.137.79]:59653)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <guy.forssman@telenet.be>) id 1KUh40-0000mE-4p
	for grub-devel@gnu.org; Sun, 17 Aug 2008 08:08:52 -0400
Received: from nocme1bl6.telenet-ops.be (nocme1bl6.telenet-ops.be
	[195.130.136.40])
	by hoboi3bl4.telenet-ops.be (Postfix) with ESMTP id BC64413C004
	for <grub-devel@gnu.org>; Sun, 17 Aug 2008 14:08:49 +0200 (CEST)
Received: from nocme1bl6.telenet-ops.be (localhost.localdomain [127.0.0.1])
	by nocme1bl6.telenet-ops.be (Postfix) with ESMTP id B7C9647E6F
	for <grub-devel@gnu.org>; Sun, 17 Aug 2008 14:08:49 +0200 (CEST)
From: "Guy Forssman" <guy.forssman@telenet.be>
To: grub-devel@gnu.org
Importance: Normal
Sensitivity: Normal
Message-ID: <W738292578175641218974929@nocme1bl6.telenet-ops.be>
X-Originating-IP: [81.165.195.48]
Date: Sun, 17 Aug 2008 12:08:49 +0000
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: grub2 svn 17aug2008 hfs+ partition error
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
X-List-Received-Date: Sun, 17 Aug 2008 12:08:53 -0000

Hi There,

I have a Clevo 901C laptop with 3 harddrives on it
In Bios I can choose between Normal,AHCI and Raid...
Bios is now set to AHCI
GParted gives following data
hd0 contains 
/dev/sda1 ntfs 34.99 GiB XP
unallocated unallocated 7.57 MiB
/dev/sda2 hfs+ 35.12 GiB Leopard-MBR-test
unallocated unallocated 5.95 Mib
/dev/sda4 extended 116.18 GiB
 /dev/sda5 ext3 20.12 GiB Mandriva
 unallocated unallocated 3.11 Mib
 /dev/sda6 hfs+ 18.12 GiB Leopard-MBR-Working
 /dev/sda7 linux-swap 4.12 GiB
 /dev/sda8 ext3 18.90 GiB Kubuntu
 /dev/sda9 ext3 54.91 GiB Linux-data

hd1 conatins 
/dev/sdb1 ntfs Data 186.30 GiB

hd2 contains 
/dev/sdc1 fat32 200.00 Mib EFI
/dev/sdc2 hfs+ 45.44 GiB Leopard-GPT-test
unallocated unallocated 128.00 MiB
/dev/sdc3 hfs+ 44.79 GiB Leopard-GPT-working
unallocated unallocated 128.00 MiB
/dev/sdc4 hfs+ 95.51 GiB Leopard-Data
unallocated unallocated 125.53 Mib

In short grub-legacy boots everything except GPT stuff
grub2 svn 17aug2008 boots everything except leopard-MBR stuff

I went on the IRC #grub channel installed grub-emu and started it
In grub-emu in the console mode I did a ls -l (hd0,2) and saw the structure of my Leopard partition

However In real Life rebooting gives me a error
"hfs+ partition error"

I Hope somebody can help me ...
Thanks for reading 
Guy Forssman





