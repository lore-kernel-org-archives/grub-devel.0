Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D483C4345F
	for <grub-devel@archiver.kernel.org>; Sun, 14 Apr 2024 11:04:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvxep-000282-09; Sun, 14 Apr 2024 07:04:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <culu.gyx@gmail.com>)
 id 1rvxen-00027r-Ge
 for grub-devel@gnu.org; Sun, 14 Apr 2024 07:04:21 -0400
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <culu.gyx@gmail.com>)
 id 1rvxel-0002o0-0V
 for grub-devel@gnu.org; Sun, 14 Apr 2024 07:04:20 -0400
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-5d8b70b39efso1590601a12.0
 for <grub-devel@gnu.org>; Sun, 14 Apr 2024 04:04:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1713092657; x=1713697457; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=lq9BM1uIwcGkuDWl5hQwYYv+/Brsw0Onqjc/LOEJ5bs=;
 b=Ijs8vWpuIjaKS+2ozl5ZFjfp6HapZeOlPHbs59Hmi2bIAHIOlsR29dGGeGXxeoC3du
 Gv9y1XSzIcC8/Gsm1Z+SpcVXKJYtEY/ziDv81wZ39ouCmYCoqOxsMBP/Dz5hX/yvLQfO
 qxiegMW2hFzpCxq1yuNm0hb8bH+sGpZweF/FZ7c10TVSvmLwGP0guMIvIdqeVnPNA6Vv
 NBmQcw9xzJzg/EWSepzHY2SaSxDqFf1NGYUh0/CF2aeXxIp2t/sS58vH72a9j9z/3qxb
 hmZct22J3Vs4uJOH2V5v6w3w6rAaCdQVnP+4PXUyD4TfHhkEcbNgowosa7JO5DrinTPL
 xmsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713092657; x=1713697457;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=lq9BM1uIwcGkuDWl5hQwYYv+/Brsw0Onqjc/LOEJ5bs=;
 b=apzO12k/XQznwt3X3y/GwMwPHINuDoCvrqYySZyqgbPx2pkpwEZ87hR1P0jOQ7DRLs
 1RnqS2w1i3JQR1VvVorGL2eyW+T7kbAy9XetWZdFaO0xYHadqg7w8bKJxCyHFUZDFwWI
 4lRWjJeGXOWoDOXbHNFS/a7jCmej0gSuU8Cvv3/0OJFIBAzeBYID740Dssb+2eD0TXgr
 dCaDU+zevi88h0G5j7xZUpg9R09t+M6kyYWO7XQ7OzNTDEBQBcDITIKO0iccWpL9LS3U
 LDCceqi1X2WuJIGqeGTW0icswvdcA1oSHp4mLR0Pj7w0BG+6Tc5pCj6c03/w3Bvk9yXu
 ASvQ==
X-Gm-Message-State: AOJu0YwJ5kl8L0sjwil11EO3HQRZFxD0R7JCDesbxTS4dCc3o133OoF/
 ZWEQ111Qeq3sBR8+2G2aTVufPVi/7KPY4IisorAYQuiz4Fg2yj+fJrsmgQ==
X-Google-Smtp-Source: AGHT+IEexS4X7ETeDXCuiaIM6bLDdHpPKricFgN/82BaAU6F837cMwNrz6X1ZPeodUOrkHVMdOo1TA==
X-Received: by 2002:a05:6a20:2d0c:b0:1a9:9c31:be8e with SMTP id
 g12-20020a056a202d0c00b001a99c31be8emr7117768pzl.20.1713092657031; 
 Sun, 14 Apr 2024 04:04:17 -0700 (PDT)
Received: from eupho.mon.moe ([240f:107:dce9:1:fe34:97ff:fe6b:7200])
 by smtp.gmail.com with ESMTPSA id
 q2-20020a17090ad38200b002a232e4f9ddsm5281910pju.34.2024.04.14.04.04.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 14 Apr 2024 04:04:16 -0700 (PDT)
