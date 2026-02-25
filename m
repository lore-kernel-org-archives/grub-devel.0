Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7E8A4F55436
	for <grub-devel@archiver.kernel.org>; Wed, 25 Feb 2026 00:50:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vv35v-0005ON-LO; Tue, 24 Feb 2026 19:49:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vv35i-0005ME-Sa
 for grub-devel@gnu.org; Tue, 24 Feb 2026 19:49:28 -0500
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vv35g-0004AG-Bo
 for grub-devel@gnu.org; Tue, 24 Feb 2026 19:49:26 -0500
Received: by mail-qv1-xf2d.google.com with SMTP id
 6a1803df08f44-899aede64e8so4288706d6.1
 for <grub-devel@gnu.org>; Tue, 24 Feb 2026 16:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771980562; x=1772585362; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=PlPpiMkbMoUU5IBq1gPqnJjlnNc7YHyUz+tgKk7hyqc=;
 b=f5XsQAFv2EmCmA+uvKdrJhHzQep7+ksh6ttn3ygPq0hvDKF/Utk8gWn7EyXFRztFv+
 4GVrVBBrfVkoySto5TLCsGWuYxaYeh+6Fg7LLC+jCnYvlbhXM1Ya/Q4yXy/rVW5ceree
 QO2FSHg5zvSFPcDkaVjqXTnpy/I/S7z49VhYxi+ZddaN4sdWHaGpQBznKjbGHhPezAUe
 aQNY5gtynGovwWoLDOYBEL62nGn6Ujix2tuXaLjwYclEJ4qeZJIwd///Ckg3ZSh8gq7F
 cTYz95X8YC/mLBgID8w4cpIQT0xHxYav1dlACIBZE1Z5KwhT3HgtifsX1QHTEO7/Y3iP
 YxDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771980562; x=1772585362;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=PlPpiMkbMoUU5IBq1gPqnJjlnNc7YHyUz+tgKk7hyqc=;
 b=T9++TDEt+bbfJrVv0eXtxilQ/eSTlSHDpFTtCV4A7FcvJBtwQ7QqdrSOdzTuHTJBSE
 M1zPKjZ4KiDWjZ7z2UtIn9O6MRHFDfDgf8Pspa8LYinbLNQds1mAaMKO1SxVrMi5tPeN
 GpU4BjyTykdbf8myaLchIoo91LUHUScyrwrpXuTW+OdsfIEu63xh3GcDtWNtT5QPXJii
 H0UIOO2+YA9/IldQg+VOifSgs0WTUJJbUBDw2mJ6mEkrYKRYOliwLNes9hBZgQoU0SIB
 h888/hsyRdpt0wgWtiFdn6ouR+NoqtZ7nIhNWFNkOwqvkDpZ/FmomEu0fZnfaoSey4Fx
 oqKQ==
X-Gm-Message-State: AOJu0YxZ6bXXP8lHli06LNOM6Jf/HZ/7mrXPCvfKZ5RH/Gyah9rLmdEr
 9TujkzI7651kCaBYIR+N4EtR7BewIB27wMmCbuEp9cEHtQJu4AVN8A7NAYlIXQ==
X-Gm-Gg: ATEYQzziNzvKyxNRuWUVaNQX6NC3cCEech2k5hOSaXIJ57h7tJgsSYcLv2QQXHpPr/4
 0kidgimp4f26mJAuOsaL+9N4rMa3oZ0NneWF46ZvfhT3IOqI86QebJHD/toGgWqYnnZMT23WvcS
 HQNSMFNOfawMI+wk8Xs4tkNgWclV7lrZP45OoNcPtRPrzrlnM+SW5CnYQTKXZaDqVqUFoNwRfBQ
 9Ajhypry2cvo4hHYZt1ObpjGUxnuddGQ3Oog9S+Z4ogRtro/ZDUxHbK0xZy+4hlpQgZQaMrAF+q
 fwm8f/TPYx1gdHcV1kTzIYu0DTab82SpOeaOf3kAxZRX+057PBshRQvUazZGKGEdy9/lXMA76F3
 D+diLjf0O5f2Dd+AsoIJK+zLfxm+0pYZ/sqywjaYgE0aHOKl0QlhD8cQqN8P4epaWKN3chAhdAe
 60lRYEAoKQJqFp8gaEqKt6CNNxOl/vrM5TFtLMJn5mXYs1fw==
