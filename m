Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D19A4CFA442
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 18:58:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM9qH-0001BH-3r; Thu, 20 Nov 2025 13:57:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9qE-0001Am-Of
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:57:14 -0500
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vM9qD-0002qs-7s
 for grub-devel@gnu.org; Thu, 20 Nov 2025 13:57:14 -0500
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-88249766055so13826186d6.1
 for <grub-devel@gnu.org>; Thu, 20 Nov 2025 10:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763665032;
 x=1764269832; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Uba4zdarlZauuUi9UNWpRBAjdx11AtoroPnegLPAvvs=;
 b=W7LuJXM1hoYtjBQ/syjLMdbO7aITQldnIV9lVZOhBxoj7iXYfXkfu6TaTqyCCg1DtL
 4AsBdh4ky2KxSaxe2BdKqewrCilo/p8sXG9m9MJXPxstFJgl1nLLddV7na+IHTGMdvsk
 Gb7xy65SgFiXOZtTSWgqpAwJbzRdyD9eqCurhnIiwBY3P4Kc/G1/eE1ahLYk+tSSjQDW
 LUeQju8pRcyVVrVCnd8p+aZt4uCmx0dZlyRCnThCPyURFwO9EzaQ3W4M0TEgv66bSaNb
 EPIbiSCPKlwJS1vxWAjcXgc2dU7Vr9mP73Sd7+OL1RCp7b+IBADjW6Uvt6oGqBztd8Mf
 Rs5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763665032; x=1764269832;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Uba4zdarlZauuUi9UNWpRBAjdx11AtoroPnegLPAvvs=;
 b=PWLYYKNHtKmdcJBoUzr5FQlXOkfw/LiPXwsuCRedR06fN6UKN6fk7eWzjNVng3YCr0
 Qjm6AqC/c8CvySoWhwOjiNPYAlR95ZTPeR/MLWvpGVZx4T7aPF+3ET4BtCEPFUdPkgA+
 ubHX5riGSosCLhX/yaff8qE8i1zIFjSQsmI4sb9ShU/BIHEAtXADCPQG6bSE5y48p/TP
 qv0xeCLRzB86yxzS+ZebUZsgWUCQNRAlMTavMCuZIl/XaLhPN7vSGoELX2861ODK2U2N
 gumAfr/CxBBrf295UUr26JSvwBxTh28ptt6kPWsTVjEziCaDepQ7IXjrk6S01K0LMA/+
 rmBA==
X-Gm-Message-State: AOJu0Yx8G9ksrauPcAPdkszjBT9+fFOqTck1YpnI+2YtABygNdI0kLrZ
 VDSDVP8DDMHAucsMG7tBcF44kxGEBz/u+3jFj8+fe4O8N6QmuLjx+2hf/hwL6In+uD2EpTijKlY
 Zd6g=
X-Gm-Gg: ASbGncvdCtJtdSIPTQEx/ODLc5WHzFYPNfOqj8Fy90dj1Fq1NQut1boaX19aB55yCV7
 9sFBlterR6+mEbv3feDtpYKRK4TNcCj58QhkvXfea/XS7MHcfIAQbFx2nXqcZlTKpOYgJBk6Pig
 FRXH1hKDB8qTgLVDC6upNHwWcHkSKNnvfpHrfA2y55pumSdU6sWshRObMNIejDzK8TEUdvH5BRQ
 2PyJrjLJrsj3MEJbw8uydlVLDxDyuTdbVb73O06/9Bvp/D+/lNsa2hqPbhS3F4oA8spSpwJ2pQB
 wMKJoVStmEh99AmvUwlnVnc6d1EDKouXPbj1gWKk1jGzhyRCrzKY5twpX7yDP5Sj9OCxx+oW0oW
 P1yHDMimwn9qF6LogRB5iw+iw3Q3znFM1gW7D+og12xe0rQbClru42kTPVfp27CmtlM3GNlYZm8
 mX5MOtWuo3sSxdOyEKst9iPT2zq2KWlBg3elg=
X-Google-Smtp-Source: AGHT+IHvJB2Ldk2quPNY71Uw+XSNCLPDtuBVOVCkTBLZRBqUlgD3TC+zk8kg6cNtr9mqt0guHFBfAA==
X-Received: by 2002:a05:620a:19a3:b0:8b2:e598:e31e with SMTP id
 af79cd13be357-8b338755b46mr90103285a.56.1763665031745; 
 Thu, 20 Nov 2025 10:57:11 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b3294336besm206009085a.19.2025.11.20.10.57.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Nov 2025 10:57:11 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 2/4] bootstrap: Migrate linguas.sh into bootstrap.conf
