Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15530D0EE19
	for <grub-devel@archiver.kernel.org>; Fri, 11 Oct 2024 17:16:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1szJ4P-00013r-Bi; Fri, 11 Oct 2024 13:04:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1szJ4K-0000hu-QJ
 for grub-devel@gnu.org; Fri, 11 Oct 2024 13:04:49 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1szI0E-0002AN-Rq
 for grub-devel@gnu.org; Fri, 11 Oct 2024 11:56:32 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 103FC3F2F4
 for <grub-devel@gnu.org>; Fri, 11 Oct 2024 15:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728662187;
 bh=dIL3v2FPdFo9PjANylRDYRY0oh3vZw9PoV30rLvrEsc=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=kh+Vf/KLmIPMm+v6oDmi6toL82ujxccwdj56KuscyYMayuQhiASyO3NdThfhgrMKj
 N/rxOtxV8uni5N+akmay8I/o4vLk/jDitwUD7+CCveTOYN028akNdYckTyCBV9iJ3B
 LbcZmoXUmQpdP04nKh3O/jpSRdIIgcuq3xSPRLmS/eQqocahMSnkFyMvkbnkiMsrwD
 Sobef2j5bomg7BqFHNKm3Yv0DG1YYZ0qm1Mad0ZEnKia6WGWtxkSYBa9a8RqOptsy0
 z/O0yfyUTMmESRk6LlO5BuBeYUIjJ156a5Zn/qX1OfMvZFW+vYs0WkgdB4FFYRj/fY
 BB1xrxVP21ndQ==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-37d47127e69so869346f8f.1
 for <grub-devel@gnu.org>; Fri, 11 Oct 2024 08:56:27 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728662186; x=1729266986;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=dIL3v2FPdFo9PjANylRDYRY0oh3vZw9PoV30rLvrEsc=;
 b=rWTlJkonw8DSRTBdEEh2RTRHaN5rE2agUgL1BtOzGeLnA5hrV8iw1YxyxRgGeGr/dO
 TTypOfrXSh1jgb5z9rj4D1tV7XuM49LeNgtR6ltCaCTdXhUjPc6jye5y0sqWJrYqSAIU
 CX/XapOoFk6vE6DYvMYh2GuTawB1e34iJuE7qdkzQeAv+AkJ2Kzr0UiUZybb4DF/yB9+
 8anQQz57QmqZCyOc8UvaqqjjiPfTzvZJoKm0ntoltseuU0OCTmqbY9+orp0incF/jklW
 UKIOK/eKcRWuEZicIqp8hgJoYJkd+5bb+nn3t1sRmapqyT5uhJup9EzL6c0A7ubjvEtQ
 Vk6A==
X-Gm-Message-State: AOJu0YxIzArMxX7DjtWIKYaTv4cmtDmiCTnpnGex8ScXUUJpHMcr8HWe
 NJ18TH6krSTlbWmkIjkN9PubjLZ0Uu5u8RvJEbqThBSYNS/7iZ0Ww1SKSxE6cxPdMXo5zILqPn8
 XHOjLDgRUcaUHOtbSsGHX2urmB+JOWPlndTbcwf2n8ik3NMawWI1/fTHjMHtgvum8sgYCJbJO
X-Received: by 2002:a5d:6709:0:b0:37d:4cd6:6f2f with SMTP id
 ffacd0b85a97d-37d55190221mr2162414f8f.3.1728662186707; 
 Fri, 11 Oct 2024 08:56:26 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFJt8lB2iv5E4/Hl8Ac99w54+DiTpAhFQloXyOQz4GRN1LJ64eA4Ak7SMr+Trgjo/OdCRRVNg==
X-Received: by 2002:a5d:6709:0:b0:37d:4cd6:6f2f with SMTP id
 ffacd0b85a97d-37d55190221mr2162403f8f.3.1728662186343; 
 Fri, 11 Oct 2024 08:56:26 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37d4b6a88c9sm4254599f8f.20.2024.10.11.08.56.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Oct 2024 08:56:25 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v1 0/2] Draft: Support for shim loader protocol
Date: Fri, 11 Oct 2024 16:56:21 +0100
Message-Id: <20241011155623.360176-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.15,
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

SnVsaWFuIEFuZHJlcyBLbG9kZSAoMSk6CiAgZWZpOiBQcm92aWRlIHdyYXBwZXJzIGZvciBsb2Fk
X2ltYWdlLCBzdGFydF9pbWFnZSwgdW5sb2FkX2ltYWdlCgpNYXRlIEt1a3JpICgxKToKICBlZmk6
IFVzZSBzaGltJ3MgbG9hZGVyIHByb3RvY29sIGZvciBFRkkgaW1hZ2UgdmVyaWZpY2F0aW9uIGFu
ZCBsb2FkaW5nCgogZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICB8IDU3ICsrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKwogZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgICAgICAg
ICAgICB8IDQ1ICsrKysrKysrKysrKy0tLS0tLS0tLS0tCiBncnViLWNvcmUvbG9hZGVyL2VmaS9j
aGFpbmxvYWRlci5jIHwgMzAgKysrKysrKystLS0tLS0tLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkv
bGludXguYyAgICAgICB8IDM2ICsrKysrKy0tLS0tLS0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9lZmkv
YXBpLmggICAgICAgICAgICAgfCAgNSArKysKIGluY2x1ZGUvZ3J1Yi9lZmkvZWZpLmggICAgICAg
ICAgICAgfCA0MiArKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dydWIvZWZpL3NiLmgg
ICAgICAgICAgICAgIHwgIDUgKy0tCiA3IGZpbGVzIGNoYW5nZWQsIDE1OCBpbnNlcnRpb25zKCsp
LCA2MiBkZWxldGlvbnMoLSkKCi0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
