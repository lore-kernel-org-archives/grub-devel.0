Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0pU6-0004Ap-VZ
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2020 13:03:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41450)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1k0pU4-00046p-Vy
 for grub-devel@gnu.org; Wed, 29 Jul 2020 13:03:17 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:55140)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1k0pU1-0000rB-Q3
 for grub-devel@gnu.org; Wed, 29 Jul 2020 13:03:16 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 06TH2sxx116598;
 Wed, 29 Jul 2020 17:03:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2020-01-29;
 bh=Cdj164FxZmfB/BGKGt+EYUcGJU3HOhpu9+Om3lakIcE=;
 b=U/nSal6yadNSaqB5ewDrOMUw5NY727vLgb7Dl8sMhknZevwojIESd1MjXp6yY8qqrb6X
 VRT7g5dJqIz+1v4ZeOGkJSzGbe9L7+7bQua618lCYOILvXo0r9w8YbGBntXe3Vbls0e7
 yfDUHAQVmZ3rqB7ec4EHCNqkS6Le4r51uBit81NLeH6rmO8xl6lDl612Ii7Li2zMlAAV
 hxcV7y3n+vA+DuNTltCCt5nguy7nleBJto8mAfcD7mKSP+rnZ2P1kHWoPjbQAMHIL784
 wkBA3vRuTdjWG9YQsFc19B9OLuGDblx+R+PFd5yLOUixc4BS0vlqn+Qm6Vryv0hahIVQ Sg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 32hu1jevj3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Wed, 29 Jul 2020 17:03:04 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 06TGwmMt074074;
 Wed, 29 Jul 2020 17:01:04 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3030.oracle.com with ESMTP id 32hu5w1wdy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 29 Jul 2020 17:01:04 +0000
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 06TH12HN021323;
 Wed, 29 Jul 2020 17:01:02 GMT
Received: from tomti.i.net-space.pl (/10.175.200.191)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 29 Jul 2020 10:01:01 -0700
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: 93sam@debian.org, alexander.burmashev@oracle.com, amakhalov@vmware.com,
 chris.coulson@canonical.com, cjwatson@debian.org, cperry@redhat.com,
 darren.kenny@oracle.com, darren.moffat@oracle.com,
 dave.miner@oracle.com, degranit@microsoft.com,
 eric.snowberg@oracle.com, ilya.okomin@oracle.com,
 jan.setjeeilers@oracle.com, jerecox@microsoft.com, jesse@eclypsium.com,
 john.haxby@oracle.com, kanth.ghatraju@oracle.com,
 konrad.wilk@oracle.com, mbenatto@redhat.com, mickey@eclypsium.com,
 msrc57813grub@microsoft.com, phcoder@gmail.com, pjones@redhat.com,
 sajacobu@microsoft.com, todd.vierling@oracle.com, xnox@ubuntu.com
