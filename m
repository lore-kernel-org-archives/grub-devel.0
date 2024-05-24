Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D0239C25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 11:04:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sASif-0002y4-E9; Fri, 24 May 2024 07:04:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASid-0002xM-Ou
 for grub-devel@gnu.org; Fri, 24 May 2024 07:04:15 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASib-0001ZB-R9
 for grub-devel@gnu.org; Fri, 24 May 2024 07:04:15 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 0D53C3F456
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1716548645;
 bh=SHNkzXHQwQFl6PFNa4hMqrW+JJ61Hhj64+ZuXzlze20=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=k/s+dDo+Ba6hqLKRBL4+rBKzSNPXFjvutUyvI4rM/8aFsrXjEJeKZ4nlrqdWB1tPG
 umc2BgPMfGhDT6rHSXDGcjOb/8AziMlqf4OhrFXWDsDxcviKfd8pugOfI6R1TclJxx
 I8eT1BVz/xwoDtE9HnZ2+CIU3Lu3M9SE6ru5jpdRa0tBueFaeFoa+2hfvHxlj0BSmF
 PS4VO7gDQ5hjM8eRj0gdA0RK+OE3ZiFuxSLOtWbCDNEZ43D1eFttRYfHJE0LYot+BX
 uYUDGsahOPc8mCBa0gIV2Hy2bDrhoXKn3aQUQsDLWwic7mc3YVTzGKF9SsZx8tDfj6
 zzWu/RgVfZ8cg==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-42108822a8eso1034405e9.0
 for <grub-devel@gnu.org>; Fri, 24 May 2024 04:04:05 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716548644; x=1717153444;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=SHNkzXHQwQFl6PFNa4hMqrW+JJ61Hhj64+ZuXzlze20=;
 b=KT3Sv6yoZ6yjgOx5QYb4+h2J63VvHUYEVScMfrqqYm7JwYbSOMH2BCNtv8AfA9e7z+
 7iXa2hZIwt3KobcbfIusbXnwhm6WULUmRqyz9CNwtoAqJY1wBAnG7QtfwCZmQYJAmCYj
 zXpTysJj4EyCO1UqLbs6HJ4Y7jAFMkKFI5RqkNhqR9Pz11tQAYxlcMTw7e+5OGekI5Yn
 UMTAd6myhC0B0Q/Hv6Gx9IGU8OkXrBk3oAnQd9Lemiqm0QE8/bAnUuOmNbvPfvfutk0m
 vhIRBRfzFnRvvbs7ylKTiR0FPSRupCWXGblx2W6THx7iflw3+WByJLPol3QIwsPderQg
 4+zg==
X-Gm-Message-State: AOJu0YxTai0ln9qj2x4vWVOZlKHrVXF/HexO4aEwYu7QQl4RMunjqAPS
 6UX51gyZdOW7TFxPcg8kLpoHu3z0W2eXmH0ZaNbVqR/QEQ9SNLBDMNKZ9kAFkw1nc38a4LZSU8q
 XJZj2ImaEXKKKN6WLAjwZhq8FmD648cx9e2pO+mU8yPKibLpBLBIJvIFSOiyrPxDNo3KiEsAyPO
 g=
X-Received: by 2002:a05:600c:3b1f:b0:420:29dd:84d4 with SMTP id
 5b1f17b1804b1-421081df6f4mr17142925e9.13.1716548644648; 
 Fri, 24 May 2024 04:04:04 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGZDFfJH/X9kxlbhlQ/4Lx08gOcE45Gu966Qpk68jjNUzX84Q8tQQH5Us94jZdTGSucpLmdSQ==
X-Received: by 2002:a05:600c:3b1f:b0:420:29dd:84d4 with SMTP id
 5b1f17b1804b1-421081df6f4mr17142775e9.13.1716548644322; 
 Fri, 24 May 2024 04:04:04 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3557a08a899sm1345096f8f.37.2024.05.24.04.04.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 May 2024 04:04:03 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 00/15] UEFI NX support and NX Linux loader using shim loader
 protocol
Date: Fri, 24 May 2024 12:03:47 +0100
Message-Id: <20240524110402.203880-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

