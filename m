Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eh1AZ-0006Gw-5V
	for mharc-grub-devel@gnu.org; Wed, 31 Jan 2018 17:47:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38790)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1eh1AX-0006GV-PC
	for grub-devel@gnu.org; Wed, 31 Jan 2018 17:47:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel@bouissou.net>) id 1eh1AT-0000GD-Un
	for grub-devel@gnu.org; Wed, 31 Jan 2018 17:47:53 -0500
Received: from relay4-d.mail.gandi.net ([2001:4b98:c:538::196]:41012)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <michel@bouissou.net>) id 1eh1AT-0000E0-Nx
	for grub-devel@gnu.org; Wed, 31 Jan 2018 17:47:49 -0500
X-Originating-IP: 88.191.131.7
Received: from [192.168.1.133] (unknown [88.191.131.7])
	(Authenticated sender: michel@bouissou.net)
	by relay4-d.mail.gandi.net (Postfix) with ESMTPSA id 526E81720A1;
	Wed, 31 Jan 2018 23:47:46 +0100 (CET)
Subject: Re: A thread on grub-bug could need attention
To: Thomas Schmitt <scdbackup@gmx.net>, grub-devel@gnu.org
References: <1655785697419791611@scdbackup.webframe.org>
	<30153785849355277707@scdbackup.webframe.org>
From: Michel Bouissou <michel@bouissou.net>
Organization: Me, Myself and I
Message-ID: <e6d91d77-57bd-d66a-ec42-54acef93012b@bouissou.net>
Date: Wed, 31 Jan 2018 23:47:45 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <30153785849355277707@scdbackup.webframe.org>
Content-Type: text/plain; charset=utf-8
Content-Language: fr-FR
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2001:4b98:c:538::196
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
X-List-Received-Date: Wed, 31 Jan 2018 22:47:54 -0000

Hi,

Le 31/01/2018 à 22:37, Thomas Schmitt a écrit :
> 
> In this case a run with grub-mkrescue-sed.sh will not make much sense.
> First one will have to configure GRUB to enable at least one of the EFI
> variants. I dimly remember that the machine was 64 bit, i.e. should run
> bootx64.efi.

I'm happy to report that the USB stick I made today with
grub-mkrescue-sed.sh does boot alright on tested machines.

As a side note, the machine on wich I made it is a Manjaro that boots in
UEFI 64 mode, so for sure it's grub is UEFI-capable.

The HP tested machine has, AFAIK, no CSM "legacy" boot mode at all and I
believe it doesn't boot anything but UEFI.

That said, I don't have the machine on which I made the stick at hand
and I made the ISO image in a tmpfs, so...

But directly analyzing the USB stick I made, on another (Arch) machine
now gives :


root@zafu:/# xorriso -indev stdio:/dev/sdb -report_el_torito plain
-report_system_area plain
xorriso 1.4.8 : RockRidge filesystem manipulator, libburnia project.

xorriso : NOTE : Loading ISO image tree from LBA 0
xorriso : UPDATE : 632 nodes read in 1 seconds
libisofs: WARNING : Found hidden El-Torito image. Its size could not be
figured out, so image modify or boot image patching may lead to bad results.
xorriso : NOTE : Detected El-Torito boot information which currently is
set to be discarded
Drive current: -indev 'stdio:/dev/sdb'
Media current: stdio file, overwriteable
Media status : is written , is appendable
Boot record  : El Torito , MBR grub2-mbr cyl-align-off
Media summary: 1 session, 8594 data blocks, 16.8m data, 14.8g free
Volume id    : 'ISOIMAGE'
El Torito catalog  : 141  1
El Torito cat path : /boot.catalog
El Torito images   :   N  Pltf  B   Emul  Ld_seg  Hdpt  Ldsiz         LBA
El Torito boot img :   1  BIOS  y   none  0x0000  0x00      4        1487
El Torito boot img :   2  UEFI  y   none  0x0000  0x00   5760        7154
El Torito img path :   1  /boot/grub/i386-pc/eltorito.img
El Torito img opts :   1  boot-info-table grub2-boot-info
El Torito img blks :   2  1440
System area options: 0x00004a00
System area summary: MBR grub2-mbr cyl-align-off
ISO image size/512 : 34376
Partition offset   : 16
MBR heads per cyl  : 64
MBR secs per head  : 32
MBR partition table:   N Status  Type        Start       Blocks
MBR partition      :   1   0x80  0x00           64        28552
MBR partition      :   2   0x00  0xef        28616         5760


Hope this helps (although I don't get much out of this myself ;-)

ॐ

-- 
Michel Bouissou <michel@bouissou.net> OpenPGP ID 0xEB04D09C

