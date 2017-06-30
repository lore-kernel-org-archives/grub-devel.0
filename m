Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dQv7h-0002bg-0u
	for mharc-grub-devel@gnu.org; Fri, 30 Jun 2017 08:34:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34216)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1dQv7e-0002Yu-3G
	for grub-devel@gnu.org; Fri, 30 Jun 2017 08:34:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1dQv7a-0000QF-NZ
	for grub-devel@gnu.org; Fri, 30 Jun 2017 08:34:06 -0400
Received: from a-painless.mh.aa.net.uk ([81.187.30.51]:38575)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <cjwatson@debian.org>) id 1dQv7a-0000OP-D1
	for grub-devel@gnu.org; Fri, 30 Jun 2017 08:34:02 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.84_2)
	(envelope-from <cjwatson@debian.org>)
	id 1dQv7U-0006zy-0t; Fri, 30 Jun 2017 13:34:01 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@debian.org>)
	id 1dQv7O-0001L4-4l; Fri, 30 Jun 2017 13:33:50 +0100
Date: Fri, 30 Jun 2017 13:33:50 +0100
From: Colin Watson <cjwatson@debian.org>
To: grub-devel@gnu.org
Cc: Thorsten =?utf-8?B?VMO8bGxtYW5u?= <tuellmann@kit.edu>,
	866603-forwarded@bugs.debian.org
Subject: [tuellmann@kit.edu: Bug#866603: grub-common: enabling
	metadata_csum_seed feature on ext4 renders system unbootable]
Message-ID: <20170630123349.24if2itj43sw7wpr@riva.ucam.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="sjkh5o7jya5cvbse"
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-Painless-Spam-Score: 0.6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 81.187.30.51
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
X-List-Received-Date: Fri, 30 Jun 2017 12:34:07 -0000


--sjkh5o7jya5cvbse
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi,

Could we possibly just ignore this feature for GRUB?  For better or
worse we don't implement metadata checksumming, and we're only doing
read-only access, so I think it would be reasonably safe to ignore
metadata_csum_seed since we wouldn't do anything with it anyway.

Thanks,

-- 
Colin Watson                                       [cjwatson@debian.org]

--sjkh5o7jya5cvbse
Content-Type: message/rfc822
Content-Disposition: inline

Return-path: <cjwatson@master.debian.org>
Envelope-to: cjwatson@localhost
Delivery-date: Fri, 30 Jun 2017 13:20:08 +0100
Received: from localhost ([127.0.0.1] helo=riva.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@master.debian.org>)
	id 1dQuu8-00015R-6l
	for cjwatson@localhost; Fri, 30 Jun 2017 13:20:08 +0100
Received: from imap.dovecot.chiark.greenend.org.uk [2001:ba8:1e3::]
	by riva.pelham.vpn.ucam.org with IMAP (fetchmail-6.3.26)
	for <cjwatson@localhost> (single-drop); Fri, 30 Jun 2017 13:20:08 +0100 (BST)
