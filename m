Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 30A82EDEBFF
	for <grub-devel@archiver.kernel.org>; Wed,  4 Mar 2026 02:42:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxcBD-0006YW-Ub; Tue, 03 Mar 2026 21:41:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBC-0006YM-95
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:42 -0500
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBA-0003Bf-VI
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:42 -0500
Received: by mail-qt1-x82c.google.com with SMTP id
 d75a77b69052e-506a321cc53so73025281cf.3
 for <grub-devel@gnu.org>; Tue, 03 Mar 2026 18:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772592100; x=1773196900; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ZYdNmpaCp22gd+jE0hPcqWjnqfTTNeCXzs/79ei9p4M=;
 b=Okz1JPmhX02TTP1oQ6cBIyr/2ihOUCEbmDUY/3c5OMR14JS979ljD6uEdWdCb+Y5Q6
 durqn+sSpVKuLuaBN7EOv7kMjnN4RC6pOK8IfnM4Q1UK5ecwt8kUpRY49iMcS5R9FpoL
 bXjY3BqPk6Dr7sfK6hXQIaDWpWiwODaApdbHhu7MevcIoGHzlRL5N1acvvjRTiJWPUQ8
 ksA23DcWAWYBED34A5CsCLvlrLSCqGc7aZqj1ZIzCoVJeaAgS2R/8lqLdfZGHvQTh1SI
 uhJ1lRrBcV4JQvgejCfBHE2x1CxF+4jKY98oRq+GQtV32/h+X28jqRV7scnnBpshhrBV
 LMIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772592100; x=1773196900;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=ZYdNmpaCp22gd+jE0hPcqWjnqfTTNeCXzs/79ei9p4M=;
 b=xUsleblqqgioSFamKkgWU0Lguz5EL6V5l5IExUDzkXzQPI5h/MHOANHTYVCyC5CtF0
 tsLf4PNI2zXibcJ4B8qmpku0q7PwG3VDBJ57GglVAbL70V8DfkewMYFfCuGboIY9KBjJ
 Cfb8jSMXImM63XmH8a3XKGU/JcJtkTvke8hQrnEEUuXytwiJlCCwLWkzAGsRcLinNaHc
 bKhbuf5iwjN9c+JSYpjxoJfbjjqjxTGfa5davYc6AP5JHN/hcU1TnH8VC/1aCdBHyfYo
 4060tIHz8E8K/WI+tAdkdOwDGh+KicJ5wAU24aXQRSwd5AjCdPGHR/eaytoRIKUmYyGv
 cXpQ==
X-Gm-Message-State: AOJu0YxK9mAGoQNM2aEdfAMAna5YNUHB7Dfm739/a7fYxv6QcwCYxVDY
 Uy87DcibDCDqx3jsb4mHeHzzjfUnrXvuuFXHPfBTCxehZ6lx4KMzP9K+nWLnfg==
X-Gm-Gg: ATEYQzy4enFQa3YDeMZB+uPNchrcO2fXur4x5S6i6Vfb0VbWS7q/xyunVOrlVFREQWL
 u6FQT0satTCDZm0nEMrrR0DdfAUz48NtMXN/GTBEs9npvhbwBPcsRBmBbOvwS6atUErDqTIkyCm
 MRUBsqw2gQ3kJOcZIPOVUiaAxEmvebdmIsNSMKoB3DX0ohFH/u/syPUEPmwvSWIKddSmb1/GF7p
 4FO0a0IqFHADzoYj8En2WfjazGZPKDmdhrmsZOu0043MkhxF7afbcmY9SGyaV0RyFpz+kJFIAdv
 KB9GfanUG2/RGYLck2u6lgKnKYEwR+SwEzF8b+dFBgcIo2m5SK7dOT7f2+Yaim54vYs0al6nu0s
 P6n5ROdvJ0sthogVvxnZLrVM7ToqB6nrVhuvsMgj7r7yZQ1Get0l5UTVhb3MtsemJXqG02ityK5
 naAWsJ9UPaOZ1iAu5qO63Mg64wYQtrmvvpa2U=
X-Received: by 2002:a05:622a:34d:b0:4ff:c884:31ad with SMTP id
 d75a77b69052e-508db395f5amr7401261cf.53.1772592099689; 
 Tue, 03 Mar 2026 18:41:39 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-50744ad028esm145392461cf.25.2026.03.03.18.41.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Mar 2026 18:41:39 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, dkiper@net-space.pl,
 floppym@gentoo.org
Subject: [PATCH v4 3/9] Revert "configure: Print a more helpful error if
 autoconf-archive is not installed"
Date: Tue,  3 Mar 2026 21:41:15 -0500
Message-ID: <7a1c52a3b0794e95ca430c399f32fcdaaed76e38.1772591795.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1772591795.git.nvinson234@gmail.com>
References: <cover.1772591795.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x82c.google.com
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

VGhpcyByZXZlcnRzIGNvbW1pdCBhYzA0MmYzZjU4ZDMzY2U5Y2Q1ZmY2MTc1MGYwNmRhMWExZDdi
MGViLgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNv
bT4KLS0tCiBjb25maWd1cmUuYWMgfCA1IC0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNSBkZWxldGlv
bnMoLSkKCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXggZDhj
YTFiN2MxLi40NWYxOWYxODggMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1
cmUuYWMKQEAgLTE3OTIsMTEgKzE3OTIsNiBAQCBMSUJTPSIiCiAjIERlZmluZWQgaW4gYWNpbmNs
dWRlLm00LgogZ3J1Yl9BU01fVVNDT1JFCiBncnViX1BST0dfVEFSR0VUX0NDCi0KLSMgVGhlIGVy
cm9yIG1lc3NhZ2UgcHJvZHVjZWQgYnkgYXV0b2NvbmYgaWYgYXV0b2NvbmYtYXJjaGl2ZSBpcyBu
b3QgaW5zdGFsbGVkIGlzCi0jIHF1aXRlIG1pc2xlYWRpbmcgYW5kIG5vdCB2ZXJ5IGhlbHBmdWwu
IFNvLCB0cnkgcG9pbnQgcGVvcGxlIGluIHRoZSByaWdodCBkaXJlY3Rpb24uCi1tNF9pZm5kZWYo
W0FYX0NIRUNLX0xJTktfRkxBR10sIFttNF9mYXRhbChbYXV0b2NvbmYtYXJjaGl2ZSBpcyBtaXNz
aW5nLiBZb3UgbXVzdCBpbnN0YWxsIGl0IHRvIGdlbmVyYXRlIHRoZSBjb25maWd1cmUgc2NyaXB0
Ll0pXSkKLQogaWYgdGVzdCAieCRUQVJHRVRfQVBQTEVfTElOS0VSIiAhPSB4MSA7IHRoZW4KIEFY
X0NIRUNLX0xJTktfRkxBRyhbLVdsLC0taW1hZ2UtYmFzZSwweDQwMDAwMF0sCiAgICAgW1RBUkdF
VF9JTUdfQkFTRV9MRE9QVD0iLVdsLC0taW1hZ2UtYmFzZSJdLAotLSAKMi41My4wCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
