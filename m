Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9755E94627
	for <grub-devel@archiver.kernel.org>; Tue, 10 Feb 2026 00:46:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpbs6-0000y8-Oz; Mon, 09 Feb 2026 19:44:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrr-0000v7-IG
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:41 -0500
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrd-000167-Bc
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:39 -0500
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-896fb37d1f0so30322096d6.2
 for <grub-devel@gnu.org>; Mon, 09 Feb 2026 16:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770684262; x=1771289062; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1HdTcrD1qjJ86po2RQw+sk7mHkmU7wapNm2Ez/6f/B8=;
 b=Os/hry0j4XExe1ihR9KspUk9IHqsQIq++WgQk8ctva3VGOY6HYNyCsFLghxMwDL7OE
 YQ+c3mo8dPFdQ99ccCVfojZixQ0ucZE18M6KKaVoLbdPXRuNncgmCk3btKaA6By/YeNJ
 Kd2d8ZBAvBUOWsfJwEUqsPMU3CruJFdMJirDy1Pym/GC03koIlmcjMmWqT9KdqyUy8+M
 ciroaIoLYMSiK/yyTBEscVOeHLaaW94eZ+u3DdxkTXiXxBFFcqeMhQy1GmbU9IDQw/Xw
 vdMkrp3Iy3eqhMJKMUzOVEKqLDqtKnOZakavrTD1OM0N2pw64vtdfpBBQi6bi4d2D68g
 t+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770684262; x=1771289062;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=1HdTcrD1qjJ86po2RQw+sk7mHkmU7wapNm2Ez/6f/B8=;
 b=l35uNaDzjyVzxtO4zGHT4k0E2Hucro2bLKbNCHCkLcNnzCPWPRqKne2giqtyLoYnj4
 vsHB+ieHeopjJg1RnX2eg/Y9/Km/2ckpT+jjUUYkaoiAWP1pI33sEwoQWCSAFNmdhgU5
 S2pOciIy1JRyoSyeRs7U9pfP2HJ0oPGkvqIeDaYv43ubwZkJf7OGkFykUH56wWVfZj5H
 9SUGp+hKxJQLmFPE31ZPI72LmRHuK/HWczijPlDuLuK83n4222DP2oGvV/H8ZccbiBjt
 KKENmscbqCwFKmpB5MZvizhhG0WEjFw3uTeSZ2jUswtZaw/gNQIvqpqngdprIRv5MVec
 hgHw==
X-Gm-Message-State: AOJu0YyLIqjHCjXGecDiTXUr7D8Zf6VP2JIGSxWELxgAYKVddHBcrIkj
 iyWJjmKGxjndSKFLjWUDRI3IomsQIIfMzFHohu4926/Md9EoarZP2EME6uzpUw==
X-Gm-Gg: AZuq6aLPtjV9PJmPOmVUK4FKr/5szMme0wsqMa2pQddoC8gEL+1/AGcLMgnED5usczp
 KNaDa5DSSUgYFbCfSGMe5koSZu+HCnmRjJ4+l1EFseShYFG3wGKQlWTOKuQDNd3apP0sJGP59Eo
 t8f0EtmRIz+8KTA0A9bTebJYhRtU8iyxIitGb6IK6dAwVob5/q9waStHUd45UVef1o54OMxnbzM
 YygGfNBZRc0cB1//Y0N7zBFKZLSu5IBEhIzQ8S+XabQgLTD5lnB5hXmz/91TjVK92+ScNwevB+5
 /dkOo3jmWe6f3JEbwWhZ22LzqhYTGIjYEMProml9Dfvx0ERp8q8+ChRzl278w0G34c1aWaECjHB
 mYAd0HjcXogEi19GSXph76Ef56P/nsLp4mUbADp0254KQtE7Kd49K8agvRUf25NqkEgwxp2zAw0
 FPly/AjbtuzJoELw+iMjGYVZAHZX6DMKZpeyY=
X-Received: by 2002:a05:6214:518c:b0:895:c06:8cbe with SMTP id
 6a1803df08f44-8953cfa19a3mr208320876d6.69.1770684262605; 
 Mon, 09 Feb 2026 16:44:22 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 af79cd13be357-8caf9a15b25sm905519385a.26.2026.02.09.16.44.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Feb 2026 16:44:22 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH v2 4/8] Revert "configure: Print a more helpful error if
 autoconf-archive is not installed"
Date: Mon,  9 Feb 2026 19:43:32 -0500
Message-ID: <c34077d5669636e5af3efd8a131d8bf179ed4b82.1770683931.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1770683931.git.nvinson234@gmail.com>
References: <cover.1770683931.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf32.google.com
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
bnMoLSkKCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXggMjgy
N2FlMmMxLi5kZmVmMmUyNzggMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1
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
