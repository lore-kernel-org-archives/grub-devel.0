Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C432BCED62A
	for <grub-devel@archiver.kernel.org>; Wed,  9 Oct 2024 08:17:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syRsk-00007R-Uv; Wed, 09 Oct 2024 04:17:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsY-00005d-LG
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:17:06 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsW-000764-PK
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:17:06 -0400
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 7F53D3F1F4
 for <grub-devel@gnu.org>; Wed,  9 Oct 2024 08:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728461816;
 bh=1CoWxObjdLiyJgBDJOEJx0lEzCtFidJlAyLjoKB30oM=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=N1yuxtvZ1nZAi3nikaQo7cNOXPChVDwQT2QhlMXqInTMVYSI1leP4+/ldAfKIC3sd
 5LQgvbz/Sn76SzpacuCaVBS5feeLTO3hwWpM0lqJ7iGBG1shWqRjcho0KNyTNeSoLj
 0QHq/7Ecr0JQQo1JnBmQI1r9YO3eVKUPcG7Gtitq1k9INP8sW8FIH2csOk3UXENial
 Ah+vctvgFA6wr9bw1nrEyKBIhDpTnS6+G64iUcMLhG5/OxGV9I9SLlXSCxxvnBJjYg
 i4S41kOXzalnUVFIV1QeyOjZhVAxVwmH52kCYQZWeeZb9qA1fBp984HLWzcSeSnRuQ
 ilclSQH9o/bkA==
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-430581bd920so6464165e9.3
 for <grub-devel@gnu.org>; Wed, 09 Oct 2024 01:16:56 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728461813; x=1729066613;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1CoWxObjdLiyJgBDJOEJx0lEzCtFidJlAyLjoKB30oM=;
 b=vLYwKdHDleWWVqXzqgwaujj6UF9po7wKygesHF4kU9gCOl+x4qr9UTjC6Gwv+JhkrI
 SFB9+zkQtbi5gxl6MfZCOCLeNE6i3xhpc8bRZhwiSxHQMrjF5ewoqGDEoDlYl0L4yERD
 jby9UB3UiUAfjCtG9L2R/0FF8e9DFhYTljCRGXiEdeodcaATHFwodZltxs41hTLTtEwN
 7J1XkujRUpAjkjA7F29h+Y3CnCFiwP9e3voUjveuqWnWetPuc1rdrfT1tWnK7x7O3U0h
 /Sqso8ECKhay9fCBZ+8vnpT44iBFul/Ki8Vr18fHK4vlCOg3tm26+ggFbmktuKpX/8s7
 qEXA==
X-Gm-Message-State: AOJu0YwBQ+mTEy/OOACgUHwKiTJRrSp57k1FLaeYRevDUH+sQkPFu6Ud
 udRU3lhjz75vQ3UvFcBEYuBDFXHCoDbYvXgOaba6Ror+TQy7WsS8ThcPPlo/AeJyu3kJ5YOL+u3
 VFELz2RA4DSYOqz6AQT3hrn7q9Q0Ru0biUNszC+1565vhs+xmzB+V2rWSapW3ZtDBTtSc0NH2
X-Received: by 2002:a05:600c:45d1:b0:42c:b750:1a1e with SMTP id
 5b1f17b1804b1-430c3aa0f47mr12331455e9.0.1728461813365; 
 Wed, 09 Oct 2024 01:16:53 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGA7Jx7VUWrTCaCobo1gEYb89MJMOPh8lHGFwMh94KifQ37UPawUNBjydfJ6QGffQ9LfnV60Q==
X-Received: by 2002:a05:600c:45d1:b0:42c:b750:1a1e with SMTP id
 5b1f17b1804b1-430c3aa0f47mr12331205e9.0.1728461812913; 
 Wed, 09 Oct 2024 01:16:52 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4304efc2b1bsm31561045e9.1.2024.10.09.01.16.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Oct 2024 01:16:52 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 07/10] nx: set the nx compatible flag in EFI GRUB images
Date: Wed,  9 Oct 2024 09:16:42 +0100
Message-Id: <20241009081645.27489-8-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20241009081645.27489-1-mate.kukri@canonical.com>
References: <20241009081645.27489-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.151,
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
