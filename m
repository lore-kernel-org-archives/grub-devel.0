Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4551BC282DE
	for <grub-devel@archiver.kernel.org>; Mon, 10 Mar 2025 09:13:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1trZBk-00033V-JR; Mon, 10 Mar 2025 05:12:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1trZBf-0002zz-2c
 for grub-devel@gnu.org; Mon, 10 Mar 2025 05:12:39 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1trZBW-0004wa-Gk
 for grub-devel@gnu.org; Mon, 10 Mar 2025 05:12:38 -0400
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 5D25D3F869
 for <grub-devel@gnu.org>; Mon, 10 Mar 2025 09:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1741597946;
 bh=kYxOhqzXeuTQ12RjpMOTvIwE9k3q44/TUbK+lMB74kc=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=LfVTqOqQpPLsgvGPtVnt6cGxlsTaykVlbupVpOQ+LFlxcZoldaKGbv9oWAEAQ1YkJ
 7lbcXPrG41oDMoBv7Vn/7kbjSaDRrwnDQDNTureY3xeEHja0KUXOFVBrw756eIRf0U
 2OggrVQc18aiXflnsn+6tnWuseVn2zIxGhYLwUCTT0DuF4UdHV9Em20anSHHYDUg6w
 UO90AhupsZG6x3XUnnM1OIzHo2kULfdLHcexdctrVMceeupuOfpoX2mlNpks9YUC8K
 Fz/lXfjRLwvezE5tN1c9mkjqIXKlkytuJJ7Sd6XFz8atUyd3zdjcA9PDUpI3AQJobv
 hTtxgowJCLDhw==
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-43ce8f82e66so6558415e9.3
 for <grub-devel@gnu.org>; Mon, 10 Mar 2025 02:12:26 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741597946; x=1742202746;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=kYxOhqzXeuTQ12RjpMOTvIwE9k3q44/TUbK+lMB74kc=;
 b=nRyMIe/QDFaAyZXfJoKbbs+9Ms5/TVUGR2QXWX+E2LKWb9b0m6MO0hkYO15Rhu13oK
 epJtQFqxMVbbiIorOw+bWrk98fYYfRqHO6EbJtVHSigaufmVIJPXJohOcZAcbTWOqD+/
 IMknjFIgigQ7taZWLzOCuTFk3CW+lZCkYiwMLsPp1DeSDcXRW7o4r/aev3ahwsyFz06M
 mNbcT9qheTpRGpxzogodm/WnkuRYLKXNdVbgGRQiQZJ87lAOW6ZGQOQoU32bW98nbKJN
 AZ8oDTOmDCAat0zNV36CtX1WGdfcgMeykjf8n6hkqVwZWjFa6X3XPj8ifoD5oPBQ5E2I
 vvIA==
X-Gm-Message-State: AOJu0YxVl6ICT3Xait/1BJEsuthjrqYquMullX9d/crgvw1MrLp0roEG
 Q+t6cocPq+8E4fUVT3x/SOOU+ZXy3qW+EsFY84lJlpYL4BveX7xlHxRbP9+dbraa4Mvwb0Cu3WC
 9g9u8jnXXDd9yPhwxxjW8N40mH4oBjdBneM7SrXwJdrdQ0lCbtvK2Wnn0iPOMw4KFHlc8qVFr
X-Gm-Gg: ASbGncupX5wd2B3K1no+FGrvzGaqQzxR1UtIFMhtvjBuuHWunNvOdYLWAOzDY7fl3cn
 kV5uK9yUFn+O03fyzx3immQVNEAd98j9EYmMfnZd3JhTUviy2NjREYtN2JmOry0LZ785AJGfWqv
 nB7Fyxk4g7X+ShQW0+HmrO6VlGOPt3e21Cmx+Tx81ZqYHAdkDdP76Q39LHw0GtwsCc9QjyOJLpw
 5H5JTyPSj3OZa7PbgqwmGoMow8Vk3iXqfpWJYdRtPD0arH2NWphlhaJvIGFBidX+d2Ya0hAlrjX
 6exf/qJ3NCHPt21EdkTXR1yQM9qQiYQGrWVwGuFYefp8CMWZCrdpPDrD5n+nYGVMfzSNKhFhO7B
 flakMxC6Qoob1z6CO6vMB110=
X-Received: by 2002:a05:600c:4e88:b0:43c:f4b3:b08b with SMTP id
 5b1f17b1804b1-43cf4b3b368mr20268705e9.3.1741597945821; 
 Mon, 10 Mar 2025 02:12:25 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEQIsEK0wZDmSgRDf7QPDn4Mo3sk/Cpix2yIHeheR8oYvf8P3q9BqFVP2ufA8wX3KHVLCGEbw==
X-Received: by 2002:a05:600c:4e88:b0:43c:f4b3:b08b with SMTP id
 5b1f17b1804b1-43cf4b3b368mr20268525e9.3.1741597945463; 
 Mon, 10 Mar 2025 02:12:25 -0700 (PDT)
Received: from lungo.pbs.mkukri.xyz
 (3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.2.4.0.0.0.b.8.1.0.b.8.0.1.0.0.2.ip6.arpa.
 [2001:8b0:18b0:42::3]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43cebd6d359sm67797705e9.10.2025.03.10.02.12.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Mar 2025 02:12:24 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2 0/2] Support for shim loader protocol
Date: Mon, 10 Mar 2025 09:12:20 +0000
Message-Id: <20250310091222.22102-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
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

VGhpcyBpcyBzdXBwb3J0ZWQgYnkgdGhlIGxhdGVzdCBzaGltIHJlbGVhc2UgY2FuZGlkYXRlLgoK
VGhlIGJpdCB3aGVyZSB0aGUgdmVyaWZpZXIgc2F2ZXMgdGhlIGltYWdlIGhhbmRsZSBhbmQgdGhl
biB0aGUgbG9hZGVycwpncmFiIGl0IHZpYSB0aGUgc2lkZWJhbmQgQVBJIGlzIGEgYml0IGhhY2t5
LgoKSnVsaWFuIEFuZHJlcyBLbG9kZSAoMSk6CiAgZWZpOiBQcm92aWRlIHdyYXBwZXJzIGZvciBs
b2FkX2ltYWdlLCBzdGFydF9pbWFnZSwgdW5sb2FkX2ltYWdlCgpNYXRlIEt1a3JpICgxKToKICBl
Zmk6IFVzZSBzaGltJ3MgbG9hZGVyIHByb3RvY29sIGZvciBFRkkgaW1hZ2UgdmVyaWZpY2F0aW9u
IGFuZCBsb2FkaW5nCgogZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICB8IDU3ICsr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKwogZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgICAg
ICAgICAgICB8IDQ1ICsrKysrKysrKysrKy0tLS0tLS0tLS0tCiBncnViLWNvcmUvbG9hZGVyL2Vm
aS9jaGFpbmxvYWRlci5jIHwgMzAgKysrKysrKystLS0tLS0tLQogZ3J1Yi1jb3JlL2xvYWRlci9l
ZmkvbGludXguYyAgICAgICB8IDM2ICsrKysrKy0tLS0tLS0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9l
ZmkvYXBpLmggICAgICAgICAgICAgfCAgNSArKysKIGluY2x1ZGUvZ3J1Yi9lZmkvZWZpLmggICAg
ICAgICAgICAgfCA0MiArKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dydWIvZWZpL3Ni
LmggICAgICAgICAgICAgIHwgIDUgKy0tCiA3IGZpbGVzIGNoYW5nZWQsIDE1OCBpbnNlcnRpb25z
KCspLCA2MiBkZWxldGlvbnMoLSkKCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
