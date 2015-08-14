Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZQFGE-0005e3-0v
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2015 09:43:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56886)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1ZQFFz-0005dD-Fb
	for grub-devel@gnu.org; Fri, 14 Aug 2015 09:43:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1ZQFFs-0003m8-4K
	for grub-devel@gnu.org; Fri, 14 Aug 2015 09:42:51 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::2]:56390)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1ZQFFr-0003lx-8U
	for grub-devel@gnu.org; Fri, 14 Aug 2015 09:42:44 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1439559761; l=74330;
	s=domk; d=aepfle.de;
	h=Content-Disposition:Content-Type:MIME-Version:Subject:To:From:Date;
	bh=+dnJFL2yOikIEbXzBIKUNaAfRMALnSGhLAs1+I2Q1As=;
	b=rh9SUhcovbnDuA0rOqx0e9bnBizElgpE4VnKipLpW1z5+FVZGIhOdcayk9AJ7rKQRL3
	KKw91DFU6Dh1fDRsaEnziZvx2YwkM5x0MpLnSuugDWwuYGFJxBRPZlY3OXmRTt9hOXOpV
	7rUtKzlRIeiJR83Wn4OoCiKfVHguYRU2bxM=
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+yackYocTD1iAi8x+OWi/zfN1cLnDYRx5RV2Il4HhzTJmMoxg6b+K07a0JU2SSdrFgy8=
X-RZG-CLASS-ID: mo00
Received: from probook.fritz.box ([2001:a62:eb:9301:1ec1:deff:feb9:bb48])
	by smtp.strato.de (RZmta 37.9 AUTH) with ESMTPSA id d078e3r7EDgfCSb
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve secp521r1
	with 521 ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate) for <grub-devel@gnu.org>;
	Fri, 14 Aug 2015 15:42:41 +0200 (CEST)
Received: by probook.fritz.box (Postfix, from userid 1000)
	id 981C3503E3; Fri, 14 Aug 2015 15:42:40 +0200 (CEST)
Resent-From: Olaf Hering <olaf@aepfle.de>
Resent-Date: Fri, 14 Aug 2015 15:42:40 +0200
Resent-Message-ID: <20150814134240.GA10933@aepfle.de>
Resent-To: grub-devel@gnu.org
Date: Fri, 14 Aug 2015 14:29:23 +0200
From: Olaf Hering <olaf@aepfle.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: i386-pc target and no block lists
Message-ID: <20150814122923.GA14446@aepfle.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
User-Agent: Mutt/1.5.23 (2015-06-26)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:238:20a:202:5300::2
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
X-List-Received-Date: Fri, 14 Aug 2015 13:43:04 -0000

Last night I finally got around to update my grub1 chainloader to grub2.
During install of the bootloader I ran into this issue:

grub-install: warning: Embedding is not possible.  GRUB can only be installed in this setup by using blocklists.  However, blocklists are UNRELIABLE and their use is discouraged..

I think everyone just gets around this message by always passing
--do-it-anyway to grub2-install. At least the distro I'm using does
this.

But since the system I just reinstalled is still fresh I wonder what
needs to be done to avoid the --do-it-anyway option? Right now I can not
imagine how the partition/filesystem layout has to look like.

Olaf


esprimo:~ #  parted -s /dev/disk/by-id/wwn-0x50014ee2590ff8f9 unit s print
odel: ATA WDC WD6400BEVT-2 (scsi)
Disk /dev/sda: 1250263728s
Sector size (logical/physical): 512B/512B
Partition Table: msdos

Number  Start       End          Size         Type      File system     Flags
 1      2048s       4196351s     4194304s     primary   ext3            boot, type=83
 2      4196352s    6293503s     2097152s     primary   ext2            type=83
 3      6293504s    23070719s    16777216s    primary   linux-swap(v1)  type=82
 4      23070720s   1250263727s  1227193008s  extended                  lba, type=0f
 5      23072768s   111153151s   88080384s    logical   ext4            type=83
 6      111155200s  199235583s   88080384s    logical   fat32           type=83
 7      199237632s  287318015s   88080384s    logical   ext4            type=83
 8      287320064s  375400447s   88080384s    logical   ext3            type=83
 9      375402496s  463482879s   88080384s    logical   ext4            type=83
10      463484928s  1250263727s  786778800s   logical   xfs             type=83


