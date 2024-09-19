Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41F71CF395D
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 16:33:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srK4r-0002KP-Sl; Thu, 19 Sep 2024 12:32:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4o-00023X-Ab
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:18 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4m-0000Kb-LM
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:17 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 50DC340624
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 16:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1726763535;
 bh=1CoWxObjdLiyJgBDJOEJx0lEzCtFidJlAyLjoKB30oM=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=EEIEru96MXla6jetgQRIKFj3helMTaRgw5zyB6yQ3s5dx1N5JRyihXIkYb/B6JQKS
 UL6SnkgOsLTrfKZlmctaEkRZ6f8sAMcISi1/46/4RGN1BlIy3CFcyWulSMHzzNv1C2
 5BxIuOyKcY/NKurxLMMFj4BHdOgMY2r+0/U5zgs0iIprwcOUbkTVILUmf8lzIaQP61
 JgQ9ZZBQLWkHLOnDfhKPC80BYhHFiXoOBmWP9mJVQ5HQZDNvqb1Swml7P5yXxKo+5Q
 TI/OKogpA2CYTG7kxAxf6ZkiKuNv+/w9xrLabFBzbCHSWA9vM/0WGP7dnuAwPgByhu
 pBHJJLcrSNIUw==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-374c434b952so463975f8f.1
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 09:32:15 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726763532; x=1727368332;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1CoWxObjdLiyJgBDJOEJx0lEzCtFidJlAyLjoKB30oM=;
 b=KAp5s1d+QHfhM7+9lLdNeM5pxU1FO9OxTqL1Ccd/r/6Fo2jU62cnnTrnGfVST1hkEq
 Qd3u6Y4QSsjhaooe9bBLVmdj/ooiM7qrhXEKIpQ4nW/JvKBT2f9E2N2CjKpWTb6qUjBh
 gVYGMzlyi0iO0LURmJFJX5IOgVcZTVhNXMcxun0FnJOcp5wROPt0yqIKJ2ddYEkn1HmK
 M0xmPFbwX9btgyUzbBgustuIl8zDgSXcEtHArHELNMF0PMU3N9EW8nTm+zxqcbsV0GqL
 OuHZ5v9eLSaaM6NfZ54YIQ8iVGRkSYoTOuLT961HI4OWNPR0sLWbjP3OTDFc590NTc5l
 cjLw==
X-Gm-Message-State: AOJu0YyZ1YwJqyTBH87LgoEqubx3AxQqc/3JtQ6H6sFg8ovFpzH2apEv
 xxMD7i1xJkPGILVWB0wrhlbcu1b0Z0TkYAxc/sFwJUsQEoVVvb/aKwni1/9hV3E2d7S9e+hvLWc
 53/KWjV8Td/CMNtyNGqNhWlGY9ekpKcW7BcASjyecmK8Vx2HVVphN9qGvvxCh5a9G0GBT1VoD
X-Received: by 2002:a5d:4533:0:b0:368:31c7:19dd with SMTP id
 ffacd0b85a97d-378d61d5309mr13127095f8f.5.1726763532439; 
 Thu, 19 Sep 2024 09:32:12 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGSNyGYw1voDfnJqkRFoR2Tckdt00ZUuRf38ZkoAGlDqw3gi97OmYlwQ5mw1CWxup7LT0vmrw==
X-Received: by 2002:a5d:4533:0:b0:368:31c7:19dd with SMTP id
 ffacd0b85a97d-378d61d5309mr13127076f8f.5.1726763531987; 
 Thu, 19 Sep 2024 09:32:11 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37a4132cb1asm174192f8f.22.2024.09.19.09.32.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 09:32:11 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 07/10] nx: set the nx compatible flag in EFI GRUB images
Date: Thu, 19 Sep 2024 17:32:01 +0100
Message-Id: <20240919163204.210016-8-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240919163204.210016-1-mate.kukri@canonical.com>
References: <20240919163204.210016-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

