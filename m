Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IR7md-0003g9-8R
	for mharc-grub-devel@gnu.org; Fri, 31 Aug 2007 10:47:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IR7mb-0003dw-6W
	for grub-devel@gnu.org; Fri, 31 Aug 2007 10:47:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IR7mZ-0003cB-Bx
	for grub-devel@gnu.org; Fri, 31 Aug 2007 10:47:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IR7mZ-0003bW-9E
	for grub-devel@gnu.org; Fri, 31 Aug 2007 10:47:35 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IR7mY-0001i0-HN
	for grub-devel@gnu.org; Fri, 31 Aug 2007 10:47:34 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1IR7mV-0001q4-Rq; Fri, 31 Aug 2007 16:47:32 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1IR7mE-0007Kx-EV; Fri, 31 Aug 2007 16:47:14 +0200
Date: Fri, 31 Aug 2007 16:47:14 +0200
From: Robert Millan <rmh@aybabtu.com>
To: okuji@enbug.org
Message-ID: <20070831144714.GB28075@thorin>
References: <20070831144219.GA27818@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070831144219.GA27818@thorin>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Cc: grub-devel@gnu.org
Subject: buggy BIOSes (Re: pretty colors in gfxterm)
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
X-List-Received-Date: Fri, 31 Aug 2007 14:47:37 -0000

> Besides that, it is really necessary to check what workarounds for buggy 
> BIOSes are missing in GRUB 2. The current bootstrap code on PC is based on 
> somewhere around GRUB 0.96, so it is a bit outdated.

I just had a look.  Is there something other than:

2005-03-15  Yoshinori K. Okuji  <okuji@enbug.org>

	* stage2/fsys_fat.c (fat_mount): Ignore the 3rd bit of a media
	descriptor, because some BIOSes overwrite this value, according
	to the storage mode (e.g. USB Floppy or USB HDD).

[...]

2005-02-15  Yoshinori K. Okuji  <okuji@enbug.org>

	* stage2/builtins.c (install_func): If DEST_DRIVE is a hard
	disk, enable the workaround in Stage 1 by replacing the jmp
	with double nop's.

	* stage1/stage1.h (STAGE1_BOOT_DRIVE_CHECK): New macro.
	(STAGE1_BOOT_DRIVE_MASK): Removed.

	* stage1/stage1.S (boot_drive_check): New label. This implements
	a different workaround for buggy BIOSes which don't pass boot
	drive correctly. This is effective for BIOSes which pass a value
	without the seventh bit (0x80).
	(boot_drive_mask): Removed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


