Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B4AEAC61D97
	for <grub-devel@archiver.kernel.org>; Wed, 22 Nov 2023 11:54:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r5lne-0008Mj-I8; Wed, 22 Nov 2023 06:53:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r5lnd-0008MJ-Gp
 for grub-devel@gnu.org; Wed, 22 Nov 2023 06:53:45 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1r5lnb-0001kE-GB
 for grub-devel@gnu.org; Wed, 22 Nov 2023 06:53:45 -0500
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 746863F62B
 for <grub-devel@gnu.org>; Wed, 22 Nov 2023 11:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1700654021;
 bh=gklf6SoSDEvA7hERMkU8Rk600D+m8Yadq8f210qRM3o=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=V9jP4Hhv1ouKc2PMoGz6vAnIVd9ITcdhlZdIGDJ914vIVlRbguShA7W3Djk9fPSdg
 wIJtS74aAIO2wqEVMAraD3YUnQekc6AtGA/UwYUpPAy83CiCG2nQYbdjcnG/wO7Z1Y
 sqfhzJzaK8QEDiZ0BDvG4vcyAs5v9WKk+/6lcofzI6r6RJ2TTjbx0wQvJVcKrCKvXX
 40l+5VSB0Msn3AHMNF82M8lMsVeXkaD4WAz2VLbh0Pk7wkKP9vjlVrFcMKE3sAbeEN
 lt5bL0mPZ4zKGO4WPVxMvWtfwKeDn2Qio10eiytdj3hNnrqrM8tid732VagX94C5d7
 ltJBrneqV1L9g==
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-2c52cbb64c9so61493511fa.1
 for <grub-devel@gnu.org>; Wed, 22 Nov 2023 03:53:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700654020; x=1701258820;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=gklf6SoSDEvA7hERMkU8Rk600D+m8Yadq8f210qRM3o=;
 b=tr9RkCqWTViDpWFhwSEAOyKp+gdmMVsQd3/wZIEHTtIHQ7uG5ldhsdPOsLiLntY/Q8
 H/g07mJ0pqGpg2AguAjGUULsqHl6KnX91JkDaIqIsmn+nBg7RuNcR1RYseqB7ovh8wsA
 brRYuZ3L5gaeGVm7szzOdzmhr84Kfn7FoDJLAEgsAGpywX6mCwqIFY5pvvXYk+eFc8bd
 wqsmtdHT2L9Tx/cuhK+TFx76jnPz/u6q6kjgBOz5iQ1ynucIbE+HDFr/NtZ3VvJxvDu5
 gW9CTlYheyQ/iECkGDsXBx4h3x1dHxyxKZkwJpNtrPmdFyWzvUEagZ2fHRRneNZZsrKE
 UQyQ==
X-Gm-Message-State: AOJu0YykGqMSw/T6giNg+Qxfxrrhw7werkvuSAZCyxNk6GuKHb5grU7q
 ZZ/Sm15dobUj81pMJiXcw/ImA5OdQtFOH2rqrtvwz/No/OKAp1yxsyBmo7FLoO95tV6rgCOsiH3
 ag51jQHrdS4CWCMks759Ds//wKFvhUElO8TtTY58=
X-Received: by 2002:ac2:52af:0:b0:500:d4d9:25b5 with SMTP id
 r15-20020ac252af000000b00500d4d925b5mr1407911lfm.56.1700654020230; 
 Wed, 22 Nov 2023 03:53:40 -0800 (PST)
X-Google-Smtp-Source: AGHT+IGVmAcI3Lyz0v/gBxRSE1DrxJc0cjGkLwwAjV67/NXaHCeUxeoj9diJSph1TOvcyNTNtBC2Rg==
X-Received: by 2002:ac2:52af:0:b0:500:d4d9:25b5 with SMTP id
 r15-20020ac252af000000b00500d4d925b5mr1407883lfm.56.1700654019816; 
 Wed, 22 Nov 2023 03:53:39 -0800 (PST)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::3547])
 by smtp.gmail.com with ESMTPSA id
 t20-20020a05600c451400b004060f0a0fdbsm1981953wmo.41.2023.11.22.03.53.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 22 Nov 2023 03:53:39 -0800 (PST)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>
Subject: [PATCH v3] grub-install: Delay copying files to {grubdir,
 platdir} after install_device was validated.
