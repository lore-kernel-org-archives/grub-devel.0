Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A537DC25B76
	for <grub-devel@archiver.kernel.org>; Mon,  3 Jun 2024 09:04:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sE3aQ-0001Xg-Ok; Mon, 03 Jun 2024 05:02:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3aA-0001Ei-WC
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:23 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3a9-0005Rt-AL
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:22 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id F278C3F4C0
 for <grub-devel@gnu.org>; Mon,  3 Jun 2024 09:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717405338;
 bh=80WpAO/zKmruLF2lEqe9NjVJYpcuhTFfL5QxHxKAMiY=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=NYhRFo0uCxQWx6GUHvhOaIB5kCqfxGP7BttLg2DW4BCeOicAkhOO+YKQiF5Ehn6+e
 68hdUYE/AqoLcfRfbYYHfbBkzWmNly3TRS+b3MVsa2GSKVgoMfxmMwD7ehl8Y/xyYZ
 jSDBduWVWbj/jVWW02QXigl5movqdRLf+h1sWFXyNEjIilFodPR6DSn/v/iI0nincJ
 x5aFJQKTLsu4dO9qNmtH5PQZF8Ha/PSDRR64yh3Vc1B8CM0PiVLUskHVxMKRRZOImD
 l2RIBfyaZfujNIl8O3OOet57zRNixI2rhatzAPKfG5Fiio6BmBezWRs+24kd+E7oai
 LlEVu9SrqADdQ==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-35dcfb8ba61so2566560f8f.2
 for <grub-devel@gnu.org>; Mon, 03 Jun 2024 02:02:18 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717405338; x=1718010138;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=80WpAO/zKmruLF2lEqe9NjVJYpcuhTFfL5QxHxKAMiY=;
 b=a4Tof24kB4DKLiJhb62g3xgy3fonrqLnNTBcwKVVp9/WetUD0HlGbuzidvLD0ftivC
 Y+F5YbBiUZBSAxKUW3dOkd0XSBNRyy8V4TOUem/oZLB3ejvr9TO96Myeni9BR6g8z62h
 rCLct5cuGi1qX+mzZhhwMLZAUp7QtVZn4dMR2R4JMcrJpUkCtAUh64+s3TUzr0f/fmAR
 yehEJGHljemzk4/4KSvX8DuUX4AbtstnNrRAVErd95jfiD5wKqu+kx9t8y1oBQAqoZ9T
 +uHGvnur++ZHE5DGQiF2fRjGQQj3iz/ppGriTouar2rrrOycDxqmSHlMWtIHKO5wftK4
 hK9A==
X-Gm-Message-State: AOJu0Ywj44t+/E3PJma0+U/LPsjkHpJmfPgcKu3JnSpwYHn/hyjwo1Iz
 QGfMHvQsyMG8/GfcRISGHnf1VENd1HtENiL/dN1FQDIddwvD8A6t0Bjm1mEvS4+5FelUmLpmplh
 jwj8nbBzFSpkROa5FLpG7xMO0T2NumbM4mAxfDAoh7zimpvL5EoPtupJ3pnK2fQ1i1U6svYKnud
 I=
X-Received: by 2002:a5d:66c6:0:b0:354:de8e:b66b with SMTP id
 ffacd0b85a97d-35e0f325fecmr7319237f8f.52.1717405338014; 
 Mon, 03 Jun 2024 02:02:18 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHTF8zOjmL00Wj+xJaBqVa/lOlkUU2R3fceTkPUnH1r0iMzX5uMZXNgzLLBFt4FocLC6ATDvw==
X-Received: by 2002:a5d:66c6:0:b0:354:de8e:b66b with SMTP id
 ffacd0b85a97d-35e0f325fecmr7319223f8f.52.1717405337733; 
 Mon, 03 Jun 2024 02:02:17 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35dd062eda6sm8200933f8f.86.2024.06.03.02.02.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Jun 2024 02:02:17 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v3 07/10] nx: set the nx compatible flag in EFI grub images
Date: Mon,  3 Jun 2024 10:02:05 +0100
Message-Id: <20240603090208.337999-8-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240603090208.337999-1-mate.kukri@canonical.com>
References: <20240603090208.337999-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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

