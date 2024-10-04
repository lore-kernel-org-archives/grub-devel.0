Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9DD04CF8843
	for <grub-devel@archiver.kernel.org>; Fri,  4 Oct 2024 14:43:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swjV1-00016g-Dp; Fri, 04 Oct 2024 10:41:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjUz-00016D-Ra
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:41 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjUy-0006Jk-07
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:41 -0400
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 69A8040615
 for <grub-devel@gnu.org>; Fri,  4 Oct 2024 14:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728052897;
 bh=12Q8b8Ojr47yOoUhyreQodnCQ/xgJvNOPEMqHfm3HRM=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=GVbyhrwQMV4eujp2aU63YOzfmVFmEMec2QYPGfFBmbIz+yDBLgWEkaBnTy6WXMblX
 tda3Rc8mhxjnBNqQ2dSYVGaUO5QwJnWIZHerVWiiKN0NBckV0EAvQPdrr2+8sZR860
 YeCaF84S1w+24FF+JNFUxewqa9HC63LXaca9Ou9ci9v5EaBFDAxysqu0jMtEjuJF+4
 fiteIcFV6mx4zy/P+a0o+lnc7xz7YbbPdOyP0+X26TrwxwSUoFvhGDeoHVxTvVfrgY
 xVvpeygwtEopBmhlPXcrFkm6Gadh9j+5AbJ+0AVs5VfNTDF/xD13/Ke9Y7RRrU44oM
 1Br5rcPDkxLAQ==
Received: by mail-ej1-f69.google.com with SMTP id
 a640c23a62f3a-a8a80667ad8so192098366b.2
 for <grub-devel@gnu.org>; Fri, 04 Oct 2024 07:41:37 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728052897; x=1728657697;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=12Q8b8Ojr47yOoUhyreQodnCQ/xgJvNOPEMqHfm3HRM=;
 b=K2TM5sRQ0jDc9IBVISCLt0hfXyUXQuEIfdCZfBAVUcEGaow8pOIqMyTxcs+G2F/rr6
 GOmBYCm8TVV82AWtkeemuuXRyZjCCFpNJTRwLmJb27FAnUoXAa7tqDIHVSEss1D/X559
 97GNEzXJHMsrv7RJTh2ffDD1kF8F2Mdn/yit6Fzcaq+yNuhRGjcC/EzeW0s/qod+CI2X
 oP1LOIc7HttZrRD82+agOcUXLwigFGM4etmq+bF4g5lO95engUXGRwJ+gHmrvDOA2Fgo
 4m4jgqhnjvLyTtgtCVXyMuLazYVwpkq8Jp1kSotrKk81CK3o/taswKclKB8sCiTDZjWu
 S09g==
X-Gm-Message-State: AOJu0YypYxvy9Sm5ZaRBHXeVBPnomR9kV5S+2m8kSD7mCp646o2roHcl
 QVjFCtuFe/dAjbgBITu92OPGObwyYo9jys1KsBCVeeszZJ7U3yM5iNpLekYqeoyXtBpD8xFIPIe
 aDO/veW1MLs89Ad0KKFwXO0LOtV5T0F5O0sylxOg3w2EiqM5a/oFxEhKJ2xpsVWTmc8vXAB3v
X-Received: by 2002:a17:907:1ca9:b0:a87:31c:c6c4 with SMTP id
 a640c23a62f3a-a991bd497d1mr254508066b.24.1728052896778; 
 Fri, 04 Oct 2024 07:41:36 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGdaBi+xvo2AphmDSxkopTIMqVvKFhSlbVTk4M1DKaEU9KsceveBsXC5mJpnADqcGSWw5CGUA==
X-Received: by 2002:a17:907:1ca9:b0:a87:31c:c6c4 with SMTP id
 a640c23a62f3a-a991bd497d1mr254505966b.24.1728052896290; 
 Fri, 04 Oct 2024 07:41:36 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a992e623dc4sm64666b.46.2024.10.04.07.41.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Oct 2024 07:41:36 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v7 01/10] modules: make .module_license read-only
Date: Fri,  4 Oct 2024 15:41:23 +0100
Message-Id: <20241004144132.193965-2-mate.kukri@canonical.com>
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKQ3VycmVudGx5IC5tb2R1bGVf
bGljZW5zZSBpcyBzZXQgd3JpdGFibGUgKHRoYXQgaXMsIHRoZSBzZWN0aW9uIGhhcyB0aGUKU0hG
X1dSSVRFIGZsYWcgc2V0KSBpbiB0aGUgbW9kdWxlJ3MgRUxGIGhlYWRlcnMuICBUaGlzIHByb2Jh
Ymx5IG5ldmVyCmFjdHVhbGx5IG1hdHRlcnMsIGJ1dCBpdCBjYW4ndCBwb3NzaWJseSBiZSBjb3Jy
ZWN0LgoKVGhpcyBwYXRjaCBzZXRzIHRoYXQgZGF0YSBhcyAiY29uc3QiLCB3aGljaCBjYXVzZXMg
dGhhdCBmbGFnIG5vdCB0byBiZQpzZXQuCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpv
bmVzQHJlZGhhdC5jb20+ClNpZ25lZC1vZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRq
ZWVpbGVyc0BvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3Jp
QGNhbm9uaWNhbC5jb20+ClJldmlld2VkLUJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2RsLmggfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGwu
aCBiL2luY2x1ZGUvZ3J1Yi9kbC5oCmluZGV4IGNkMWY0NmM4Yi4uNzUwZmM4ZDNkIDEwMDY0NAot
LS0gYS9pbmNsdWRlL2dydWIvZGwuaAorKysgYi9pbmNsdWRlL2dydWIvZGwuaApAQCAtMTE5LDcg
KzExOSw3IEBAIGdydWJfbW9kX2ZpbmkgKHZvaWQpCiAjZGVmaW5lIEFUVFJJQlVURV9VU0VEIF9f
dW51c2VkX18KICNlbmRpZgogI2RlZmluZSBHUlVCX01PRF9MSUNFTlNFKGxpY2Vuc2UpCVwKLSAg
c3RhdGljIGNoYXIgZ3J1Yl9tb2R1bGVfbGljZW5zZVtdIF9fYXR0cmlidXRlX18gKChzZWN0aW9u
IChHUlVCX01PRF9TRUNUSU9OIChtb2R1bGVfbGljZW5zZSkpLCBBVFRSSUJVVEVfVVNFRCkpID0g
IkxJQ0VOU0U9IiBsaWNlbnNlOworICBzdGF0aWMgY29uc3QgY2hhciBncnViX21vZHVsZV9saWNl
bnNlW10gX19hdHRyaWJ1dGVfXyAoKHNlY3Rpb24gKEdSVUJfTU9EX1NFQ1RJT04gKG1vZHVsZV9s
aWNlbnNlKSksIEFUVFJJQlVURV9VU0VEKSkgPSAiTElDRU5TRT0iIGxpY2Vuc2U7CiAjZGVmaW5l
IEdSVUJfTU9EX0RFUChuYW1lKQlcCiBzdGF0aWMgY29uc3QgY2hhciBncnViX21vZHVsZV9kZXBl
bmRfIyNuYW1lW10gXAogIF9fYXR0cmlidXRlX18oKHNlY3Rpb24oR1JVQl9NT0RfU0VDVElPTiht
b2RkZXBzKSksIEFUVFJJQlVURV9VU0VEKSkgPSAjbmFtZQotLSAKMi4zOS4yCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
