Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f0hmE-0007Si-M8
	for mharc-grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43584)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f0hmB-0007S7-Um
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f0hmA-0005nW-Qu
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:07 -0400
Received: from mail-io0-x242.google.com ([2607:f8b0:4001:c06::242]:35336)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f0hmA-0005n0-L2
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:06 -0400
Received: by mail-io0-x242.google.com with SMTP id e7so26124948iof.2
	for <grub-devel@gnu.org>; Mon, 26 Mar 2018 23:08:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id;
	bh=mSE0aXoeHZUmG7yAFDoOZeK2ldepGZZdN8INoEra2VU=;
	b=vcu+ggk8TlgssN5nXQKSvlAxsZp2K1BtOeWsyt3c2HGvfKhp+Hj1Zg+XIdPZY9IBfS
	Nsfs+6QvWwz5t7c38Ftx4Jg4EHD2ltjxRkm5KCeKTx9vEyviM3gbBbisoGEwUTRH7XNE
	ToBu8QRjRxEnPpzbfeUh3QGPzLQxfW/z6cEGF5VTRFEpRwnCaKD/X40j8O/hvORFiJ/s
	ptRNONpTejRyKeAsVT6EHvt0I6XW167Hh3VOg6lw2ESvmODYSrkGhz00NqYNM9iXgfj8
	G+2NxECg6c4T9qjyv1Y4U38QsE96PiA955KsJTkkSFey/ZptXk8UDsFfpeQ1oTmwM47d
	WllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id;
	bh=mSE0aXoeHZUmG7yAFDoOZeK2ldepGZZdN8INoEra2VU=;
	b=CjwJfkHNJgXzkluXhEm91VZ+WAY/UqL852fgDucDQk3Y535n3nzcoOjTpburVuYlVL
	ypJDyRqqtXtM2QYpBFRFZsLz6A7BXqXgMiEFFO2M0p1duxs9/JIKOYIi67cwAhB8OwO7
	hxxl21RtKEEBeFP6wwDF1yQX5xyLj7/YtPN5YRaEOVGYuWJcPZ6kKfFmDmjYfo/ca5e8
	HOpaQ65hlVg48Ng51q84QbC4lO++zDbRyGLPRVqCWY9XTSpzbrYokPJ9+sebeoQbBRkx
	0rS0KHV65lg4pQbo237A0jne69dwknVmZbTrECk6elkL20R/4sdgruVM+DyWeZVyUrK4
	YBhg==
X-Gm-Message-State: AElRT7Efez7KI+f1VkqbsMp+BzS/DjOOfXRlKQtlYLV4z1ry1FTKVYxr
	m241vwS3PWbL3KhSbnuPI5ZpNQ==
X-Google-Smtp-Source: AIpwx4/VdT4V8mLtddI1B/y8NfEySaz/26Ym6as3gACU1jGazX9cyVesttZHOTxAMTQdqEee4a4SPw==
X-Received: by 10.107.200.204 with SMTP id y195mr2882233iof.252.1522130885189; 
	Mon, 26 Mar 2018 23:08:05 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	t24sm275493iob.41.2018.03.26.23.08.03 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 26 Mar 2018 23:08:04 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V7 0/4] Add PARTUUID detection support
Date: Mon, 26 Mar 2018 23:07:55 -0700
Message-Id: <cover.1522128915.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.3
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::242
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
X-List-Received-Date: Tue, 27 Mar 2018 06:08:09 -0000

Changes from Patch v6:
    - Corrected spelling and grammatical errors in description text for
      GRUB_ENABLE_LINUX_PARTUUID
    - Moved disk->partition save & restore logic to beginning and end of
      probe_partuuid()
    - Fixed formatting errors in probe_partuuid

Changes from Patch v5:
    - Added sign-off by lines
    - Fixed formatting errors found by Daniel Kiper

