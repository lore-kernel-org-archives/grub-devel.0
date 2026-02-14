Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 186C2EF99EF
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:07:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr46n-0007D2-Ii; Fri, 13 Feb 2026 20:06:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46j-0007CL-3W
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:01 -0500
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46g-0004NZ-Vw
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:00 -0500
Received: by mail-qt1-x829.google.com with SMTP id
 d75a77b69052e-5069df1de6fso12043271cf.3
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771031158; x=1771635958; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1HdTcrD1qjJ86po2RQw+sk7mHkmU7wapNm2Ez/6f/B8=;
 b=RIMC81FHh0GZBNZAiAVV+pxOS8bU6jPBlLzc8qX44Z6i98k6YbSfwiK0TPA45KsDJT
 DDcLbfOFMYfNy2HrVAd2TufPAFGlSPyexHgMPZp49KEcpL33iUYrsQhiS/OoOT6e6iAJ
 Vd5iETxUL0XBDJnAU5vfqCr6BLMffYeqcknz369S0bfrm/se+vtQj4WfUvjXbDh+m87m
 ZCJ9kK/UZwv9Pbqr936M1ZVANzlmOp9bh4jIxq1IysPLfclQ7ufxisCYJC6JxuSYgtZl
 UI3jTV2o0zjpPv1rxG/+8MUJ9W90czQdxKsgzyCfb+F3PzAHxCdcw/CXlj4mkOOlD6YT
 ZeUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771031158; x=1771635958;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=1HdTcrD1qjJ86po2RQw+sk7mHkmU7wapNm2Ez/6f/B8=;
 b=R5jy1PoFN9Wi9jTPow3Mc7MH1gkHJmhbFl75MT0JwtITwdhYNhjUytnFZ7yBxUlYoF
 mD8U8x3LkryCYffOj7Ur/3ijBmHrDl3OTBc49HTKFtXOUM1vSfWq2zr4doqVzwDaq0XQ
 +ioRIfVrzjSR2+QrUSEqalqgsLb/l1fizW2TY2Kjb4iQLHEQ+M/ecoMs7gHRTftomaO2
 vYuQI+aq0YvGktL70EGdB8hdUNSneGjvmmu0YKQYnsc7mH+9wHLTMDKqry90pQQWXgtJ
 Bnm8Lpac03ZeJXfyjJufuA8Az4OrLd27RWflBgW3aw8FsSxStM33ya8NDR4gzAB9jeXE
 WqFg==
X-Gm-Message-State: AOJu0Yy/hvrHnMcoM/t04k1udc9tcyKEG0X3Sa5pITrRcsyWbyioG1X9
 0vQNb+WpZ3gvEaJ4Yk3Mo2L6BLY6P2x0a1PJu1IPuEH0tTCSMON/eZHTKLNh/Q==
X-Gm-Gg: AZuq6aKe1YKUpiwWIb4FcBLX/PoUMIadaXxvr6VNxil39HQL8DEOnRaMrZS51bNuI8L
 2FL2bewXhGj8DMRSzHhGLZG6RZsCQ6jdylv3NAbRYrrYNESBxi540/ON9HZ8tkN6VBd/R+TkVZV
 MH/dtO38P+AH+Qo16QIBVb9C3NebpHWvdFL9aIvF7dUjkyQEYAqjABiUylsbaBlhe9gmbH1+uen
 hjfB59a8Igpi5afAI0L4d0ELoI651pJlCVxPMyr6m14+q9130uOdSDbMJ6TPI5TO6j3S6U1+xlM
 iO5rfbQHKDArXQiKm27GMXNziZexQKv/feBcv9KaiGmAFo0+TGS00ePcIN8SkEhTET7F3ZqHuBs
 3gYBpeixM0QA2D0o1jxQujiBuduYH3YaO7bQpmEci8UoaygK9JnZPgAhbetKlKHz/p8J4RteoqK
 tgksbeQu9cOslaacHhuUiR7t/lFBGlZ98uU71ejKbPH0UZNw==
X-Received: by 2002:ac8:5d94:0:b0:502:e1ed:c352 with SMTP id
 d75a77b69052e-506b4000553mr18787351cf.45.1771031157624; 
 Fri, 13 Feb 2026 17:05:57 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-506846bc9a2sm83074361cf.0.2026.02.13.17.05.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 17:05:57 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl,
	floppym@gentoo.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v3 4/9] Revert "configure: Print a more helpful error if
 autoconf-archive is not installed"
Date: Fri, 13 Feb 2026 20:05:04 -0500
Message-ID: <e85cb1d01ad73140919894a7163edf02cb29137e.1771028573.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771028573.git.nvinson234@gmail.com>
References: <cover.1771028573.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x829.google.com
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
