Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 888D8C25B76
	for <grub-devel@archiver.kernel.org>; Sat,  8 Jun 2024 22:45:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sG4nZ-0004Ex-P8; Sat, 08 Jun 2024 18:44:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG4nX-0004Ea-QK
 for grub-devel@gnu.org; Sat, 08 Jun 2024 18:44:32 -0400
Received: from mail-qk1-x736.google.com ([2607:f8b0:4864:20::736])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG4nV-0006xj-Mc
 for grub-devel@gnu.org; Sat, 08 Jun 2024 18:44:31 -0400
Received: by mail-qk1-x736.google.com with SMTP id
 af79cd13be357-7954dcf3158so84599085a.3
 for <grub-devel@gnu.org>; Sat, 08 Jun 2024 15:44:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1717886667;
 x=1718491467; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=9m/rbBTzdYC7tm75HudWCWHNYIE6xgIO/roCzy4Lwno=;
 b=XIOpu+uWGLDjSW5rdFQ047WIfhynhG0udf9vA0TDFtxujnfVYOpKpwr63m/fI5+818
 nawDe8IY0Sbc4dETp6zCkSx7srFOumqtk8Ptmg9Ncn+rw29tX/PI45hJmnE/7TnxAtvO
 8uea3Bn+tllKjfFuuAyWLgSS0qGn0bXIJ8v8f6zd1yYR3ZPrmxIFGfZbm7ia+DMf1XI5
 0vG5UGd9V/nozY55U3QPZiS4VgbGypc5WkV3slUY22TLpBmowfIrL+n8BISqdczeJvWx
 ao1JVHP/NDNCT/B3LMY3C1h0RJVblERl3/mWKe4PRZeN99poG6Ml8sIimU77z4w5gkVW
 wS4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717886667; x=1718491467;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=9m/rbBTzdYC7tm75HudWCWHNYIE6xgIO/roCzy4Lwno=;
 b=Y3gJPWbG525peV3x5tkrdWwlxzFMXWjZmiW4NyF4Hupx6JPXCT7dGmhcEHql//AF3g
 SWjKbbTNnCasgF3ub+LCvEB+n/4j0KzBXt9vp/iaGd+OET88fr3GLLN+lWoqW80VvWlG
 3AgVvLoxXLyJQCe+MLljRjwHAc+hNtqVMn/h6vNKnaHWx+kiEb2MdtwGX2WgmpK7n1Jm
 JMVOlH7rRsPgHp4T6XtWLrP9RngAN7luIcdD5v3Vg6wCOfeqObC4lhffJGR9Al/d4xrZ
 lthW9fliPCwiS0GEAd+jypBEUi4DWMVwDaYn+1aPUHHmqKhSzLIse9UPdz4sOLse7yom
 +KLg==
X-Gm-Message-State: AOJu0Yx7T7uRkSU66QdJmMeSZx6H63Ixwrl/v0+b2m/Qytezkmsy+Y3E
 mqiiXUPcoY1/gZ4GeO4js+EATopoGIVuiFfOqfev8gno7pjf5862WUuFb8duI72cv1cJVrt5sXy
 tBA==
X-Google-Smtp-Source: AGHT+IEiXVuo10QxIpHSkK9wF0T2r4EAvJvw/2owNYd68Vyjv1eDTzG5HM6BcV66/6DDKxhK+QI4ZA==
X-Received: by 2002:a05:620a:9356:b0:794:a658:ecd4 with SMTP id
 af79cd13be357-7953c42f6c6mr618531285a.35.1717886667153; 
 Sat, 08 Jun 2024 15:44:27 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-795330b6221sm290136685a.80.2024.06.08.15.44.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Jun 2024 15:44:26 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] configure: Add Debian/Ubuntu dejavu font path
Date: Sat,  8 Jun 2024 17:44:15 -0500
Message-Id: <20240608224415.163036-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::736;
 envelope-from=development@efficientek.com; helo=mail-qk1-x736.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KLS0tCiBjb25maWd1cmUuYWMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24o
KyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUu
YWMKaW5kZXggOTlhYWU4NzAwZDcyLi5kNGExNGJmOTM3ZTEgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3Vy
ZS5hYworKysgYi9jb25maWd1cmUuYWMKQEAgLTE4NDcsNyArMTg0Nyw3IEBAIGlmIHRlc3QgIngk
d2l0aF9kZWphdnVmb250IiA9IHg7IHRoZW4KICAgIyBzZWFyY2ggaW4gd2VsbC1rbm93biBkaXJl
Y3RvcmllcwogICBpZiB0ZXN0IHgiJHN0YXJmaWVsZF9leGN1c2UiID0geDsgdGhlbgogICAgICBm
b3IgZXh0IGluIHBjZiBwY2YuZ3ogYmRmIGJkZi5neiB0dGYgdHRmLmd6OyBkbwotICAgICAgIGZv
ciBkaXIgaW4gLiAvdXNyL3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hhcmUv
Zm9udHMvdHJ1ZXR5cGUvdHRmLWRlamF2dSAvdXNyL3NoYXJlL2ZvbnRzL2RlamF2dSAvdXNyL3No
YXJlL2ZvbnRzL3RydWV0eXBlIC91c3IvcGtnL3NoYXJlL2ZvbnRzL1gxMS9UVEYgL3Vzci9sb2Nh
bC9zaGFyZS9mb250cy9kZWphdnUgL3Vzci9YMTFSNi9saWIvWDExL2ZvbnRzL1RURiAvdXNyL3No
YXJlL2ZvbnRzL2RlamF2dS1zYW5zLWZvbnRzOyBkbworICAgICAgIGZvciBkaXIgaW4gLiAvdXNy
L3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5cGUv
dHRmLWRlamF2dSAvdXNyL3NoYXJlL2ZvbnRzL2RlamF2dSAvdXNyL3NoYXJlL2ZvbnRzL3RydWV0
eXBlIC91c3IvcGtnL3NoYXJlL2ZvbnRzL1gxMS9UVEYgL3Vzci9sb2NhbC9zaGFyZS9mb250cy9k
ZWphdnUgL3Vzci9YMTFSNi9saWIvWDExL2ZvbnRzL1RURiAvdXNyL3NoYXJlL2ZvbnRzL2RlamF2
dS1zYW5zLWZvbnRzIC91c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5cGUvZGVqYXZ1OyBkbwogICAgICAg
ICAgIGlmIHRlc3QgLWYgIiRkaXIvRGVqYVZ1U2Fucy4kZXh0IjsgdGhlbgogICAgICAgICAgICAg
REpWVV9GT05UX1NPVVJDRT0iJGRpci9EZWphVnVTYW5zLiRleHQiCiAgICAgICAgICAgICBicmVh
ayAyCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
