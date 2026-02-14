Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EC91AEF99EA
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 00:19:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr3NB-0000Jp-V5; Fri, 13 Feb 2026 19:18:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr3NA-0000Ja-Ml
 for grub-devel@gnu.org; Fri, 13 Feb 2026 19:18:56 -0500
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr3N9-00015o-90
 for grub-devel@gnu.org; Fri, 13 Feb 2026 19:18:56 -0500
Received: by mail-qk1-x730.google.com with SMTP id
 af79cd13be357-8cb3dfb3461so157992985a.3
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 16:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771028334; x=1771633134; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=PlPpiMkbMoUU5IBq1gPqnJjlnNc7YHyUz+tgKk7hyqc=;
 b=BaNoCqu57CNDTrZVoxN3AZAjEx0dUabgACcwFINtT1aUxiMvdrXfTwF1DhcKR4Uu8A
 deZzxWx2yz5tq8MIXS0RZ6Q2jd7f9iT2vRhGz87APU664hSotvkCj3VeRQvvTxTfzsP9
 9pjuLiVutTTCMbvxPGmJq6nhCCXxKf85al0dIHUKmjPDux1VF0uSfikMwOZz4bkdgJiR
 yDsc//ZpJ8KCTvxxLiDS5IQyAOi14PIWCx+I/CNV3qEJNDqh8sYvUhksA/ei+C19DM+L
 lq9rR99+a6C/Okga1SchLig/xKH3+eYahfSUUzFbmWudkCiSr70A+XSr+Uada9W57GWL
 v4uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771028334; x=1771633134;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=PlPpiMkbMoUU5IBq1gPqnJjlnNc7YHyUz+tgKk7hyqc=;
 b=nF59yc67xpqZwxSwgkgt5lx5t4lm0fpL02krOic9FGk1m93VvogvufSgCWHFbBftSP
 vFUoGUzxiZiHxVnHTmXJi9IK3PmZRC/OvukgnsVd+V5Eh0PN6oCSrLu78D1hDq4x7gls
 Y5ZXcCV6mmWpVJo1W6cF/HOCXkLHU6WZum5g/ZKJt1zSlL9ThR6HoHHMmDgaHiQmV5be
 WUmvzijMo2OwDgHDvYixRhKHj3/+m/8m9OwXPrjyArULhSwRFQkBFkad8CHG1yMUcKJv
 m4/5JR6ZxmB01t6pS0L6GDCyzczkNeBcxZZXYUXYeM90pJ8nxaCAAIrbOBL5F506MSr6
 /zAQ==
X-Gm-Message-State: AOJu0YwpuRo2bhIM17WyEUTTUwbpfWF+QhfEfsLS7zgH61nxvvmLqSKq
 AA1016mCO5n2m0WgAVUMI47MbHC7BJf442m1h4/dOV5BUA1ZX6HBqyGwp99mbg==
X-Gm-Gg: AZuq6aJJoM3o5varYOSgJtKD8bNzFqYmvZUMI8PEIDiC31qJxj9SVTvMH2gTpSEKFog
 Xp+wwb7g97dVDxLJiX2eroS+I3E1BHzXDuf+G2TYI3Jo2MFxFRZbMBAL347iF3lUHvROZO7iVp/
 CRzLWJGUn7TVPDLlUk0KUy0WwU+B1B+hA1rN8YOYlvPfUTlPfu8Gwh1MgLhzXE58PK8aVhs1AZg
 Q9lZuPE0QiNL0gQaS1lPCkHIp7OACKqf9ZmyIFs6cnmK1gkiSixltLwAWz6GExQMHxacO9m08B8
 r0SpvP9Fyb+RpeuWQegJW2Cko3JWexlpci1+8P8fqHp/7QOalUthFC+aAhzPjOz4qPb0MUJUVLv
 TIyLHoZoVcSgMZRkdZsYNF3GsFhknrMp3F9Wjk13LYDxWsstfr51Coa/k3eOk/lyepLibs6MZ2i
 CJlB9x4crXdQ7SbTfKltxhel/Yl28R3DCir9sA1YAq33FF4g==
X-Received: by 2002:a05:620a:4505:b0:8c6:a723:415a with SMTP id
 af79cd13be357-8cb4081fa72mr536028685a.11.1771028333775; 
 Fri, 13 Feb 2026 16:18:53 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8971cc7dc1csm75447746d6.10.2026.02.13.16.18.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 16:18:53 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH 3/3] util/resolve.c: Save str[r]chr() ret val to const data ptr
Date: Fri, 13 Feb 2026 19:18:50 -0500
Message-ID: <151558ba3abec32c3fc4efaad6fb85c27a8c7d6d.1771026876.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771026876.git.nvinson234@gmail.com>
References: <cover.1771026876.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::730;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x730.google.com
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
