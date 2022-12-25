Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p9LuS-0002u5-5k
	for mharc-grub-devel@gnu.org; Sun, 25 Dec 2022 02:59:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p9LuO-0002td-BZ
 for grub-devel@gnu.org; Sun, 25 Dec 2022 02:59:00 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1p9LuL-0001tS-6B
 for grub-devel@gnu.org; Sun, 25 Dec 2022 02:58:59 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 c8-20020a17090a4d0800b00225c3614161so5275531pjg.5
 for <grub-devel@gnu.org>; Sat, 24 Dec 2022 23:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=qfytaZczsIyZPkWlncLefiVw7EWh2jYKZ6NIHL0pSk0=;
 b=KPSzqfOKwsswWjgOwh2AyUwfO/sxlGuoHRhxJLF5JGUp5fAg6CtVOZ7D47dT/k5TBz
 gWx7quOiXxvCxLcRAKoEOHJ9f24dRfP3oj95R021xtbD3Mw/jlMR2BvLrwsMmGgrpd+Y
 qAgovP4qQ7GdKa/zm4k5RlzEpJG6R6iGIqqcezQRca57GU0T+g5O2lvaVQdxHJKY+0rd
 OeUNvjF5xSR3Sc4bE4hh9Z8noe2Uh715pQPcejeZmdM5yLdkog/lNYfG37Q9gLkBwI0r
 JI9pg/gYCbioVTbBs/fXKtHSLUgbZQrs7n2xYViSBVYWVPX7NDhb/OUJowQ/RHOHPudb
 bk9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=qfytaZczsIyZPkWlncLefiVw7EWh2jYKZ6NIHL0pSk0=;
 b=j5DwfEg5fStElKCHApWpv3E7j2Zt701MVkg3ao12DuvmCzJc17mDEbph8Bp27My2UB
 mKJIGGOOYxe5ex2AngAeHZWOrOPwFU7DYNks6vDPx+i88Dcg9nbBdSRAYwkt7Eeh0AYH
 wKFGVsqB7L6z5XnsVfDD+HsftNQsPAXLJf7iTLCvNhisERd96NdjtIqzwpg7Zvo6W0U+
 /XYcAnV2aMOdm9wa6HPocAHHFmLi96CLsHb0XRjDDy+iIJeC+IWlPO4u16daHAJVPBxJ
 jXd2QeJQBe4uyFoze967+U7ef+nOufxCmvr1D1BU4oVlY4agHD4qOiKJWq87V5IaZpWD
 06Vg==
X-Gm-Message-State: AFqh2kptve578PY8gSfEy8MMgQEh6PG/hGdv6V0rIebRGtMZGzO0WlvC
 2OoS4bp9p/t0q/S1SDFvN1V9hrFwV4XIDg==
X-Google-Smtp-Source: AMrXdXuKOSvawf8L+Tq7TIaaOvmElzzTIlil8KzhZEMfRM0y9gsbk9c52R6BvawbR3U7ubbGmsZPEQ==
X-Received: by 2002:a05:6a20:e686:b0:ac:b2a3:e39c with SMTP id
 mz6-20020a056a20e68600b000acb2a3e39cmr17599787pzb.62.1671955127058; 
 Sat, 24 Dec 2022 23:58:47 -0800 (PST)
Received: from localhost.localdomain
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 i68-20020a626d47000000b0056b4c5dde61sm5087326pfc.98.2022.12.24.23.58.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 24 Dec 2022 23:58:46 -0800 (PST)
From: Zhang Boyang <zhangboyang.id@gmail.com>
To: grub-devel@gnu.org
Cc: development@efficientek.com, rharwood@redhat.com, pete@akeo.ie,
 scdbackup@gmx.net, didier@slint.fr, dkiper@net-space.pl,
 Zhang Boyang <zhangboyang.id@gmail.com>
Subject: [RFC PATCH v4 0/1] kern/dl: Add module vermagic check
Date: Sun, 25 Dec 2022 15:57:36 +0800
Message-Id: <20221225075737.113953-1-zhangboyang.id@gmail.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pj1-x1035.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 25 Dec 2022 07:59:01 -0000

