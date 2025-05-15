Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5BBDDC2D0CD
	for <grub-devel@archiver.kernel.org>; Thu, 15 May 2025 12:04:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uFXJQ-0004xN-Ih; Thu, 15 May 2025 08:03:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uFSvv-0001Ay-AP
 for grub-devel@gnu.org; Thu, 15 May 2025 03:23:11 -0400
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uFSvt-0003iL-Ae
 for grub-devel@gnu.org; Thu, 15 May 2025 03:23:11 -0400
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-7411f65811cso648829b3a.1
 for <grub-devel@gnu.org>; Thu, 15 May 2025 00:23:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747293786; x=1747898586; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=q7nwTjXl72EESV3+ex2Oko47CFb4PwyMhAeTS7l5laU=;
 b=iMe0VNau2/cpS/PpFmETdFH9ZAM28xi6sjNez53mBv4EVQdGME/DRNWvlDzJQwvPEr
 zvjI0NHRqzBkxPkAL2yOHow/f0YdZLyXYooDtgS2q50E0VPO241tAxkyJk97OAJVHFF9
 +MMe8yygyF+v27sOiLKR3XNiDXe5isx71I37ty94nWBMXAI1YEOseHY4VKyTUDK/qx56
 v6dDBpGGXGup+IgIenHbAyVqUFE+Ne/sEFpQp3YSBQoFN0GYQAaCRMKn3E5CuO2rkVlx
 DWRPt1k/PcfmO7Smc3KaFeey3k04K0KTuqR5kVhI/fOZDn6Ac0IFIg9o0bq/NmrLVvZC
 M5Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747293786; x=1747898586;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=q7nwTjXl72EESV3+ex2Oko47CFb4PwyMhAeTS7l5laU=;
 b=T6QeSDJBsPtPm72AtNpuFG9M/SC7ggD+YQNsLmV7HnggePX5Kb+iTNf5c6P36VVdD6
 WP/cy8oYk4KCTrfH/y95jqVrTGdO5pRGd8LCXqdHA5VgLjoxqKP8NHtERu27UwkKBUmv
 4JABF8HMd+vIxCazOB33IUAkBmHcUvgxkbMh3QI7v70NlWqZdPgiNEYmNV/bg9zsKv+u
 bgY4OYnvfMI2j7R1ykj/4bcoqSYJeI+kGAcPG/xD1n8MDEHZRKFq8ShtFHd4bAbToX74
 q7I1WlwbbZHvQ/s2TivvaCbLd3iJukXFv9yC50Re+KfRfIfRIUOi1OVA9nz39kYJa1ai
 Tz2Q==
X-Gm-Message-State: AOJu0YzEy4+IIFaBIgS8LCRJNj9s/KqEKcv5TtDQ9GZmiqNJeiGVT6mG
 VySAndDHUt20ui3jO9e9b7Cb8czIuIttLDoYhI6T3hBqKR1stTEhgEfudTlmVBY=
X-Gm-Gg: ASbGncvqU3uCd7Z+5Jgf+JaKvgcZYWKC6Fk5fPh9zzQuI1uNYFFf3X4cc/aS5CdxKyp
 YKrsH3lekOTOv4m1xDq8NlZsyVbEzKMrETyoldu4mcvb4emDAIZU/raMnnnJWMmA8SNveNoqdlk
 kbBIPphpMyzsSqDxgm+jYcRRd8uQPNR3UiQ6SbYEnT7PcPmRaiDH6S1hTc6yrRSjirR4c3gYpe5
 jr6D1Hh6ityymw5wazesUJSjZecMxezEmErE9UEIx2/R2JUnxwFSo/jGYLSpIDILyu2m7yiQu4v
 iXpPHCUBJFXRFDfcPhRhC+EM3jnyrZS5O9H9bnpT6JaDCEM0Aj3J6E5GZgZz7udq2V/X5D/CJYq
 qcih+ejIM
X-Google-Smtp-Source: AGHT+IF4ZnIPdRCODC7wPtXkPriAAtZI+tSWH+3/s3QZ0vba9qGierqmIIZQ8To5KnhphE4MssGmWg==
X-Received: by 2002:a17:903:1a4c:b0:22e:7f20:52c6 with SMTP id
 d9443c01a7336-231b5eb38e5mr19274825ad.23.1747293786475; 
 Thu, 15 May 2025 00:23:06 -0700 (PDT)
Received: from f42.lvn.broadcom.net ([192.19.161.250])
 by smtp.googlemail.com with ESMTPSA id
 d9443c01a7336-22fc7546b32sm110740225ad.11.2025.05.15.00.23.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 May 2025 00:23:06 -0700 (PDT)
From: Shreenidhi Shedi <yesshedi@gmail.com>
To: grub-devel@gnu.org
Cc: yesshedi@gmail.com, alexey.makhalov@broadcom.com, daniel.kiper@oracle.com,
 Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
Subject: [PATCH 1/2] envblk: ignore empty new lines while parsing env files
Date: Thu, 15 May 2025 12:44:27 +0530
Message-ID: <20250515071428.10738-1-yesshedi@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=yesshedi@gmail.com; helo=mail-pf1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 15 May 2025 08:03:43 -0400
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

RnJvbTogU2hyZWVuaWRoaSBTaGVkaSA8c2hyZWVuaWRoaS5zaGVkaUBicm9hZGNvbS5jb20+CgpT
aWduZWQtb2ZmLWJ5OiBTaHJlZW5pZGhpIFNoZWRpIDxzaHJlZW5pZGhpLnNoZWRpQGJyb2FkY29t
LmNvbT4KLS0tCiBncnViLWNvcmUvbGliL2VudmJsay5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQs
IDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xp
Yi9lbnZibGsuYyBiL2dydWItY29yZS9saWIvZW52YmxrLmMKaW5kZXggMmU0ZTc4YjEzLi5mMDhk
YWJhYWQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvZW52YmxrLmMKKysrIGIvZ3J1Yi1jb3Jl
L2xpYi9lbnZibGsuYwpAQCAtMjM1LDcgKzIzNSw3IEBAIGdydWJfZW52YmxrX2l0ZXJhdGUgKGdy
dWJfZW52YmxrX3QgZW52YmxrLAogCiAgIHdoaWxlIChwIDwgcGVuZCkKICAgICB7Ci0gICAgICBp
ZiAoKnAgIT0gJyMnKQorICAgICAgaWYgKCpwICE9ICcjJyAmJiAqcCAhPSAnXG4nKQogICAgICAg
ICB7CiAgICAgICAgICAgY2hhciAqbmFtZTsKICAgICAgICAgICBjaGFyICp2YWx1ZTsKLS0gCjIu
NDAuNAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
