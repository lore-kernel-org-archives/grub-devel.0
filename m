Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 22DA6CF395D
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 16:32:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srK4o-0001xG-Dx; Thu, 19 Sep 2024 12:32:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4k-0001nu-EV
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:14 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4i-0000Je-A3
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:14 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 27A0B40622
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 16:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1726763530;
 bh=oS5w9joqc28TDuCpT8Cs903LiqCqXAD7MKB6ibomZ8E=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=Lgk8i/3nQDuYO9W4l+pBO6lBrPBKwbrmsOfv1LTDV66EdouX289B8yeBhanXf5Crg
 5e62Vnwut6xVzY6haSDGz08rkYAG9hxtCXd8qxY9tyj8xJRVsVtK5camwJ8fICR9wA
 rcu9U4bRswAvQYNVQDs5eTxfNy5nx5nJEMUj0GXBj7Bblkj1ZAnWkrLoHLkfMFE3VD
 keLcF09IZoU7ZqPHVUj9Poqkw97J0thPn5kCalJ1Y1mdNBxvEEa7ScRugPzaVg8e84
 Nwo9oYGSwJNx+bk6wULF6IHprKMvOpNalzvJFq0a8zF+9z0mFFhvqTrAKxqnN7g8in
 gavhideorMUCw==
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-42cb0b0514bso8387135e9.1
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 09:32:10 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726763529; x=1727368329;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=oS5w9joqc28TDuCpT8Cs903LiqCqXAD7MKB6ibomZ8E=;
 b=Unb/7uVfNotGeaFY3eqyEb9S95/CytzhW5NRoIEhoE964ako5qFBPKYcU1RuyejED9
 XZZTmm/kM8YHi0MMAl2TJHwx6QzPwGzS9mtzLarrGUtWiK3uYlOsqGK4QdXyaYZBHoH8
 b4HYdOYXSyV/iGg+Ouonf70xnx0+yJnvBi7DdJVga6m6tiIhIDT+ZTF0YjOZn2JnXSnC
 dTdNZimN+tK1xPc2waHBtVxgjP7MJQAjDhbzIAHSQcdY7B42kAgg2d/B6af+4GRCwYZZ
 L9ZHovm/3VGmo8u7Xu1x1qiiUm6BLuZlU/y1H0LMY08Hyy6I0SDgsL1BO9SsJ7VtfidU
 GiIw==
X-Gm-Message-State: AOJu0YwT0G66JTEF2eburplPYI1EtocoL6A6QgKA4gsLyI9d1u8WY+MB
 SE3msi4AgDSbpqSe3nVtf/pMmQwhycIPqJd5XecSkrEi9Z7yP+TmdsiJyxYfP2GwHIXOQRU+zhK
 reoulUGloZGPNRwTNROrrwU2UNB7W1AC/fzHeoYqp4yjdUfiDK+M61badcN7PzuN3zL48iECM
X-Received: by 2002:a05:600c:1da0:b0:42c:b750:1a1e with SMTP id
 5b1f17b1804b1-42e7ab43460mr417055e9.0.1726763529468; 
 Thu, 19 Sep 2024 09:32:09 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFP2FDhwcDsNsj4vicSVaM5r/yVG/dnCRPbAixedGL9JpsrcqzAAIShxdpq3RVaePSWhBsE+A==
X-Received: by 2002:a05:600c:1da0:b0:42c:b750:1a1e with SMTP id
 5b1f17b1804b1-42e7ab43460mr416845e9.0.1726763529076; 
 Thu, 19 Sep 2024 09:32:09 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37a4132cb1asm174192f8f.22.2024.09.19.09.32.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 09:32:08 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 03/10] modules: Don't allocate space for non-allocable
 sections.