Subject: [SECURITY PATCH 00/28] Multiple GRUB2 vulnerabilities - BootHole
Date: Wed, 29 Jul 2020 19:00:13 +0200
Message-Id: <20200729170041.14082-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9697
 signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 mlxscore=0 adultscore=0 spamscore=0 phishscore=0 mlxlogscore=999
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2006250000 definitions=main-2007290115
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9697
 signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 clxscore=1015
 malwarescore=0 spamscore=0 suspectscore=0 bulkscore=0 priorityscore=1501
 phishscore=0 mlxlogscore=999 lowpriorityscore=0 impostorscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2006250000
 definitions=main-2007290116
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/07/29 13:01:45
X-ACL-Warn: Detected OS   = Linux 3.1-3.10 [fuzzy]
X-Spam_score_int: -63
X-Spam_score: -6.4
X-Spam_bar: ------
X-Spam_report: (-6.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001,
 URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 29 Jul 2020 17:03:17 -0000

Hi all,

We have recently been made aware of a problem with GRUB2 by security research
firm Eclypsium that allows a bad actor to circumvent UEFI Secure Boot. Normally,
when Secure Boot is enabled, only modules [1] that have a valid signature can
be loaded. The bug allows this to be circumvented and allow a module to be
loaded that is not signed and therefore breaks the chain of trust that Secure
Boot is supposed to guarantee.

The issue has got assigned following CVE and score:
  CVE-2020-10713, 8.2/CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:C/C:H/I:H/A:H

This is the original flaw discovered by Eclypsium, also known as "BootHole" and
is described in Eclypsium's paper [2].

In the deeper analysis prompted by by that bug we have found the additional bugs:
  - CVE-2020-14308, 6.4/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:H/I:H/A:H
    grub2: grub_malloc does not validate allocation size allowing for
    arithmetic overflow and subsequent heap-based buffer overflow,

  - CVE-2020-14309, 5.7/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:H/A:H
    grub2: Integer overflow in grub_squash_read_symlink may lead to
    heap based overflow,

  - CVE-2020-14310, 5.7/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:H/A:H
    grub2: Integer overflow read_section_from_string may lead to heap
    based overflow,

  - CVE-2020-14311, 5.7/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:H/A:H
    grub2: Integer overflow in grub_ext2_read_link leads to heap based
    buffer overflow,

  - CVE-2020-15705, 6.4/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:H/I:H/A:H
    grub2: Avoid loading unsigned kernels when grub is booted directly
    under secureboot without shim (this is distros specific issue and
    does not apply to the GRUB2 upstream),

  - CVE-2020-15706, 6.4/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:H/I:H/A:H
    script: Avoid a use-after-free when redefining a function during execution,

  - CVE-2020-15707, 5.7/CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:H/A:H
    grub2: Integer overflow in initrd size handling.

Mitigation of these bugs will involve not just a new version of GRUB2 for all
the affected platforms but may also require a new shim or a new kernel or both.
Details of exactly what needs updating will be provided by the respective
distros and vendors when updates become available. Here [3] we are listing at
least some links to the messaging known at the time of this posting.

At some stage, the UEFI revocation list (dbx) on new hardware will be updated
so that today's kernels will not boot on the new hardware. Full mitigation
against the CVE-2020-10713 will require an updated dbx which, in at least some
cases, will not allow Secure Boot with today's kernels. Vendor shims may
explicitly permit known older kernels to boot.

Updated GRUB2, shim and kernels from all the affected vendors will be made
available when the embargo lifts or shortly thereafter. An updated dbx from
the various affected vendors will also ship, although possibly not at the same
time. The new Microsoft dbx will be provided for download here [4].

I am posting all the GRUB2 upstream patches which fixes all security bugs found
and reported up until now. Major Linux distros carry or will carry soon one
form or another of these patches. Now all the GRUB2 upstream patches are in
the GRUB2 git repository [5] too.

The initial issue was discovered and reported by Mickey Shkatov and Jesse Michael,
both working for Eclypsium.

In particular I would like to thank, in alphabetical order, the following people
who were working really hard on the GRUB, kernel, shim, legal, organizational
and other stuff related to these issues:
  - Alexander Burmashev (Oracle),
  - Alexey Makhalov (VMware),
  - Chris Coulson (Canonical),
  - Cliff Perry (Red Hat),
  - Colin Watson (Debian),
  - Darren Kenny (Oracle),
  - Darren Moffat (Oracle),
  - Dave Miner (Oracle),
  - Derek Granito (Microsoft),
  - Dimitri John Ledkov (Canonical),
  - Eric Snowberg (Oracle),
  - Ilya Okomin (Oracle),
  - Jan Setje-Eilers (Oracle),
  - Jeremiah Cox (Microsoft),
  - Jesse Michael (Eclypsium),
  - John Haxby (Oracle),
  - Kanth Ghatraju (Oracle),
  - Konrad Rzeszutek Wilk (Oracle),
  - Marco Benatto (Red Hat),
  - Mickey Shkatov (Eclypsium),
  - Peter Jones (Red Hat),
  - Sarah Jacobus (Microsoft),
  - Steve McIntyre (Debian),
  - Todd Vierling (Oracle).

Without you all hard work and late hours this joint community work would not
have been possible.

I am proud to be working with you all and thank you.

Daniel

[1] "Modules" used here is a catch-all for things that are loaded and
    covers everything from UEFI applications all the way up through the
    platform's kernel and any drivers that it may load.  Different loaders
    have different ways of checking signatures but there is a chain of
    trust reaching right back to the origin where Secure Boot is first
    enabled.

[2] https://www.eclypsium.com/2020/07/29/theres-a-hole-in-the-boot/

[3] Canonical: https://ubuntu.com/security/notices/USN-4432-1
    Debian:    https://www.debian.org/security/2020-GRUB-UEFI-SecureBoot
    Microsoft: https://portal.msrc.microsoft.com/en-US/security-guidance/advisory/ADV200011
    Red Hat:   https://access.redhat.com/security/vulnerabilities/grub2bootloader
    SUSE:      https://www.suse.com/c/suse-addresses-grub2-secure-boot-issue/
               https://www.suse.com/support/kb/doc/?id=000019673
    VMware:    https://kb.vmware.com/s/article/80181

[4] https://uefi.org/revocationlistfile

[5] https://git.savannah.gnu.org/gitweb/?p=grub.git&view=view+git+repository
    https://git.savannah.gnu.org/git/grub.git

 INSTALL                                   |  22 +---
 grub-core/bus/usb/usbhub.c                |   8 +-
 grub-core/commands/efi/lsefisystab.c      |   3 +-
 grub-core/commands/legacycfg.c            |  35 +++++--
 grub-core/commands/menuentry.c            |   2 +-
 grub-core/commands/nativedisk.c           |   2 +-
 grub-core/commands/parttool.c             |  12 ++-
 grub-core/commands/regexp.c               |   2 +-
 grub-core/commands/search_wrap.c          |   2 +-
 grub-core/commands/wildcard.c             |  36 ++++++-
 grub-core/disk/diskfilter.c               |   4 +-
 grub-core/disk/ieee1275/ofdisk.c          |   2 +-
 grub-core/disk/ldm.c                      |  46 +++++---
 grub-core/disk/luks.c                     |   2 +-
 grub-core/disk/lvm.c                      |  60 ++++++++---
 grub-core/disk/xen/xendisk.c              |   2 +-
 grub-core/efiemu/loadcore.c               |   2 +-
 grub-core/efiemu/mm.c                     |   6 +-
 grub-core/font/font.c                     |  16 ++-
 grub-core/fs/affs.c                       |   6 +-
 grub-core/fs/btrfs.c                      |  34 +++---
 grub-core/fs/ext2.c                       |  10 +-
 grub-core/fs/hfs.c                        |   2 +-
 grub-core/fs/hfsplus.c                    |  17 +--
 grub-core/fs/iso9660.c                    |  73 +++++++++----
 grub-core/fs/ntfs.c                       |   4 +-
 grub-core/fs/sfs.c                        |  29 ++++--
 grub-core/fs/squash4.c                    |  45 ++++++--
 grub-core/fs/tar.c                        |   2 +-
 grub-core/fs/udf.c                        |  62 +++++++----
 grub-core/fs/xfs.c                        |  11 +-
 grub-core/fs/zfs/zfs.c                    |  26 +++--
 grub-core/fs/zfs/zfscrypt.c               |   7 +-
 grub-core/gfxmenu/gui_image.c             |   5 +-
 grub-core/gfxmenu/gui_string_util.c       |   2 +-
 grub-core/gfxmenu/widget-box.c            |   4 +-
 grub-core/io/gzio.c                       |   2 +-
 grub-core/kern/arm/efi/init.c             |   3 +
 grub-core/kern/arm64/efi/init.c           |   3 +
 grub-core/kern/efi/efi.c                  |  73 ++++++++++---
 grub-core/kern/efi/init.c                 |   1 -
 grub-core/kern/emu/hostdisk.c             |   2 +-
 grub-core/kern/emu/misc.c                 |  12 +++
 grub-core/kern/emu/mm.c                   |  13 ++-
 grub-core/kern/fs.c                       |   2 +-
 grub-core/kern/i386/efi/init.c            |   9 +-
 grub-core/kern/ia64/efi/init.c            |   9 +-
 grub-core/kern/misc.c                     |   2 +-
 grub-core/kern/mm.c                       |  40 +++++++
 grub-core/kern/parser.c                   |   2 +-
 grub-core/kern/riscv/efi/init.c           |   3 +
 grub-core/kern/uboot/uboot.c              |   2 +-
 grub-core/lib/LzmaEnc.c                   |  10 +-
 grub-core/lib/arg.c                       |  20 +++-
 grub-core/lib/efi/halt.c                  |   3 +-
 grub-core/lib/i386/relocator.c            |  28 ++---
 grub-core/lib/json/json.c                 |  11 +-
 grub-core/lib/json/json.h                 |   5 +-
 grub-core/lib/libgcrypt/cipher/ac.c       |   8 +-
 grub-core/lib/libgcrypt/cipher/primegen.c |   4 +-
 grub-core/lib/libgcrypt/cipher/pubkey.c   |   4 +-
 grub-core/lib/libgcrypt_wrap/mem.c        |  11 +-
 grub-core/lib/mips/relocator.c            |   6 +-
 grub-core/lib/posix_wrap/stdlib.h         |   8 +-
 grub-core/lib/powerpc/relocator.c         |   6 +-
 grub-core/lib/priority_queue.c            |   2 +-
 grub-core/lib/reed_solomon.c              |   7 +-
 grub-core/lib/relocator.c                 |  14 +--
 grub-core/lib/x86_64/efi/relocator.c      |   7 +-
 grub-core/lib/zstd/fse_decompress.c       |   2 +-
 grub-core/loader/arm/linux.c              |   2 +-
 grub-core/loader/efi/chainloader.c        |  34 ++++--
 grub-core/loader/i386/bsd.c               |   8 +-
 grub-core/loader/i386/bsdXX.c             |   2 +-
 grub-core/loader/i386/linux.c             |  14 ++-
 grub-core/loader/i386/multiboot_mbi.c     |   7 +-
 grub-core/loader/i386/pc/linux.c          |  15 +--
 grub-core/loader/i386/xen.c               |  12 ++-
 grub-core/loader/i386/xnu.c               |  30 +++---
 grub-core/loader/linux.c                  |  77 ++++++++++----
 grub-core/loader/macho.c                  |   2 +-
 grub-core/loader/mips/linux.c             |   9 +-
 grub-core/loader/multiboot.c              |   2 +-
 grub-core/loader/multiboot_elfxx.c        |  12 +--
 grub-core/loader/multiboot_mbi2.c         |  16 +--
 grub-core/loader/xnu.c                    |  13 ++-
 grub-core/loader/xnu_resume.c             |   2 +-
 grub-core/mmap/mmap.c                     |   4 +-
 grub-core/net/bootp.c                     |   2 +-
 grub-core/net/dns.c                       |  19 ++--
 grub-core/net/net.c                       |   4 +-
 grub-core/net/tftp.c                      | 168 ++++++++++--------------------
 grub-core/normal/charset.c                |  20 ++--
 grub-core/normal/cmdline.c                |  28 +++--
 grub-core/normal/menu_entry.c             |  27 +++--
 grub-core/normal/menu_text.c              |   4 +-
 grub-core/normal/term.c                   |   4 +-
 grub-core/osdep/linux/getroot.c           |   6 +-
 grub-core/osdep/unix/config.c             |   2 +-
 grub-core/osdep/windows/getroot.c         |   2 +-
 grub-core/osdep/windows/hostdisk.c        |   4 +-
 grub-core/osdep/windows/init.c            |   2 +-
 grub-core/osdep/windows/platform.c        |   4 +-
 grub-core/osdep/windows/relpath.c         |   2 +-
 grub-core/partmap/gpt.c                   |   2 +-
 grub-core/partmap/msdos.c                 |   2 +-
 grub-core/script/argv.c                   |  16 ++-
 grub-core/script/execute.c                |   4 +-
 grub-core/script/function.c               |  16 ++-
 grub-core/script/lexer.c                  |  21 +++-
 grub-core/script/parser.y                 |   3 +-
 grub-core/script/yylex.l                  |   4 +-
 grub-core/term/terminfo.c                 |   9 +-
 grub-core/tests/fake_input.c              |   2 +-
 grub-core/tests/video_checksum.c          |   6 +-
 grub-core/video/bitmap.c                  |  25 +++--
 grub-core/video/capture.c                 |   2 +-
 grub-core/video/emu/sdl.c                 |   2 +-
 grub-core/video/i386/pc/vga.c             |   2 +-
 grub-core/video/readers/png.c             |  15 ++-
 include/grub/compiler.h                   |   8 ++
 include/grub/efi/api.h                    |  14 ++-
 include/grub/emu/misc.h                   |   1 +
 include/grub/loader.h                     |   1 +
 include/grub/mm.h                         |   6 ++
 include/grub/relocator.h                  |  29 ++++++
 include/grub/safemath.h                   |  37 +++++++
 include/grub/script_sh.h                  |   5 +-
 include/grub/unicode.h                    |   4 +-
 util/getroot.c                            |   2 +-
 util/grub-file.c                          |   2 +-
 util/grub-fstest.c                        |   4 +-
 util/grub-install-common.c                |   2 +-
 util/grub-install.c                       |   4 +-
 util/grub-mkimagexx.c                     |   6 +-
 util/grub-mkrescue.c                      |   4 +-
 util/grub-mkstandalone.c                  |   2 +-
 util/grub-pe2elf.c                        |  12 +--
 util/grub-probe.c                         |   4 +-
 139 files changed, 1168 insertions(+), 606 deletions(-)

Alexey Makhalov (7):
      gfxmenu: Fix double free in load_image()
      xnu: Fix double free in grub_xnu_devprop_add_property()
      tftp: Do not use priority queue
      relocator: Protect grub_relocator_alloc_chunk_addr() input args against integer underflow/overflow
      relocator: Protect grub_relocator_alloc_chunk_align() max_addr against integer underflow
      relocator: Fix grub_relocator_alloc_chunk_align() top memory allocation
      efi: Fix use-after-free in halt/reboot path

Chris Coulson (3):
      json: Avoid a double-free when parsing fails.
      script: Remove unused fields from grub_script_function struct
      script: Avoid a use-after-free when redefining a function during execution

Colin Watson (1):
      linux: Fix integer overflows in initrd size handling

Daniel Kiper (2):
      font: Do not load more than one NAME section
      efi/chainloader: Propagate errors from copy_file_path()

Konrad Rzeszutek Wilk (4):
      lzma: Make sure we don't dereference past array
      term: Fix overflow on user inputs
      udf: Fix memory leak
      multiboot2: Fix memory leak if grub_create_loader_cmdline() fails

Peter Jones (11):
      yylex: Make lexer fatal errors actually be fatal
      safemath: Add some arithmetic primitives that check for overflow
      calloc: Make sure we always have an overflow-checking calloc() available
      calloc: Use calloc() at most places
      malloc: Use overflow checking primitives where we do complex allocations
      iso9660: Don't leak memory on realloc() failures
      hfsplus: Fix two more overflows
      lvm: Fix two more potential data-dependent alloc overflows
      emu: Make grub_free(NULL) safe
      efi: Fix some malformed device path arithmetic errors
      loader/linux: Avoid overflow on initrd size calculation


