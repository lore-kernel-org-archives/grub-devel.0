Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37F79CD1297
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 07:14:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIiZv-0000Mb-9P; Tue, 11 Nov 2025 02:14:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIiZn-0000Ew-F6
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:14:03 -0500
Received: from mail-qt1-x836.google.com ([2607:f8b0:4864:20::836])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIiZl-0001V0-9g
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:14:02 -0500
Received: by mail-qt1-x836.google.com with SMTP id
 d75a77b69052e-4ed811820faso21522491cf.1
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 23:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762845240;
 x=1763450040; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Uba4zdarlZauuUi9UNWpRBAjdx11AtoroPnegLPAvvs=;
 b=Qm1YgmWGKnuVPz4D5bttyc6bvKq+DS6VdOUVtzsxnS2278g/WTWewpZgDaEtWjahhb
 l8sm/G+amFj7I1pHF41BS3wPVwM23klbrXYa0OYS8340WC3bap+BiA1Kmwdp1CvYoBc1
 08EuiM3wMWK7Mw8Xq9cuiV0CSzyXWzdWVJCRjPjvCu3Sw+1krYTfrL3Hd1FETh8DfwNR
 vAkpcUThhhXC3x4Ho/O968Ag9MO3ch4F3uUNZAO5It23eeC9os1ZlA+Piw+6R1O675lR
 GFBMMu6WQNNOVJQJFjgvE2yqo3XloEwKqeuXLzNJmxOAF6U2BS5iaajxXwtsw7BQEs9o
 XSWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762845240; x=1763450040;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Uba4zdarlZauuUi9UNWpRBAjdx11AtoroPnegLPAvvs=;
 b=lM924cWlRZ8muArHAfNOdGkTUW18exe+XfScj+9D+xomKgEA0XZi6sGrwJu9FBQnC3
 ARqvXC+vf5BQRBJUmhkx+hDj5ATByqi/aOb3kCW8uDWzO8cusE9m/7wiWaPGymHO56mo
 qzdUrqvDKCIddKcOIOh8OO8G1Q4a50sBnxNSQexTVx8xSvx6SrZ0HciM2OvSaTKsP/V3
 ME0NLBMcgsJyhNNfFs+DoozY5mI8tUidPLL5WTHHYMEwYD4e0f8XjvcUwJORrLDUCpeO
 ySKFst4NOhHAm16saYq6wpqc54NHDKEG/m0c6HwIITdToQvXWc85sYi/dszJpYg15loZ
 yE5Q==
X-Gm-Message-State: AOJu0Yx3uEXJkHTDk3flzIa2cpHM5o0ulanjEig4nN7qaDDc1LFmjwW/
 c5aAGoGL0t+YZDysa4q54HDkg4iHqv/MhHPDKmWkz+2dggJ/kNE3rxfzrvPuX1a89ZtjyUdrwHd
 PaGTq5Q==
X-Gm-Gg: ASbGnct9Xsdf2bjWekW/LPz8xQBi4otgRnue91kbZLFLBCVZUkgCblvsRaPICKndiU+
 IkopsazwHUbh5//V2C87mISPj1y9kJ5NnWGN0DCmesYRH+cE1FwK3DlO3IAmZSCCCgtVZvr/K8K
 bdEms98i0USYidcKDNEyeZtLe0bCx9vYVzY6qhgc6ch/qJ7fZGOPTbepyHpykil+5qakY/k8tdr
 nLesz14nhfdndNBXRpuSAfeZgtuUbecFht/7hYvDtBlKXdkyp01trtkQOmKlbcVarAmU+1rmVFJ
 3OswEaFlhExwzgvQe9p0TA4775KHGqB82KyUX4UJWuhU4efjYR5AimC85+apMSR/0+ymimdpAYK
 NAQZv1KQXjB/ldzu6VKY9TR7TMR2FMb+4TWbD99RW5NwdP/QX+QdNMJCpwdz2PRmcNKhphMALAk
 JLzJvLp2xVNiaWvyM+hAdH1X2fRUrsBf8wBuo=
X-Google-Smtp-Source: AGHT+IF6cU4/IOC2t8LCoA5Pstl3Mt96mLY8Pddx7OEA/yqSqluM9ydnumg1SSanyXong5RE8oncrQ==
X-Received: by 2002:ac8:5a4c:0:b0:4e5:6c5e:430a with SMTP id
 d75a77b69052e-4eda4fc3b5fmr141217421cf.64.1762845239977; 
 Mon, 10 Nov 2025 23:13:59 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4eda7116927sm58893401cf.13.2025.11.10.23.13.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 23:13:59 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 2/4] bootstrap: Migrate linguas.sh into bootstrap.conf
Date: Tue, 11 Nov 2025 01:13:27 -0600
Message-Id: <7ffeeb59590378b58ee51f8a0b043bbd4e0bca58.1762844371.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1762844371.git.development@efficientek.com>
References: <cover.1762844371.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::836;
 envelope-from=development@efficientek.com; helo=mail-qt1-x836.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Qm9vdHN0cmFwIGhhcyBpbmZydXN0cnVjdHVyZSBmb3IgZG93bmxvYWRpbmcvdXBkYXRpbmcgcHJv
