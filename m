Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37E8AC54754
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 02:03:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHCKL-0006fo-2J; Mon, 19 May 2025 22:03:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHCKJ-0006fX-BC
 for grub-devel@gnu.org; Mon, 19 May 2025 22:03:31 -0400
Received: from mail-il1-x133.google.com ([2607:f8b0:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uHCKH-000687-KO
 for grub-devel@gnu.org; Mon, 19 May 2025 22:03:31 -0400
Received: by mail-il1-x133.google.com with SMTP id
 e9e14a558f8ab-3d96d16b369so43967925ab.0
 for <grub-devel@gnu.org>; Mon, 19 May 2025 19:03:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747706608; x=1748311408; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=csM16naEuCjXxu7RaCVXQlFcgMHIZl7hl7C5PjFfuhM=;
 b=IHClnymnZpLiyr6ntI5QhPuldasSQuqWOwapjRw9HoYQAZn13CGhJolMh3ob63mf1k
 K9eQecfTyPoekOkIfOskarsdFDzokv8hSRzxEJdV3hQRIZwclMLvriAt29Jee2k+nkR+
 Vjcr5gF4I0Kl/bN1Aao6FBKB906vfu22G6ic0nOmHORzrqMWaYpOu1u9ZpqWu67yzjJc
 hpwpSP3vu7JtgCNupXq/7jiGERNaOLRtIy9+t4hTEfXU6YufIa3Ym/iNW0f+XvGeQITp
 oeJ/MSA1gFlDDMXjOeEyi27I8Pi+mQyP1WY4KRcQvVDZGlHUzNyT36QQgvPJycsLg5dV
 AC4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747706608; x=1748311408;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=csM16naEuCjXxu7RaCVXQlFcgMHIZl7hl7C5PjFfuhM=;
 b=bdwIjfITOb8zh1wx+pguC8KrrBDBFa2y1pSz10siNfp2ED0Bpx7CzaVypv+kJ0ll74
 BCnX101XUNAHQpurok2rdKf4OHKLz/v/PiLDI50hodf3eBQzWxsz+e6eKVJRON9EIYjq
 kC5sBTKUuLda36whgxGWZJbAvWMmL+oSotZYrxRbvGOv/IArQE9cxs4k1BxshquICOOX
 U4Xk9WTgLvRQwwwVkboQzS1lVbeIvIDUBj4xDivwakwzXCa7Gut93TGsMk3rTunTv8HO
 gnRKFxgg9watqc8ppTANDVR10NS52TBOUYAJ+HgXmE4N1/94QN9Dbv9k4TOsyWGPW1fh
 MHew==
X-Gm-Message-State: AOJu0YzRwyokfAtQrgeY0P/0+PSEuar2J0VfpYAjPev5P878gnGj2u48
 a8MmyJDJddCyeA3noXYhg9AAfbNsoxTvfjhveDOnjlZTBVk885cY95w4u/0zPFP4
X-Gm-Gg: ASbGnctb2zRHyndG/gYPKMoV+ywVYUDbejPcQYOa9O83L0daiDN+XRsnePVtynxsWe0
 y75coI9AK4Pd3brP9o2cOcMQ1SP30RaQt9y/KiJRfkRr6eIuztWKsMhGLfF7iCty9EgvbXxTCYy
 oDYXnUPwZGqpB0+rALWeFOsoVYA/b81OiqkiBIc5JuQg+InHNVu1sFgqsX3D8GYoMehPpD2cL6s
 DuNCBy8IjMS7CiIDRMJphWx55P5yMoq3zWhfpRiaMkRBbyQ2UQoHmb/G96M7je7iFNb9joCApl2
 upiZe0DcxgRJMt82oo7PIiyBB3MjizByzNmaqvrWTGTeu6J4TahkW/0ZbV/er0K8jCx8mn5rmMY
 rXioJhle9GDui/5nhFP5oJCe4d8mqYzh4TKHKc6OUIPXO6WDNT/o=
X-Google-Smtp-Source: AGHT+IFZ+TNaxxKW6QFzMV0M0sFMr3PJEtqJQqB9ppfgbBTqLjXs7FrL9JVO+OQgGQ6tYcPLZgUOkw==
X-Received: by 2002:a05:6e02:2187:b0:3dc:79e5:e6a8 with SMTP id
 e9e14a558f8ab-3dc79e5e95bmr22849975ab.15.1747706607681; 
 Mon, 19 May 2025 19:03:27 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3db84449204sm22324065ab.69.2025.05.19.19.03.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 19 May 2025 19:03:26 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 0/4] fs: Test failure fixes and fuzzer fixes
Date: Mon, 19 May 2025 21:03:14 -0500
Message-Id: <20250520020318.24602-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::133;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x133.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29ycmVjdCBzb21lIE5URlMgdGVzdCBmYWlsdXJlcyBpbnRyb2R1Y2VkIGJ5IHByZXZpb3VzIGZp
eGVzIGZvciBDVkVzLiAKV2l0aCB0aGVzZSBjaGFuZ2VzLCB0aGUgTlRGUyB0ZXN0cyBydW4gc3Vj
Y2Vzc2Z1bGx5LgoKQWxzbyBjb3JyZWN0IHNvbWUgZnV6emVyIGlkZW50aWZpZWQgY3Jhc2hlcyBh
bmQgaGFuZ3MgKGluIE5URlMgYW5kIG9uZQp0aGF0IG1heSBpbiB0aGVvcnkgaW1wYWN0IEhGUyB0
b28pLgoKQ2hhbmdlcyBzaW5jZSB2MToKIC0gRGFuaWVsIEtpcGVyIHJldmlldyBjb21tZW50cyBh
ZGRyZXNzZWQ6CiAgLSB2MiBwYXRjaCAxJjI6IFNwbGl0IHYxIHBhdGNoICMxIGludG8gdHdvICh2
MiBwYXRjaCAjMSBhbmQgIzIpLgogIC0gdjIgcGF0Y2ggMS00OiBJbXByb3ZlIGNvbW1pdCBkZXNj
cmlwdGlvbnMuCiAgLSB2MiBwYXRjaCAxLTQ6IFdyYXAgY29tbWl0IGNvbW1lbnRzIGJlZm9yZSA4
MCBjaGFycy4KIC0gVmxhZGltaXIgU2VyYmluZW5rbyByZXZpZXcgY29tbWVudHMgYWRkcmVzc2Vk
OgogIC0gdjIgcGF0Y2ggMzogQ2hhbmdlIGZzaGVscCBlcnJvciBjb2RlIHRvIEdSVUJfRVJSX0JB
RF9GUyBwZXIgcmV2aWV3LgogIC0gdjIgcGF0Y2ggMzogUmVtb3ZlIHRyYW5zbGF0aW9uIHRhZyAv
IGNhbGwgZnJvbSBmc2hlbHAgcGVyIHJldmlldy4KCkFuZHJldyBIYW1pbHRvbiAoNCk6CiAgZnMv
bnRmczogQ29ycmVjdCByZWdyZXNzaW9uIHdpdGggcnVuIGxpc3QgY2FsY3VsYXRpb24KICBmcy9u
dGZzOiBDb3JyZWN0IGF0dHJpYnV0ZSB2cyBhdHRyaWJ1dGUgbGlzdCB2YWxpZGF0aW9uCiAgZnMv
ZnNoZWxwOiBBdm9pZCBwb3NzaWJsZSBOVUxMIHBvaW50ZXIgZGVmZXJlbmNlCiAgZnMvbnRmczog
Q29ycmVjdCBwb3NzaWJsZSBhY2Nlc3MgdmlvbGF0aW9ucyBhbmQgaGFuZ3MKCiBncnViLWNvcmUv
ZnMvZnNoZWxwLmMgfCAgIDUgKy0KIGdydWItY29yZS9mcy9udGZzLmMgICB8IDE0NyArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0KIDIgZmlsZXMgY2hhbmdlZCwgMTIz
IGluc2VydGlvbnMoKyksIDI5IGRlbGV0aW9ucygtKQoKLS0gCjIuMzkuNQoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
