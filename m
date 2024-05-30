Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DEF5C27C43
	for <grub-devel@archiver.kernel.org>; Thu, 30 May 2024 14:14:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sCgXR-0002UM-DP; Thu, 30 May 2024 10:13:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgXI-0002Bn-3E
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:45 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgXG-00025N-Hs
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:43 -0400
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 5E5F73F8E6
 for <grub-devel@gnu.org>; Thu, 30 May 2024 14:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717078417;
 bh=80WpAO/zKmruLF2lEqe9NjVJYpcuhTFfL5QxHxKAMiY=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=bghqToTXyvauzJ9xMC1j28ivl253zgKYfuvpLMM7RZmNvUD/neT98MEgkwMkuZ6me
 TnRRdiL9o+SCbLNOPgABJLMR1h/nht9KWEvdp7p+BCBGYRogEE6CCr9MXNWQDPmSjF
 r/hl5ySPjYZrfD6ZCXPUoEroEyhfkuBrigfyXk0mjIiJmQJPvLOsXjM5SHUcdVMfDC
 hcDOI8WNHJJS16EvVIWeAeRQwF0aRpfSLEdNR9KxdZP8wYVo0st10Fl6zVhO1/Q0ZJ
 QVng7dVyfxDLFLSFYZw854WuqpiN/kovnJk1YrOzWxZPoXNUxxgfFKd6FZ+c013XU6
 PRuDPkqIilABQ==
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-2ea7dd930e4so8062781fa.1
 for <grub-devel@gnu.org>; Thu, 30 May 2024 07:13:37 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717078416; x=1717683216;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=80WpAO/zKmruLF2lEqe9NjVJYpcuhTFfL5QxHxKAMiY=;
 b=da0SVseXsl+8EpGHdK9OcCV64Ag3y4lI22uFJwA0QDAF3/Lxy41EybSiz7biOKv3hE
 w39Ad6eUDgFyU599Y9R3hFQUGUaowTd5354y0kXP8hSxYIljpNcV1CFxxvszbl/K9qbQ
 u3+8z+qdvpKf4B0TmIgelR8jwzBezaQb6Qq37jOPdyY3oPJhte6pLwnoxYxv3zMna+Km
 8IFc8Ic9KP7PT1JqLmeokabP6q8RstQAV4VaX2sIY5MqvXcJW7dnNqfUnachhCTeRjL8
 go0YeP90jWn0sf59o5faNRZRNSil6F3AB/Hw1fSujnPVDOsZ1vJ5FH8eqYxfCxN8Mkuq
 S0xg==
X-Gm-Message-State: AOJu0YzeO6u3QIo39vpQrwfSKw/f3YGmgDD9XYUjuNs04BuKjPhafRC4
 6x15tj7+YFfRBIDJo/YiF2y5ej7o1UQAuPq5Yd3sXykTmW5tIZB8elv+PvNXx7dWQ4B5+ML5ENG
 Z3h2evpVi7JydFThqBHeQvvlxzpGYB0paAMnrEE1FbsfJq8n6J79mrzjd2RXASfnTZapR3xmapR
 U=
X-Received: by 2002:a05:651c:22a:b0:2e5:685a:cd24 with SMTP id
 38308e7fff4ca-2ea847b80f8mr12025931fa.6.1717078416619; 
 Thu, 30 May 2024 07:13:36 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGrO6C198/OG32Zin8JumGSAU7QqeFyZbzbs17p5qRVv8/5e94UOpNfCIWOuUvxi9s+8Khc5g==
X-Received: by 2002:a05:651c:22a:b0:2e5:685a:cd24 with SMTP id
 38308e7fff4ca-2ea847b80f8mr12025791fa.6.1717078416380; 
 Thu, 30 May 2024 07:13:36 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4212706c46fsm26284395e9.28.2024.05.30.07.13.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 May 2024 07:13:36 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2 07/10] nx: set the nx compatible flag in EFI grub images
Date: Thu, 30 May 2024 15:12:39 +0100
Message-Id: <20240530141241.369886-8-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240530141241.369886-1-mate.kukri@canonical.com>
References: <20240530141241.369886-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.085,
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
