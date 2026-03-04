Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 38B3FEDEC03
	for <grub-devel@archiver.kernel.org>; Wed,  4 Mar 2026 02:42:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxcB7-0006XL-HJ; Tue, 03 Mar 2026 21:41:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcB5-0006Vo-Em
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:35 -0500
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcB4-0002ot-4W
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:35 -0500
Received: by mail-qk1-x72c.google.com with SMTP id
 af79cd13be357-8cb3fb47559so758311785a.1
 for <grub-devel@gnu.org>; Tue, 03 Mar 2026 18:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772592093; x=1773196893; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KRbRPlJkB6sO47x+uzBTvNFExAXCSu/WsS79L0DOWKk=;
 b=dXohAx/6MgvQPHaBlRbiyuVWVBhlxXqEWe4JBL9Okdt+lsTXOZOCatyOn/L5qdg1lp
 SzPCX2Xl5mgo5W0M7Zgva0c03tUxgcJkbd4nm7AayJMBrLVoyF3xqLLqn5wZmHZApOoM
 eBFfoX0QCz2BGf+zyy/eL4fSqrtRQsRAVyMTc8r9CXByW6/InmxhV1MpAeHWyXYFBjyk
 GdjYPXzO3eW8N4c/KomAKc/JquMrFO/sXg0PImIJT25QZBYXUvPZptfLaCyVOeKdmGd6
 yBCcT/yuq03AUXAIicfd4DCNtJLB/FEHEykTltMt6EocvsWxOHPKRInTA41yf/cZKayI
 e1NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772592093; x=1773196893;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=KRbRPlJkB6sO47x+uzBTvNFExAXCSu/WsS79L0DOWKk=;
 b=eYlG25hRfB0/1fptj2bWNQMN00Z/yr5hUysPXqvIz3UontQrrBn2TzSqbLzfMtKkVO
 /nHOGm4nyfeOLlVQZS894IyN6jVPC9qhPmBKsmzf42qRezdo0IMVBRIa4u6WolP4f+rw
 hd002gopCnb/a9OOFqO6yCVs/lWIb0EBDS9Ihk7egsBBMBBiF2Ki4grbKE5RQJ7RCBdS
 PSX0qg5kitYBDpBk+8WPixhoOQY6bNQ1tTLybihhDU/oHvkcmo8cxD4ZLu3yqr4IbD/z
 8lKLqYJn2nykZNwmwZED6sqxx/EK1j/mONfv0m4JJbfu5jP5E6zKuJE7ot+pYSTOzNbx
 mkHw==
X-Gm-Message-State: AOJu0YxPvfbF0X2qU15/gExqM0YThXr2XnnOWFQtI6Weq9yfSLo4CBlI
 RspSd1WSn05ex0H8sb6n6HOX2NNaFnt4dL2N40S26r8CM+9PZnt3+BJ9Jr56xg==
X-Gm-Gg: ATEYQzxtFkYKIKGke3EMv5Hit/ngVXkmcmUh0/hvqTf53MNDiwyrdyytQBQejNCYb3w
 D07tB6bVa8cFBMtJJGOI7RlH1edU50JwxMURThRVwEbYZUb0J2d4LbZRjkPWS1avHiGuKivxqHo
 VT3nCtnUZZHLMSJZlUHfdLFsltxVWf8rUwS4yYS5Nmbtsz1rBGPFzpisLA7eDo+hZzjOiqHfkDR
 HRRaqGwGKRPxamdfm4mXSEg3sYoOvU+Ldc98nWWwvriAhFGE2Pjs626tl46864RbFqvAPVMDKac
 kKW2desCr38XwZZUbISy1t0KGJ/qr58DCyriA9oxsSYG8kdDzmj+g4S+kDHgE4bmBVs+reaXSI5
 xVxwC4PM+rOQppXxoCdPp+ZabjOUznHod3utvFQprd49NE66L0LsXFtWXy6KWu4FXhegjEmBj7w
 4zPcouS8e3XzSN7x5sZ6sfpVz3VxKkZ/0MOGtBU0ZVSZqe2w==
X-Received: by 2002:a05:622a:64c:b0:506:9d3e:67ed with SMTP id
 d75a77b69052e-508db3fa29cmr7761901cf.70.1772592092730; 
 Tue, 03 Mar 2026 18:41:32 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-50744ad028esm145392461cf.25.2026.03.03.18.41.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Mar 2026 18:41:31 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, dkiper@net-space.pl,
 floppym@gentoo.org
