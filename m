Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8A9D9D6101A
	for <grub-devel@archiver.kernel.org>; Thu, 29 Jan 2026 14:11:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vlSci-0000hS-E5; Thu, 29 Jan 2026 09:03:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jinkangkang1@gmail.com>)
 id 1vlLOC-0002jd-AK
 for grub-devel@gnu.org; Thu, 29 Jan 2026 01:20:28 -0500
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jinkangkang1@gmail.com>)
 id 1vlLOA-0002ua-7W
 for grub-devel@gnu.org; Thu, 29 Jan 2026 01:20:23 -0500
Received: by mail-qt1-x834.google.com with SMTP id
 d75a77b69052e-5029901389dso4845701cf.2
 for <grub-devel@gnu.org>; Wed, 28 Jan 2026 22:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1769667619; x=1770272419; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=1nX0mxrDzVFZNCH8Yi5xWkn71a7mjnZtKUY8HfGTVgU=;
 b=ZAWWcgPWUh2HnJyNhyphpsQ0iYx7ZlJmnSkRcnoGI7w8kHom5D8SEfgK79M3wjHngT
 72zS5kYvR+zFoxu4f6XDJFC0XiSWh9p0Cv4lmcOI7j0vx/HW2D9rNw2yvxm+08rJr6GU
 H2/jSwLyleAqb6q/aSaClAm9w5Jc9lA1sp6+wtvrZkeHwijF3Z9cTPIA722Gxgu1uWIw
 CyGmBZ65XUoMjB4FQ0Ag8F8WxoQMnpEil2Fk9DQV1xIw7aoZq/Q5Z7AB/oXUHQ0f2DhL
 j2J45xtm5hsXh0C5dA9zU/yfx29ORSrkDim+ux0ZY4204i2OoZAU0v1HZlBOI+F8u1M1
 p7bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769667619; x=1770272419;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1nX0mxrDzVFZNCH8Yi5xWkn71a7mjnZtKUY8HfGTVgU=;
 b=qqhPDNsVvhq+KM5Yuy2VCM+/gcOMAkLNDn8wG6oIzWrkjhKSV56+ywg8hb7AZcSHRy
 +QRq7ZwI4GSmieJMuBg+aYmuc9wMh7fSbp65KHQiIWvBxxPB9MBv4+bH1SWhOSDsa48s
 J/sqqRM1gChKLR9RMzmhbt41oIpgO+TUxfd/+PaZieZVA7YqFmy/73txVPrucleftpRz
 L2jGjyKzEpPgrahFAybRq7m5DO4xqvKVRCl8BYTrfu8sKYcBV0XUM0mEAEroif91pln3
 7E29txqm6xhEGBkCm46MVZX4i5ZnU08Mi9eH2hRMEcrUiyylbXXy67I7Gyk7P1R54jt6
 2mqw==
X-Gm-Message-State: AOJu0YyByl8n1T8yXYCaHk3RYO0ti1iIV3t7xNc1okQk1Aig0ranjoMa
 fwi49i3NPIwteAsznFdK+KdDn+pO686L5QWfaLRML4AgTqnksYNs29n6sxcBHr6sbTM=
X-Gm-Gg: AZuq6aIPVtfQ8LmoBz3VBB2DLQW1OevPP2E2jb9Q19XRX4jrvS3MkjTNAUBLb1VAwc/
 zYOK2ZR7MRAkBZXQo2VnunzrJ6saUq3YrQxu+GcNlPosULAxVly3KxX3YwCxgqXAVrDNk5kO0ud
 BxJXmfPtLu1Cvgcxcd1tTi3G1YAjoOlNRHC35KjYFDfa0OiM5R2pTagKZ31+CIFmvpahvd95GZS
 0hXk+rA8Ud6iTJoMusahkJOMwMoVF8kKYTbv4aBFa5ml2ZMhZ/3UmmUlE3m54arOiVXSPpy28Pt
 Si5XvzIB2xhnVu171WgkpZ0USI0gGLRxbnb+5MOTjEDAtn/bdrrZ2WuJqKLmm5KUq/nQY+hfCLy
 0BrxfKfgGD9PJQR23BWEHeD9ckP2oIFGRooAFa0XPLSLQ6s5yYWL78XoYTEdNu1Tv1LMlH0pJdD
 S+uPD5QV/7BNH/PlsmZMmJ
