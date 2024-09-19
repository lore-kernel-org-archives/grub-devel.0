Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12E91CF3962
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 16:33:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srK4r-0002J9-EG; Thu, 19 Sep 2024 12:32:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4l-0001sj-I2
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:15 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4j-0000JS-1h
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:15 -0400
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id DD3B44060E
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 16:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1726763528;
 bh=12Q8b8Ojr47yOoUhyreQodnCQ/xgJvNOPEMqHfm3HRM=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=R8/TEDCMnAFL1rExxNtbhh7kJWKiRQktS20ufOSl2LovZqcDmuApoGQDLhUmDI+Iy
 CTSHDOGCBGcVli2duXR4ma7jfw/anayeMz8oRW/+u+S7FHGaQ2scFYJ9y7TcdcSXSj
 F2V7KjqaNQLDSX1sP+o3L5XOlpzUUyBpjuGmGN0PuUy3lyNwn0jOIm9d6ITZeDvm+r
 gyhcKS51tP1YWDXt6mhb3YO/8LJJCLk019lsqvRqSRfJqCW+aZJQ/G0Ef993WB5V11
 wFi10XBTXB5nIvmDM9fjBsJjTs2jWjY5NpScHIn6qoztw7pxHYVQqyst/IXAnQdPG2
 A44DOElggRoKQ==
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-42cae209243so6317495e9.1
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 09:32:08 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726763528; x=1727368328;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=12Q8b8Ojr47yOoUhyreQodnCQ/xgJvNOPEMqHfm3HRM=;
 b=S/5HjBr0sRp4WXciSbTVJ1Bg1DA8UdG+iZiws82Dr9BCmjvNBNaxnEIQMrYMcOphlF
 1BCjkhoRTSnHwGobePeCPdxr4DuROtRgnqeE7nhFkKNp/+yKVeEvmlhA9bYRKWeYwI3Y
 XpxRYxGBLXW8LatT9LYVQCVjXA9pgauY8D9FcfQVEOeTr8IO87A5edbYMRveqfzJOID4
 +ILF57l/Y56zFMtXlxFAUKBEp296NS28YTOexbKPwdtTSo29DEEJp9usOfQAsjQ3bfQ5
 miZFh238G44siK1McThGA+mqvKxAD0T/UtFq4maN/9z93VXld72b3ZhUEU/PxSenX35X
 Uafw==
X-Gm-Message-State: AOJu0YzycFubqpGjXMeE2gl5aMWanw598SDhBiJMd9MlvUXqjheTFNNS
 z/BwMtbeDXfJU2x6J7Xs0HIMAra9v88wWgcSnDO5meGSPAgaqEJJiBaZn4I4N5AunFswMTMqM9H
 azwAou+pQNo7jT79PN36fQyEqm5DMF1nk7POGycQCCAlbNsWUqAAApg/1hdxOWH/GLp/8+xD7
X-Received: by 2002:a05:600c:3b11:b0:426:5440:8541 with SMTP id
 5b1f17b1804b1-42e5c0b6cc1mr94949395e9.27.1726763527940; 
 Thu, 19 Sep 2024 09:32:07 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFp06J7GqNTYFbb0slyMHop3VvY4MZ90QCSVWzXqvPlFbevaQc5QiY81HP5st19NDaqjnf4Rg==
X-Received: by 2002:a05:600c:3b11:b0:426:5440:8541 with SMTP id
 5b1f17b1804b1-42e5c0b6cc1mr94949255e9.27.1726763527605; 
 Thu, 19 Sep 2024 09:32:07 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37a4132cb1asm174192f8f.22.2024.09.19.09.32.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 09:32:07 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 01/10] modules: make .module_license read-only
Date: Thu, 19 Sep 2024 17:31:55 +0100
Message-Id: <20240919163204.210016-2-mate.kukri@canonical.com>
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
