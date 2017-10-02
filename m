Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dz2Hi-0002wu-B5
	for mharc-grub-devel@gnu.org; Mon, 02 Oct 2017 11:05:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33223)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dz2Ha-0002sZ-V7
	for grub-devel@gnu.org; Mon, 02 Oct 2017 11:05:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <frank.scheiner@web.de>) id 1dz2HX-0002tI-LX
	for grub-devel@gnu.org; Mon, 02 Oct 2017 11:05:22 -0400
Received: from mout.web.de ([217.72.192.78]:50768)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <frank.scheiner@web.de>)
	id 1dz2HX-0002rs-A4
	for grub-devel@gnu.org; Mon, 02 Oct 2017 11:05:19 -0400
Received: from [192.168.178.22] ([87.155.232.102]) by smtp.web.de (mrweb102
	[213.165.67.124]) with ESMTPSA (Nemesis) id 0MOzsZ-1dvRN62AjP-006MQg;
	Mon, 02 Oct 2017 17:04:59 +0200
From: Frank Scheiner <frank.scheiner@web.de>
Subject: Re: Maturity of GRUB on powerpc/ppc64?
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	grub-devel@gnu.org
Cc: "debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
References: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
	<d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
Message-ID: <7c1e733c-e054-c30b-53de-97de9cf070c8@web.de>
Date: Mon, 2 Oct 2017 17:04:58 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K0:vYStzg7KE2Ns9HmzR8Was+u97HquUj/jYziCVk3KLYv4aP9H2YU
	ywDtlWNx190Vu6TulfzqZgdrn1i/EU4AZd+i0dS5ubp9FS4OeEVY/HvfBX6HT3zXjU/Qn8H
	hUxbOLs8LXlCxMnIydDyF6U7n7+Mc8ZNBaSDKrlKBGXjUar7BMjoZ7yl5zMpBgqB6SwR8m9
	hz/w+DfwEl8arNBw9Otfg==
X-UI-Out-Filterresults: notjunk:1;V01:K0:N2Qx3f/7HGE=:H+NiolyYvw27KkfE2FQ5SI
	nwlJ5Mu9uSjuihhUkQeEk2e9PK7CdQycX2FfQEPRk/4Eni8dFrjK3CQUSN1t3PzoVaJVVaMGF
	P8W8nCmWSjcoJh6IeVVHX3cWZeC6KOsEvna+JsP9nSo8hVvh6yO6MXzFkXUqg/4RYoStpsRGe
	vP+4S9GT0G03T8G29HnV9amfc+Z6y6l3MomnqVqGrEDc2ZRt/J7BhuX94FuaJQgyQwML5Pqkl
	57JJy8XgOHlLuTWzPNaU2cTsVibjQra1lncH4s3f2sIsWp2OCPvBws14XFipk3FWnZM1e9QyN
	pANCbYO3pI37VjMPO3nQM4RXiZ/1dBjugi/LwhFRuIv9TcT/6uuV8owPhS5yBdm7JYlXyP2Dd
	oCse5YkW1qWc5sfw/OtMWI5NNAzTd2F5sLTNx4d/iZ1hpqZW3a0BRlxw7AbeiPeyJNipzv5Na
	F1ahkqMpahslt3mjAKPfH+SlbDhyaauWDjcpNrRhNHIVP+kEQMo1eAd7hVhHJki7kFYLvBir7
	Ai7KHc7BUcwnk91PkiQEEBbP2Z9pi35c5SAVwNTrXHP4b3524WuaGcuHtCmQYRVaXx+CfaroC
	PCOPrC12/GnJsKk4dlN4PFuspx3Ly8ebKVHRqtB0a1jKPbHdR9nmD7kYfxkmjwJE2DQzm+jfN
	aaPqCW3bdmFPOyK26ybGlXDqR0HlBoMUQ7okxmHNQaYmcwDpUfdxpXgFKvRQcTVyX5H5D+0Lr
	46cZ4QckMwC6T6mnAn56Ic2rjZUPytAkrJFBwiUPhzAL6s8kBtzV2wPC7drNaMrc+TkEGa3hs
	CNomAG6Gv8AXiqn77nFwfu68dgBvfVN8hmstqCHPUP9N5UzT2A=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 217.72.192.78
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
X-List-Received-Date: Mon, 02 Oct 2017 15:05:29 -0000

On 09/26/2017 08:57 PM, Frank Scheiner wrote:
> I'll describe details maybe later this week. In short, it works similar 
> in general to what I described for the Power Mac G5 (11,2). On the 
> Xserve G4 I used it without separate partition for `/boot` without an 
> issue (the partition for `/` was formatted with EXT4 during the original 
> Wheezy installation on this machine). It cost me some time to find out 
> what was the correct setting to activate the serial console. By default 
> Grub uses a glass console, even if there is no graphics card installed. 
> But this is usually not an issue for the workstations.

