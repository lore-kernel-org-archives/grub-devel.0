Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5BF5ECF65DB
	for <grub-devel@archiver.kernel.org>; Mon, 26 Jan 2026 12:01:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkLGv-0008SW-PT; Mon, 26 Jan 2026 07:00:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vkLGR-00080a-9E
 for grub-devel@gnu.org; Mon, 26 Jan 2026 07:00:23 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vkLGN-0003eM-IT
 for grub-devel@gnu.org; Mon, 26 Jan 2026 07:00:13 -0500
Received: by mail-qt1-x82b.google.com with SMTP id
 d75a77b69052e-5014b7de222so53702501cf.0
 for <grub-devel@gnu.org>; Mon, 26 Jan 2026 04:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1769428810; x=1770033610; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=nBGC2Un+L1gcC3ub6zzrm5wPz1X3HYtH4YgWfxujLDk=;
 b=E8jTa3f9G8tscAfGGB6Ggb5H49oOW5LhuqQyQ5TNNwnsCbfqIwoadGUv9uCeP3n6fv
 G0O3SL0QBLPI0P1cokan9rxVtG5Rkrd9Q+/6hWLm4HztCDNqcxcNApyGoes4WpOBkdWz
 4GZg3pkFnvz3LUP1MycipxH+Dm0qusS41YcyDVoV2gvmQvSmfElu3As9fjnqXB41w71v
 pMG+G6Brne0DZ82XwpoR3M6/qhEWNrcb4R4iX2XtPJuAD1l0gTKYxv8jiP2OWz/s1c9A
 x6ErEje+oYNu1DNnijGHRTC7p83HtF3YbE/sCevn1PWECcLk9LMPk1iz/uufMTRIfYS7
 gQGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769428810; x=1770033610;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=nBGC2Un+L1gcC3ub6zzrm5wPz1X3HYtH4YgWfxujLDk=;
 b=ruzAQsWHyh9covRYiSlN4eMyPVMULcnB8uYF+A+lMevrpOziXNYYf8UGUDa9A9PiHx
 smrbqb5JBFO1rJuWo3+VgfeqTICaUIOwcJpMUG/F4eyFaN2n08Si9tz0p4DaAIYiqSuh
 PaVuhnV6buhjONQBPeC3dFJjj7OidvQ4uYZ1FGNHKIjchdPdIZ7h8PbyxlEKRZZ1xYaq
 AtFiZRZv4LdZ0wDsIH9t9aQec//SP444JqAFl+JV2fpsxZEa1orasUjmVRYzU62w0ohB
 zpA+J9SIL8Q8+5LlxuWKoOnxdEV/kbupYTad9g+x2wcGiiVMl10SMoOWI/5CzNPkxzZg
 APKg==
X-Gm-Message-State: AOJu0YyjyIs3A9ZDj2ttSzAQO9y4dQ1Zr3Go4Dd/ZN0u+r6mdF3qPTym
 27cMD8eO/PCxdHk3qrPRbkKcb9uIT1CEReyDBxKOVseP/LfDcyd0CN8NWB4mBA==
X-Gm-Gg: AZuq6aIvwEJAnbW7SNufZcP5cCmPzvU3UKHZZrTHLzbtyfHpsEvDvmbq567qFvsbu0K
 /oZrYmxna9ZuCjDdTdXdq0A1G99Mn6J0X5SqsyhcZa4wQXTEshd8GF7Rdk0z3QWSG5Pp/w7l2hC
 bFWmz4Au7xzGf8PZuRmufJRjM6rPRFY99VXWr2of7dMYEAUzPm3AwLKkggtCk6ih/4FpmqeDPmW
 7Ab5BvsXrQTtCOkgEUAIhCqQOImX9vYuypbesNnlQ1WQLjWh+8baHY1LC60JQdnt+kP43En61tS
 lG5oE0h2aaQJBN8v5YMnJpSDg5+l3L0uITkZdJdHqe4GgEeVwf8tlszPl/waZtWkap+ebezA8uO
 jtYelsNGAIGXqWsbjWzn5sDuAtlFgTyw8VQuKJ5wfaWAYhyiSUdfliEqf1iBgyfEGc3FOg4lEWt
 1N8HyRIV3GicU/hC5vV8g/1/c=
X-Received: by 2002:ac8:5a84:0:b0:4ee:87a:4d10 with SMTP id
 d75a77b69052e-50314ced943mr49401111cf.78.1769428809998; 
 Mon, 26 Jan 2026 04:00:09 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8949196e497sm92988126d6.55.2026.01.26.04.00.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 26 Jan 2026 04:00:09 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH 3/5] Revert "configure: Print a more helpful error if
 autoconf-archive is not installed"
Date: Mon, 26 Jan 2026 06:59:34 -0500
Message-ID: <4b9f83fa4d4481517a0cdd724b6af91cbafaa5f9.1769419912.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1769419912.git.nvinson234@gmail.com>
References: <cover.1769419912.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x82b.google.com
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
VF9JTUdfQkFTRV9MRE9QVD0iLVdsLC0taW1hZ2UtYmFzZSJdLAotLSAKMi41Mi4wCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
