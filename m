Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8953CE77188
	for <grub-devel@archiver.kernel.org>; Mon, 13 Jan 2025 03:08:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tXAnf-0002Um-HU; Sun, 12 Jan 2025 22:07:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tXAne-0002UM-H7
 for grub-devel@gnu.org; Sun, 12 Jan 2025 22:07:34 -0500
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tXAnc-0004EG-V8
 for grub-devel@gnu.org; Sun, 12 Jan 2025 22:07:34 -0500
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-5d122cf8dd1so6419090a12.2
 for <grub-devel@gnu.org>; Sun, 12 Jan 2025 19:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1736737651; x=1737342451; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xxEaqS/dNyOlfOF8GSN3x0fuAfOcSPGQhJ5pGgzT58Y=;
 b=cqH89xgQbKNhIln2rwAWRII8h8owH/zUVqNdD8kh8soOcZL7wZEpZ4LdUBg2U52bsF
 eXQN2UtdwYJ8i/wu/FLMHAA0ITbHXyxJio9pyh5YrdIYL9WA84ciOWTV0M1SOggipRhq
 qOReda8nSOGN96SNWmMdFarIoVbw2nZHBa0Px69Ojh+Gjm9jXD2jqrw43I3XOkl6eE5w
 lIGDXVvlyxN8lugzfFLir5cbPGxQVTrQwQl51cloRooLIA2NghnPvKDzOviHnDzylU8u
 Au5BSMEc4gDLEwLfcWdnWcM9Sy1OQCysaDl6OWVOrpcvuvu1/C3zgknCGACvrcfweZa7
 T9uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736737651; x=1737342451;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xxEaqS/dNyOlfOF8GSN3x0fuAfOcSPGQhJ5pGgzT58Y=;
 b=VcFTmUr1CcYrMpC2GyQAtn9wdMVlyFyx5BnslI6LurPiYbdk+g9kx/vOnt7iQzT1uu
 GblUyb9d+CWub7/ffjii7BYehd4ZUdySB57be4B+sSxzOwME3zhvXPb0SSWx9w1QOkh3
 Vo/weuyhQlxCjuw00QMqy2TMsnJ3WYjvqS0/CPutj644RBhFm4WPRzoasXqg2FbgZdDY
 R1rwKYFrsSyNrBSJjFisH4Fv5o44N9ZjwZpHnVNn4e1cOJtNLcPzJQS1f96qD0Ypi0Ir
 DyZM1NIXMQNWekK+lj11LwDjxN+b9Yb2hQJfdg7RjCRuXxuMXD/pgMdPcI8VpEDzl0eZ
 gJPw==
X-Gm-Message-State: AOJu0Yx9Eeip8YDpGlDRzAszTx1Yzyei+mHeisNxnVryRoDlhbZvuBeg
 V5EvPay5rGTVunF2baA3M5wECgZDzL/bngd6F8kakkU+9rbzRXiQ9zm5ryem+7nNt5uTy8cJQcM
 r
X-Gm-Gg: ASbGncs6vTiBZNBvAAnt313xc9hzH+C6QvS80j66HhFpwZbcKJ3Qm9cC/h7FS/aRttX
 tcBXi7ySN2Ra6mkYgSjPqHZZWeTUuevCMFk1brpWLO5DAPISwvZM88ZaJEXIepWhcwtaKl6/RIZ
 QuCWluSzZx7EosbI3JcO6gXLw0vJ26G4Np2kt0DAQfbCI1m78SrgThwLaLGpAsFKEFKtfkNAhKj
 vZOU5b4fADSo+/EwPtzL5T3914KXBMlHOiIjIkLnzNcGfpdeHAX4Bb5DnMIPLb0/u65kbSiheo6
 kEbtjDhk8as=
X-Google-Smtp-Source: AGHT+IHYVpESifAQ3Wgj9sg5TGabGW3ld3d8HyTiXpLgENApcpTe0k2f+UTWUYfM5NUokOYFXgRpZw==
X-Received: by 2002:a05:6402:2344:b0:5d9:9d06:f3ca with SMTP id
 4fb4d7f45d1cf-5d99d06f473mr10541047a12.14.1736737651507; 
 Sun, 12 Jan 2025 19:07:31 -0800 (PST)
Received: from localhost (111-240-128-227.dynamic-ip.hinet.net.
 [111.240.128.227]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-21a9f22c99csm44289835ad.164.2025.01.12.19.07.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 12 Jan 2025 19:07:31 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 04/10] tss2: Fix the missing authCommand
