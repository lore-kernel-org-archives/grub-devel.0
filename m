Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED0B3CF8843
	for <grub-devel@archiver.kernel.org>; Fri,  4 Oct 2024 14:42:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swjVF-00019z-F1; Fri, 04 Oct 2024 10:41:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjVA-00019B-8R
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:52 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjV8-0006Mh-B1
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:51 -0400
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id EDE7E40615
 for <grub-devel@gnu.org>; Fri,  4 Oct 2024 14:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728052907;
 bh=1CoWxObjdLiyJgBDJOEJx0lEzCtFidJlAyLjoKB30oM=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=BuI3YgdOML32UXrRICMD1CuQnGwEA3iZmGZEdjMna3R8CJdgK4cIp9ZrMJ6ilmVEG
 jAe3i/Ecdkm0nlIX3niH4U/CNQH96q0/zpuHxjI7TLBwvMYf5TT5v0H6RAFh6c+9J4
 nGoq/U3MqM0LGJq05Q7TmhB4EKpCI3da0L3DZr4RHuhGe+iIG0mu4d1eKj8bgM+l8d
 ZiGrdnpPeWBKy0xkmu7vtzgmdxJjgsu76SKOBdhOL6Qnua5AFnd8LZuMZIx6FHitWl
 bcifmt+F8+nEr9sX+SJD+QahwVC04eaIwSKR3dOyHgj+mWMA/Y56BIKHX7Vw8x1BqJ
 6VQ8ePDdG/h/Q==
Received: by mail-ej1-f69.google.com with SMTP id
 a640c23a62f3a-a8a92ab4dd0so146768766b.1
 for <grub-devel@gnu.org>; Fri, 04 Oct 2024 07:41:47 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728052901; x=1728657701;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1CoWxObjdLiyJgBDJOEJx0lEzCtFidJlAyLjoKB30oM=;
 b=CViS+OgnOd+MnDG37wQDqo9pvhMFwBDFCpa1eFd/R8QmB2uM5EL53vagwjJoMPWEMT
 oSijC0ZWVB/SGPam/ZE+F7SI3aXQEbnTGkrbvtUZNImQ782DIS2T4y7qBi5sZ8liET3N
 jud7oQvapvTuQGT8oeVhcn6aiUUn1KbcXaV3pipXGS4A9/l5qP+/VORLw+Ez5nyp9Rbn
 ifZqNBUVjJ4KpBEK18pRMMcAid2WW064WtqtB4em3GwE/a4jWdpcNSQziZE/m61JiSnd
 XbUz4J73jZDqGsHK3rXcY3b+LUXPnHOMtxxdVbSzvZiGoAIleqF4CgNG7KwZ6WGWx/dz
 2L7g==
X-Gm-Message-State: AOJu0YxhZcq4kU8bz6rYOcKHj3qVaKMZznLFX93zXoKp+nU0kHiR5mYH
 yIrNyJknoiO2PnMaceFTEdIpgr964L5vV/c87DtM78KBSD8ZvGTHOyxEW5zUxLYlYi7QOOKXeMi
 oH04rV+ZNzB/GaSireA/l/3uFft+LwnVDEvgP1wqTZkwBWOF8N8h+uadUHQlOeFNIsY0a3yyr
X-Received: by 2002:a17:907:9348:b0:a7a:97ca:3059 with SMTP id
 a640c23a62f3a-a991bd6b53dmr320684766b.34.1728052901243; 
 Fri, 04 Oct 2024 07:41:41 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGmceSjyG/RBe7atAr1VCHhS1XLVNqROoY9pWj9bk+WyPSxR5x6jc+5PGUPJ2n4pRh0DcqFSw==
X-Received: by 2002:a17:907:9348:b0:a7a:97ca:3059 with SMTP id
 a640c23a62f3a-a991bd6b53dmr320682166b.34.1728052900817; 
 Fri, 04 Oct 2024 07:41:40 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a992e623dc4sm64666b.46.2024.10.04.07.41.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Oct 2024 07:41:40 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v7 07/10] nx: set the nx compatible flag in EFI GRUB images
Date: Fri,  4 Oct 2024 15:41:29 +0100
Message-Id: <20241004144132.193965-8-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20241004144132.193965-1-mate.kukri@canonical.com>
References: <20241004144132.193965-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.146,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