Changes from Patch v4:
    - Updated grub.texi to reflect new behavior for
      GRUB_ENABLE_LINUX_PARTUUID

    - Updated 10_linux.in logic to favor the PARTUUID when
      GRUB_ENABLE_LINUX_PARTUUID is enabled and GRUB_DISABLE_LINUX_UUID
      is disabled.

Changes from Patch v3:
    - Removed flex-2.6.3 compatibility patch

    - Removed Steve Kenton's patch

Changes from Patch v2:
    - Added flex-2.6.3 compatibility patch

    - Fixed a GPT partition read error

    - Added Steve Kenton's patch

    - Changed struct grub_part_gpt_type name to struct
      grub_part_gpt_part_guid

    - Changed grub_part_gpt_type_t typedef name to grub_part_gpt_guid_t

    - Added sprint_gpt_guid to Steve Kenton's patch

    - Updated v1 and Steve Kenton's patch to use similar methods when
      reading partition GUIDs.

Changes from Patch v1:
    - Added GRUB_ENABLE_LINUX_PARTUUID variable description to grub.texi

    - Removed added gpt_part_guid copy logic from
      grub_gpt_partition_map_iterate()

    - Removed added NT disk signature copy logic from
      grub_partition_msdos_iterate()

    - Removed modifications to partition number increment logic

    - Removed added guid union definition.

    - Added GRUB_ENABLE_LINUX_PARTUUID to grub-mkconfig.in export list

    - Moved PRINT_GPT_PARTTYPE printing logic to print_gpt_guid()
      function in grub-probe.c

    - Updated PRINT_GPT_PARTTYPE case to call print_gpt_guid() function
      in grub-probe.c.

    - Created probe_partuuid() function in grub-probe.c

    - Updated print == PRINT_PARTUUID check logic in probe() to call
      probe_partuuid().

    - Updated UUID logic in 10_linux.in to enable root=PARTUUID feature
      only if GRUB_DISABLE_LINUX_UUID is not set to true,
      and GRUB_DEVICE_PARTUUID is not empty, GRUB_ENABLE_LINUX_PARTUUID
      is set to true.

Hello,

This is a request to add PARTUUID detection support grub-probe for MBR
and GPT partition schemes.  The Linux kernel supports mounting the root
filesystem by Linux device name or by the Partition [GU]UID.  GRUB's
mkconfig, however, currently only supports specifying the rootfs in the
kernel command-line by Linux device name unless an initramfs is also
present.  When an initramfs is present GRUB's mkconfig will set the
kernel's root parameter value to either the Linux device name or to the
filesystem [GU]UID.

Therefore, the only way to protect a Linux system from failing to boot
when its Linux storage device names change is to either manually edit
grub.cfg or /etc/default/grub and append root=PARTUUID=xxx to the
command-line or create an initramfs that understands how to mount
devices by filesystem [G]UID and let grub-mkconfig pass the filesystem
[GU]UID to the initramfs.

The goal of this patch set is to enable root=PARTUUID=xxx support in
grub-mkconfig, so that users don't have to manually edit
/etc/default/grub or grub.cfg, or create an initramfs for the sole
purpose of having a robust bootloader configuration for Linux.

Thanks,
Nicholas Vinson

Nicholas Vinson (4):
  Centralize guid prints
  Update grub_gpt_partentry
  Add PARTUUID detection support to grub-probe
  Update grub script template files

 docs/grub.texi               |  9 +++++
 grub-core/disk/ldm.c         |  2 +-
 grub-core/partmap/gpt.c      |  4 +--
 include/grub/gpt_partition.h |  8 ++---
 util/grub-install.c          |  2 +-
 util/grub-mkconfig.in        |  3 ++
 util/grub-probe.c            | 78 +++++++++++++++++++++++++++++++++++---------
 util/grub.d/10_linux.in      | 12 +++++--
 8 files changed, 92 insertions(+), 26 deletions(-)

-- 
2.16.3