X-Received: by 2002:ac8:7dc2:0:b0:4ed:b012:9706 with SMTP id
 d75a77b69052e-5032fa09478mr96252841cf.43.1769667618737; 
 Wed, 28 Jan 2026 22:20:18 -0800 (PST)
Received: from localhost ([47.246.101.53]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-50337ba3981sm29309841cf.16.2026.01.28.22.20.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 28 Jan 2026 22:20:18 -0800 (PST)
From: "jinkangkang.jkk" <jinkangkang1@gmail.com>
X-Google-Original-From: "jinkangkang.jkk" <jinkangkang.jkk@alibaba-inc.com>
To: grub-devel@gnu.org
Cc: jinkangkang <jinkkang@foxmail.com>
Subject: [PATCH] commands/linux: verify kernel file size
Date: Thu, 29 Jan 2026 14:20:09 +0800
Message-Id: <20260129062009.80164-1-jinkangkang.jkk@alibaba-inc.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::834;
 envelope-from=jinkangkang1@gmail.com; helo=mail-qt1-x834.google.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 29 Jan 2026 09:03:50 -0500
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

RnJvbTogamlua2FuZ2thbmcgPGppbmtrYW5nQGZveG1haWwuY29tPgoKd2UgZW5jb3VudGVyZWQg
c29tZSBpc3N1ZXMgd2l0aCBncnViIGJvb3QgZmFpbHVyZSBvbiBMaW51eCBzeXN0ZW1zLiBVcG9u
CmludmVzdGlnYXRpb24sIGl0IHdhcyBmb3VuZCB0aGF0IHRoZSBleHQ0IGZzIG9mIHRoZSBzeXN0
ZW0gd2FzIGFibm9ybWFsLApjYXVzaW5nIHRoZSBleHQyIG1vZHVsZSBvZiBHUlVCIHRvIHJlYWQg
ZW1wdHkgZmlsZSBjb250ZW50cy4gVGhlcmVmb3JlLAphIHZlcmlmaWNhdGlvbiBvZiBmaWxlIHNp
emUgd2FzIGFkZGVkCicnJwplcnJvcjogLi4vLi4vZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3BjL2xp
bnV4LmM6MTcwOmludmFsaWQgbWFnaWMgbnVtYmVyLgplcnJvciA6Ci4uLy4uL2dydWItY29yZS9s
b2FkZXIvaTM4Ni9wYy9saW51eC5jOjQxODp5b3UgbmVlZCB0byBsb2FkIHRoZSBrZXJuZWwKZmly
c3QKCmdydWI+IGhleGR1bXAgL2Jvb3Qvdm1saW51ei01LjEwLjEzNC0xNy4yLmExOC54ODZfNjQK
Z3J1Yj4KZ3J1Yj4gY2F0IC9ib290L3ZtbGludXotNS4xMC4xMzQtMTcuMiBhMTggeDg2XzY0Cmdy
dWI+CicnJwpWZXJpZnlpbmcgdGhlIGZpbGUgc2l6ZSBpbiBhZHZhbmNlIG1heSBtYWtlIGl0IGVh
c2llciB0byBpZGVudGlmeQp0aGUgdHJ1ZSBjYXVzZSBvZiB0aGUgcHJvYmxlbQoKLS0tCiBncnVi
LWNvcmUvbG9hZGVyL2VmaS9saW51eC5jICAgICAgfCA3ICsrKysrKysKIGdydWItY29yZS9sb2Fk
ZXIvaTM4Ni9lZmkvbGludXguYyB8IDcgKysrKysrLQogZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xp
bnV4LmMgICAgIHwgOCArKysrKysrKwogZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3BjL2xpbnV4LmMg
IHwgNiArKysrKysKIDQgZmlsZXMgY2hhbmdlZCwgMjcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlv
bigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNv
cmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDExMWVkZjBlMS4uMjNmODAyMDQ0IDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIv
ZWZpL2xpbnV4LmMKQEAgLTgzNCw2ICs4MzQsMTMgQEAgZ3J1Yl9jbWRfbGludXggKGdydWJfY29t
bWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgICAgZ290byBmYWlsOwogCiAg
IGZpbGVsZW4gPSBncnViX2ZpbGVfc2l6ZSAoZmlsZSk7CisgIGlmIChmaWxlbGVuIDwgKGdydWJf
b2ZmX3QpIHNpemVvZiAobGgpKQorICAgIHsKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JB
RF9PUywgTl8oImtlcm5lbCAlcyBzaXplID0gJXggaXMgdG9vIHNtYWxsIiksCisgICAgICAgICAg
ICAgICAgICBhcmd2WzBdLCAodW5zaWduZWQpIGZpbGVsZW4pOworICAgICAgZ290byBmYWlsOwor
ICAgIH0KKwogICBrZXJuZWwgPSBncnViX21hbGxvYyhmaWxlbGVuKTsKICAgaWYgKCFrZXJuZWwp
CiAgICAgewpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2VmaS9saW51eC5jIGIv
Z3J1Yi1jb3JlL2xvYWRlci9pMzg2L2VmaS9saW51eC5jCmluZGV4IDZjMzEwZDk4Ny4uYTU3OGRh
ODk2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2kzODYvZWZpL2xpbnV4LmMKKysrIGIv
Z3J1Yi1jb3JlL2xvYWRlci9pMzg2L2VmaS9saW51eC5jCkBAIC0zNTgsNyArMzU4LDEyIEBAIGdy
dWJfY21kX2xpbnV4IChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkp
LAogICAgIGdvdG8gZmFpbDsKIAogICBmaWxlbGVuID0gZ3J1Yl9maWxlX3NpemUgKGZpbGUpOwot
CisgIGlmIChmaWxlbGVuIDwgKGdydWJfc3NpemVfdCkgc2l6ZW9mIChsaCkpCisgICAgeworICAg
ICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCBOXygia2VybmVsICVzIHNpemUgPSAleCBp
cyB0b28gc21hbGwiKSwKKyAgICAgICAgICAgICAgICAgIGFyZ3ZbMF0sICh1bnNpZ25lZCkgZmls
ZWxlbik7CisgICAgICBnb3RvIGZhaWw7CisgICAgfQogICBrZXJuZWwgPSBncnViX21hbGxvYyhm
aWxlbGVuKTsKICAgaWYgKCFrZXJuZWwpCiAgICAgewpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xv
YWRlci9pMzg2L2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvbGludXguYwppbmRleCAz
M2E4NTIxOTcuLjY4OTU3ZjFkZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xp
bnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMKQEAgLTY4NSw2ICs2ODUs
MTQgQEAgZ3J1Yl9jbWRfbGludXggKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgo
dW51c2VkKSksCiAgICAgZ290byBmYWlsOwogCiAgIGxlbiA9IGdydWJfZmlsZV9zaXplIChmaWxl
KTsKKworICBpZiAobGVuIDwgKGdydWJfc3NpemVfdCkgc2l6ZW9mIChsaCkpCisgICAgeworICAg
ICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCBOXygia2VybmVsICVzIHNpemUgPSAleCBp
cyB0b28gc21hbGwiKSwKKyAgICAgICAgICAgICAgICAgIGFyZ3ZbMF0sICh1bnNpZ25lZCkgbGVu
KTsKKyAgICAgIGdvdG8gZmFpbDsKKyAgICB9CisKICAga2VybmVsID0gZ3J1Yl9tYWxsb2MgKGxl
bik7CiAgIGlmICgha2VybmVsKQogICAgIHsKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIv
aTM4Ni9wYy9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3BjL2xpbnV4LmMKaW5kZXgg
NTRhNzY1MDRhLi5jOTgxMWFmZWEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvaTM4Ni9w
Yy9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9wYy9saW51eC5jCkBAIC0xNDcs
NiArMTQ3LDEyIEBAIGdydWJfY21kX2xpbnV4IChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1
dGVfXyAoKHVudXNlZCkpLAogICAgIGdvdG8gZmFpbDsKIAogICBsZW4gPSBncnViX2ZpbGVfc2l6
ZSAoZmlsZSk7CisgIGlmIChsZW4gPCAoZ3J1Yl9zc2l6ZV90KSBzaXplb2YgKGxoKSkKKyAgICB7
CisgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsIE5fKCJrZXJuZWwgJXMgc2l6ZSA9
ICV4IGlzIHRvbyBzbWFsbCIpLAorICAgICAgICAgICAgICAgICAgYXJndlswXSwgKHVuc2lnbmVk
KSBsZW4pOworICAgICAgZ290byBmYWlsOworICAgIH0KICAga2VybmVsID0gZ3J1Yl9tYWxsb2Mg
KGxlbik7CiAgIGlmICgha2VybmVsKQogICAgIHsKLS0gCjIuNTAuMS53aW5kb3dzLjEKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