Date: Mon, 13 Jan 2025 11:07:07 +0800
Message-ID: <20250113030713.2119-5-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250113030713.2119-1-glin@suse.com>
References: <20250113030713.2119-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=glin@suse.com; helo=mail-ed1-x533.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3J1Yl90cG0yX3JlYWRwdWJsaWMoKSBhbmQgZ3J1Yl90cG0yX3Rlc3RwYXJtcygpIGRpZG4ndCBj
aGVjawonYXV0aENvbW1hbmQnIHdoZW4gbWFyc2hhbGluZyB0aGUgaW5wdXQgZGF0YSBidWZmZXIu
IEN1cnJlbnRseSwgdGhlcmUgaXMKbm8gY2FsbGVyIHVzaW5nIG5vbi1OVUxMICdhdXRoQ29tbWFu
ZCcuIEhvd2V2ZXIsIHRvIGF2b2lkIHRoZSBwb3RlbnRpYWwKaXNzdWUsIHRoZSBjb25kaXRpb25h
bCBjaGVjayBpcyBhZGRlZCB0byBpbnNlcnQgJ2F1dGhDb21tYW5kJyBpbnRvIHRoZQppbnB1dCBi
dWZmZXIgaWYgbmVjZXNzYXJ5LgoKQWxzbyBmaXggYSBmZXcgcG9pbnRlciBjaGVja3MuCgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL3RzczIvdHBt
Ml9jbWQuYyB8IDEwICsrKysrKystLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyks
IDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21k
LmMgYi9ncnViLWNvcmUvbGliL3RzczIvdHBtMl9jbWQuYwppbmRleCBjZDBjNmZkMzEuLjIxMWQ4
MDdkNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKKysrIGIvZ3J1
Yi1jb3JlL2xpYi90c3MyL3RwbTJfY21kLmMKQEAgLTM0MSw2ICszNDEsOCBAQCBncnViX3RwbTJf
cmVhZHB1YmxpYyAoY29uc3QgVFBNSV9ESF9PQkpFQ1RfdCBvYmplY3RIYW5kbGUsCiAgIC8qIE1h
cnNoYWwgKi8KICAgZ3J1Yl90cG0yX2J1ZmZlcl9pbml0ICgmaW4pOwogICBncnViX3RwbTJfYnVm
ZmVyX3BhY2tfdTMyICgmaW4sIG9iamVjdEhhbmRsZSk7CisgIGlmIChhdXRoQ29tbWFuZCAhPSBO
VUxMKQorICAgIGdydWJfVHNzMl9NVV9UUE1TX0FVVEhfQ09NTUFORF9NYXJzaGFsICgmaW4sIGF1
dGhDb21tYW5kKTsKICAgaWYgKGluLmVycm9yICE9IDApCiAgICAgcmV0dXJuIFRQTV9SQ19GQUlM
VVJFOwogCkBAIC0zOTgsNyArNDAwLDcgQEAgZ3J1Yl90cG0yX2xvYWQgKGNvbnN0IFRQTUlfREhf
T0JKRUNUX3QgcGFyZW50X2hhbmRsZSwKICAgLyogTWFyc2hhbCAqLwogICBncnViX3RwbTJfYnVm
ZmVyX2luaXQgKCZpbik7CiAgIGdydWJfdHBtMl9idWZmZXJfcGFja191MzIgKCZpbiwgcGFyZW50
X2hhbmRsZSk7Ci0gIGlmIChhdXRoQ29tbWFuZCkKKyAgaWYgKGF1dGhDb21tYW5kICE9IE5VTEwp
CiAgICAgZ3J1Yl9Uc3MyX01VX1RQTVNfQVVUSF9DT01NQU5EX01hcnNoYWwgKCZpbiwgYXV0aENv
bW1hbmQpOwogICBncnViX1RzczJfTVVfVFBNMkJfTWFyc2hhbCAoJmluLCBpblByaXZhdGUtPnNp
emUsIGluUHJpdmF0ZS0+YnVmZmVyKTsKICAgZ3J1Yl9Uc3MyX01VX1RQTTJCX1BVQkxJQ19NYXJz
aGFsICgmaW4sIGluUHVibGljKTsKQEAgLTQ2MSw5ICs0NjMsOSBAQCBncnViX3RwbTJfbG9hZGV4
dGVybmFsIChjb25zdCBUUE1TX0FVVEhfQ09NTUFORF90ICphdXRoQ29tbWFuZCwKIAogICAvKiBN
YXJzaGFsICovCiAgIGdydWJfdHBtMl9idWZmZXJfaW5pdCAoJmluKTsKLSAgaWYgKGF1dGhDb21t
YW5kKQorICBpZiAoYXV0aENvbW1hbmQgIT0gTlVMTCkKICAgICBncnViX1RzczJfTVVfVFBNU19B
VVRIX0NPTU1BTkRfTWFyc2hhbCAoJmluLCBhdXRoQ29tbWFuZCk7Ci0gIGlmIChpblByaXZhdGUp
CisgIGlmIChpblByaXZhdGUgIT0gTlVMTCkKICAgICBncnViX1RzczJfTVVfVFBNMkJfU0VOU0lU
SVZFX01hcnNoYWwgKCZpbiwgaW5Qcml2YXRlKTsKICAgZWxzZQogICAgIGdydWJfdHBtMl9idWZm
ZXJfcGFja191MTYgKCZpbiwgMCk7CkBAIC0xMDIzLDYgKzEwMjUsOCBAQCBncnViX3RwbTJfdGVz
dHBhcm1zIChjb25zdCBUUE1UX1BVQkxJQ19QQVJNU190ICpwYXJtcywKICAgLyogTWFyc2hhbCAq
LwogICBncnViX3RwbTJfYnVmZmVyX2luaXQgKCZpbik7CiAgIGdydWJfVHNzMl9NVV9UUE1UX1BV
QkxJQ19QQVJNU19NYXJzaGFsICgmaW4sIHBhcm1zKTsKKyAgaWYgKGF1dGhDb21tYW5kICE9IE5V
TEwpCisgICAgZ3J1Yl9Uc3MyX01VX1RQTVNfQVVUSF9DT01NQU5EX01hcnNoYWwgKCZpbiwgYXV0
aENvbW1hbmQpOwogICBpZiAoaW4uZXJyb3IgIT0gMCkKICAgICByZXR1cm4gVFBNX1JDX0ZBSUxV
UkU7CiAKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