X-Received: by 2002:ad4:5be6:0:b0:87c:19af:4b76 with SMTP id
 6a1803df08f44-899b370d6afmr32004886d6.17.1771980562244; 
 Tue, 24 Feb 2026 16:49:22 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8997c8adf68sm103190396d6.20.2026.02.24.16.49.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Feb 2026 16:49:21 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>,
	dkiper@net-space.pl
Subject: [PATCH v2 4/4] util/resolve.c: Save str[r]chr() ret val to const data
 ptr
Date: Tue, 24 Feb 2026 19:48:42 -0500
Message-ID: <6570c5b1fec756354512c056b0d84e0d6010095b.1771980262.git.nvinson234@gmail.com>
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

V2l0aCBnbGliYy0yLjQzIGltcGxlbWVudGluZyB0aGUgQzIzIHN0YW5kYXJkLCBzdHJyY2hyKCkg
YW5kIHN0cmNocigpCm5vdyByZXR1cm4gJ2NvbnN0IGNoYXIgKicgd2hlbiBpdHMgZmlyc3QgYWdy
dW1lbnQgaXMgJ2NvbnN0IGNoYXIgKicuCgpUaGUgZml4IGlzIHVwZGF0ZSBhbGwgcG9pbnRlcnMg
cmVjZWl2aW5nIHN0cnJjaHIoKSBhbmQgc3RyY2hyKCkncyByZXR1cm4KdmFsdWVzIHNvIHRoYXQg
dGhleSBhcmUgbm93ICdjb25zdCBjaGFyIConIGluc3RlYWQgb2YgJ2NoYXIgKicuCgpTaWduZWQt
b2ZmLWJ5OiBOaWNob2xhcyBWaW5zb24gPG52aW5zb24yMzRAZ21haWwuY29tPgotLS0KIHV0aWwv
cmVzb2x2ZS5jIHwgMTAgKysrKystLS0tLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygr
KSwgNSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL3Jlc29sdmUuYyBiL3V0aWwvcmVz
b2x2ZS5jCmluZGV4IGI2ZTI2MzEyZi4uMjU0Mzc5MTk1IDEwMDY0NAotLS0gYS91dGlsL3Jlc29s
dmUuYworKysgYi91dGlsL3Jlc29sdmUuYwpAQCAtMTM4LDEyICsxMzgsMTIgQEAgcmVhZF9kZXBf
bGlzdCAoRklMRSAqZnApCiBzdGF0aWMgY2hhciAqCiBnZXRfbW9kdWxlX25hbWUgKGNvbnN0IGNo
YXIgKnN0cikKIHsKLSAgY2hhciAqYmFzZTsKLSAgY2hhciAqZXh0OworICBjb25zdCBjaGFyICpi
YXNlOworICBjb25zdCBjaGFyICpleHQ7CiAKICAgYmFzZSA9IHN0cnJjaHIgKHN0ciwgJy8nKTsK
ICAgaWYgKCEgYmFzZSkKLSAgICBiYXNlID0gKGNoYXIgKikgc3RyOworICAgIGJhc2UgPSBzdHI7
CiAgIGVsc2UKICAgICBiYXNlKys7CiAKQEAgLTE2NCw5ICsxNjQsOSBAQCBnZXRfbW9kdWxlX25h
bWUgKGNvbnN0IGNoYXIgKnN0cikKIHN0YXRpYyBjaGFyICoKIGdldF9tb2R1bGVfcGF0aCAoY29u
c3QgY2hhciAqcHJlZml4LCBjb25zdCBjaGFyICpzdHIpCiB7Ci0gIGNoYXIgKmRpcjsKKyAgY29u
c3QgY2hhciAqZGlyOwogICBjaGFyICpiYXNlOwotICBjaGFyICpleHQ7CisgIGNvbnN0IGNoYXIg
KmV4dDsKICAgY2hhciAqcmV0OwogCiAgIGV4dCA9IHN0cnJjaHIgKHN0ciwgJy4nKTsKLS0gCjIu
NTMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