Subject: [PATCH v4 1/9] i386/pc/int.h: move GRUB_MACHINE_PCBIOS ifdef
Date: Tue,  3 Mar 2026 21:41:13 -0500
Message-ID: <32512ea29ee50e86750cd2f7f52cec3759f0f325.1772591795.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1772591795.git.nvinson234@gmail.com>
References: <cover.1772591795.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x72c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

TW9kZXJuIGNvbXBpbGVycyBhZXIgYmVjb21pbmcgbW9yZSBzdHJpY3QgYW5kIHN0YXJ0aW5nIHRv
IHdhcm4gd2hlbgpjZXJ0YWluIGF0dHJpYnV0ZXMgYXJlIGlnbm9yZWQuIFRoZSByZWdwYXJhbSBh
dHRyaWJ1dGUgaXMgc3VjaCBhbgphdHRyaWJ1dGUuCgpNb3Jlb3ZlciwgdGhlIGZ1bmN0aW9uCgog
ICAgdm9pZCBFWFBPUlRfRlVOQyAoZ3J1Yl9iaW9zX2ludGVycnVwdCkgKGdydWJfdWludDhfdCBp
bnRubywgc3RydWN0CiAgICAgICAgZ3J1Yl9iaW9zX2ludF9yZWdpc3RlcnMgKnJlZ3MpIF9fYXR0
cmlidXRlX18gKChyZWdwYXJtKDMpKSk7CgppcyBvbmx5IGRlZmluZWQgd2l0aCB0aGUgaTM4Ni1w
YyB0YXJnZXQuCgpVcGRhdGUgaTM4Ni9wYy9pbnQuaCBzbyBncnViX2Jpb3NfaW50ZXJydXB0KCkg
aXMgb25seSBkZWNsYXJlZCB3aGVuCkdSVUJfTUFDSElORV9QQ0JJT1MgaXMgZGVmaW5lZC4gVGhp
cyBhZGRyZXNzZXMgdGhlIGlzc3VlIG9mIGRlY2xhcmluZyBhCmZ1bmN0aW9uIHRoYXQgaXMgbm90
IGRlZmluZWQgZm9yIG5vbi1pMzg2LXBjIHRhcmdldHMgYW5kIHByZXZlbnRzIHRoZQoiYXR0cmli
dXRlIGlnbm9yZWQiIGRpYWdub3N0aWMgbWVzc2FnZS4KClNpZ25lZC1vZmYtYnk6IE5pY2hvbGFz
IFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFpbC5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2kzODYvcGMv
aW50LmggfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24o
LSkKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9wYy9pbnQuaCBiL2luY2x1ZGUvZ3J1
Yi9pMzg2L3BjL2ludC5oCmluZGV4IGE2MDEwNDAwMS4uZWUxMzE5NWQzIDEwMDY0NAotLS0gYS9p
bmNsdWRlL2dydWIvaTM4Ni9wYy9pbnQuaAorKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9wYy9pbnQu
aApAQCAtMjIsMTEgKzIyLDExIEBACiAjaW5jbHVkZSA8Z3J1Yi9zeW1ib2wuaD4KICNpbmNsdWRl
IDxncnViL2kzODYvcGMvaW50X3R5cGVzLmg+CiAKKyNpZmRlZiBHUlVCX01BQ0hJTkVfUENCSU9T
CiB2b2lkIEVYUE9SVF9GVU5DIChncnViX2Jpb3NfaW50ZXJydXB0KSAoZ3J1Yl91aW50OF90IGlu
dG5vLAogCQkJCQlzdHJ1Y3QgZ3J1Yl9iaW9zX2ludF9yZWdpc3RlcnMgKnJlZ3MpCiAgICAgIF9f
YXR0cmlidXRlX18gKChyZWdwYXJtKDMpKSk7CiAKLSNpZmRlZiBHUlVCX01BQ0hJTkVfUENCSU9T
CiBleHRlcm4gc3RydWN0IGdydWJfaTM4Nl9pZHQgKkVYUE9SVF9WQVIoZ3J1Yl9yZWFsaWR0KTsK
ICNlbmRpZgogCi0tIAoyLjUzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
