Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F3260C54798
	for <grub-devel@archiver.kernel.org>; Fri, 23 Feb 2024 17:12:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rdZ4D-0007l0-Ey; Fri, 23 Feb 2024 12:10:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rdYo8-0006vZ-U1
 for grub-devel@gnu.org; Fri, 23 Feb 2024 11:53:57 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rdYo6-0003XC-Jw
 for grub-devel@gnu.org; Fri, 23 Feb 2024 11:53:56 -0500
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 98A8C3FA63
 for <grub-devel@gnu.org>; Fri, 23 Feb 2024 16:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1708707230;
 bh=6QixJ+VAyGPCsRdM9x2pW3mo5qPgGdRnYvmN2RuNGHg=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=SspnV92e5G4aftfFS4+d5XORd3/Eu0Iwy6nZ/tsvLguRiI62k0Lwfa6D2w3FS8KKx
 FoHaGB8gRSf7fGx31hyE0TOpn5VOk2WwNtvnkIBhJJiU9obqFA8liYFEKiDH+KC7sA
 74RUDMGeEvjdgCorym3PMDT9tDc7EfbLt8X+SHiNXGUGgJjoduRnal+G9SVN0YS9WQ
 5tXeBsHZ0etK9BU8N3ww3DjRZX5dPVvHQbE5WG9ZirwuJmSR6CUOGMGmx5v7ZuOuFa
 nV71NIbzdUbupMcv/9xPTmpYAJ1OOKzfJ5L79wqe+NhqH3rfZ9XZ2/uF2IjK5wNYit
 STJJBqyqiN50w==
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-41276894e76so4811975e9.0
 for <grub-devel@gnu.org>; Fri, 23 Feb 2024 08:53:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708707230; x=1709312030;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=6QixJ+VAyGPCsRdM9x2pW3mo5qPgGdRnYvmN2RuNGHg=;
 b=f0iFXsXIGiUHdzdbHJ7Aq2ljsfJ1yVRY9a++MK9GzvATEQfuVhuOTYLC/Ee6hL0eHI
 jDeZKDVLqMnsoyqyQKi5bAJU2jPY8ChUuLmFLYUBVItUY10QWXFUUSPpgy7se6dg2b1Y
 Kf96U6X4WmMx75u7JpU18JctXAxSx8otxIsiaElaXhiCiCqF2H1TwBeLuezMjwvlMtf2
 61e4AXWprAUByT7tNgbSOm5636toz6o5qBNJsEUND0JXpT+ai4NHlEm037fzLx2xa0ax
 Kgbk4PZ3aHB540VokF7/9PXnkv+e/DxXi0GvUft8your/N2giCfwZ6+FwL4MOhgCbde4
 44GQ==
X-Gm-Message-State: AOJu0YyVLajydOt5Q7rNQXNsBO/PTBm8sVXuYgy+i/3hL87tn5qEZ/Pd
 d+PtXV5cgTSnDIii1oG23Toija+zv/6FEWtC2DxOakYVUB8pkccGTTAkIrB/A49j2NwQ31g1IIW
 um+5A+g3W68BpRpCL+roWs1lCNntYJ24QLGUyDlPqOar5LYRk0yvIBC3ri4tw8DmVFfHXhC2h
X-Received: by 2002:a05:600c:4fd4:b0:412:90d1:297a with SMTP id
 o20-20020a05600c4fd400b0041290d1297amr292821wmq.8.1708707230184; 
 Fri, 23 Feb 2024 08:53:50 -0800 (PST)
X-Google-Smtp-Source: AGHT+IGnM9OzWWfAyDg5trI+y1IyPNOziA/tILu2WUyz23Aj1wvU0xGcbwi17396yVdz6hUD2RDIuQ==
X-Received: by 2002:a05:600c:4fd4:b0:412:90d1:297a with SMTP id
 o20-20020a05600c4fd400b0041290d1297amr292809wmq.8.1708707229855; 
 Fri, 23 Feb 2024 08:53:49 -0800 (PST)