esprimo:~ # /usr/lib64/grub2-chainloader/sbin/grub-install --verbose /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1
/usr/lib64/grub2-chainloader/sbin/grub-install: info: executing modprobe efivars 2>/dev/null.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Looking for /sys/firmware/efi ...
/usr/lib64/grub2-chainloader/sbin/grub-install: info: ... not found. Looking for /proc/device-tree ...
/usr/lib64/grub2-chainloader/sbin/grub-install: info: ... not found.
Installing for i386-pc platform.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: cannot open `/chainloader/grub2-chainloader/grub/device.map': No such file or directory.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ctz_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ctz_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gettext.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gettext.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/all_video.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/all_video.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/read.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/read.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/bitmap_scale.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/bitmap_scale.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/tr.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/tr.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/testload.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/testload.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/memrw.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/memrw.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/exfat.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/exfat.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/iso9660.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/iso9660.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/serial.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/serial.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/search_fs_file.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/search_fs_file.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/legacy_password_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/legacy_password_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/procfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/procfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/usbserial_common.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/usbserial_common.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/usbserial_ftdi.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/usbserial_ftdi.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/scsi.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/scsi.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/div.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/div.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/pata.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/pata.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/exfctest.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/exfctest.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/pcidump.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/pcidump.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/true.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/true.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/offsetio.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/offsetio.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/priority_queue.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/priority_queue.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/normal.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/normal.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/iorw.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/iorw.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/minix2.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/minix2.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_msdos.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_msdos.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ldm.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ldm.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/loadenv.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/loadenv.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/setjmp_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/setjmp_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/syslinuxcfg.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/syslinuxcfg.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ufs1.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ufs1.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/fshelp.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/fshelp.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/datehook.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/datehook.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/hashsum.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/hashsum.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_md5.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_md5.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/romfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/romfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cs5536.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cs5536.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/search_label.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/search_label.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/fat.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/fat.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cpuid.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cpuid.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/shift_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/shift_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_sha1.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_sha1.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cbtable.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cbtable.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/relocator.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/relocator.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/xnu_uuid.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/xnu_uuid.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/bitmap.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/bitmap.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/boot.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/boot.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/extcmd.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/extcmd.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_des.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_des.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gfxterm.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gfxterm.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/net.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/net.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/spkmodem.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/spkmodem.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/pbkdf2_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/pbkdf2_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/pbkdf2.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/pbkdf2.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/squash4.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/squash4.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_sun.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_sun.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_plan.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_plan.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/nilfs2.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/nilfs2.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_seed.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_seed.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cpio_be.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cpio_be.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/date.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/date.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_crc.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_crc.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_blowfish.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_blowfish.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/acpi.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/acpi.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/macho.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/macho.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cmdline_cat_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cmdline_cat_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/linux.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/linux.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_rijndael.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_rijndael.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ahci.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ahci.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/macbless.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/macbless.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/affs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/affs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/terminal.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/terminal.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/biosdisk.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/biosdisk.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/testspeed.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/testspeed.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/archelp.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/archelp.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/aout.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/aout.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_sha512.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_sha512.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/freedos.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/freedos.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/mdraid09.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/mdraid09.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/crypto.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/crypto.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/keylayouts.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/keylayouts.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ntfscomp.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ntfscomp.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ls.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ls.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/raid6rec.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/raid6rec.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/setpci.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/setpci.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/minix.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/minix.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cmosdump.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cmosdump.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/minicmd.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/minicmd.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/lsmmap.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/lsmmap.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/eval.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/eval.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_twofish.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_twofish.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ohci.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ohci.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/hdparm.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/hdparm.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_md4.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_md4.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cbls.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cbls.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/regexp.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/regexp.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/zfsinfo.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/zfsinfo.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/minix3_be.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/minix3_be.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/plan9.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/plan9.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gptsync.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gptsync.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/play.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/play.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/loopback.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/loopback.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_arcfour.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_arcfour.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/sleep.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/sleep.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/reiserfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/reiserfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/setjmp.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/setjmp.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/echo.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/echo.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/mdraid09_be.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/mdraid09_be.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/msdospart.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/msdospart.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_tiger.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_tiger.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/zfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/zfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/search.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/search.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/vga_text.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/vga_text.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/usbserial_usbdebug.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/usbserial_usbdebug.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/video_bochs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/video_bochs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/signature_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/signature_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_rsa.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_rsa.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/mdraid1x.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/mdraid1x.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/time.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/time.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/xfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/xfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cmostest.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cmostest.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gfxterm_menu.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gfxterm_menu.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_bsd.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_bsd.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cmp.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cmp.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/jfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/jfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/div_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/div_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/blocklist.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/blocklist.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/video.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/video.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/progress.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/progress.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/help.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/help.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ata.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ata.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/linux16.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/linux16.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/pxe.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/pxe.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/geli.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/geli.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/drivemap.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/drivemap.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/halt.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/halt.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/trig.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/trig.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ext2.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ext2.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/diskfilter.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/diskfilter.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_apple.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_apple.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_amiga.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_amiga.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/usb.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/usb.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/tftp.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/tftp.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_rfc2268.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_rfc2268.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/font.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/font.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_idea.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_idea.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ufs1_be.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ufs1_be.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/test_blockarg.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/test_blockarg.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/sendkey.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/sendkey.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/search_fs_uuid.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/search_fs_uuid.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/jpeg.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/jpeg.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ehci.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ehci.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/hfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/hfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/functional_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/functional_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gfxterm_background.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gfxterm_background.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/verify.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/verify.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/hello.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/hello.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/lsacpi.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/lsacpi.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/mmap.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/mmap.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/mul_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/mul_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/lzopio.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/lzopio.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/hfspluscomp.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/hfspluscomp.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/morse.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/morse.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/keystatus.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/keystatus.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gdb.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gdb.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/chain.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/chain.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/bufio.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/bufio.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/at_keyboard.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/at_keyboard.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/nativedisk.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/nativedisk.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/reboot.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/reboot.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/mda_text.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/mda_text.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/multiboot2.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/multiboot2.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/truecrypt.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/truecrypt.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/password_pbkdf2.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/password_pbkdf2.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ntfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ntfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/crc64.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/crc64.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/video_colors.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/video_colors.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/legacycfg.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/legacycfg.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/bfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/bfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/dm_nv.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/dm_nv.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/xzio.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/xzio.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/vbe.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/vbe.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/afs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/afs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/minix2_be.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/minix2_be.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cpio.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cpio.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/videotest_checksum.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/videotest_checksum.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/minix_be.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/minix_be.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/parttool.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/parttool.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/usbms.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/usbms.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/zfscrypt.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/zfscrypt.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/http.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/http.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/usbtest.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/usbtest.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cbfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cbfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/password.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/password.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gzio.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gzio.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cbmemc.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cbmemc.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/sleep_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/sleep_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/sfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/sfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cmp_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cmp_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ntldr.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ntldr.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_dvh.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_dvh.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gfxmenu.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gfxmenu.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_cast5.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_cast5.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/file.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/file.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/hfsplus.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/hfsplus.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/raid5rec.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/raid5rec.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/xnu.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/xnu.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/hexdump.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/hexdump.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/elf.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/elf.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/lspci.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/lspci.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_camellia.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_camellia.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_acorn.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_acorn.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cat.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cat.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/configfile.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/configfile.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/adler32.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/adler32.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_dsa.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_dsa.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/vga.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/vga.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/bswap_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/bswap_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/backtrace.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/backtrace.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/memdisk.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/memdisk.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_gpt.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_gpt.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cryptodisk.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cryptodisk.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/lsapm.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/lsapm.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/videotest.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/videotest.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/uhci.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/uhci.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/tar.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/tar.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/multiboot.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/multiboot.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/pci.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/pci.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/video_cirrus.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/video_cirrus.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/usb_keyboard.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/usb_keyboard.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/tga.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/tga.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/pxechain.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/pxechain.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/videoinfo.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/videoinfo.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/datetime.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/datetime.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_whirlpool.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_whirlpool.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/newc.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/newc.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_serpent.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_serpent.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/xnu_uuid_test.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/xnu_uuid_test.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/bsd.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/bsd.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_sunpc.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_sunpc.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/probe.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/probe.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/png.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/png.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ufs2.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/ufs2.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/efiemu.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/efiemu.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/btrfs.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/btrfs.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/usbserial_pl2303.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/usbserial_pl2303.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/luks.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/luks.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/video_fb.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/video_fb.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/mpi.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/mpi.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/terminfo.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/terminfo.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_rmd160.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_rmd160.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/cbtime.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/cbtime.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/minix3.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/minix3.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/odc.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/odc.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/lvm.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/lvm.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/disk.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/disk.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/gcry_sha256.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/gcry_sha256.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_dfly.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/part_dfly.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/udf.mod' -> `/chainloader/grub2-chainloader/grub/i386-pc/udf.mod'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/efiemu32.o' -> `/chainloader/grub2-chainloader/grub/i386-pc/efiemu32.o'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: cannot open `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/efiemu32.o': No such file or directory.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/efiemu64.o' -> `/chainloader/grub2-chainloader/grub/i386-pc/efiemu64.o'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: cannot open `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/efiemu64.o': No such file or directory.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/moddep.lst' -> `/chainloader/grub2-chainloader/grub/i386-pc/moddep.lst'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/command.lst' -> `/chainloader/grub2-chainloader/grub/i386-pc/command.lst'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/fs.lst' -> `/chainloader/grub2-chainloader/grub/i386-pc/fs.lst'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/partmap.lst' -> `/chainloader/grub2-chainloader/grub/i386-pc/partmap.lst'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/parttool.lst' -> `/chainloader/grub2-chainloader/grub/i386-pc/parttool.lst'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/video.lst' -> `/chainloader/grub2-chainloader/grub/i386-pc/video.lst'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/crypto.lst' -> `/chainloader/grub2-chainloader/grub/i386-pc/crypto.lst'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/terminal.lst' -> `/chainloader/grub2-chainloader/grub/i386-pc/terminal.lst'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/modinfo.sh' -> `/chainloader/grub2-chainloader/grub/i386-pc/modinfo.sh'.
/usr/lib64/grub2-chainloader/sbin/grub-install: warning: cannot open directory `/usr/lib64/grub2-chainloader/share/locale': No such file or directory.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/share/grub/unicode.pf2' -> `/chainloader/grub2-chainloader/grub/fonts/unicode.pf2'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: cannot open `/usr/lib64/grub2-chainloader/share/grub/unicode.pf2': No such file or directory.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda1 is not present.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Looking for /dev/sda1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda is a parent of /dev/sda1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda1 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: opening the device hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for DISKFILTER devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid1x devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09_be devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09 devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for dmraid_nv devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for ldm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: scanning hostdisk//dev/sda for LDM.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LDM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for lvm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LVM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Partition 0 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda1 is present.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Looking for /dev/sda1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda is a parent of /dev/sda1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda1 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: opening the device hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for DISKFILTER devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid1x devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09_be devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09 devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for dmraid_nv devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for ldm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: scanning hostdisk//dev/sda for LDM.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LDM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for lvm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LVM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Partition 0 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda1 is present.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Looking for /dev/sda1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda is a parent of /dev/sda1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda1 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: opening the device hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for DISKFILTER devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid1x devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09_be devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09 devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for dmraid_nv devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for ldm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: scanning hostdisk//dev/sda for LDM.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LDM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for lvm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LVM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Partition 0 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1 is present.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Looking for /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda is a parent of /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: opening the device hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for DISKFILTER devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid1x devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09_be devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09 devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for dmraid_nv devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for ldm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: scanning hostdisk//dev/sda for LDM.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LDM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for lvm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LVM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Partition 0 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1 is present.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Looking for /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda is a parent of /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: opening the device hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for DISKFILTER devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid1x devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09_be devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09 devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for dmraid_nv devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for ldm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: scanning hostdisk//dev/sda for LDM.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LDM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for lvm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LVM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Partition 0 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1 is present.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Looking for /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda is a parent of /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: opening the device hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for DISKFILTER devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid1x devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09_be devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09 devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for dmraid_nv devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for ldm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: scanning hostdisk//dev/sda for LDM.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LDM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for lvm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LVM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Partition 0 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: grub-mkimage --directory '/usr/lib64/grub2-chainloader/lib64/grub/i386-pc' --prefix '(,msdos1)/grub2-chainloader/grub' --output '/chainloader/grub2-chainloader/grub/i386-pc/core.img' --format 'i386-pc' --compression 'auto'  'ext2' 'part_msdos' 'biosdisk'
.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the total module size is 0x439c.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: reading /usr/lib64/grub2-chainloader/lib64/grub/i386-pc/kernel.img.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: locating the section .text at 0x0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: locating the section .rodata at 0x5784.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: locating the section .data at 0x6740.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: locating the section .bss at 0x6ec8.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: reading /usr/lib64/grub2-chainloader/lib64/grub/i386-pc/fshelp.mod.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: reading /usr/lib64/grub2-chainloader/lib64/grub/i386-pc/ext2.mod.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: reading /usr/lib64/grub2-chainloader/lib64/grub/i386-pc/part_msdos.mod.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: reading /usr/lib64/grub2-chainloader/lib64/grub/i386-pc/biosdisk.mod.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: kernel_img=0x86db60, kernel_size=0x6ec8.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the core size is 0x5aaa.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: reading /usr/lib64/grub2-chainloader/lib64/grub/i386-pc/lzma_decompress.img.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: reading /usr/lib64/grub2-chainloader/lib64/grub/i386-pc/diskboot.img.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: writing 0x200 bytes.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: writing 0x668a bytes.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: copying `/usr/lib64/grub2-chainloader/lib64/grub/i386-pc/boot.img' -> `/chainloader/grub2-chainloader/grub/i386-pc/boot.img'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: grub-bios-setup  --verbose     --directory='/chainloader/grub2-chainloader/grub/i386-pc' --device-map='/chainloader/grub2-chainloader/grub/device.map' '/dev/disk/by-id/wwn-0x50014ee2590ff8f9-part1'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: reading /chainloader/grub2-chainloader/grub/i386-pc/boot.img.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: reading /chainloader/grub2-chainloader/grub/i386-pc/core.img.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: root is `(null)', dest is `hostdisk//dev/sda,msdos1'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Opening dest.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda1 is present.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Looking for /dev/sda1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda is a parent of /dev/sda1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda1 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: opening the device hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for DISKFILTER devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid1x devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09_be devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09 devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for dmraid_nv devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for ldm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: scanning hostdisk//dev/sda for LDM.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LDM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for lvm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LVM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Partition 0 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda1 is present.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Looking for /dev/sda1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda is a parent of /dev/sda1.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: /dev/sda1 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: opening the device hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for DISKFILTER devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid1x devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09_be devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for mdraid09 devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for dmraid_nv devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for ldm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: scanning hostdisk//dev/sda for LDM.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LDM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Scanning for lvm devices on disk hostdisk//dev/sda.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: no LVM signature found.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: Partition 0 starts from 2048.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: drive = 0.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: the size of hostdisk//dev/sda is 1250263728.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: guessed root_dev `hostdisk//dev/sda' from dir `/chainloader/grub2-chainloader/grub/i386-pc'.
/usr/lib64/grub2-chainloader/sbin/grub-install: info: setting the root device to `hostdisk//dev/sda,msdos1'.
/usr/lib64/grub2-chainloader/sbin/grub-install: warning: File system `ext2' doesn't support embedding.
/usr/lib64/grub2-chainloader/sbin/grub-install: warning: Embedding is not possible.  GRUB can only be installed in this setup by using blocklists.  However, blocklists are UNRELIABLE and their use is discouraged..
/usr/lib64/grub2-chainloader/sbin/grub-install: error: will not proceed with blocklists.
esprimo:~ #

grub was built with:

# ./configure --host=x86_64-suse-linux-gnu
        --build=x86_64-suse-linux-gnu --program-prefix=
        --prefix=/usr/lib64/grub2-chainloader
        --exec-prefix=/usr/lib64/grub2-chainloader
        --bindir=/usr/lib64/grub2-chainloader/bin
        --sbindir=/usr/lib64/grub2-chainloader/sbin
        --sysconfdir=/usr/lib64/grub2-chainloader/etc
        --datadir=/usr/lib64/grub2-chainloader/share
        --includedir=/usr/lib64/grub2-chainloader/include
        --libdir=/usr/lib64/grub2-chainloader/lib64
        --libexecdir=/usr/lib64/grub2-chainloader/lib64
        --localstatedir=/var
        --sharedstatedir=/usr/lib64/grub2-chainloader/com
        --mandir=/usr/lib64/grub2-chainloader/man
        --infodir=/usr/lib64/grub2-chainloader/man
        --target=i386-suse-linux
        --with-platform=pc
        --with-bootdir=/chainloader/grub2-chainloader
        --disable-werror --disable-efiemu --enable-rpath --disable-nls
# make V=1 -j3