From: GUO Yixuan <culu.gyx@gmail.com>
To: grub-devel@gnu.org
Cc: Yixuan Guo <gyx@google.com>
Subject: [PATCH] grub_diskfilter_memberlist: recurse into lv nodes.
Date: Sun, 14 Apr 2024 20:03:56 +0900
Message-ID: <20240414110356.30794-1-culu.gyx@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=culu.gyx@gmail.com; helo=mail-pg1-x52c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogWWl4dWFuIEd1byA8Z3l4QGdvb2dsZS5jb20+CgpUaGlzIGFwcGxpZXMgdG8gbHZtMiBM
VnMgd2l0aCByZWR1bmRhbmN5LCB3aGljaCB1c2UgaW50ZXJuYWwgTFZzLCBzbyBpdCdzCm5lY2Vz
c2FyeSB0byBnbyBpbnRvIHNlZy0+bm9kZXNbal0ubHYgdG8gZmluZCB0aGUgdW5kZXJseWluZyBQ
Vi4KCkV4YW1wbGUgb2YgYSByYWlkMSBMViBhbmQgaXRzIGludGVybmFsIExWcywgY3JlYXRlZCB3
aXRoIGx2bTIuCgrilJzilIB2ZGIzICAgICAgICAgICAgICAgICAgICAgICAgMjU0OjE5ICAgMCAg
OS4zRyAgMCBwYXJ0CuKUgiDilJTilIB2ZGIzX2NyeXB0ICAgICAgICAgICAgICAgIDI1MzozICAg
IDAgIDkuM0cgIDAgY3J5cHQK4pSCICAg4pSc4pSAY3J5cHQtLXZnLXJvb3Rfcm1ldGFfMCAgMjUz
OjExICAgMCAgICA0TSAgMCBsdm0K4pSCICAg4pSCIOKUlOKUgGNyeXB0LS12Zy1yb290ICAgICAg
ICAyNTM6MTUgICAwICAgIDFHICAwIGx2bQrilIIgICDilJTilIBjcnlwdC0tdmctcm9vdF9yaW1h
Z2VfMCAyNTM6MTIgICAwICAgIDFHICAwIGx2bQrilIIgICAgIOKUlOKUgGNyeXB0LS12Zy1yb290
ICAgICAgICAyNTM6MTUgICAwICAgIDFHICAwIGx2bQrilJzilIB2ZGI0ICAgICAgICAgICAgICAg
ICAgICAgICAgMjU0OjIwICAgMCAgOS4zRyAgMCBwYXJ0CuKUgiDilJTilIB2ZGI0X2NyeXB0ICAg
ICAgICAgICAgICAgIDI1Mzo0ICAgIDAgIDkuM0cgIDAgY3J5cHQK4pSCICAg4pSc4pSAY3J5cHQt
LXZnLXJvb3Rfcm1ldGFfMSAgMjUzOjEzICAgMCAgICA0TSAgMCBsdm0K4pSCICAg4pSCIOKUlOKU
gGNyeXB0LS12Zy1yb290ICAgICAgICAyNTM6MTUgICAwICAgIDFHICAwIGx2bQrilIIgICDilJTi
lIBjcnlwdC0tdmctcm9vdF9yaW1hZ2VfMSAyNTM6MTQgICAwICAgIDFHICAwIGx2bQrilIIgICAg
IOKUlOKUgGNyeXB0LS12Zy1yb290ICAgICAgICAyNTM6MTUgICAwICAgIDFHICAwIGx2bQoKQ3Vy
cmVudGx5LCBncnViLXByb2JlIHJldHVybnMgaW5jb21wbGV0ZSByZXN1bHRzIGZvciB0aGVzZSBM
VnMgaWYgdGhlaXIgUFZzCmFyZSBlbmNyeXB0ZWQ6CiQgZ3J1Yi1wcm9iZSAtdCBhYnN0cmFjdGlv
biAtZCAvZGV2L2NyeXB0LXZnL3Jvb3QKbHZtCgpUaGlzIHBhdGNoIGFsbG93cyBncnViLXByb2Jl
IHRvIGRldGVjdCB0aGUgdW5kZXJseWluZyBjcnlwdG9kaXNrIGNvcnJlY3RseToKJCAuL2dydWIt
cHJvYmUgLXQgYWJzdHJhY3Rpb24gLWQgL2Rldi9jcnlwdC12Zy9yb290CmNyeXB0b2Rpc2sKbHVr
czIKZ2NyeV9yaWpuZGFlbApnY3J5X3Jpam5kYWVsCmdjcnlfc2hhMjU2CmNyeXB0b2Rpc2sKbHVr
czIKZ2NyeV9yaWpuZGFlbApnY3J5X3Jpam5kYWVsCmdjcnlfc2hhMjU2Cmx2bQoKU2lnbmVkLW9m
Zi1ieTogWWl4dWFuIEd1byA8Z3l4QGdvb2dsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Rpc2svZGlz
a2ZpbHRlci5jIHwgMjQgKysrKysrKysrKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwg
MjIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
ZGlzay9kaXNrZmlsdGVyLmMgYi9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMKaW5kZXggMjFl
MjM5NTExLi42YzI0Y2FiY2UgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIu
YworKysgYi9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMKQEAgLTI5MSw5ICsyOTEsOCBAQCBn
cnViX2Rpc2tmaWx0ZXJfaXRlcmF0ZSAoZ3J1Yl9kaXNrX2Rldl9pdGVyYXRlX2hvb2tfdCBob29r
LCB2b2lkICpob29rX2RhdGEsCiAKICNpZmRlZiBHUlVCX1VUSUwKIHN0YXRpYyBncnViX2Rpc2tf
bWVtYmVybGlzdF90Ci1ncnViX2Rpc2tmaWx0ZXJfbWVtYmVybGlzdCAoZ3J1Yl9kaXNrX3QgZGlz
aykKK2dydWJfZGlza2ZpbHRlcl9tZW1iZXJsaXN0X2x2IChzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVy
X2x2ICpsdikKIHsKLSAgc3RydWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHYgPSBkaXNrLT5kYXRh
OwogICBncnViX2Rpc2tfbWVtYmVybGlzdF90IGxpc3QgPSBOVUxMLCB0bXA7CiAgIHN0cnVjdCBn
cnViX2Rpc2tmaWx0ZXJfcHYgKnB2OwogICBncnViX2Rpc2tfcHVsbF90IHB1bGw7CkBAIC0zNjcs
NiArMzY2LDIwIEBAIGdydWJfZGlza2ZpbHRlcl9tZW1iZXJsaXN0IChncnViX2Rpc2tfdCBkaXNr
KQogCSAgdG1wLT5uZXh0ID0gbGlzdDsKIAkgIGxpc3QgPSB0bXA7CiAJfQorICAgICAgZWxzZSBp
ZiAoc2VnLT5ub2Rlc1tqXS5sdiAhPSBOVUxMKQorCXsKKwkgIHRtcCA9IGdydWJfZGlza2ZpbHRl
cl9tZW1iZXJsaXN0X2x2KHNlZy0+bm9kZXNbal0ubHYpOworCSAgaWYgKHRtcCA9PSBOVUxMKQor
CSAgICBnb3RvIGZhaWw7CisJICBpZiAobGlzdCAhPSBOVUxMKQorCSAgICB7CisJICAgICAgZ3J1
Yl9kaXNrX21lbWJlcmxpc3RfdCB0YWlsID0gdG1wOworCSAgICAgIHdoaWxlICh0YWlsLT5uZXh0
ICE9IE5VTEwpCisJCXRhaWwgPSB0YWlsLT5uZXh0OworCSAgICAgIHRhaWwtPm5leHQgPSBsaXN0
OworCSAgICB9CisJICBsaXN0ID0gdG1wOworCX0KIAogICByZXR1cm4gbGlzdDsKIApAQCAtMzgx
LDYgKzM5NCwxMyBAQCBncnViX2Rpc2tmaWx0ZXJfbWVtYmVybGlzdCAoZ3J1Yl9kaXNrX3QgZGlz
aykKICAgcmV0dXJuIE5VTEw7CiB9CiAKK3N0YXRpYyBncnViX2Rpc2tfbWVtYmVybGlzdF90Citn
cnViX2Rpc2tmaWx0ZXJfbWVtYmVybGlzdCAoZ3J1Yl9kaXNrX3QgZGlzaykKK3sKKyAgc3RydWN0
IGdydWJfZGlza2ZpbHRlcl9sdiAqbHYgPSBkaXNrLT5kYXRhOworICByZXR1cm4gZ3J1Yl9kaXNr
ZmlsdGVyX21lbWJlcmxpc3RfbHYobHYpOworfQorCiB2b2lkCiBncnViX2Rpc2tmaWx0ZXJfZ2V0
X3BhcnRtYXAgKGdydWJfZGlza190IGRpc2ssCiAJCQkgICAgIHZvaWQgKCpjYikgKGNvbnN0IGNo
YXIgKnBtLCB2b2lkICpkYXRhKSwKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
