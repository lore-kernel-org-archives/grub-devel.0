Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jcph3-0007nG-8j
	for mharc-grub-devel@gnu.org; Sun, 24 May 2020 08:25:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35342)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ionic@ionic.de>) id 1jcpgz-0007il-A0
 for grub-devel@gnu.org; Sun, 24 May 2020 08:25:25 -0400
Received: from ionic.de ([87.98.244.45]:32955 helo=mail.ionic.de)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <ionic@ionic.de>) id 1jcpgx-0004jv-TE
 for grub-devel@gnu.org; Sun, 24 May 2020 08:25:25 -0400
Received: from apgunner.local.home.ionic.de (home.ionic.de [217.92.117.31])
 by mail.ionic.de (Postfix) with ESMTPSA id B66FA4F00086
 for <grub-devel@gnu.org>; Sun, 24 May 2020 12:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=ionic.de; s=default;
 t=1590323121; bh=9VEtiM5WaosKQre+zV2iSHntdncxFvNjeK1aQvpzDlg=;
 h=From:To:Subject:Date:From;
 b=ob71rGMtj2de1PPxywZbkE9kw4JvuRx9ICS1+wih3GW/Yt2y54iWUJj3FTgaChchd
 VlLufbPxdfo6t+iH3O40unxoIDulhsPamlmN3PkOy1CBVm3x82ZqvCt969gxhdKa+0
 6X+MzdNqMmn2EEA9N1meBDRfAYcxcjsCMwC//cog=
From: Mihai Moldovan <ionic@ionic.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 0/7] support >512b sector disks with old/buggy firmware
Date: Sun, 24 May 2020 14:25:10 +0200
Message-Id: <20200524122517.5010-1-ionic@ionic.de>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=87.98.244.45; envelope-from=ionic@ionic.de;
 helo=mail.ionic.de
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/24 07:43:16
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Sun, 24 May 2020 12:25:25 -0000

This is a patch series enabling successful boots on machines with
old/buggy system firmware that always assumes that hardware is using
512-bytes sectors, but more modern disks (e.g., 4Kn disks).

I will not get into the details in that cover letter, since the commits
themselves are supposed to be verbosely explaining what has been done
and why exactly, including proper comments within the code,  but I will
give a short summary of the user-visible features:
  - it works for me (yay!)
  - only x86 is supported, the SPARC core.img writing code is so
    different and weird that was I not able to merge the changes to
    both platforms (and OFW probably does not suffer from these
    problems anyway)
  - as a drive-by fix, stop allocating RS codes space on SPARC which
    cannot use it
  - adds disk sector size autodetection in the biosdisk module
  - adds a new, documented command line option --emu-512b that spaces
    out core.img in such a way that these buggy machines can read it
    correctly and enables the former mentioned disk sector size
    autodetection
  - as another drive-by fix, make the diskfilter debug output more
    usable.

This stuff is not perfect and it likely also cannot be:
  - the disk sector size autodetection relies on content being
    *different* in the first two sectors of a disk, so it will fail to
    detect the sector size if, for example, the disk is empty
  - the last few sectors on a disk will not be readable if the system
    firmware is not very lenient.

Lastly, most of this stuff is opt-in. Users will need to explicitly
pass the new --emu-512b option to grub-install to get the new behavior.
This will also automatically set the biosdisk_autodetect_sector_size
environment variable in core.img's embedded config file. The
environment variable seems to stick after loading the actual (menu)
config file.

V2:
  - unbreak SPARC due to a very, very, very stupid typo
  - fix a few typos in GPT code comments.


Mihai Moldovan (7):
  biosdisk: autodetect hardware sector size (opt-in)
  biosdisk: restore LBA mode after read/write failures
  setup: add support for native sector addressing w/ 512-bytes lengths
  grub-install: hook up --emu-512b to sector size autodetection in
    biosdisk
  docs/grub: document --emu-512b install option
  diskfilter: write out currently scanned partition
  gpt: respect native sector size if set/detected

 docs/grub.texi                    |  15 +
 grub-core/disk/diskfilter.c       |  54 ++-
 grub-core/disk/i386/pc/biosdisk.c | 642 +++++++++++++++++++++++++++++-
 grub-core/disk/ldm.c              |  10 +-
 grub-core/fs/btrfs.c              |   9 +-
 grub-core/fs/zfs/zfs.c            |   9 +-
 grub-core/partmap/gpt.c           |  79 +++-
 grub-core/partmap/msdos.c         |  30 +-
 include/grub/emu/hostdisk.h       |   3 +-
 include/grub/fs.h                 |   3 +-
 include/grub/i386/pc/biosdisk.h   |   3 +
 include/grub/partition.h          |   3 +-
 include/grub/util/install.h       |   4 +-
 util/grub-install.c               |  44 +-
 util/grub-setup.c                 |  10 +-
 util/setup.c                      | 349 ++++++++++++++--
 16 files changed, 1204 insertions(+), 63 deletions(-)

-- 
2.25.1