Date: Wed, 22 Nov 2023 11:53:13 +0000
Message-Id: <20231122115312.386730-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.058,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UHJldmlvdXNseSBncnViLWluc3RhbGwgY29waWVkIG1vZHVsZXMgdG8gZ3J1YmRpciBiZWZvcmUg
ZG9pbmcgYW55IHZhbGlkYXRpb24gb24KdGhlIGluc3RhbGxfZGV2aWNlLgoKV2hlbiBncnViLWlu
c3RhbGwgd2FzIGNhbGxlZCB3aXRoIGFuIGludmFsaWQgaW5zdGFsbF9kZXZpY2UsIG1vZHVsZXMK
d2VyZSBhbHJlYWR5IGNvcGllZCB0byAvYm9vdCBiZWZvcmUgaXQgZm91bmQgb3V0IGFuZCB3YXMg
Zm9yY2VkIHRvIHJlbHkKb24gYXRleGl0IHJvbGxiYWNrLgoKVGhpcyBwYXRjaCBkZWxheXMgY29w
eWluZyB0aGUgbW9kdWxlcyBhZnRlciBhdCBsZWFzdCBzb21lIGluc3RhbGxfZGV2aWNlCnZhbGlk
YXRpb24gd2FzIGRvbmUsIGFuZCB0aHVzIHJlZHVjZXMgcmVsaWFuY2Ugb24gc3VjY2Vzc2Z1bCBy
b2xsYmFjay4KClNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fub25pY2Fs
LmNvbT4KUmV2aWV3ZWQtYnk6IEp1bGlhbiBBbmRyZXMgS2xvZGUgPGp1bGlhbi5rbG9kZUBjYW5v
bmljYWwuY29tPgotLS0KIHV0aWwvZ3J1Yi1pbnN0YWxsLmMgfCAzOCArKysrKysrKysrKysrKysr
KysrKy0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyks
IDE4IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMgYi91dGls
L2dydWItaW5zdGFsbC5jCmluZGV4IDFhZDA0ZGIzNi4uODgzOGZiNjc3IDEwMDY0NAotLS0gYS91
dGlsL2dydWItaW5zdGFsbC5jCisrKyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKQEAgLTEyOTEsMTMg
KzEyOTEsNiBAQCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJndltdKQogCX0KICAgICB9CiAKLSAg
Z3J1Yl9pbnN0YWxsX2NvcHlfZmlsZXMgKGdydWJfaW5zdGFsbF9zb3VyY2VfZGlyZWN0b3J5LAot
CQkJICAgZ3J1YmRpciwgcGxhdGZvcm0pOwotCi0gIGNoYXIgKmVudmZpbGUgPSBncnViX3V0aWxf
cGF0aF9jb25jYXQgKDIsIGdydWJkaXIsICJncnViZW52Iik7Ci0gIGlmICghZ3J1Yl91dGlsX2lz
X3JlZ3VsYXIgKGVudmZpbGUpKQotICAgIGdydWJfdXRpbF9jcmVhdGVfZW52YmxrX2ZpbGUgKGVu
dmZpbGUpOwotCiAgIHNpemVfdCBuZGV2ID0gMDsKIAogICAvKiBXcml0ZSBkZXZpY2UgdG8gYSB2
YXJpYWJsZSBzbyB3ZSBkb24ndCBoYXZlIHRvIHRyYXZlcnNlIC9kZXYgZXZlcnkgdGltZS4gICov
CkBAIC0xMzg0LDE4ICsxMzc3LDcgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAkJ
ICAgICAgIHQpOwogICAgIGZyZWUgKHQpOwogICB9Ci0gIGxvYWRfY2ZnID0gZ3J1Yl91dGlsX3Bh
dGhfY29uY2F0ICgyLCBwbGF0ZGlyLAotCQkJCSAgImxvYWQuY2ZnIik7Ci0KLSAgZ3J1Yl91dGls
X3VubGluayAobG9hZF9jZmcpOwogCi0gIGlmIChkZWJ1Z19pbWFnZSAmJiBkZWJ1Z19pbWFnZVsw
XSkKLSAgICB7Ci0gICAgICBsb2FkX2NmZ19mID0gZ3J1Yl91dGlsX2ZvcGVuIChsb2FkX2NmZywg
IndiIik7Ci0gICAgICBoYXZlX2xvYWRfY2ZnID0gMTsKLSAgICAgIGZwcmludGYgKGxvYWRfY2Zn
X2YsICJzZXQgZGVidWc9JyVzJ1xuIiwKLQkgICAgICBkZWJ1Z19pbWFnZSk7Ci0gICAgfQogICBj
aGFyICpwcmVmaXhfZHJpdmUgPSBOVUxMOwogICBjaGFyICppbnN0YWxsX2RyaXZlID0gTlVMTDsK
IApAQCAtMTQxOSw2ICsxNDAxLDI2IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCiAJ
fQogICAgIH0KIAorICBsb2FkX2NmZyA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgcGxhdGRp
ciwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAibG9hZC5jZmciKTsKKworICBn
cnViX3V0aWxfdW5saW5rIChsb2FkX2NmZyk7CisKKyAgaWYgKGRlYnVnX2ltYWdlICYmIGRlYnVn
X2ltYWdlWzBdKQorICAgIHsKKyAgICAgIGxvYWRfY2ZnX2YgPSBncnViX3V0aWxfZm9wZW4gKGxv
YWRfY2ZnLCAid2IiKTsKKyAgICAgIGhhdmVfbG9hZF9jZmcgPSAxOworICAgICAgZnByaW50ZiAo
bG9hZF9jZmdfZiwgInNldCBkZWJ1Zz0nJXMnXG4iLAorICAgICAgICAgICAgICBkZWJ1Z19pbWFn
ZSk7CisgICAgfQorCisgIGdydWJfaW5zdGFsbF9jb3B5X2ZpbGVzIChncnViX2luc3RhbGxfc291
cmNlX2RpcmVjdG9yeSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJkaXIsIHBsYXRm
b3JtKTsKKworICBjaGFyICplbnZmaWxlID0gZ3J1Yl91dGlsX3BhdGhfY29uY2F0ICgyLCBncnVi
ZGlyLCAiZ3J1YmVudiIpOworICBpZiAoIWdydWJfdXRpbF9pc19yZWd1bGFyIChlbnZmaWxlKSkK
KyAgICBncnViX3V0aWxfY3JlYXRlX2VudmJsa19maWxlIChlbnZmaWxlKTsKKwogICBpZiAoIWhh
dmVfYWJzdHJhY3Rpb25zKQogICAgIHsKICAgICAgIGlmICgoZGlza19tb2R1bGUgJiYgZ3J1Yl9z
dHJjbXAgKGRpc2tfbW9kdWxlLCAiYmlvc2Rpc2siKSAhPSAwKQotLSAKMi4zOS4yCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
