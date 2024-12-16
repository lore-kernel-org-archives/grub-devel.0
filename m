Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8FA77E7717F
	for <grub-devel@archiver.kernel.org>; Mon, 16 Dec 2024 08:04:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tN64z-0002cE-P6; Mon, 16 Dec 2024 03:03:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN64x-0002bj-EE
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:03:47 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tN64v-00007R-P5
 for grub-devel@gnu.org; Mon, 16 Dec 2024 03:03:47 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-3862ca8e0bbso3274275f8f.0
 for <grub-devel@gnu.org>; Mon, 16 Dec 2024 00:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734336222; x=1734941022; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=B/6VOTlC50zRNSTpBmf/Rveyp5A9oMofAZRoddZd3Po=;
 b=apJf795BB/JgHmSPRH/47w4yfquT/xRbMr5CnTYiJ6pbfqseXVBcJyT3KbKF7bw6th
 gZusX6FMzJDKSEEXe6yq5q1l4yAigUyOsWXE3lHXTUgN2ZnJJ15i9hv+7PTiAOU1WCS4
 tfmZmpLJ29L09WWNlC9ZvCPi9Y/wIIqqS/K+x5zmnCLtyQCxP53gr9fkioZluJM16tH8
 3fkdlag+kIBmN6NECg2kRlhHERF3ipNa3AhBu2lOHOzQ60p7SPjsdWTD2q03WyoIg/r/
 psSnHRsnyH24Fp46yfZQvpEPF7AFPf/7paBwOk4X8qM0ZoweHMz0s1e+aTD4F4SyVLAa
 bMzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734336222; x=1734941022;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=B/6VOTlC50zRNSTpBmf/Rveyp5A9oMofAZRoddZd3Po=;
 b=L3BijePf7+eVN4ZLWwB0RadFbYWkpybuNuTiwwWjUj5IhFM3+woEP2V8vrHEs9Tq4G
 41GR/QGmB2L0pLf3OLAMZ6FEPs7LTixTR9dgxTyeOJfFNyPpcsGJtLn10t2aI1+Hd8NZ
 s7roUiPVHjsvGXxdleNRHheyCzgBVlnAROMBZczNHmQTqK6FkAUQ9arJBd/opERCHxSS
 7xkTsTFQ5l9ses0Bpf9d9GNr0CJ4JpaJjOWQ0WE1jsDIxMz9jVX807xWv3tww95cBG/J
 VX/eXIQyr0dNhERmJVV5IpallAs4G9NJUOcUh6B/5WBo1KcJlzzn5djf97YDJGkeUoaH
 RtIA==
X-Gm-Message-State: AOJu0YzvAX219eL0vxzJh3Bu6CzAnm2qbDue+sdrVScpzS/7cL3CqTnR
 rk3moQdpn0r5LY+ItwWAS6QzqwIDBwDwQfJjn8q0cDnkhzcgXkZLMRakHh7iA60WS9R9K+ZKxH3
 25jY=
X-Gm-Gg: ASbGncuE43rPEDQSQjtgEhKC2FMqw4JHuGvs7g4TRxwdAoF7i9T/LKAjMZbFS6dX1I/
 FxfEOmMFqXrZ0ZrkOC04wSTXJHDYr9TL9lEl+2bcu9wOmQbaWMFT5xrWoOnyHkwNpFEz5oAz1kr
 1kgMpAvBCjNAT+A4+YI8JxM6tUwdk8A8uTws1oj2/WBJnRrjNzVfLOkm1Uaqq0iDmPseItN59Wo
 bF2LPVKJKx7ad4KO4UUUqZwZe6F4k9FHzpzF+DBXdV/86mpmhh7iF+0qk84cUs0KXFSHldqfTVq
 PDk2KWlU8BOlkmdTDPQfCsdhBORQGTCaLWDfjl34BnhTA5hc
X-Google-Smtp-Source: AGHT+IE8ZnEZv4kMTQeeyJ2GvYbNsy94KjN8pZD2SwVBRQBqaVGAZWlHZktWl6mllt7Zsxck7gKeEQ==
X-Received: by 2002:a5d:6486:0:b0:386:3672:73c7 with SMTP id
 ffacd0b85a97d-38880ad8f37mr9784015f8f.17.1734336222173; 
 Mon, 16 Dec 2024 00:03:42 -0800 (PST)