Received: from master.debian.org ([82.195.75.110])
	by chiark.greenend.org.uk (Debian Exim 4.84_2 #1) with esmtp
	(return-path cjwatson@master.debian.org)
	id 1dQusG-0000Gx-Pb
	for cjwatson@chiark.greenend.org.uk; Fri, 30 Jun 2017 13:18:12 +0100
Received: from master.debian.org ([82.195.75.110])
	  by chiark.greenend.org.uk (SAUCE v0.9.0)
          with esmtp id sauce-3892-1498825-1; 30 Jun 2017 12:18:12 +0000 (GMT)
Received: from cjwatson by master.debian.org with local (Exim 4.84_2)
	(envelope-from <cjwatson@master.debian.org>)
	id 1dQusG-00012I-DS
	for cjwatson@chiark.greenend.org.uk; Fri, 30 Jun 2017 12:18:12 +0000
Received: from muffat.debian.org ([2607:f8f0:614:1::1274:33])
	from C=NA,ST=NA,L=Ankh Morpork,O=Debian SMTP,OU=Debian SMTP CA,CN=muffat.debian.org,EMAIL=hostmaster@muffat.debian.org (verified)
	by master.debian.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(Exim 4.84_2)
	(envelope-from <bounces+20170630-cjwatson=debian.org@tracker.debian.org>)
	id 1dQusG-000120-7L
	for cjwatson@master.debian.org; Fri, 30 Jun 2017 12:18:12 +0000
Received: from ticharich.debian.org ([2001:41c8:1000:21::21:23])
	from C=NA,ST=NA,L=Ankh Morpork,O=Debian SMTP,OU=Debian SMTP CA,CN=ticharich.debian.org,EMAIL=hostmaster@ticharich.debian.org (verified)
	by muffat.debian.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(Exim 4.84_2)
	(envelope-from <bounces+20170630-cjwatson=debian.org@tracker.debian.org>)
	id 1dQusE-0008Fc-G1
	for cjwatson@master.debian.org; Fri, 30 Jun 2017 12:18:10 +0000
Received: from localhost ([::1] helo=ticharich.debian.org)
	by ticharich.debian.org with esmtp (Exim 4.84_2)
	(envelope-from <bounces+20170630-cjwatson=debian.org@tracker.debian.org>)
	id 1dQusD-0002jq-0N
	for cjwatson@master.debian.org; Fri, 30 Jun 2017 12:18:09 +0000
Received: from muffat.debian.org ([2607:f8f0:614:1::1274:33])
	from C=NA,ST=NA,L=Ankh Morpork,O=Debian SMTP,OU=Debian SMTP CA,CN=muffat.debian.org,EMAIL=hostmaster@muffat.debian.org (verified)
	by ticharich.debian.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(Exim 4.84_2)
	(envelope-from <debbugs@buxtehude.debian.org>)
	id 1dQusC-0002jj-MV
	for dispatch+grub2@tracker.debian.org; Fri, 30 Jun 2017 12:18:08 +0000
Received: from quantz.debian.org ([2001:41c8:1000:21::21:28])
	from C=NA,ST=NA,L=Ankh Morpork,O=Debian SMTP,OU=Debian SMTP CA,CN=quantz.debian.org,EMAIL=hostmaster@quantz.debian.org (verified)
	by muffat.debian.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(Exim 4.84_2)
	(envelope-from <debbugs@buxtehude.debian.org>)
	id 1dQusB-0008FH-3L
	for dispatch+grub2@tracker.debian.org; Fri, 30 Jun 2017 12:18:07 +0000
Received: from qa by quantz.debian.org with local (Exim 4.84_2)
	(envelope-from <debbugs@buxtehude.debian.org>)
	id 1dQus9-0001Kv-K4
	for dispatch+grub2@tracker.debian.org; Fri, 30 Jun 2017 12:18:05 +0000
Received: from buxtehude.debian.org ([2607:f8f0:614:1::1274:39])
	from C=NA,ST=NA,L=Ankh Morpork,O=Debian SMTP,OU=Debian SMTP CA,CN=buxtehude.debian.org,EMAIL=hostmaster@buxtehude.debian.org (verified)
	by quantz.debian.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(Exim 4.84_2)
	(envelope-from <debbugs@buxtehude.debian.org>)
	id 1dQus9-0001KQ-Au
	for grub2@packages.qa.debian.org; Fri, 30 Jun 2017 12:18:05 +0000
Received: from debbugs by buxtehude.debian.org with local (Exim 4.84_2)
	(envelope-from <debbugs@buxtehude.debian.org>)
	id 1dQus7-0002lD-RQ; Fri, 30 Jun 2017 12:18:03 +0000
X-Loop: owner@bugs.debian.org
Subject: Bug#866603: grub-common: enabling metadata_csum_seed feature on ext4 renders system unbootable
Reply-To: Thorsten =?UTF-8?Q?T=C3=BCllmann?= <tuellmann@kit.edu>, 866603@bugs.debian.org
Resent-From: Thorsten =?UTF-8?Q?T=C3=BCllmann?= <tuellmann@kit.edu>
Resent-To: debian-bugs-dist@lists.debian.org
Resent-CC: GRUB Maintainers <pkg-grub-devel@lists.alioth.debian.org>
X-Loop: owner@bugs.debian.org
Resent-Date: Fri, 30 Jun 2017 12:18:01 +0000
Resent-Message-ID: <handler.866603.B.14988249549775@bugs.debian.org>
X-Debian-PR-Message: report 866603
X-Debian-PR-Package: grub-common
X-Debian-PR-Keywords: 
X-Debian-PR-Source: grub2
Received: via spool by submit@bugs.debian.org id=B.14988249549775
          (code B); Fri, 30 Jun 2017 12:18:01 +0000
Received: (at submit) by bugs.debian.org; 30 Jun 2017 12:15:54 +0000
X-Spam-Checker-Version: SpamAssassin 3.4.0-bugs.debian.org_2005_01_02
	(2014-02-07) on buxtehude.debian.org
X-Spam-Level: 
X-Spam-Status: No, score=-9.8 required=4.0 tests=BAYES_00,DIGITS_LETTERS,
	FOURLA,HAS_PACKAGE,RCVD_IN_DNSWL_MED,RP_MATCHES_RCVD,WORD_WITHOUT_VOWELS,
	XMAILER_REPORTBUG autolearn=ham autolearn_force=no
	version=3.4.0-bugs.debian.org_2005_01_02
X-Spam-Bayes: score:0.0000 Tokens: new, 26; hammy, 150; neutral, 276; spammy,
	0. spammytokens: hammytokens:0.000-+--systemd, 0.000-+--H*M:reportbug,
	0.000-+--H*MI:reportbug, 0.000-+--H*x:reportbug, 0.000-+--H*UA:reportbug
Received: from scc-mailout-kit-02.scc.kit.edu ([2a00:1398:9:f712::810d:e752])
	by buxtehude.debian.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(Exim 4.84_2)
	(envelope-from <tuellmann@kit.edu>)
	id 1dQuq2-0002XG-BO
	for submit@bugs.debian.org; Fri, 30 Jun 2017 12:15:54 +0000
Received: from scc-vmtpl-01.scc.kit.edu ([2a00:1398:5:fa04::810d:310b])
	by scc-mailout-kit-02.scc.kit.edu with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(envelope-from <tuellmann@kit.edu>)
	id 1dQub5-0004vf-PH; Fri, 30 Jun 2017 14:00:29 +0200
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: Thorsten =?UTF-8?Q?T=C3=BCllmann?= <tuellmann@kit.edu>
To: Debian Bug Tracking System <submit@bugs.debian.org>
Message-ID: <149882402753.2254.9537893822070575844.reportbug@scc-vmtpl-01.scc.kit.edu>
X-Mailer: reportbug 7.1.7
Date: Fri, 30 Jun 2017 14:00:27 +0200
X-Greylist: delayed 916 seconds by postgrey-1.35 at buxtehude; Fri, 30 Jun 2017 12:15:54 UTC
Delivered-To: submit@bugs.debian.org
Delivered-To: grub2@packages.qa.debian.org
Delivered-To: dispatch+grub2@tracker.debian.org
X-Loop: dispatch@tracker.debian.org
X-Distro-Tracker-Package: grub2
X-Distro-Tracker-Keyword: bts
List-Id: <grub2.tracker.debian.org>
X-Debian-Package: grub2
X-Debian: tracker.debian.org
X-PTS-Package: grub2
X-PTS-Keyword: bts
Precedence: list
List-Unsubscribe: <mailto:control@tracker.debian.org?body=unsubscribe%20grub2>
Delivered-To: cjwatson@master.debian.org

Package: grub-common
Version: 2.02-1
Severity: important

Dear Maintainer,

enabling metadata_csum_seed allows to change the UUID of a mounted ext4 filesystem, which
is useful for cloned virtual machines. Unfortunately, grub does not recognize this feature.
If this is enabled on the root filesystem, the system is rendered unbootable.

root@stretch:~# grub-probe --target=fs --device /dev/sda1
ext2
root@stretch:~# tune2fs -O metadata_csum_seed /dev/sda1
tune2fs 1.43.4 (31-Jan-2017)
root@stretch:~# grub-probe --target=fs --device /dev/sda1
grub-probe: error: unknown filesystem.
root@stretch:~# file -Ls /dev/sda1
/dev/sda1: Linux rev 1.0 ext4 filesystem data, UUID=e692d65c-6677-4123-8bef-5daa7edb1a52 (needs journal recovery) (extents) (64bit) (large files) (huge files)

Thorsten


-- Package-specific info:

*********************** BEGIN /proc/mounts
/dev/sda1 / ext4 rw,relatime,errors=remount-ro,data=ordered 0 0
*********************** END /proc/mounts

*********************** BEGIN /boot/grub/grub.cfg
#
# DO NOT EDIT THIS FILE
#
# It is automatically generated by grub-mkconfig using templates
# from /etc/grub.d and settings from /etc/default/grub
#

### BEGIN /etc/grub.d/00_header ###
if [ -s $prefix/grubenv ]; then
  set have_grubenv=true
  load_env
fi
if [ "${next_entry}" ] ; then
   set default="${next_entry}"
   set next_entry=
   save_env next_entry
   set boot_once=true
else
   set default="0"
fi

if [ x"${feature_menuentry_id}" = xy ]; then
  menuentry_id_option="--id"
else
  menuentry_id_option=""
fi

export menuentry_id_option

if [ "${prev_saved_entry}" ]; then
  set saved_entry="${prev_saved_entry}"
  save_env saved_entry
  set prev_saved_entry=
  save_env prev_saved_entry
  set boot_once=true
fi

function savedefault {
  if [ -z "${boot_once}" ]; then
    saved_entry="${chosen}"
    save_env saved_entry
  fi
}
function load_video {
  if [ x$feature_all_video_module = xy ]; then
    insmod all_video
  else
    insmod efi_gop
    insmod efi_uga
    insmod ieee1275_fb
    insmod vbe
    insmod vga
    insmod video_bochs
    insmod video_cirrus
  fi
}

if loadfont unicode ; then
  set gfxmode=auto
  load_video
  insmod gfxterm
  set locale_dir=$prefix/locale
  set lang=en_US
  insmod gettext
fi
terminal_output gfxterm
if [ "${recordfail}" = 1 ] ; then
  set timeout=30
else
  if [ x$feature_timeout_style = xy ] ; then
    set timeout_style=menu
    set timeout=5
  # Fallback normal timeout code in case the timeout_style feature is
  # unavailable.
  else
    set timeout=5
  fi
fi
### END /etc/grub.d/00_header ###

### BEGIN /etc/grub.d/05_debian_theme ###
set menu_color_normal=cyan/blue
set menu_color_highlight=white/blue
### END /etc/grub.d/05_debian_theme ###

### BEGIN /etc/grub.d/10_linux ###
function gfxmode {
	set gfxpayload="${1}"
}
set linux_gfx_mode=
export linux_gfx_mode
menuentry 'Debian GNU/Linux' --class debian --class gnu-linux --class gnu --class os $menuentry_id_option 'gnulinux-simple-/dev/sda1' {
	load_video
	insmod gzio
	if [ x$grub_platform = xxen ]; then insmod xzio; insmod lzopio; fi
	insmod part_msdos
	echo	'Loading Linux 4.9.0-3-amd64 ...'
	linux	/boot/vmlinuz-4.9.0-3-amd64 root=/dev/sda1 ro  quiet
	echo	'Loading initial ramdisk ...'
	initrd	/boot/initrd.img-4.9.0-3-amd64
}
submenu 'Advanced options for Debian GNU/Linux' $menuentry_id_option 'gnulinux-advanced-/dev/sda1' {
	menuentry 'Debian GNU/Linux, with Linux 4.9.0-3-amd64' --class debian --class gnu-linux --class gnu --class os $menuentry_id_option 'gnulinux-4.9.0-3-amd64-advanced-/dev/sda1' {
		load_video
		insmod gzio
		if [ x$grub_platform = xxen ]; then insmod xzio; insmod lzopio; fi
		insmod part_msdos
		echo	'Loading Linux 4.9.0-3-amd64 ...'
		linux	/boot/vmlinuz-4.9.0-3-amd64 root=/dev/sda1 ro  quiet
		echo	'Loading initial ramdisk ...'
		initrd	/boot/initrd.img-4.9.0-3-amd64
	}
	menuentry 'Debian GNU/Linux, with Linux 4.9.0-3-amd64 (recovery mode)' --class debian --class gnu-linux --class gnu --class os $menuentry_id_option 'gnulinux-4.9.0-3-amd64-recovery-/dev/sda1' {
		load_video
		insmod gzio
		if [ x$grub_platform = xxen ]; then insmod xzio; insmod lzopio; fi
		insmod part_msdos
		echo	'Loading Linux 4.9.0-3-amd64 ...'
		linux	/boot/vmlinuz-4.9.0-3-amd64 root=/dev/sda1 ro single 
		echo	'Loading initial ramdisk ...'
		initrd	/boot/initrd.img-4.9.0-3-amd64
	}
}

### END /etc/grub.d/10_linux ###

### BEGIN /etc/grub.d/20_linux_xen ###

### END /etc/grub.d/20_linux_xen ###

### BEGIN /etc/grub.d/30_os-prober ###
### END /etc/grub.d/30_os-prober ###

### BEGIN /etc/grub.d/30_uefi-firmware ###
### END /etc/grub.d/30_uefi-firmware ###

### BEGIN /etc/grub.d/40_custom ###
# This file provides an easy way to add custom menu entries.  Simply type the
# menu entries you want to add after this comment.  Be careful not to change
# the 'exec tail' line above.
### END /etc/grub.d/40_custom ###

### BEGIN /etc/grub.d/41_custom ###
if [ -f  ${config_directory}/custom.cfg ]; then
  source ${config_directory}/custom.cfg
elif [ -z "${config_directory}" -a -f  $prefix/custom.cfg ]; then
  source $prefix/custom.cfg;
fi
### END /etc/grub.d/41_custom ###
*********************** END /boot/grub/grub.cfg

*********************** BEGIN /proc/mdstat
cat: /proc/mdstat: No such file or directory
*********************** END /proc/mdstat

*********************** BEGIN /dev/disk/by-id
total 0
lrwxrwxrwx 1 root root 9 Jun 30 13:37 ata-VMware_Virtual_IDE_CDROM_Drive_10000000000000000001 -> ../../sr0
*********************** END /dev/disk/by-id

*********************** BEGIN /dev/disk/by-uuid
total 0
lrwxrwxrwx 1 root root 10 Jun 30 13:39 e692d65c-6677-4123-8bef-5daa7edb1a52 -> ../../sda1
*********************** END /dev/disk/by-uuid

-- System Information:
Debian Release: 9.0
  APT prefers testing
  APT policy: (500, 'testing')
Architecture: amd64 (x86_64)

Kernel: Linux 4.9.0-3-amd64 (SMP w/1 CPU core)
Locale: LANG=en_US.UTF-8, LC_CTYPE=en_US.UTF-8 (charmap=UTF-8), LANGUAGE=en_US:en (charmap=UTF-8)
Shell: /bin/sh linked to /bin/dash
Init: systemd (via /run/systemd/system)

Versions of packages grub-common depends on:
ii  gettext-base        0.19.8.1-2
ii  libc6               2.24-11+deb9u1
ii  libdevmapper1.02.1  2:1.02.137-2
ii  libfreetype6        2.6.3-3.2
ii  libfuse2            2.9.7-1
ii  liblzma5            5.2.2-1.2+b1

Versions of packages grub-common recommends:
ii  os-prober  1.75

Versions of packages grub-common suggests:
ii  console-setup  1.164
pn  desktop-base   <none>
pn  grub-emu       <none>
pn  multiboot-doc  <none>
pn  xorriso        <none>

-- no debconf information




--sjkh5o7jya5cvbse--