As a follow-up to [1] but maybe better placed under the subject of this 
thread, the promised details for the Grub installation on an Xserve G4 
with Debian Sid.

The Xserve G4 originally had Debian Wheezy installed which was first 
upgraded to Debian Jessie and then to Debian Sid. To be able to 
successfully boot with the current Linux kernel 4.12.x:

1. I needed to blacklist the `rack-meter` module. It is loaded 
automatically by kernel 4.12.x of Debian Sid but not by 3.16.x of Debian 
Jessie - don't know why. But both kernels panic after it was loaded.

2. Because I couldn't successfully boot with kernel 4.12.x, I wanted to 
fall back to kernel 3.16.x to fix things, but this also didn't work out 
of the box, as the `/dev/disk` directory in the - possibly recreated - 
initrd of kernel 3.16.x did not contain a `by-uuid` directory, but the 
root FS was given by UUID in the kernel command line provided by yaboot. 
I don't know if this was done by Sid, Jessie or Wheezy originally. With 
a Debian installer CD-ROM I could "fix" things by using the actual `sd` 
device.

For the Grub installation I used the same approach as in [1] and not the 
`grub-install` command to rule out additional sources of errors:

# GRUB-IEEE1275 setup in Xserve G4 (1,2) #

## Install grub-ieee1275 ##

```
# apt install grub-ieee1275
```

## Full file list for grub image ##

Placed in `~/grub/`, copied from `/usr/lib/grub/powerpc-ieee1275` - this 
time in a more useful form for copy-and-paste:
```
archelp.mod bitmap.mod bitmap_scale.mod blocklist.mod boot.mod bufio.mod 
cat.mod cmp.mod configfile.mod cpio.mod crypto.mod datehook.mod date.mod 
datetime.mod disk.mod echo.mod elf.mod ext2.mod fat.mod font.mod 
fshelp.mod gettext.mod gfxmenu.mod gfxterm.mod gzio.mod halt.mod 
help.mod hexdump.mod hfs.mod hfsplus.mod ieee1275_fb.mod kernel.img 
linux.mod loadenv.mod loopback.mod lsmmap.mod ls.mod memdisk.mod 
memrw.mod minicmd.mod moddep.lst msdospart.mod normal.mod part_apple.mod 
part_msdos.mod parttool.mod probe.mod read.mod reboot.mod regexp.mod 
relocator.mod scsi.mod search_fs_file.mod search_fs_uuid.mod 
search_label.mod search.mod setjmp.mod sleep.mod suspend.mod 
terminal.mod test.mod trig.mod true.mod video_colors.mod video_fb.mod 
videoinfo.mod video.mod
```

## Partition table ##

```
~# mac-fdisk -l
/dev/sda
         #                    type name                  length   base 
  ( size )  system
/dev/sda1     Apple_partition_map Apple                     63 @ 1   ( 
31.5k)  Partition map
/dev/sda2         Apple_Bootstrap untitled                1954 @ 64 
(977.0k)  NewWorld bootblock
/dev/sda3         Apple_UNIX_SVR2 untitled           613027344 @ 2018 
(292.3G)  Linux native
/dev/sda4         Apple_UNIX_SVR2 swap                12113037 @ 
613029362 (  5.8G)  Linux swap
/dev/sda5              Apple_Free Extra                     49 @ 
625142399 ( 24.5k)  Free space

Block size=512, Number of Blocks=625142448
DeviceType=0x0, DeviceId=0x0
```

## Embedded config file ##

NOTICE: No separate partition for `/boot` used this time!

`~/grub/grub-embedded-config.cfg`
```
insmod serial
insmod terminal
insmod part_apple
insmod ext2

terminal_input serial_ieee1275/scca console
terminal_output serial_ieee1275/scca console

set root=(ieee1275/hd,apple3)
set prefix=(ieee1275/hd,apple3)/boot/grub

configfile /boot/grub/grub.cfg
```

## Actual config file ##

NOTICE: No separate partition for `/boot` used this time!

`/boot/grub/grub.cfg`
```
set root=(ieee1275/hd,apple3)

timeout=10
#default=0

menuentry "Debian GNU/Linux Sid (powerpc)" {
     linux /boot/vmlinux root=/dev/sda3 console=tty1 console=ttyPZ0,57600n8
     initrd /boot/initrd.img
}
```

## Command to create the grub image ##

```
~/grub# grub-mkimage -c ./grub-embedded-config.cfg -o ../grub.img -O 
powerpc-ieee1275 -d . -p '(ieee1275/hd,apple3)/boot/grub' *.mod
```

## Installation on HFS partition ##

This time with correct command and directory names (compared to [1]):
```
~# mount /dev/sda2 /mnt
~# cp grub.img /mnt/
~# sync
~# df -h
[...]
/dev/sda2       974K  852K  122K  88% /mnt
[...]
~# umount /mnt
```

Cheers,
Frank

[1]: https://lists.debian.org/debian-powerpc/2017/09/msg00034.html