Rm9yIE5YLCB3ZSBuZWVkIHRoZSBncnViIGJpbmFyeSB0byBhbm5vdW5jZSB0aGF0IGl0IGlzIGNv
bXBhdGlibGUgd2l0aAp0aGUgTlggZmVhdHVyZS4gIFRoaXMgaW1wbGllcyB0aGF0IHdoZW4gbG9h
ZGluZyB0aGUgZXhlY3V0YWJsZSBncnViCmltYWdlLCBzZXZlcmFsIGF0dHJpYnV0ZXMgYXJlIHRy
dWU6CgotIHRoZSBiaW5hcnkgZG9lc24ndCBuZWVkIGFuIGV4ZWN1dGFibGUgc3RhY2sKLSB0aGUg
YmluYXJ5IGRvZXNuJ3QgbmVlZCBzZWN0aW9ucyB0byBiZSBib3RoIGV4ZWN1dGFibGUgYW5kIHdy
aXRhYmxlCi0gdGhlIGJpbmFyeSBrbm93cyBob3cgdG8gdXNlIHRoZSBFRkkgTWVtb3J5IEF0dHJp
YnV0ZXMgcHJvdG9jb2wgb24gY29kZQogIGl0IGlzIGxvYWRpbmcuCgpUaGlzIHBhdGNoCi0gYWRk
cyBhIGRlZmluaXRpb24gZm9yIHRoZSBQRSBETEwgQ2hhcmFjdGVyaXN0aWNzIGZsYWcgR1JVQl9Q
RTMyX05YX0NPTVBBVAotIGNoYW5nZXMgZ3J1Yi1ta2ltYWdlIHRvIHNldCB0aGF0IGZsYWcuCgpP
cmlnaW5hbC1BdXRob3I6IFBldGVyIEpvbmVzIDxwam9uZXNAcmVkaGF0LmNvbT4KU2lnbmVkLW9m
Zi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0KIGluY2x1ZGUv
Z3J1Yi9lZmkvcGUzMi5oIHwgMiArKwogdXRpbC9ta2ltYWdlLmMgICAgICAgICAgfCAxICsKIDIg
ZmlsZXMgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnVi
L2VmaS9wZTMyLmggYi9pbmNsdWRlL2dydWIvZWZpL3BlMzIuaAppbmRleCA0ZTZlOWQyNTQuLjk4
ODdlMTRiMiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2VmaS9wZTMyLmgKKysrIGIvaW5jbHVk
ZS9ncnViL2VmaS9wZTMyLmgKQEAgLTIzMSw2ICsyMzEsOCBAQCBzdHJ1Y3QgZ3J1Yl9wZTY0X29w
dGlvbmFsX2hlYWRlcgogCiAjZGVmaW5lIEdSVUJfUEUzMl9TVUJTWVNURU1fRUZJX0FQUExJQ0FU
SU9OCTEwCiAKKyNkZWZpbmUgR1JVQl9QRTMyX05YX0NPTVBBVAkweDAxMDAKKwogI2RlZmluZSBH
UlVCX1BFMzJfTlVNX0RBVEFfRElSRUNUT1JJRVMJMTYKIAogc3RydWN0IGdydWJfcGUzMl9zZWN0
aW9uX3RhYmxlCmRpZmYgLS1naXQgYS91dGlsL21raW1hZ2UuYyBiL3V0aWwvbWtpbWFnZS5jCmlu
ZGV4IDQyMzczODNhYy4uOWI0NzIwZTIxIDEwMDY0NAotLS0gYS91dGlsL21raW1hZ2UuYworKysg
Yi91dGlsL21raW1hZ2UuYwpAQCAtMTQwMyw2ICsxNDAzLDcgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVy
YXRlX2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKICNwcmFnbWEg
R0NDIGRpYWdub3N0aWMgcHVzaAogI3ByYWdtYSBHQ0MgZGlhZ25vc3RpYyBpZ25vcmVkICItV2Rh
bmdsaW5nLXBvaW50ZXIiCiAjZW5kaWYKKwlQRV9PSERSIChvMzIsIG82NCwgZGxsX2NoYXJhY3Rl
cmlzdGljcykgPSBncnViX2hvc3RfdG9fdGFyZ2V0MTYgKEdSVUJfUEUzMl9OWF9DT01QQVQpOwog
CVBFX09IRFIgKG8zMiwgbzY0LCBoZWFkZXJfc2l6ZSkgPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIg
KGhlYWRlcl9zaXplKTsKIAlQRV9PSERSIChvMzIsIG82NCwgZW50cnlfYWRkcikgPSBncnViX2hv
c3RfdG9fdGFyZ2V0MzIgKGxheW91dC5zdGFydF9hZGRyZXNzKTsKIAlQRV9PSERSIChvMzIsIG82
NCwgaW1hZ2VfYmFzZSkgPSAwOwotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