Hi,

This is the V4 of my patch.

V3 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00280.html

V2 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00234.html

V1 is at:
https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00213.html


[ TL;DR ]

1) V4 use a string like "2.11 x86_64-efi Zgmcauq40DxP78CHS2fvUf" as "vermagic", unlike V3 which only has PACKAGE_VERSION in version string.

2) Modules with mismatched vermagic will be always rejected if GRUB is locked down.

3) If GRUB is not locked down, unlike V3, the check is never enforced.

4) If GRUB is not locked down, and GRUB is built with "--without-vermagic", the warning about mismatchd modules is disabled. This option has no effect if GRUB is locked down.

5) For reproducible builds, the vermagic string can be overridden by "--with-vermagic=foobar".


[ Why use vermagic instead of PACKAGE_VERSION ]

PACKAGE_VERSION is not sufficient to make each individual build unique. For example, i386-efi and i386-pc shares same PACKAGE_VERSION but they should be considered different.

The vermagic approach adopted the idea of ephemeral key which can also be found in Linux kernel (suggested by Robbie), but it is much simpler. The vermagic string is uniquely generated by configure script in each run, formatted like "{version} {target}-{platform} {random}" (may be changed in future). The random part of vermagic is a string taken from a space lager than 2**128, so it can be considerd unique.

For reproducible builds, the vermagic string can be overridden by "--with-vermagic=foobar". It's recommended to include vendor, product, version of product, version of GRUB package in product repository, target of GRUB (e.g. i386, x86_64), platform of GRUB (e.g. pc, efi, emu) in that string.


[ Why this patch is useful, even for BIOS boot ]

Because it helps people diagnose broken (or improper) GRUB installations.

For example, if you google "452: out of range pointer", you will got a lot of results in 2022. I think the most of them are related to mismatched modules. However, these problem are often not properly diagnosed because they disappear magically, e.g. update whole system (which triggers grub reinstall). There are several people even suspect there are problems with their hard disk / BIOS. However, the root cause is 052e6068be62 ("mm: When adding a region, merge with region after as well as before") changed the layout of `struct grub_mm_region`, which is both used in main program and "relocator.mod", so the module reads the wrong field and crashes GRUB. Please note the commit did nothing wrong because there is no API/ABI compatibility guarantees in GRUB.

If there are warning messages about mismatched modules, user will easily notice there are problems with their GRUB installation.


[ Why not enforce this check to prevent crashes ]

As Glenn & Pete said, most mismatched modules isn't harmful. At most times, GRUB with mismatched modules can boot Linux happily, even if these modules come from another Linux distribution. This also enables user to fix his/her GRUB installation without using a boot/rescue disk, because the user can boot the existing Linux using the existing (but improperly installed) GRUB.


[ Why warning can be disabled ]

Some tools like Rufus relies on mismatched modules. Some advanced users also doesn't like redundant warnings for their existing known-to-work configurations.

However, it's highly unrecommended to disable this warning.


[ Why this patch is a prerequisite for external signed module support ]

Consider this scenario:

1) GRUB 2.XX is free of vulnerabilities

2) GRUB 2.YY is also free of vulnerabilities

3) So GRUB 2.XX shares same SBAT numbers with GRUB 2.YY, therefore SBAT can't help in vermagic check

4) If there is no vermagic check, it's possible to load GRUB 2.YY modules into GRUB 2.XX (and vice versa)

5) However, due to some changes in API or ABI, although unlikely, there is possibility that there are vulnerabilities when using GRUB 2.YY modules with GRUB 2.XX (and vice versa)

6) So we must enforce vermagic check to prevent this from happening


Best Regards,
Zhang Boyang


Zhang Boyang (1):
  kern/dl: Add module vermagic check

 config.h.in                   |  3 +++
 configure.ac                  | 24 +++++++++++++++++++++
 grub-core/genmod.sh.in        | 28 +++++++++++++++----------
 grub-core/kern/dl.c           | 39 +++++++++++++++++++++++++++++++++++
 util/grub-module-verifierXX.c | 10 +++++++++
 5 files changed, 93 insertions(+), 11 deletions(-)

-- 
2.30.2