Received: from lungo.lan.mkukri.xyz ([137.220.117.54])
 by smtp.gmail.com with ESMTPSA id
 l28-20020a05600c1d1c00b0041270c2b95esm3052960wms.29.2024.02.23.08.53.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 23 Feb 2024 08:53:49 -0800 (PST)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: David F <davidf@terabyteunlimited.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH] efidisk: Breakup large reads into batches
Date: Fri, 23 Feb 2024 16:53:37 +0000
Message-Id: <20240223165336.252125-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.066,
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

RnJvbTogRGF2aWQgRiA8ZGF2aWRmQHRlcmFieXRldW5saW1pdGVkLmNvbT4KCldvcmsgYXJvdW5k
IGZpcm13YXJlIGJ1Z3MgdGhhdCBjYXVzZSBsYXJnZSByZWFkcyB0byBmYWlsIGZyb20gY2VydGFp
bgpkZXZpY2VzLgoKUmVwb3J0LUJ5OiBEYXZpZCBGIDxkYXZpZGZAdGVyYWJ5dGV1bmxpbWl0ZWQu
Y29tPgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+
Ci0tLQogZ3J1Yi1jb3JlL2Rpc2svZWZpL2VmaWRpc2suYyB8IDQzICsrKysrKysrKysrKysrKysr
KysrKysrKystLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDMwIGluc2VydGlvbnMoKyksIDEz
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMg
Yi9ncnViLWNvcmUvZGlzay9lZmkvZWZpZGlzay5jCmluZGV4IDNiNWVkNTY5MS4uMDc5YjcyYWI3
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZGlzay9lZmkvZWZpZGlzay5jCisrKyBiL2dydWItY29y
ZS9kaXNrL2VmaS9lZmlkaXNrLmMKQEAgLTI3LDYgKzI3LDkgQEAKICNpbmNsdWRlIDxncnViL2Vm
aS9lZmkuaD4KICNpbmNsdWRlIDxncnViL2VmaS9kaXNrLmg+CiAKKy8qIGJyZWFrIHVwIGlvIHRv
IHByZXZlbnQgcHJvYmxlbXMgdW5kZXIgc29tZSBVRUZJIGVudnJpb25tZW50cyAqLworI2RlZmlu
ZSBFRklESVNLX0NfTUFYSU9TRUNTIDB4MTAwVQorCiBzdHJ1Y3QgZ3J1Yl9lZmlkaXNrX2RhdGEK
IHsKICAgZ3J1Yl9lZmlfaGFuZGxlX3QgaGFuZGxlOwpAQCAtNTk5LDIwICs2MDIsMzQgQEAgZ3J1
Yl9lZmlkaXNrX3JlYWQgKHN0cnVjdCBncnViX2Rpc2sgKmRpc2ssIGdydWJfZGlza19hZGRyX3Qg
c2VjdG9yLAogCQkgICBncnViX3NpemVfdCBzaXplLCBjaGFyICpidWYpCiB7CiAgIGdydWJfZWZp
X3N0YXR1c190IHN0YXR1czsKKyAgZ3J1Yl9zaXplX3Qgc2VjdG9yX2NvdW50OwogCi0gIGdydWJf
ZHByaW50ZiAoImVmaWRpc2siLAotCQkicmVhZGluZyAweCVseCBzZWN0b3JzIGF0IHRoZSBzZWN0
b3IgMHglbGx4IGZyb20gJXNcbiIsCi0JCSh1bnNpZ25lZCBsb25nKSBzaXplLCAodW5zaWduZWQg
bG9uZyBsb25nKSBzZWN0b3IsIGRpc2stPm5hbWUpOwotCi0gIHN0YXR1cyA9IGdydWJfZWZpZGlz
a19yZWFkd3JpdGUgKGRpc2ssIHNlY3Rvciwgc2l6ZSwgYnVmLCAwKTsKLQotICBpZiAoc3RhdHVz
ID09IEdSVUJfRUZJX05PX01FRElBKQotICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9P
VVRfT0ZfUkFOR0UsIE5fKCJubyBtZWRpYSBpbiBgJXMnIiksIGRpc2stPm5hbWUpOwotICBlbHNl
IGlmIChzdGF0dXMgIT0gR1JVQl9FRklfU1VDQ0VTUykKLSAgICByZXR1cm4gZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfUkVBRF9FUlJPUiwKLQkJICAgICAgIE5fKCJmYWlsdXJlIHJlYWRpbmcgc2VjdG9y
IDB4JWxseCBmcm9tIGAlcyciKSwKLQkJICAgICAgICh1bnNpZ25lZCBsb25nIGxvbmcpIHNlY3Rv
ciwKLQkJICAgICAgIGRpc2stPm5hbWUpOworICAvKiBicmVhayB1cCByZWFkcyB0byBFRklESVNL
X0NfTUFYSU9TRUNTIHNpemUgY2h1bmtzICovCisgIGRvCisgICAgeworICAgICAgLyogZGV0ZXJt
aW5lIG51bWJlciBvZiBzZWN0b3JzIHRoaXMgY3ljbGUgKi8KKyAgICAgIHNlY3Rvcl9jb3VudCA9
IChzaXplID4gRUZJRElTS19DX01BWElPU0VDUykgPyBFRklESVNLX0NfTUFYSU9TRUNTIDogc2l6
ZTsKKworICAgICAgLyogb3V0cHV0IGRlYnVnIGluZm9ybWF0aW9uICovCisgICAgICBncnViX2Rw
cmludGYgKCJlZmlkaXNrIiwKKwkJICAgICJyZWFkaW5nIDB4JWx4IHNlY3RvcnMgYXQgdGhlIHNl
Y3RvciAweCVsbHggZnJvbSAlc1xuIiwKKwkJICAgICh1bnNpZ25lZCBsb25nKSBzZWN0b3JfY291
bnQsICh1bnNpZ25lZCBsb25nIGxvbmcpIHNlY3RvciwgZGlzay0+bmFtZSk7CisKKyAgICAgIHN0
YXR1cyA9IGdydWJfZWZpZGlza19yZWFkd3JpdGUgKGRpc2ssIHNlY3Rvciwgc2VjdG9yX2NvdW50
LCBidWYsIDApOworCisgICAgICBpZiAoc3RhdHVzID09IEdSVUJfRUZJX05PX01FRElBKQorCXJl
dHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsIE5fKCJubyBtZWRpYSBpbiBg
JXMnIiksIGRpc2stPm5hbWUpOworICAgICAgaWYgKHN0YXR1cyAhPSBHUlVCX0VGSV9TVUNDRVNT
KQorCXJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9SRUFEX0VSUk9SLAorCQkJICAgTl8oImZh
aWx1cmUgcmVhZGluZyAweCVseCBzZWN0b3IocykgZnJvbSBzZWN0b3IgMHglbGx4IG9uIGAlcyci
KSwKKwkJCSAgICh1bnNpZ25lZCBsb25nKSBzZWN0b3JfY291bnQsICh1bnNpZ25lZCBsb25nIGxv
bmcpIHNlY3RvciwgZGlzay0+bmFtZSk7CisKKyAgICAgIC8qIG5leHQgY3ljbGUgKi8KKyAgICAg
IGJ1ZiArPSAoZ3J1Yl9lZmlfdWludG5fdCkgc2VjdG9yX2NvdW50IDw8IGRpc2stPmxvZ19zZWN0
b3Jfc2l6ZTs7CisgICAgICBzZWN0b3IgKz0gc2VjdG9yX2NvdW50OworICAgICAgc2l6ZSAtPSBz
ZWN0b3JfY291bnQ7CisgICAgfQorICB3aGlsZSAoc2l6ZSk7CiAKICAgcmV0dXJuIEdSVUJfRVJS
X05PTkU7CiB9Ci0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
