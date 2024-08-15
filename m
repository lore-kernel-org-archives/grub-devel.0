Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 51378C3DA7F
	for <grub-devel@archiver.kernel.org>; Thu, 15 Aug 2024 09:52:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seX9V-0002E5-2u; Thu, 15 Aug 2024 05:52:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1seX9C-0001CD-Rh
 for grub-devel@gnu.org; Thu, 15 Aug 2024 05:51:59 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1seX9B-0000m8-3j
 for grub-devel@gnu.org; Thu, 15 Aug 2024 05:51:58 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 745564596D
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 09:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1723715508;
 bh=1CoWxObjdLiyJgBDJOEJx0lEzCtFidJlAyLjoKB30oM=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=YM4UVoI/PWWhNbaXUTW+WWoYwW2Ma42KxZku/8SMkrey1VPaWwYcZysB8p6NCK38r
 uC8F4RqGDhVrKR9QaToL7ReSrv+QdWDntZ8YjFMmrBtX1JfPPf6FjcXCXyObcS7Flp
 rm2kW5EsW7ZQOB8zIDX77ROZzGF4Wti3wM5W2RjbGjtAfxFYe59ZAPx8N/5mg57/P/
 afnttzooj6Lcx9Gc2fA/LWl2vlN6IB3Zxip0QO/cDIdYHLW5D+yzEl2Gwl2DmeXuSe
 J8bgbXo03ouJ/8lkhI3llm52WqF0rr6nmeLKfmp2ze/f4EdQ8ONXA4Cgszf2aTk7EV
 K9KyeQQCGFqwQ==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-3718ce3f6bdso176371f8f.2
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 02:51:48 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723715507; x=1724320307;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1CoWxObjdLiyJgBDJOEJx0lEzCtFidJlAyLjoKB30oM=;
 b=EEJQ1M31NG3FL+VGjgrBVNnfzFqIsIOf0BO5CwW22CBJ9CKDgqM65qSm6jvDbjRCU2
 GJsnVGgz27XEV+pWwK6kQo61bdRZS0NRYbzlUuD5pX9TNEl94sM3RriEuT7tkYpmVbqy
 YiNYhp0EXUMRO5ACBJ3o7RKeRONw4twT09JmBFsz2SlI0zOYyHWYpObBS4fRo1MWZYzH
 GW+mPWdqBeOhFRrlghZpqiLIs3Xc+AQOWnKCSw/YW/6HTm2Kp9FaTvpqpxSG5EL28PLV
 tHBJXXXEmsOgY17yFT4+yYv+G+JXJf+bTi0cSejsLP/YDx9FH+8q5dwnlBiQ/Fds/OMd
 bOWA==
X-Gm-Message-State: AOJu0YwNuGTBocNMxmN9hVC9LBnCNXALu8q2wZuXjOWDd1/kNHbMESqy
 g28Y26hNMXbdsMYiA8Sn4CCMAjjuqAOWtrubk/GXs6w9bqZiFerzvwJVHglgXdyUOrt7ckdu1/y
 fEVo+ZAE7hxLBmunkADT4Amo+IjZTI/GC0z3yX2WBxGCiyLSNb5L6bLoVkzgjPkHCCteDgzOU
X-Received: by 2002:adf:e707:0:b0:371:8dd3:27c8 with SMTP id
 ffacd0b85a97d-3718dd328d5mr531772f8f.23.1723715507473; 
 Thu, 15 Aug 2024 02:51:47 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEx5nAwGG62Pkc7Qma9Ag0WQOTW2h15qeYAMd4RKMYI5a2SRn/M6Rw+8kaIpEhpBjepDGZtSA==
X-Received: by 2002:adf:e707:0:b0:371:8dd3:27c8 with SMTP id
 ffacd0b85a97d-3718dd328d5mr531759f8f.23.1723715507058; 
 Thu, 15 Aug 2024 02:51:47 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-429ded71ef0sm43314075e9.36.2024.08.15.02.51.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Aug 2024 02:51:46 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v5 07/10] nx: set the nx compatible flag in EFI GRUB images
Date: Thu, 15 Aug 2024 10:51:32 +0100
Message-Id: <20240815095135.185868-8-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240815095135.185868-1-mate.kukri@canonical.com>
References: <20240815095135.185868-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.135,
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