Date: Thu, 20 Nov 2025 12:56:46 -0600
Message-Id: <6b6fed0beba3687551c7cba49a1d4a5a7679cf10.1763664648.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763664648.git.development@efficientek.com>
References: <cover.1763664648.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Qm9vdHN0cmFwIGhhcyBpbmZydXN0cnVjdHVyZSBmb3IgZG93bmxvYWRpbmcvdXBkYXRpbmcgcHJv
amVjdCBwbyBmaWxlcwphbmQgZ2VuZXJhdGluZyB0aGUgTElOR1VBUyBmaWxlLiBJdCB1c2VzIHdn
ZXQgaW5zdGVhZCBvZiByc3luYywgYnV0CnByb3ZpZGVzIHRoZSBzYW1lIGZ1bmN0aW9uYWxpdHks
IG5hbWVseSB0aGF0IG9ubHkgcG8gZmlsZXMgdGhhdCBoYXZlIGEKbW9kaWZpY2F0aW9uIGRhdGUg
YmVmb3JlIHRoZSBjb3JyZXNwb25kaW5nIG9uZSBvbiB0aGUgc2VydmVyIHdpbGwgZ2V0CnJlZG93
bmxvYWRlZC4gQm9vdHN0cmFwIGNyZWF0ZXMgYSBwcmlzdGluZSBjb3B5IG9mIHRoZSBwbyBmaWxl
cyBpbgpwby8ucmVmZXJlbmNlLCBzbyB1cGRhdGUgLmdpdGlnbm9yZSB0byBpZ25vcmUgdGhhdCBk
aXJlY3RvcnkuCgpCb290c3RyYXAgYWxzbyBjcmVhdGVzIHRoZSBwby9MSU5HVUFTIGZpbGUsIGJ1
dCBpdCBkb2VzIG5vdCBrbm93IHRvIGFkZAppbiBHUlVCJ3MgYXV0b2dlbmVyYXRlZCBwbyBmaWxl
cy4gU28gbW92ZSB0aGF0IGNvZGUgZnJvbSBsaW5ndWFzLnNoIGludG8KdGhlIGJvb3RzdHJhcCBl
cGlsb2d1ZS4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZp
Y2llbnRlay5jb20+Ci0tLQogYm9vdHN0cmFwLmNvbmYgfCAyNCArKysrKysrKysrKysrKysrKyst
LS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxOCBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2Jvb3RzdHJhcC5jb25mIGIvYm9vdHN0cmFwLmNvbmYKaW5kZXggZTg5NDY2
NmZkMjUyLi43OWQ0MjQ4Yzg0YWEgMTAwNjQ0Ci0tLSBhL2Jvb3RzdHJhcC5jb25mCisrKyBiL2Jv
b3RzdHJhcC5jb25mCkBAIC02Myw4ICs2Myw2IEBAIGNoZWNrb3V0X29ubHlfZmlsZT0KIGNvcHk9
dHJ1ZQogdmNfaWdub3JlPQogCi1TS0lQX1BPPW4KLQogIyBCdWlsZCBwcmVyZXF1aXNpdGVzCiBi
dWlsZHJlcT0iXAogYXV0b2NvbmYgICAyLjY0CkBAIC0xMDksOSArMTA3LDIzIEBAIGJvb3RzdHJh
cF9wb3N0X2ltcG9ydF9ob29rICgpIHsKIGJvb3RzdHJhcF9lcGlsb2d1ZSAoKSB7CiAgIG12IElO
U1RBTEwuZ3J1YiBJTlNUQUxMCiAKLSAgIyBVcGRhdGUgdHJhbnNsYXRpb24gZmlsZXMgYW5kIGNy
ZWF0ZSBMSU5HVUFTIGZpbGUgdXNlZCB0byBkZXRlcm1pbmUKLSAgIyB0aGUgc2V0IG9mIGxhbmd1
YWdlcyB1c2VkIHRvIHRyYW5zbGF0ZS4KLSAgaWYgWyAieCRTS0lQX1BPIiA9ICJ4biIgXTsgdGhl
bgotICAgIC4vbGluZ3Vhcy5zaAorICBpZiBbICJ4JFNLSVBfUE8iID0gIngiIF07IHRoZW4KKyAg
ICAjIEdlbmVyYXRlIExJTkdVQVMgd2l0aCBhbGwgc3VwcG9ydGVkIGxhbmd1YWdlcy4gQm9vdHN0
cmFwIHdpbGwKKyAgICAjIGdlbmVyYXRlIGEgTElOR1VBUywgYnV0IGl0IHdpbGwgbm90IGNvbnRh
aW4gdGhlIGF1dG9nZW5lcmF0ZWQKKyAgICAjIGxhbmd1YWdlcy4KKyAgICBhdXRvZ2VuZXJhdGVk
PSJlbkBxdW90IGVuQGhlYnJldyBkZUBoZWJyZXcgZW5AY3lyaWxsaWMgZW5AZ3JlZWsgZW5AYXJh
YmljIGVuQHBpZ2xhdGluIGRlX0NIIgorCisgICAgZm9yIHggaW4gJGF1dG9nZW5lcmF0ZWQ7IGRv
CisgICAgICBybSAtZiAicG8vJHgucG8iOworICAgIGRvbmUKKworICAgICgKKyAgICAgICgKKyAg
ICAgICAgY2QgcG8gJiYgbHMgKi5wb3wgY3V0IC1kLiAtZjEKKyAgICAgICAgZm9yIHggaW4gJGF1
dG9nZW5lcmF0ZWQ7IGRvCisgICAgICAgICAgICBlY2hvICIkeCI7CisgICAgICAgIGRvbmUKKyAg
ICAgICkgfCBzb3J0IHwgdW5pcSB8IHhhcmdzCisgICAgKSA+cG8vTElOR1VBUwogICBmaQogfQot
LSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