Date: Thu, 19 Sep 2024 17:31:57 +0100
Message-Id: <20240919163204.210016-4-mate.kukri@canonical.com>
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKQ3VycmVudGx5IHdoZW4gbG9h
ZGluZyBncnViIG1vZHVsZXMsIHdlIGFsbG9jYXRlIHNwYWNlIGZvciBhbGwgc2VjdGlvbnMsCmlu
Y2x1ZGluZyB0aG9zZSB3aXRob3V0IFNIRl9BTExPQyBzZXQuICBXZSB0aGVuIGNvcHkgdGhlIHNl
Y3Rpb25zIHRoYXQKL2RvLyBoYXZlIFNIRl9BTExPQyBzZXQgaW50byB0aGUgYWxsb2NhdGVkIG1l
bW9yeSwgbGVhdmluZyBzb21lIG9mIG91cgphbGxvY2F0aW9uIHVudG91Y2hlZCBmb3JldmVyLiAg
QWRkaXRpb25hbGx5LCBvbiBwbGF0Zm9ybXMgd2l0aCBHT1QKZml4dXBzIGFuZCB0cmFtcG9saW5l
cywgd2UgY3VycmVudGx5IGNvbXB1dGUgYWxpZ25tZW50IHJvdW5kLXVwcyBmb3IgdGhlCnNlY3Rp
b25zIGFuZCBzZWN0aW9ucyB3aXRoIHNoX3NpemUgPSAwLgoKVGhpcyBwYXRjaCByZW1vdmVzIHRo
ZSBleHRyYSBzcGFjZSBmcm9tIHRoZSBhbGxvY2F0aW9uIGNvbXB1dGF0aW9uLCBhbmQKbWFrZXMg
dGhlIGFsbG9jYXRpb24gY29tcHV0YXRpb24gbG9vcCBza2lwIGVtcHR5IHNlY3Rpb25zIGFzIHRo
ZSBsb2FkaW5nCmxvb3AgZG9lcy4KClNpZ25lZC1vZmYtYnk6IFBldGVyIEpvbmVzIDxwam9uZXNA
cmVkaGF0LmNvbT4KU2lnbmVkLW9mZi1ieTogSmFuIFNldGplLUVpbGVycyA8amFuLnNldGplZWls
ZXJzQG9yYWNsZS5jb20+ClNpZ25lZC1vZmYtYnk6IE1hdGUgS3VrcmkgPG1hdGUua3VrcmlAY2Fu
b25pY2FsLmNvbT4KUmV2aWV3ZWQtQnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21h
aWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4KLS0tCiBncnViLWNvcmUva2Vybi9kbC5jIHwgMyArKysKIDEgZmlsZSBjaGFuZ2VkLCAzIGlu
c2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9kbC5jIGIvZ3J1Yi1jb3Jl
L2tlcm4vZGwuYwppbmRleCAwYmY0MGNhYTYuLjM3ZGI5ZmFiMCAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2tlcm4vZGwuYworKysgYi9ncnViLWNvcmUva2Vybi9kbC5jCkBAIC0yMzcsNiArMjM3LDkg
QEAgZ3J1Yl9kbF9sb2FkX3NlZ21lbnRzIChncnViX2RsX3QgbW9kLCBjb25zdCBFbGZfRWhkciAq
ZSkKICAgICAgICBpIDwgZS0+ZV9zaG51bTsKICAgICAgICBpKyssIHMgPSAoY29uc3QgRWxmX1No
ZHIgKikoKGNvbnN0IGNoYXIgKikgcyArIGUtPmVfc2hlbnRzaXplKSkKICAgICB7CisgICAgICBp
ZiAocy0+c2hfc2l6ZSA9PSAwIHx8ICEocy0+c2hfZmxhZ3MgJiBTSEZfQUxMT0MpKQorCWNvbnRp
bnVlOworCiAgICAgICB0c2l6ZSA9IEFMSUdOX1VQICh0c2l6ZSwgcy0+c2hfYWRkcmFsaWduKSAr
IHMtPnNoX3NpemU7CiAgICAgICBpZiAodGFsaWduIDwgcy0+c2hfYWRkcmFsaWduKQogCXRhbGln
biA9IHMtPnNoX2FkZHJhbGlnbjsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
