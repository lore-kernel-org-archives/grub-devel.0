Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C3857C27C77
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 15:58:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQLp-0000rN-O6; Wed, 12 Jun 2024 11:57:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHQLk-0000it-IY
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:57:25 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHQLi-0000Hp-Uc
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:57:24 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id E9CE03F72E
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 15:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718207839;
 bh=OKP20/NbEvDKvi2amIXdXxzT/b4W1klAc3G39SPLQMA=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=j/xbNhCeGc6/r2OOPsbTXdFKVCi2a0C50GwHmfKdKudu8AnEx8tnT5dsRKR1Cov+d
 6j4TG7Q5mgq7PLtJlz9Bozp3tgdtiiRjbVPuLAqH+5GUXbFyYfv8vNjTA+h9eWs+F5
 MkdcJZFg8TyLmw/83kxSvZfKrTTGDO2J4UxG7oGcu3pBYTBHXKzrhxUMR+3wj6Ao3+
 ocLNzpYHyZBxqHaj0nWrbfdIzlX+xH+psapr7NsqlwWDoSjaeTcyzBKCmR8HQC+dTM
 7KHNJoYihuI9AHPjhUjoh1MqBQTy6mraD+Q99uRyAQSdKzISp4REgwJBwMMu2lVML7
 q47zwcclhEXlw==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4218447b900so75625e9.0
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 08:57:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718207838; x=1718812638;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=OKP20/NbEvDKvi2amIXdXxzT/b4W1klAc3G39SPLQMA=;
 b=ZM1d69K2bnlousDU5tIhlqkGa4oURWXBr8r2tvsvjKGQGwp4IXOA1uQyMhsQhWC67d
 KEOLy9FtADiRSBv/SXkAVIejl/5GCGWyntm+J1FhiBUIn54X/E6wJFDH2rimBDKsZVL5
 ICfTEDZYIlIVU1z8SCGAcza3488cMaYzOv2WHgWoy20wwqZMWtMQDR7v//N41GeuFPlY
 yW/OePkyGKQwsgoQ9EPWqZc+T+AYEo/Af6GvJQUX69/fRvmLqDFKEuQ5zyWSyT7nj/oV
 aMEdZ9pYGIYnxEkkRst4t12LyqPMWe9MDq3gXQxLC+nEWLu7P2BQ220dJbWHkFZg7qyL
 Ro0Q==
X-Gm-Message-State: AOJu0YxzHBUSBi7lvFdaMryfNgQUm593sviHVtWmD4NTBws6jQUg7MG2
 WqQGZZgduqq1vz6XS40BtMfOt1s2mTl5I0sfXx4NqJomU7hcrSuMbb2pt2e5aSxHXo/1kJHmLLn
 S+5vpB8p6k7o7tk52KgV5IEMnSYbYkXz/L1m+mgIxVpgBtCgR3PZo8kxwBcs++Imnrqsty5pN
X-Received: by 2002:a05:600c:1c19:b0:421:805f:ab3c with SMTP id
 5b1f17b1804b1-422b88b6808mr824695e9.14.1718207838004; 
 Wed, 12 Jun 2024 08:57:18 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGbKH/V/Gs9OINCCijwZLYRJ052egLGCms2lBEo0lkk7ntA1tlEkGeojIrPf/fpo1KA+pHN8g==
X-Received: by 2002:a05:600c:1c19:b0:421:805f:ab3c with SMTP id
 5b1f17b1804b1-422b88b6808mr824475e9.14.1718207837666; 
 Wed, 12 Jun 2024 08:57:17 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35f116540d5sm12640063f8f.15.2024.06.12.08.57.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jun 2024 08:57:17 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v4 03/10] modules: Don't allocate space for non-allocable
 sections.
Date: Wed, 12 Jun 2024 16:57:06 +0100
Message-Id: <20240612155713.2195958-4-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240612155713.2195958-1-mate.kukri@canonical.com>
References: <20240612155713.2195958-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.143,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
b25pY2FsLmNvbT4KUmV2aWV3ZWQtQnk6IFZsYWRpbWlyIFNlcmJpbmVua28KLS0tCiBncnViLWNv
cmUva2Vybi9kbC5jIHwgMyArKysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9kbC5jIGIvZ3J1Yi1jb3JlL2tlcm4vZGwuYwppbmRl
eCAwYmY0MGNhYTYuLjM3ZGI5ZmFiMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZGwuYwor
KysgYi9ncnViLWNvcmUva2Vybi9kbC5jCkBAIC0yMzcsNiArMjM3LDkgQEAgZ3J1Yl9kbF9sb2Fk
X3NlZ21lbnRzIChncnViX2RsX3QgbW9kLCBjb25zdCBFbGZfRWhkciAqZSkKICAgICAgICBpIDwg
ZS0+ZV9zaG51bTsKICAgICAgICBpKyssIHMgPSAoY29uc3QgRWxmX1NoZHIgKikoKGNvbnN0IGNo
YXIgKikgcyArIGUtPmVfc2hlbnRzaXplKSkKICAgICB7CisgICAgICBpZiAocy0+c2hfc2l6ZSA9
PSAwIHx8ICEocy0+c2hfZmxhZ3MgJiBTSEZfQUxMT0MpKQorCWNvbnRpbnVlOworCiAgICAgICB0
c2l6ZSA9IEFMSUdOX1VQICh0c2l6ZSwgcy0+c2hfYWRkcmFsaWduKSArIHMtPnNoX3NpemU7CiAg
ICAgICBpZiAodGFsaWduIDwgcy0+c2hfYWRkcmFsaWduKQogCXRhbGlnbiA9IHMtPnNoX2FkZHJh
bGlnbjsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