Rm9yIE5YLCB3ZSBuZWVkIHRoZSBHUlVCIGJpbmFyeSB0byBhbm5vdW5jZSB0aGF0IGl0IGlzIGNv
bXBhdGlibGUgd2l0aAp0aGUgTlggZmVhdHVyZS4gIFRoaXMgaW1wbGllcyB0aGF0IHdoZW4gbG9h
ZGluZyB0aGUgZXhlY3V0YWJsZSBHUlVCCmltYWdlLCBzZXZlcmFsIGF0dHJpYnV0ZXMgYXJlIHRy
dWU6CgotIHRoZSBiaW5hcnkgZG9lc24ndCBuZWVkIGFuIGV4ZWN1dGFibGUgc3RhY2sKLSB0aGUg
YmluYXJ5IGRvZXNuJ3QgbmVlZCBzZWN0aW9ucyB0byBiZSBib3RoIGV4ZWN1dGFibGUgYW5kIHdy
aXRhYmxlCi0gdGhlIGJpbmFyeSBrbm93cyBob3cgdG8gdXNlIHRoZSBFRkkgTWVtb3J5IEF0dHJp
YnV0ZXMgcHJvdG9jb2wgb24gY29kZQogIGl0IGlzIGxvYWRpbmcuCgpUaGlzIHBhdGNoCi0gYWRk
cyBhIGRlZmluaXRpb24gZm9yIHRoZSBQRSBETEwgQ2hhcmFjdGVyaXN0aWNzIGZsYWcgR1JVQl9Q
RTMyX05YX0NPTVBBVAotIGNoYW5nZXMgZ3J1Yi1ta2ltYWdlIHRvIHNldCB0aGF0IGZsYWcuCgpT
aWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+ClNpZ25lZC1vZmYt
Ynk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRqZWVpbGVyc0BvcmFjbGUuY29tPgpTaWduZWQt
b2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+ClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGluY2x1ZGUvZ3J1
Yi9lZmkvcGUzMi5oIHwgMiArKwogdXRpbC9ta2ltYWdlLmMgICAgICAgICAgfCAxICsKIDIgZmls
ZXMgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2Vm
aS9wZTMyLmggYi9pbmNsdWRlL2dydWIvZWZpL3BlMzIuaAppbmRleCA0ZTZlOWQyNTQuLjk4ODdl
MTRiMiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2VmaS9wZTMyLmgKKysrIGIvaW5jbHVkZS9n
cnViL2VmaS9wZTMyLmgKQEAgLTIzMSw2ICsyMzEsOCBAQCBzdHJ1Y3QgZ3J1Yl9wZTY0X29wdGlv
bmFsX2hlYWRlcgogCiAjZGVmaW5lIEdSVUJfUEUzMl9TVUJTWVNURU1fRUZJX0FQUExJQ0FUSU9O
CTEwCiAKKyNkZWZpbmUgR1JVQl9QRTMyX05YX0NPTVBBVAkweDAxMDAKKwogI2RlZmluZSBHUlVC
X1BFMzJfTlVNX0RBVEFfRElSRUNUT1JJRVMJMTYKIAogc3RydWN0IGdydWJfcGUzMl9zZWN0aW9u
X3RhYmxlCmRpZmYgLS1naXQgYS91dGlsL21raW1hZ2UuYyBiL3V0aWwvbWtpbWFnZS5jCmluZGV4
IDhjNTY2MDgyNS4uODQ1ZTA4NGUwIDEwMDY0NAotLS0gYS91dGlsL21raW1hZ2UuYworKysgYi91
dGlsL21raW1hZ2UuYwpAQCAtMTQxNyw2ICsxNDE3LDcgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRl
X2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKICNwcmFnbWEgR0ND
IGRpYWdub3N0aWMgcHVzaAogI3ByYWdtYSBHQ0MgZGlhZ25vc3RpYyBpZ25vcmVkICItV2Rhbmds
aW5nLXBvaW50ZXIiCiAjZW5kaWYKKwlQRV9PSERSIChvMzIsIG82NCwgZGxsX2NoYXJhY3Rlcmlz
dGljcykgPSBncnViX2hvc3RfdG9fdGFyZ2V0MTYgKEdSVUJfUEUzMl9OWF9DT01QQVQpOwogCVBF
X09IRFIgKG8zMiwgbzY0LCBoZWFkZXJfc2l6ZSkgPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIgKGhl
YWRlcl9zaXplKTsKIAlQRV9PSERSIChvMzIsIG82NCwgZW50cnlfYWRkcikgPSBncnViX2hvc3Rf
dG9fdGFyZ2V0MzIgKGxheW91dC5zdGFydF9hZGRyZXNzKTsKIAlQRV9PSERSIChvMzIsIG82NCwg
aW1hZ2VfYmFzZSkgPSAwOwotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