Q3VycmVudCBzdGF0ZSBvZiB0aGUgcGF0Y2hzZXQ6Ci0gQ2hlcnJ5LXBpY2tlZCBGZWRvcmEgTlgg
cGF0Y2hlcyB0byBtYWtlIEdSVUIgaXRzZWxmIHdvcmsgdW5kZXIgTlguCiAgVGhpcyByZXF1aXJl
ZCBzb21lIGZpeHVwcyB0byBidWlsZCBvbiBub24tNjQgYml0IGFyY2hlcyAob3BlcmF0aW9uCiAg
b24gMzItYml0IGlzIGN1cnJlbnRseSB1bnRlc3RlZCkKLSBDaGVycnktcGlja2VkIEp1bGlhbiBB
bmRyZXMgS2xvZGUncyBsb2FkZXIgZnJhbWV3b3JrIHBhdGNoICh1c2VkIGluCiAgRGViaWFuIGFu
ZCBVYnVudHUgZm9yIHRoZSBkb3duc3RyZWFtIGxvYWRlcikuCi0gSW1wbGVtZW50ZWQgc2hpbSBs
b2FkZXIgcHJvdG9jb2wgc3VwcG9ydCB1c2luZyB0aGUgYWJvdmUgbG9hZGVyIGZyYW1ld29yay4K
LSBBZGRlZCBwYXRjaCB0byBkaXNhbGxvdyB1c2luZyB0aGUgbGVnYWN5IExpbnV4IGxvYWRlciB3
aGVuIE5YIGlzIHJlcXVpcmVkLgoKRnV0dXJlIHdvcms6Ci0gQ29tcGxldGVseSBkaXNhYmxlIG5v
bi1OWCBjb21wYXRpYmxlIGxvYWRlcnMgd2hlbiBoZWFwIGFsbG9jYXRpb24gYXJlIG1hcmtlZCBO
WC4KICBUaGlzIHNob3VsZCBiZSBpbmRlcGVuZGVudCBmcm9tIHRoZSBOWC1lbmZvcmNlbWVudCBm
bGFnIGFuZCBTZWN1cmUgQm9vdCBzdGF0dXMuCiAgKE5vdGUgdGhhdCB0aGlzIGlzIG5vbi1jcnRp
dGljYWwgZm9yIHNlY3VyaXR5LCBhcyBub24tVUVGSS9MaW51eCBsb2FkZXJzIGFyZSBkaXNhYmxl
ZAogICBieSBTQiBsb2NrZG93biwgYnV0IHdvdWxkIGJlIG5pY2UgdG8gYXZvaWQgY3Jhc2hlcyBm
b3IgdW5zdXNwZWN0aW5nIHVzZXJzIG9uIGZ1dHVyZQogICBoYXJkd2FyZSkuCi0gSW1wbGVtZW50
IE5YIGluIG5vbi1MaW51eCBsb2FkZXJzIHdoZXJlIGFwcGxpY2FibGUuCgpKdWxpYW4gQW5kcmVz
IEtsb2RlICgxKToKICBlZmk6IFByb3ZpZGUgd3JhcHBlcnMgZm9yIGxvYWRfaW1hZ2UsIHN0YXJ0
X2ltYWdlLCB1bmxvYWRfaW1hZ2UKCkxhc3psbyBFcnNlayAoMyk6CiAgZ3J1Yl9kbF9sb2FkX3Nl
Z21lbnRzKCk6IHBhZ2UtYWxpZ24gdGhlIHRyYW1wL0dPVCBhcmVhcyB0b28KICBncnViX2RsX3Nl
dF9tZW1fYXR0cnMoKTogYWRkIHNlbGYtY2hlY2sgZm9yIHRoZSB0cmFtcC9HT1Qgc2l6ZXMKICBn
cnViX2RsX3NldF9tZW1fYXR0cnMoKTogZml4IGZvcm1hdCBzdHJpbmcKCk1hdGUgS3VrcmkgKDMp
OgogIG1tOiBGaXh1cCBib2d1cyBhc3N1bXB0aW9ucyBhYm91dCB0eXBlcyBzaXplcyBpbiBmb3Jt
YXQgc3RyaW5ncwogIGVmaTogVXNlIHNoaW0ncyBsb2FkZXIgcHJvdG9jb2wgZm9yIEVGSSBpbWFn
ZSB2ZXJpZmljYXRpb24gYW5kIGxvYWRpbmcKICBlZmk6IERpc2FsbG93IGZhbGxiYWNrIHRvIGxl
Z2FjeSBMaW51eCBsb2FkZXIgd2hlbiBzaGltIHNheXMgTlggaXMKICAgIHJlcXVpcmVkLgoKUGV0
ZXIgSm9uZXMgKDgpOgogIG1vZHVsZXM6IG1ha2UgLm1vZHVsZV9saWNlbnNlIHJlYWQtb25seQog
IG1vZHVsZXM6IHN0cmlwIC5sbHZtX2FkZHJzaWcgc2VjdGlvbnMgYW5kIHNpbWlsYXIuCiAgbW9k
dWxlczogRG9uJ3QgYWxsb2NhdGUgc3BhY2UgZm9yIG5vbi1hbGxvY2FibGUgc2VjdGlvbnMuCiAg
cGU6IGFkZCB0aGUgRE9TIGhlYWRlciBzdHJ1Y3QgYW5kIGZpeCBzb21lIGJhZCBuYW1pbmcuCiAg
bW9kdWxlczogbG9hZCBtb2R1bGUgc2VjdGlvbnMgYXQgcGFnZS1hbGlnbmVkIGFkZHJlc3Nlcwog
IG54OiBhZGQgbWVtb3J5IGF0dHJpYnV0ZSBnZXQvc2V0IEFQSQogIG54OiBzZXQgcGFnZSBwZXJt
aXNzaW9ucyBmb3IgbG9hZGVkIG1vZHVsZXMuCiAgbng6IHNldCB0aGUgbnggY29tcGF0aWJsZSBm
bGFnIGluIEVGSSBncnViIGltYWdlcwoKIGRvY3MvZ3J1Yi1kZXYudGV4aSAgICAgICAgICAgICAg
ICAgfCAgIDYgKy0KIGdydWItY29yZS9nZW5tb2Quc2guaW4gICAgICAgICAgICAgfCAgIDUgKy0K
IGdydWItY29yZS9rZXJuL2FybS9kbC5jICAgICAgICAgICAgfCAgMTMgKysrCiBncnViLWNvcmUv
a2Vybi9hcm02NC9kbC5jICAgICAgICAgIHwgIDEzICsrKwogZ3J1Yi1jb3JlL2tlcm4vZGwuYyAg
ICAgICAgICAgICAgICB8IDE2OCArKysrKysrKysrKysrKysrKysrKysrKystLS0tLQogZ3J1Yi1j
b3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICB8ICA5MyArKysrKysrKysrKysrKysrCiBncnVi
LWNvcmUva2Vybi9lZmkvbW0uYyAgICAgICAgICAgIHwgMTI4ICsrKysrKysrKysrKysrKysrKysr
KysKIGdydWItY29yZS9rZXJuL2VmaS9zYi5jICAgICAgICAgICAgfCAgMzkgKysrLS0tLQogZ3J1
Yi1jb3JlL2tlcm4vZW11L2Z1bGwuYyAgICAgICAgICB8ICAxMyArKysKIGdydWItY29yZS9rZXJu
L2kzODYvZGwuYyAgICAgICAgICAgfCAgMTMgKysrCiBncnViLWNvcmUva2Vybi9pYTY0L2RsLmMg
ICAgICAgICAgIHwgICA5ICsrCiBncnViLWNvcmUva2Vybi9taXBzL2RsLmMgICAgICAgICAgIHwg
ICA4ICsrCiBncnViLWNvcmUva2Vybi9wb3dlcnBjL2RsLmMgICAgICAgIHwgICA5ICsrCiBncnVi
LWNvcmUva2Vybi9yaXNjdi9kbC5jICAgICAgICAgIHwgIDEzICsrKwogZ3J1Yi1jb3JlL2tlcm4v
c3BhcmM2NC9kbC5jICAgICAgICB8ICAgOSArKwogZ3J1Yi1jb3JlL2tlcm4veDg2XzY0L2RsLmMg
ICAgICAgICB8ICAxMyArKysKIGdydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMgfCAg
MTMgKy0tCiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jICAgICAgIHwgIDY5ICsrKysrKyst
LS0tLQogaW5jbHVkZS9ncnViL2RsLmggICAgICAgICAgICAgICAgICB8ICA0OCArKysrKysrKy0K
IGluY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggICAgICAgICAgICAgfCAgMzAgKysrKysrCiBpbmNsdWRl
L2dydWIvZWZpL2VmaS5oICAgICAgICAgICAgIHwgIDQ0ICsrKysrKysrCiBpbmNsdWRlL2dydWIv
ZWZpL3BlMzIuaCAgICAgICAgICAgIHwgIDk4ICsrKysrKysrKysrKysrKy0tCiBpbmNsdWRlL2dy
dWIvZWZpL3NiLmggICAgICAgICAgICAgIHwgICAzIC0KIGluY2x1ZGUvZ3J1Yi9tbS5oICAgICAg
ICAgICAgICAgICAgfCAgMzIgKysrKysrCiB1dGlsL21raW1hZ2UuYyAgICAgICAgICAgICAgICAg
ICAgIHwgICAxICsKIDI1IGZpbGVzIGNoYW5nZWQsIDc4NiBpbnNlcnRpb25zKCspLCAxMDQgZGVs
ZXRpb25zKC0pCgotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