Received: from localhost
 (2001-b011-300c-1872-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1872:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-218a1e5d555sm37294215ad.189.2024.12.16.00.03.41
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 16 Dec 2024 00:03:41 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 00/10] Support UEFI HTTP boot with IPv6 and DNS
Date: Mon, 16 Dec 2024 16:03:29 +0800
Message-ID: <20241216080339.444308-1-mchang@suse.com>
X-Mailer: git-send-email 2.47.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgZXh0ZW5kcyBHUlVCJ3MgbmV0d29yayBib290IGNhcGFiaWxpdGll
cyB0byBzdXBwb3J0CnRoZSBmb2xsb3dpbmcgVUVGSSBuZXR3b3JrIGJvb3QgZnVuY3Rpb25zOgoK
LSBVRUZJIFBYRSB3aXRoIElQdjYgc3VwcG9ydAotIFVFRkkgSFRUUCB3aXRoIElQdjQgYW5kIElQ
djYgc3VwcG9ydAotIFVFRkkgSFRUUCB3aXRoIEROUyByZXNvbHV0aW9uCgpBbHRob3VnaCBHUlVC
IGFscmVhZHkgc3VwcG9ydHMgVEZUUCwgSFRUUCwgYW5kIEROUywgaXQgcHJldmlvdXNseSBsYWNr
ZWQKdGhlIGludGVncmF0aW9uIHRvIGNvbmZpZ3VyZSBpdHMgbmV0d29yayBzdGFjayBiYXNlZCBv
biB0aGUgVUVGSSBkZXZpY2UKcGF0aCBvciByZWxhdGVkIGJvb3QgcHJvdG9jb2xzIHdoZW4gYm9v
dGluZyBpbiB0aGVzZSBuZXR3b3JrCmVudmlyb25tZW50cy4gVGhpcyBzZXJpZXMgZmlsbHMgdGhh
dCBnYXAgYnkgZW5hYmxpbmcgR1JVQiB0bwphdXRvbWF0aWNhbGx5IGNvbmZpZ3VyZSB0aGUgbmV0
d29yayBzdGFjayBmcm9tIFVFRkkgZGV2aWNlIHBhdGhzIG9yCnByb3RvY29scywgc28gdGhleSBj
YW4gd29yayBvdXQtb2YtdGhlLWJveC4KCkFkZGl0aW9uYWxseSwgZm9yIGNvbXBsZXRlbmVzcywg
YSBuZXcgY29tbWFuZCwgbmV0X2RoY3A2LCBpcyBpbnRyb2R1Y2VkCnRvIHN1cHBvcnQgSVB2Niwg
c2ltaWxhciB0byB0aGUgZXhpc3RpbmcgbmV0X2RoY3AgY29tbWFuZCBmb3IgSVB2NC4gVGhpcwpj
b21tYW5kIGF1dG8tY29uZmlndXJlcyBHUlVCJ3MgSVB2NiBpbnRlcmZhY2VzIHZpYSBESENQdjYs
IGVuYWJsaW5nCmF1dG9tYXRpYyBuZXR3b3JrIGludGVyZmFjZSBzZXR1cCBhbmQgYWNjZXNzIHRv
IHJlbW90ZSB0YXJnZXRzIHdoZW4KYm9vdGluZyBsb2NhbGx5LgoKVGhlIGZpcnN0IGFuZCBsYXN0
IHR3byBwYXRjaGVzIGFyZSBnZW5lcmFsIGZpeGVzIHRvIGV4aXN0aW5nIG5ldHdvcmsKZnVuY3Rp
b25hbGl0eSBhbmQgY2FuIGJlIHJldmlld2VkIG9yIGNoZXJyeS1waWNrZWQgc2VwYXJhdGVseSBm
cm9tIHRoZQpwYXRjaCBzZXJpZXMuCgpUaGFua3MsCk1pY2hhZWwKClJvYmJpZSBIYXJ3b29kICgy
KToKICBuZXQvaHR0cDogQ2hlY2sgcmVzdWx0IG9mIGdydWJfbmV0YnVmZl9wdXQoKSBpbiBodHRw
X3JlY2VpdmUoKQogIGVmaW5ldDogQWRkIHN0cnVjdHVyZXMgZm9yIFBYRSBtZXNzYWdlcwoKTWlj
aGFlbCBDaGFuZyAoOCk6CiAgZWZpbmV0ICsgYm9vdHA6IGFkZCBuZXRfZGhjcDYgY29tbWFuZCBz
dXBwb3J0aW5nIGRoY3B2NgogIGdydWIudGV4aTogQWRkIG5ldF9kaGNwNiBkb2N1bWVudAogIGJv
b3RwOiBQcm9jZXNzIERIQ1BBQ0sgcGFja2V0IGR1cmluZyBIVFRQIEJvb3QKICBlZmluZXQ6IENv
bmZpZ3VyZSBuZXR3b3JrIGZyb20gVUVGSSBkZXZpY2UgcGF0aAogIGVmaW5ldDogU2V0IEROUyBz
ZXJ2ZXIgZnJvbSBVRUZJIHByb3RvY29sCiAga2Vybi9lZmkvZWZpOiBQcmludCBVUkkgYW5kIERO
UyBkZXZpY2UgcGF0aCBpbmZvCiAga2Vybi9lZmkvZWZpOiBDb3JyZWN0IGVuZGlhbm5lc3MgaW4g
SVB2NiBkZXZpY2UgcGF0aAogIGJvb3RwOiBGaXggbG9naWNhbCBvcGVyYXRvciBpbiBESENQIG9w
dGlvbiBvdmVybG9hZCBjaGVjawoKIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAgICAgICAgICAgICAg
fCAgMzAgKwogZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICB8ICA2OSArKy0KIGdy
dWItY29yZS9uZXQvYm9vdHAuYyAgICAgICAgICAgICAgfCA5NDUgKysrKysrKysrKysrKysrKysr
KysrKysrKysrKy0KIGdydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpbmV0LmMgfCA0ODcgKysr
KysrKysrKysrKystCiBncnViLWNvcmUvbmV0L2h0dHAuYyAgICAgICAgICAgICAgIHwgICA0ICst
CiBncnViLWNvcmUvbmV0L2lwLmMgICAgICAgICAgICAgICAgIHwgIDM5ICsrCiBncnViLWNvcmUv
bmV0L25ldC5jICAgICAgICAgICAgICAgIHwgIDcyICsrKwogaW5jbHVkZS9ncnViL2VmaS9hcGku
aCAgICAgICAgICAgICB8IDI0MiArKysrKysrLQogaW5jbHVkZS9ncnViL25ldC5oICAgICAgICAg
ICAgICAgICB8ICA4MCArKysKIDkgZmlsZXMgY2hhbmdlZCwgMTkzMCBpbnNlcnRpb25zKCspLCAz
OCBkZWxldGlvbnMoLSkKCi0tIAoyLjQ3LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
