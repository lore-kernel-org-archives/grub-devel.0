Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1llg0i-0003K3-4C
	for mharc-grub-devel@gnu.org; Tue, 25 May 2021 18:58:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52938)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1llg0b-00036e-2U
 for grub-devel@gnu.org; Tue, 25 May 2021 18:58:45 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b]:33611)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1llg0Y-0004yz-QJ
 for grub-devel@gnu.org; Tue, 25 May 2021 18:58:44 -0400
Received: by mail-wr1-x42b.google.com with SMTP id n2so33955999wrm.0
 for <grub-devel@gnu.org>; Tue, 25 May 2021 15:58:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
 h=mime-version:from:date:message-id:subject:to;
 bh=VPD8zmA2kftWF2JA1oj7nBn9x8lOamF4RWYvNO3rZSE=;
 b=Lod2nRcFxFo/mRA1UV73HZbYtjQdpF5t0QeJ+0z95v5wloo9L679K+pkY8MK/y1Mku
 2koWN5cZIx5tHYQ4xs4Q955AzQYlP6R0fH9oJz2Qc0hZ3jCNAsbk2RnnnGJH+QQQ1RmF
 0KCn2V2Rka5AGXGKdBbj6xgh5eelXMnZWD7T8QwQefY7v54+eME5hxu5QZnV/Q5Q3/+A
 2hvQD1z86ltYxIKCcAICOtfx5LSg2OzVOMLYdzjSeqo3vlePfQ3YJhHlLyUoBZbMgtP2
 BdnRr3uxUGrXhHpdnhb+JCbgl12MBpaZVpHaiVNf6amb3sS9B8V5VZzzgFBKMY2D4qnt
 uleg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=VPD8zmA2kftWF2JA1oj7nBn9x8lOamF4RWYvNO3rZSE=;
 b=j7o+WRrRfJ+zBlPK7KFo7idgHFt8N/GYazkQdhpJHDn3iuzxyETk7SlWBd4r3C/VQY
 UhaIjznd0rn8buVoAxRY2QRDOf61/n4Sv0eQHJUJia5Cz9Fqd/ei7P5Vo2bHHjamIELz
 NblX4T0aM7lEnjbcLq2LJm2ytJXVn3v6VCySoxNuqqVPhvZ/Pkrsy7gRvlMFH/T0Fq0h
 azj58MbLIiJmPLkNF0b4jdDcX9HOY5ZVyUOG4jDfVGekD1HlOGyLb/kwd66MWHimelpk
 9LCapKeBtod7Wqr2Xw+yZE/57JoBL3sP4+b8Y952Mur/0SPhMFWWBykrN/c14nVzeGFl
 qQkA==
X-Gm-Message-State: AOAM532PaY8wiMZ8n6ECI6gWerS0/A9NS0IoLUMux1sm6VK2xEDlo03P
 Os3T9AWRuZvg8PxjhuyawpgC/NN+wTmsPgVRU+/5SnLm0m3fSg==
X-Google-Smtp-Source: ABdhPJxdChZ7KWPa5U1u+tD9RQWvAOpeX3864/pyhaveWAPjgdIVa7SXWNnDyLvHG2GRHUVVOa6jpXrnQjMShow4o9w=
X-Received: by 2002:a5d:6248:: with SMTP id m8mr29696884wrv.42.1621983519571; 
 Tue, 25 May 2021 15:58:39 -0700 (PDT)
MIME-Version: 1.0
From: Chris Murphy <lists@colorremedies.com>
Date: Tue, 25 May 2021 16:58:23 -0600
Message-ID: <CAJCQCtRkJ+LJB2CMg=meqn4jsV08wWPwf26DtBFAvOFcGYfH5A@mail.gmail.com>
Subject: RFC: A partition for grubenv, etc.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=chris@colorremedies.com; helo=mail-wr1-x42b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 25 May 2021 22:58:45 -0000

Hi,

It's not possible for GRUB pre-boot environment to write to grubenv
when it's on Btrfs, ZFS, LVM, mdadm raid, or LUKS. Also, at least XFS
upstream is super skeptical of anything except kernel code making any
kind of modification inside the file system region, and I suspect it's
the same concern with ext4 developers too. While there are file system
specific locations for bootloader usage, they're all different and
quite small. XFS has none. ext4 has 512 bytes. Btrfs has maybe 1 or 2
MiB, ZFS (?), mdadm (?) and LVM (?).

Proposal: A new partition type for MBR and GPT, functionally a
replacement for the BIOS Boot partition, but it would be a partition
owned by the bootloader for whatever it wants to use it for. It'd be
up to the bootloader to figure out how to segment it for bootloader
and environmental portions. We definitely need both MBR and GPT
partition types, it should be a partition exclusively reserved for the
bootloader. This effectively deprecates the use of the MBR gap, and
BIOS Boot partition types, and further it deprecates the use of file
systems (all of them, for consistency sake) for the use of grubenv.

Variation: Keep BIOS Boot and repurpose it to include grubenv, while
also specifying an MBR type code for its equivalent.


Use case: For example, Fedora has a "hidden grub menu" feature where
by a variable in grubenv is reset (written to) by grub pre-boot. And
then a systemd unit changes that variable to indicate a successful
boot once some time and/or tests have been met. If grubenv indicates
successful boot, the next boot's grub menu is hidden. If it wasn't
successful the next boot's grub menu is displayed. It's only possible
to achieve this with some reliable bidirectional way of communicating
between the preboot and booted environments, which is the point of
grubenv, but it can't work much of the time due to the above
limitations.

-- 
Chris Murphy

