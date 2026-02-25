Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7CE35F55436
	for <grub-devel@archiver.kernel.org>; Wed, 25 Feb 2026 00:50:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vv35u-0005Ns-Ah; Tue, 24 Feb 2026 19:49:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vv35h-0005MC-OJ
 for grub-devel@gnu.org; Tue, 24 Feb 2026 19:49:27 -0500
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vv35e-0004A4-J4
 for grub-devel@gnu.org; Tue, 24 Feb 2026 19:49:25 -0500
Received: by mail-qv1-xf2d.google.com with SMTP id
 6a1803df08f44-896f82e5961so91927136d6.0
 for <grub-devel@gnu.org>; Tue, 24 Feb 2026 16:49:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771980560; x=1772585360; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SsOxDF1YMLUASwHuMmwOClTrMgCzhrARcRqkoVAGo70=;
 b=KDKvfZPK+VkOr4ow3oWrmORP8KuXkWoH7kWXTTJzAmoEGLTisCiBHHU5Un6RTJd/Lp
 ujrBrbJ7UYS0Q1fg520wKEtVSC0r1SjqbqtjWkZowUE8KUT3r6HfciekYff0DeVt5rOy
 O8JVY+0YLECr2PVQbouZpVg9OmYzwC2iSLRA1ec73CTejnNtcLEiOVMx9m5j2Se98tTT
 MUc+Jx6cCf17mn/oUOzmLOskRHQx5DUgkKXLaENPHCaNnSsOunW9SGONgLhGrTqcx71p
 WW4pF2lcYfnOkmKAcNXP77+PoG0gye9u1urrrUT4PBd3g70oaUddUvSIIOL9q1SJ5Avf
 euKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771980560; x=1772585360;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=SsOxDF1YMLUASwHuMmwOClTrMgCzhrARcRqkoVAGo70=;
 b=Zb+TIj7o2gIeUguBl93LjDlyE2duYZeM+ilnDp50fCHy7lyJIlDLO7GJeqSjzHLY62
 j7NWUEc8dkP+Ujh8cyHkIrTSlykIKWBzailqzJirCEM33Y+ABRAe6O4Ax6ro2YNz0/4P
 aOBtM/j0mJlvhNvwvBQMK3iInmOObA6FLjctxPZIL92ASxgDnutcha+oBT3No6I2dXJY
 4faH8mAcQYgNH5FHwZ0b99pjGMQXxsdVk9m5Gc69Dh1xlwa0VUcVNANYuPl5zCeQH0er
 gH7grULbhcPE9vm7H2uSs05/iZaVlfUmB2HngVZ+FHtqzpY+3q8TUPqcawgTix54aQCA
 stbA==
X-Gm-Message-State: AOJu0YzpWCOELG9h0nnJZmMiLpZXPzFvkBaEcNmQrx5f1RS51NsmTU32
 9rRghAtXzdBcMYGUb8taInBPLBvq5Y/QsgymXtY2xGrJXZn7dW2HpnFQ1mfmbw==
X-Gm-Gg: ATEYQzw+/uk0zCZtYxERUcMn3O2j323PF3qCL4AZUJmrBkHCcUoLycuUBwrdHeCh0Mj
 1XOajF+NtBQUh+giSqYzkdcdQvQ7Q85vPiQeaN6W7IGwXamZe+jU+MnrRZhX1OiyPfAsgmkrN+1
 gPdbgT0wo1tPcmbEKUz+qHVxZTaxU3uLBygEu+bAxO180rDvqXSA+vHCk73U/oMI1YqgdfwAOKQ
 PsdbCBgh6cQ4JtCBoHv7gteedv3Nzx3CvV5m3eADvdgfbjdyHgTK9JNWPbANR004Jr0quzx2TCA
 3KJUW+VM3okcJjvOtegLCfccU4RwTE60jFI1Mt/n+Ff4LDX4Smt6jd1U5TkFUSUGxNZeeN0R4Z7
 zL3DT2rNBlZCCKKTbLF4k4C5dSI1gZihMm0N6qvSfnxqn32jp41kyfDu/pxoZaNQwuLganPyDeB
 WcSL1/iWBCEWixtnTQyY216/ETiRPcXjNO5uk=
