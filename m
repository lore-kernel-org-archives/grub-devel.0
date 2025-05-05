Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D495C3ABB6
	for <grub-devel@archiver.kernel.org>; Mon,  5 May 2025 21:12:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uC36b-0002tB-H9; Mon, 05 May 2025 17:12:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uC36Z-0002sj-6Y
 for grub-devel@gnu.org; Mon, 05 May 2025 17:12:03 -0400
Received: from mail-yb1-xb32.google.com ([2607:f8b0:4864:20::b32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uC36X-0004vC-2u
 for grub-devel@gnu.org; Mon, 05 May 2025 17:12:02 -0400
Received: by mail-yb1-xb32.google.com with SMTP id
 3f1490d57ef6-e731a56e111so4120469276.1
 for <grub-devel@gnu.org>; Mon, 05 May 2025 14:12:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1746479519;
 x=1747084319; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=J6pcL+40UZiPKXc8MChUhHOryyqriiwEHGDX/1BG2YU=;
 b=Gmyo3jZlm1aC+3SJKiifj3Vu67WhGLU7mhZqEZtzq8U42UBxFdETnNhrT6ArzhmCZd
 cznDd2ncfj+7adVQymGXCHQ0liBZI24Evovm/t2LVA5qI7BVOa/syNYhvOkzqGdhHKTB
 6Fv1piXln7j4yRwTxLQonYC3BZXV2vLJxpamXrQQZzvkuZ8j/X46Ez3pIbQtQfGDWh15
 Dc7xo3+DTi+94RXf/TKw+0JRdgr/aVjW4bK9gxWiZgJcncIyIfLFtaT9nTKBtRXnoZtU
 aqchKYL/BAApdfxtqDGIDDoM3RKNL4YCwPohZ0k4uOPCIyduSy92lMd+eZbeXuPl+H67
 ddjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746479519; x=1747084319;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=J6pcL+40UZiPKXc8MChUhHOryyqriiwEHGDX/1BG2YU=;
 b=msMmvsM3h6BSyGmKFFQrsQY8XQHmQuXI/G7Ik/c4nMJVU07uhwckF1HUOfAM1y5WkS
 QdSOSYNhENzbDfwfonWKeX/sxIalwM6aKZi1z6Aat15gA7npMCi7ASityOu2GJlSXjxR
 EeZ2DyGameyEzzGxs/37H4j3h4dfEEdQL8U4GLtbn7Q2x0y0CVugd2qDO50nz8Je72uS
 /mMF/iyANvVRc+PwTQbEQYZKKDUit5bijSm86Jhxi8eFUutZwLa04MD69BsRHbOM1SCF
 qRq/3Jr19UVR95pPKeZ5+rm4a222ODBXWW/GtC5pg1QzW+5gyD+nzIeG0pD6EuL3uD0I
 vHHQ==
X-Gm-Message-State: AOJu0Yw6ZYTSSDruevqQLWB3P7p2+++UZfTwrypYBcWBIddji6/mY+OG
 opzwUu4F0uQtGC8EJZ4EcnCNBJIDq8/rcBzIGu0Dk7OlD0Ih/wbeX903Tu3pkCu3hprkr4bvZXA
 =
X-Gm-Gg: ASbGnctXuM3TB4PXKMR8BXl7tJ8HCwWCn6pqgmkJAXUO9Z7iWo7z4ZK2r+fIAm7V5sd
 j8dyoLa9WLBLe4yRlYSun/22qUiRCFuu/MuQWaU2WOanusiXDr+B3vUukIAT09ed/vJYHT0cZEi
 0XNZk/fuaomSP52rpI+tucujlQNIyILj1btORETBFq4hU3mJ3N2Fn9CYSCUK9Bi9SRrbPT8ssB+
 Z8R+ODqpSK16RQ54hKeMzoFrl2OYx46c2deipK63ujYa4O2YOZ2JJBt3j1hP5JBqkD7ejuFSCRM
 UrWaPRV+C1asd8pbJd0D2l0DcXfvILWKXzwFO5nm0+MlhO5cxCzldAj2v87H3A==
X-Google-Smtp-Source: AGHT+IEx+6OipM145tZrjBpYSNnYJ2zejgB5Pzb/xRlHJLZ3xKmyv8QMbgj1yHjY7WlurPQBHj3eqw==
X-Received: by 2002:a05:690c:247:b0:708:3abb:feec with SMTP id
 00721157ae682-708eaec4b86mr77168137b3.4.1746479519181; 
 Mon, 05 May 2025 14:11:59 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-708c4128c48sm23823727b3.50.2025.05.05.14.11.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 05 May 2025 14:11:58 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests: Disable gfxterm_menu and cmdline_cat tests
Date: Mon,  5 May 2025 16:11:36 -0500
Message-Id: <20250505211136.79633-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::b32;
 envelope-from=development@efficientek.com; helo=mail-yb1-xb32.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_FILL_THIS_FORM_SHORT=0.01 autolearn=ham autolearn_force=no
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

VGhvc2UgdGVzdHMgZmFpbCBkZXBlbmRpbmcgb24gdGhlIHZlcnNpb24gb2YgdW5pZm9udC4gQXMg
d2UgZG9uJ3QgZGlzdHJpYnV0ZQpvdXIgb3duIHVuaWZvbnQgaXQgZmFpbHMgZm9yIG1vc3QgdXNl
cnMuIERpc2FibGUgdGhlbSBzbyB0aGF0IHRoZXkgZG9uJ3QgbWFzawpyZWFsIGZhaWx1cmVzLiBU
aGV5IGNhbiBiZSByZWluc3RhdGVkIG9uY2Ugd2Ugc29sdmUgdW5pZm9udCBwcm9ibGVtLgoKU2ln
bmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4K
LS0tClRoaXMgaXMgbXkgdmVyc2lvbiBvZiBWbGFkaW1pcidzIHBhdGNoLCB3aGljaCBkb2VzIG5v
dCByZW1vdmUgdGhlIHRlc3Qgc291cmNlCmZpbGVzLiBJdCBjb21tZW50cyBvdXQgdGhlIGJ1aWxk
IHBhcnQgd2l0aCBhIGRlc2NyaXB0aW9uLCB3aGljaCBtYWtlcyBpdCBlYXNpZXIKdG8gcmUtZW5h
YmxlIHRoZSBidWlsZGluZy9ydW5uaW5nIG9mIHRoZXNlIHRlc3RzLiBJJ3ZlIGtlcHQgaGlzIG9y
aWdpbmFsIHBhdGNoCmRlc2NyaXB0aW9uLgoKR2xlbm4KLS0tCiBncnViLWNvcmUvTWFrZWZpbGUu
Y29yZS5kZWYgfCA0ICsrKysKIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykKCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUu
Y29yZS5kZWYKaW5kZXggNmQ0ZjY4Y2RlZDc0Li5iMzJhZDkxNDM0MmMgMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgorKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKQEAgLTIyNjYsNiArMjI2Niw5IEBAIG1vZHVsZSA9IHsKICAgY29tbW9uID0gdGVzdHMvdmlk
ZW90ZXN0X2NoZWNrc3VtLmM7CiB9OwogCisvKiBUaGVzZSB0ZXN0cyBmYWlsIGRlcGVuZGluZyBv
biB0aGUgdmVyc2lvbiBvZiB1bmlmb250LiBBcyB3ZSBkb24ndCBkaXN0cmlidXRlCisgKiBvdXIg
b3duIHVuaWZvbnQgaXQgZmFpbHMgZm9yIG1vc3QgdXNlcnMuIERpc2FibGUgdGhlbSBzbyB0aGF0
IHRoZXkgZG9uJ3QgbWFzaworICogcmVhbCBmYWlsdXJlcy4gVGhleSBjYW4gYmUgcmVpbnN0YXRl
ZCBvbmNlIHdlIHNvbHZlIHVuaWZvbnQgcHJvYmxlbS4KIG1vZHVsZSA9IHsKICAgbmFtZSA9IGdm
eHRlcm1fbWVudTsKICAgY29tbW9uID0gdGVzdHMvZ2Z4dGVybV9tZW51LmM7CkBAIC0yMjc1LDYg
KzIyNzgsNyBAQCBtb2R1bGUgPSB7CiAgIG5hbWUgPSBjbWRsaW5lX2NhdF90ZXN0OwogICBjb21t
b24gPSB0ZXN0cy9jbWRsaW5lX2NhdF90ZXN0LmM7CiB9OworICovCiAKIG1vZHVsZSA9IHsKICAg
bmFtZSA9IGJpdG1hcDsKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