amVjdCBwbyBmaWxlcwphbmQgZ2VuZXJhdGluZyB0aGUgTElOR1VBUyBmaWxlLiBJdCB1c2VzIHdn
ZXQgaW5zdGVhZCBvZiByc3luYywgYnV0CnByb3ZpZGVzIHRoZSBzYW1lIGZ1bmN0aW9uYWxpdHks
IG5hbWVseSB0aGF0IG9ubHkgcG8gZmlsZXMgdGhhdCBoYXZlIGEKbW9kaWZpY2F0aW9uIGRhdGUg
YmVmb3JlIHRoZSBjb3JyZXNwb25kaW5nIG9uZSBvbiB0aGUgc2VydmVyIHdpbGwgZ2V0CnJlZG93
bmxvYWRlZC4gQm9vdHN0cmFwIGNyZWF0ZXMgYSBwcmlzdGluZSBjb3B5IG9mIHRoZSBwbyBmaWxl
cyBpbgpwby8ucmVmZXJlbmNlLCBzbyB1cGRhdGUgLmdpdGlnbm9yZSB0byBpZ25vcmUgdGhhdCBk
aXJlY3RvcnkuCgpCb290c3RyYXAgYWxzbyBjcmVhdGVzIHRoZSBwby9MSU5HVUFTIGZpbGUsIGJ1
dCBpdCBkb2VzIG5vdCBrbm93IHRvIGFkZAppbiBHUlVCJ3MgYXV0b2dlbmVyYXRlZCBwbyBmaWxl
cy4gU28gbW92ZSB0aGF0IGNvZGUgZnJvbSBsaW5ndWFzLnNoIGludG8KdGhlIGJvb3RzdHJhcCBl
cGlsb2d1ZS4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZp
Y2llbnRlay5jb20+Ci0tLQogYm9vdHN0cmFwLmNvbmYgfCAyNCArKysrKysrKysrKysrKysrKyst
LS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxOCBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2Jvb3RzdHJhcC5jb25mIGIvYm9vdHN0cmFwLmNvbmYKaW5kZXggZTg5NDY2
NmZkMjUyLi43OWQ0MjQ4Yzg0YWEgMTAwNjQ0Ci0tLSBhL2Jvb3RzdHJhcC5jb25mCisrKyBiL2Jv
b3RzdHJhcC5jb25mCkBAIC02Myw4ICs2Myw2IEBAIGNoZWNrb3V0X29ubHlfZmlsZT0KIGNvcHk9
dHJ1ZQogdmNfaWdub3JlPQogCi1TS0lQX1BPPW4KLQogIyBCdWlsZCBwcmVyZXF1aXNpdGVzCiBi
dWlsZHJlcT0iXAogYXV0b2NvbmYgICAyLjY0CkBAIC0xMDksOSArMTA3LDIzIEBAIGJvb3RzdHJh
cF9wb3N0X2ltcG9ydF9ob29rICgpIHsKIGJvb3RzdHJhcF9lcGlsb2d1ZSAoKSB7CiAgIG12IElO
U1RBTEwuZ3J1YiBJTlNUQUxMCiAKLSAgIyBVcGRhdGUgdHJhbnNsYXRpb24gZmlsZXMgYW5kIGNy
ZWF0ZSBMSU5HVUFTIGZpbGUgdXNlZCB0byBkZXRlcm1pbmUKLSAgIyB0aGUgc2V0IG9mIGxhbmd1
YWdlcyB1c2VkIHRvIHRyYW5zbGF0ZS4KLSAgaWYgWyAieCRTS0lQX1BPIiA9ICJ4biIgXTsgdGhl
bgotICAgIC4vbGluZ3Vhcy5zaAorICBpZiBbICJ4JFNLSVBfUE8iID0gIngiIF07IHRoZW4KKyAg
ICAjIEdlbmVyYXRlIExJTkdVQVMgd2l0aCBhbGwgc3VwcG9ydGVkIGxhbmd1YWdlcy4gQm9vdHN0
cmFwIHdpbGwKKyAgICAjIGdlbmVyYXRlIGEgTElOR1VBUywgYnV0IGl0IHdpbGwgbm90IGNvbnRh
aW4gdGhlIGF1dG9nZW5lcmF0ZWQKKyAgICAjIGxhbmd1YWdlcy4KKyAgICBhdXRvZ2VuZXJhdGVk
PSJlbkBxdW90IGVuQGhlYnJldyBkZUBoZWJyZXcgZW5AY3lyaWxsaWMgZW5AZ3JlZWsgZW5AYXJh
YmljIGVuQHBpZ2xhdGluIGRlX0NIIgorCisgICAgZm9yIHggaW4gJGF1dG9nZW5lcmF0ZWQ7IGRv
CisgICAgICBybSAtZiAicG8vJHgucG8iOworICAgIGRvbmUKKworICAgICgKKyAgICAgICgKKyAg
ICAgICAgY2QgcG8gJiYgbHMgKi5wb3wgY3V0IC1kLiAtZjEKKyAgICAgICAgZm9yIHggaW4gJGF1
dG9nZW5lcmF0ZWQ7IGRvCisgICAgICAgICAgICBlY2hvICIkeCI7CisgICAgICAgIGRvbmUKKyAg
ICAgICkgfCBzb3J0IHwgdW5pcSB8IHhhcmdzCisgICAgKSA+cG8vTElOR1VBUwogICBmaQogfQot
LSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
