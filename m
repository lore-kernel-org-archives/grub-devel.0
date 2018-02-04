Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eiQGk-0007h3-Vw
	for mharc-grub-devel@gnu.org; Sun, 04 Feb 2018 14:48:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46966)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1eiQGi-0007fi-1x
	for grub-devel@gnu.org; Sun, 04 Feb 2018 14:48:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1eiQGg-00019u-Rt
	for grub-devel@gnu.org; Sun, 04 Feb 2018 14:48:04 -0500
Received: from mail-pl0-x241.google.com ([2607:f8b0:400e:c01::241]:37597)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1eiQGg-00019Y-L4
	for grub-devel@gnu.org; Sun, 04 Feb 2018 14:48:02 -0500
Received: by mail-pl0-x241.google.com with SMTP id ay8so10337510plb.4
	for <grub-devel@gnu.org>; Sun, 04 Feb 2018 11:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id;
	bh=XjWlhdHUFeJmDkcDYhpXpWjTa1sVFWnm2dSuLqNzjnw=;
	b=EqiILxbuJrowtUfbkSERAHvV6RLQu43WjEeJq1jvFHWlRJYVijEiyidKXVvj5HjbBU
	VldeuUH8RRtW6SMJEdKDM3yzmtzNt7ef/OeOdsIicbzke0GymQbvJV06jNXEMQBidipT
	UobXTy7/AA+jaqCVt8kgJRnY+ORlHcCuypo/5fuO4emt3YrmSnpeILPuYwzbKdYmEO0A
	AGIuARs+wuxsFso62TJIivDzRwyQsIDGZxSDZ++H/mRSKlvXaSdty/qdOmXsD/bLjD4X
	eqctK9IS6SQi8CKjwt32Bj+ji/YnSwCmmMGMRmaNp8jyMi48Qjn9folR/Ge2GZr11GtZ
	ww4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id;
	bh=XjWlhdHUFeJmDkcDYhpXpWjTa1sVFWnm2dSuLqNzjnw=;
	b=uakxGC24VRozVUOTCGuNzL4orRMDI7r/eMP6K5mvF6/ayYiabxh3oPTa3+H4LPXJqn
	J2x5ipCxRVDiX6Og4A43A4XQNR50STFAn22YTp0XleiO/LzR+SCy8USXR8DeB24e+KPk
	W2mkpOo+2vIUaGeuEBkrbQGmg7IpDhiURnQJO7X6XVVHqI1MQqCqfzY+n1NagXdZrA9d
	FqUKXFjp9xPce9ChTPB4YXMU3PDLBHaNHBxhweojjGQnFuVpCBaHrY3d8SnXoGafLzdc
	mMq0aRws7Bu0pzSnqmlK00SOK2rDvskbYzMuB4kTtcPByyzAc0PbDCY1AuMTVxlyq1oa
	Tz6Q==
X-Gm-Message-State: AKwxytdtnb6GFkhekBAlbodLLqmCoHe2MIPLfTB/jP3c34bOc290nPuU
	gFe21CVLTS/vG3BBWoks5Dxeeg==
X-Google-Smtp-Source: AH8x225QQPkTl7EudwZySvUVDOBYojpZPyyWxZoFijD6OqGvF5n4atrhxo335U4gQkHpP7tUUU4Gzg==
X-Received: by 2002:a17:902:820c:: with SMTP id
	x12-v6mr6315482pln.103.1517773680465; 
	Sun, 04 Feb 2018 11:48:00 -0800 (PST)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	v20sm13565736pfe.176.2018.02.04.11.47.58 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 04 Feb 2018 11:47:59 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V5 0/3] Add PARTUUID detection support
Date: Sun,  4 Feb 2018 11:47:34 -0800
Message-Id: <20180204194737.22662-1-nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::241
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
X-List-Received-Date: Sun, 04 Feb 2018 19:48:05 -0000

One new update for this patch series.  This update allows for the
partition UUID to be unconditionally passed via the kernel root=... boot
parameter.

I have tested this patch using a setup similar to the one described by
[1].  This could also be done by embedding the code inside the kernel
image.  However, updating the microcode via initramfs allows the
microcode to be updated independently of kernel updates.  However, there
doesn't seem to be any standard naming scheme for the microcode
initramfs, so I chose not to include that change in this patch set.

Thanks,
Nicholas Vinson

[1] https://wiki.gentoo.org/wiki/Intel_microcode#GRUB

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

Nicholas Vinson (3):
  Update grub_gpt_partentry; centralize guid prints
  Add PARTUUID detection support to grub-probe
  Update grub script template files

 docs/grub.texi               |  9 +++++
 grub-core/disk/ldm.c         |  2 +-
 grub-core/partmap/gpt.c      |  4 +--
 include/grub/gpt_partition.h |  8 ++---
 util/grub-install.c          |  2 +-
 util/grub-mkconfig.in        |  3 ++
 util/grub-probe.c            | 81 ++++++++++++++++++++++++++++++++++++--------
 util/grub.d/10_linux.in      | 12 +++++--
 8 files changed, 95 insertions(+), 26 deletions(-)

-- 
2.15.1


