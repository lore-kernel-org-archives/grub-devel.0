Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WWedv-0001V3-AT
	for mharc-grub-devel@gnu.org; Sun, 06 Apr 2014 00:25:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51498)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WWedn-0001GX-8T
	for grub-devel@gnu.org; Sun, 06 Apr 2014 00:25:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WWedh-0004eA-3l
	for grub-devel@gnu.org; Sun, 06 Apr 2014 00:25:07 -0400
Received: from mail-la0-x22f.google.com ([2a00:1450:4010:c03::22f]:36425)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WWedg-0004e6-NQ
	for grub-devel@gnu.org; Sun, 06 Apr 2014 00:25:01 -0400
Received: by mail-la0-f47.google.com with SMTP id pn19so3697238lab.34
	for <grub-devel@gnu.org>; Sat, 05 Apr 2014 21:24:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-transfer-encoding;
	bh=4mI/QbPDg1WlDm2awZof6w84YskAy7SnzrFy/85dSZo=;
	b=o4HluA2wCf8Ps4JJjk+QQpApAw+e8ClH7tmW4xO3iaRrANKM8ldgjeOm8sI6QU8jKy
	TMwD4tpcahDT3AEQODGmlgMlUw2pB4ui5njmAAGUch3NSngEX+cCrXKRYms4IOUh73+n
	Ax6lkhxj8ZNOKna11kcIzTlwfSeVI/BXMjI1BlC/+CvXJHwTlpjXTdNzGCdFjigGFVsX
	e+WKq5p1WX36ecTvf+bebJqQB7Lxx2iSTZtfoIEWqUNoIvtXW1FSMsQUlBw2p34PoFvE
	MKjlBB1nuuJ0KIjnZ+pEiQuphxqCVDhYGdCnQmEYh1SCUOZyLqXw3FulyKwVEINEA1kN
	CWrQ==
X-Received: by 10.152.19.7 with SMTP id a7mr15675721lae.16.1396758299708;
	Sat, 05 Apr 2014 21:24:59 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id fa8sm8983724lbc.18.2014.04.05.21.24.58
	for <grub-devel@gnu.org>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 05 Apr 2014 21:24:58 -0700 (PDT)
Date: Sun, 6 Apr 2014 08:24:57 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Unable to run grub-mkrescue powerpc ISO in QEMU
Message-ID: <20140406082457.5c46f78c@opensuse.site>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22f
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 06 Apr 2014 04:25:13 -0000

Using "qemu-system-ppc -cdrom /tmp/grub2-ppc.iso -boot d
-nographic" (-nographic just to capture output) I get

>> =============================================================
>> OpenBIOS 1.1 [Jul 30 2013 21:44]
>> Configuration device id QEMU version 1 machine id 2
>> CPUs: 1
>> Memory: 128M
>> UUID: 00000000-0000-0000-0000-000000000000
>> CPU type PowerPC,750
Welcome to OpenBIOS v1.1 built on Jul 30 2013 21:44
Trying cd:,\\:tbxi...
call-method color!: exception -21 
call-method color!: exception -21 
call-method color!: exception -21 
call-method color!: exception -21 
call-method color!: exception -21 
call-method color!: exception -21 
call-method color!: exception -21 
call-method color!: exception -21 
Welcome to GRUB!

call-method block-size: exception -21 
call-method block-size: exception -21 
call-method block-size: exception -21 
call-method block-size: exception -21 
call-method block-size: exception -21 
call-method block-size: exception -21 
call-method block-size: exception -21 
call-method block-size: exception -21 
call-method block-size: exception -21 
call-method block-size: exception -21 
call-method block-size: exception -21 


Using "qemu-system-ppc64 -M pseries -no-reboot
-cdrom /tmp/grub2-ppc.iso -boot d -serial file:/dev/stdout -serial
null" it goes as far as booting from CD, displays Welcome to GRUB and
crashes:

>> =============================================================
>> OpenBIOS 1.1 [Jul 30 2013 21:44]
>> Configuration device id QEMU version 1 machine id 2
>> CPUs: 1
>> Memory: 128M
>> UUID: 00000000-0000-0000-0000-000000000000
>> CPU type PowerPC,750
bor@opensuse:~/src/linux> qemu-system-ppc64 -M pseries -no-reboot -cdrom /tmp/grub2-ppc.iso -boot d -serial file:/dev/stdout -serial null 
Warning: default mac address being used, creating potential for address conflict
Warning: Disabling some instructions which are not emulated by TCG (0x0, 0x6)


SLOF **********************************************************************
QEMU Starting
 Build Date = Apr 30 2013 14:04:00
 FW Version = git-8cfdfc43f4c4c8c8
 Press "s" to enter Open Firmware.

Populating /vdevice methods
Populating /vdevice/vty@71000000
Populating /vdevice/vty@71000001
Populating /vdevice/nvram@71000002

NVRAM: size=65536, fetch=200E, store=200F
Populating /vdevice/l-lan@71000003
Populating /vdevice/v-scsi@71000004
VSCSI: Initializing
VSCSI: Looking for devices
  8200000000000000 CD-ROM   : "QEMU     QEMU CD-ROM      1.6."
Populating /pci@800000020000000
 Adapters on 0800000020000000
                     00 0000 (D) : 1234 1111    qemu vga
                     00 0800 (D) : 106b 003f    serial bus [ usb-ohci ]
No NVRAM common partition, re-initializing...
Installing QEMU fb
 Scan USB... 
  USB Keyboard
  USB Mouse
No console specified using screen & keyboard
     


  Welcome to Open Firmware

  Copyright (c) 2004, 2011 IBM Corporation All rights reserved.
  This program and the accompanying materials are made available
  under the terms of the BSD License available at
  http://www.opensource.org/licenses/bsd-license.php


Trying to load:  from: cdrom ...   Successfully loaded
 

( 700 ) Program Exception [ 0 ]


    R0 .. R7           R8 .. R15         R16 .. R23         R24 .. R31
00000000000000b0   0000000000000000   0000000000000000   0000000000000000   
0000000005d32d50   0000000000000000   0000000000000000   0000000000000000   
0000000000000000   0000000000000001   0000000000000000   0000000000000000   
00000000001f4d30   0000000005d32f10   0000000000000000   00000000ffffffff   
00000000001f4da0   0000000040022028   00000000001f4da0   0000000000000000   
0000000000000000   0000000000000000   0000000000000000   0000000000000000   
0000000000000000   0000000000000000   0000000000000000   00000000001f4d30   
000000000020f8f0   0000000000000000   0000000000000001   000000000020f8f0   

    CR / XER           LR / CTR          SRR0 / SRR1        DAR / DSISR
        80022028   000000000016a5c8   0000000000169cd0   0000000000000000   
0000000020000000   0000000000204230   0000000000082000           00000000   


2 > 

bor@opensuse:~/src/linux> qemu-system-ppc --version
QEMU emulator version 1.6.2, Copyright (c) 2003-2008 Fabrice Bellard
bor@opensuse:~/src/linux> 