X-Received: by 2002:a05:6214:c2e:b0:895:7864:f69d with SMTP id
 6a1803df08f44-899b8a12890mr8020956d6.40.1771980560562; 
 Tue, 24 Feb 2026 16:49:20 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8997c8adf68sm103190396d6.20.2026.02.24.16.49.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Feb 2026 16:49:20 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>,
	dkiper@net-space.pl
Subject: [PATCH v2 2/4] grub-core/osdep/linux/ofpath.c: correct path_size
 calculation
Date: Tue, 24 Feb 2026 19:48:40 -0500
Message-ID: <ed661cb0e3e3c098e2f6e1d547d397ece7d6388e.1771980262.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771980262.git.nvinson234@gmail.com>
References: <cover.1771980262.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2d;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf2d.google.com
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

cGF0aF9zaXplIGlzIGNvbXB1dGVkIGluIHBhcnQgYnkgdGFraW5nIHRoZSBzaXplIG9mIHRoZSBm
b3JtYXQgc3RyaW5nLgpIb3dldmVyLCB0aGUgZm9ybWF0IHN0cmluZyBjb250YWlucyBjb252ZXJz
aW9uIHNwZWNpZmllcnMuIFRoZXNlCmNvbnZlcnNpb24gc3BlY2lmaWVycyBhcmUgaW5jbHVkZWQg
aW4gdGhlIHNpemUgY2FsY3VsYXRpb24gcmVzdWx0aW5nIGluCmEgc2l6ZSBjYWxjdWxhdGlvbiB0
aGF0IGlzIGxhcmdlciB0aGFuIGl0IG5lZWRzIHRvIGJlLiAgVGhpcyBwYXRjaApjb3JyZWN0cyB0
aGF0IGVycm9yIGJ5IHJlbW92aW5nIHRoZSBjb252ZXJzaW9uIHNwZWNpZmllcnMgd2hlbiBjb21w
dXRpbmcKcGF0aF9zaXplLgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29u
MjM0QGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMgfCAyICst
CiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMgYi9ncnViLWNvcmUvb3NkZXAvbGlu
dXgvb2ZwYXRoLmMKaW5kZXggMGViZmVhNDRjLi4zOGQ5YmI1YmYgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9vc2RlcC9saW51eC9vZnBhdGguYworKysgYi9ncnViLWNvcmUvb3NkZXAvbGludXgvb2Zw
YXRoLmMKQEAgLTUwNyw3ICs1MDcsNyBAQCBjaGVja19zYXMgKGNvbnN0IGNoYXIgKnN5c2ZzX3Bh
dGgsIGludCAqdGd0LCB1bnNpZ25lZCBsb25nIGludCAqc2FzX2FkZHJlc3MpCiAgIHBfbGVuID0g
KGludCkgKHEgLSBzeXNmc19wYXRoKTsKICAgZWRfbGVuID0gKGludCkgKHEgLSBlZCk7CiAKLSAg
cGF0aF9zaXplID0gKHBfbGVuICsgZWRfbGVuICsgc2l6ZW9mICgiJXMvc2FzX2RldmljZS8lcy9w
aHlfaWRlbnRpZmllciIpKTsKKyAgcGF0aF9zaXplID0gKHBfbGVuICsgZWRfbGVuICsgc2l6ZW9m
ICgiL3Nhc19kZXZpY2UvL3BoeV9pZGVudGlmaWVyIikpOwogICBwYXRoID0geG1hbGxvYyAocGF0
aF9zaXplKTsKICAgc25wcmludGYgKHBhdGgsIHBhdGhfc2l6ZSwgIiUuKnMvc2FzX2RldmljZS8l
LipzL3BoeV9pZGVudGlmaWVyIiwgcF9sZW4sCiAJICAgIHN5c2ZzX3BhdGgsIGVkX2xlbiwgZWQp
OwotLSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
