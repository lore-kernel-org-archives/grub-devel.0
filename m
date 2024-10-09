Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 22801CED62A
	for <grub-devel@archiver.kernel.org>; Wed,  9 Oct 2024 08:18:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syRsy-0000CL-KM; Wed, 09 Oct 2024 04:17:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRss-00008u-Qj
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:17:27 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsq-00078i-6O
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:17:26 -0400
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id C4F9E3F5E4
 for <grub-devel@gnu.org>; Wed,  9 Oct 2024 08:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728461824;
 bh=oS5w9joqc28TDuCpT8Cs903LiqCqXAD7MKB6ibomZ8E=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=QVXGIiyk0Gr3TjD5az6qVUMQ1Go+4z6n0kFuYk40LBU4eVDRrOdMo9uu1pxXW2hqR
 N/H5ps2vUSJBEDQUyIqiONdBtCfsITfK8V2BRJm7wE7UVzyA1Bd8yJ7R0/+OvhHNIs
 KUlS8uVQkyd911om/q68N5y4enhMa+9Vtl3U7Lp71lifP7uKZR4sH/CtJtgrotlLW1
 wl8wbrQf+/SXKnrb/baZ1jOxW2VPWTEVNO7pO/77Yv2jN4XXdoSVbtnyQZlJrdRaJC
 EcAY3kbag0eeBrian8BfT5iBs4q64qdfDnGU8ZJuqlLqY3xCzvhvRn+swApMByUJeu
 IvdETpFC8Z1uQ==
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-42cae209243so42168945e9.1
 for <grub-devel@gnu.org>; Wed, 09 Oct 2024 01:17:04 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728461810; x=1729066610;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=oS5w9joqc28TDuCpT8Cs903LiqCqXAD7MKB6ibomZ8E=;
 b=mMUqHkpAZlxvgsnAf7SOqXkrVSnX+OW0PPrACrZnfab1NcK+BkE5rk18H6OpGdagVC
 XhI4ATvIrHAhSlchEQc0ZHLpD0bshonrdSut4OfL3WoD6Nuq1VKUwf69nGF/cdA5YlGa
 SXQ3z3dymnCaOYQ04JbR/F9GhPiyfOYfzO9QWdwA6yLKUjZN+uCBPqEQFXC3Xqz7aMbs
 Ya6oOIBGlqBsRxwnLOxu/pKah38jJs0IRuXmcNwh2ndcgBq0ghO6u0kQqx10VCf2FBSw
 T0Oci9bkW2J/05oSTHDeawdKchC0d7cChfyrjDt2JKU60zBHNL7AvAnf/tZAB2PEvsnH
 qUQA==
X-Gm-Message-State: AOJu0YwUfdXJ9G5NPCIW42UJNTHWJX01HYYeCjfwPnF7cYCV3rkrMJUo
 36wANC7Bn6vKK1gJ4RGq7a69S4cV9C+kTR4A4reWGnMhwQIW2p4Bp9I3LNscuCyQQJ5S36OrRhr
 zQck1RncrQX+DcOAvwbjmX9/QPfETVYf/T5x9FC3w47vSWWdoS7tbCmANe0Dhgc3tzR7z2zsK
X-Received: by 2002:a05:600c:b92:b0:428:1b0d:8657 with SMTP id
 5b1f17b1804b1-430d7487958mr10581515e9.22.1728461810328; 
 Wed, 09 Oct 2024 01:16:50 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGkVMrk+yuQ+Xe36mId5EKX57XC2jGv7yFXg9o9IMypPrqRPEqIGwfc51YSW34HEe6Mm1ac1Q==
X-Received: by 2002:a05:600c:b92:b0:428:1b0d:8657 with SMTP id
 5b1f17b1804b1-430d7487958mr10581335e9.22.1728461809966; 
 Wed, 09 Oct 2024 01:16:49 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4304efc2b1bsm31561045e9.1.2024.10.09.01.16.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Oct 2024 01:16:49 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 03/10] modules: Don't allocate space for non-allocable
 sections.
Date: Wed,  9 Oct 2024 09:16:38 +0100
Message-Id: <20241009081645.27489-4-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20241009081645.27489-1-mate.kukri@canonical.com>
References: <20241009081645.27489-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.151,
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
