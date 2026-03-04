Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 471C9EDEC01
	for <grub-devel@archiver.kernel.org>; Wed,  4 Mar 2026 02:42:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxcBF-0006aE-Q4; Tue, 03 Mar 2026 21:41:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBE-0006ZN-Ra
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:44 -0500
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBD-0003Bt-Cq
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:44 -0500
Received: by mail-qt1-x831.google.com with SMTP id
 d75a77b69052e-506a6cf8242so45752701cf.1
 for <grub-devel@gnu.org>; Tue, 03 Mar 2026 18:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772592102; x=1773196902; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=28JL63/sCqmcR+0gLjC2E8MIv3Y4tfGsnIuTfEL9QA8=;
 b=ULeglxRohD6ARRjWUbvsX9/XgGJL3I551ZgmeiQqF88D8kGBV6l6V4q4mgPha4wIlm
 0B+CirutC8RSlDER9YMmgcDLoqlDqQGO3Wbtepr38/LpU6j/LhQlvbXog9QiYgZ2Yt+5
 jkhM9vWxhs43eMyKIdQJc/8NlH2nPW1ueFha2eiwXGn8ZMaBKBYS+mV9NDPpVMaCs12V
 pd20TgO9ttrEj6r2BQNhrgd/QY+n9iJM9EEWgXhBzI4JPVjv25YTVXuk9yGEcmIkSHZO
 dsRLBnY/wABWb8B6LoTrKZ1W8H2bMFP83dFyerlb3N1kvKh8DDi4UMCsLJ4qnhlG0e46
 FW8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772592102; x=1773196902;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=28JL63/sCqmcR+0gLjC2E8MIv3Y4tfGsnIuTfEL9QA8=;
 b=WGMrInLl2Lp5ryiU8NaeD+62Vtyv8yVmt/VgkejAIGBCHEul/cp9tV9/MlWA0C+ng/
 iCEUtFlMeOHr74k5H0xVWcnQNd/ynMPGMmDXIt2oqzei//OQ35asrtD2texTD/CnE0/4
 diRMlmCBRdJNwJI3bRJZtd0DCmd3XjEnGzENdzKaOpuaLAfcK8yTpYYvFfVWmisMvcHI
 zC0jNa4sQMzbJ7iZeJbSMMdhHVZ0jAhsexulJb3VGRt9ciHRq8iUNA4nxkVObTLZefkf
 Qa66l4rFzZEGlHI8jDzeQdMyiROIoEz/JfdafqnMRgKAF3E1r+y1Kl8GmZFySfPGudq/
 TZyw==
X-Gm-Message-State: AOJu0YybUx5Ptfz6am0mlSvNV15+dcQkUJpGeiSFquhhpC5CWhQnig54
 N3HwK+2Sd/DLAa2oRJTsqBdJCMLpc7EB30kYUhVud5lUi2xPvOHlS1xwSH0kSg==
X-Gm-Gg: ATEYQzx3aJiYD4BPRB6/sNYNfd8lB4t047/ITF07ytXiSGa8qKu2YmveUjhnahYfcfm
 Nv/0mSJnOO5PvhqoX5+kaFMltp3c2sK0gTQKnK5tcXYMMorLOcVDz9vo3ZL4bLnpa1fOhgwJ8PZ
 J4Iokv4O+bfU4iPwxzFiUS8ePmXfP49r4UecXyYLj5kHI8+NTjhFSzRkdBg5ZviKPSGlBrIsR8j
 QldQfOHIZUdwMjdfjRKPcOWam2auwX84T8ivV6d0LvDHxVMEJG79hh+alEelHn1krVI/gobJj6a
 uryur07QxebzSP1Jb6QuR/15KuMWWEMwsoHnVtSZfGwx+nacZ2M9l3kfgvOyrxRzItkFQ9hp7H+
 X6H0uGyI8c37M4ErmAjSeOyrbuVMBxcnU2DnJM6LxZqkE8AEfe0txwSh1ryTauTlDg0/XjySfjQ
 4RyZ9+SkoDFH5hQ2wQDtsAxQ1d8Mb+Cqr/+tw=
X-Received: by 2002:a05:622a:354:b0:4ed:df82:ca30 with SMTP id
 d75a77b69052e-508db25e76fmr7252821cf.13.1772592102143; 
 Tue, 03 Mar 2026 18:41:42 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-50744ad028esm145392461cf.25.2026.03.03.18.41.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Mar 2026 18:41:41 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, dkiper@net-space.pl,
 floppym@gentoo.org
Subject: [PATCH v4 4/9] Revert "configure: Check linker for --image-base
 support"
Date: Tue,  3 Mar 2026 21:41:16 -0500
Message-ID: <b3df7aa47a522c68e1a13940600a11d3fd4bbdd9.1772591795.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1772591795.git.nvinson234@gmail.com>
References: <cover.1772591795.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x831.google.com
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

VGhpcyByZXZlcnRzIGNvbW1pdCAxYTU0MTdmMzlhMGNjZWZjZGQ1NDQwZjJhNjdmODRkMmQyZTI2
OTYwLgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNv
bT4KLS0tCiBhY2luY2x1ZGUubTQgfCAgNSAtLS0tLQogY29uZmlndXJlLmFjIHwgMTQgKystLS0t
LS0tLS0tLS0KIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxNyBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9hY2luY2x1ZGUubTQgYi9hY2luY2x1ZGUubTQKaW5kZXggNzBjMTkx
MmY4Li5mYTc4NDBmMDkgMTAwNjQ0Ci0tLSBhL2FjaW5jbHVkZS5tNAorKysgYi9hY2luY2x1ZGUu
bTQKQEAgLTc5LDExICs3OSw2IEBAIEFDX0RFRlVOKFtncnViX1BST0dfT0JKQ09QWV9BQlNPTFVU
RV0sCiBbQUNfTVNHX0NIRUNLSU5HKFt3aGV0aGVyICR7VEFSR0VUX09CSkNPUFl9IHdvcmtzIGZv
ciBhYnNvbHV0ZSBhZGRyZXNzZXNdKQogQUNfQ0FDSEVfVkFMKGdydWJfY3ZfcHJvZ19vYmpjb3B5
X2Fic29sdXRlLAogW2NhdCA+IGNvbmZ0ZXN0LmMgPDxcRU9GCi1hc20gKAotICAgICIuZ2xvYmwg
c3RhcnQsIF9zdGFydCwgX19zdGFydFxuIgotICAgICIuaWZkZWYgY21haW47IC5zZXQgc3RhcnQg
PSBfc3RhcnQgPSBfX3N0YXJ0ID0gY21haW5cbi5lbmRpZlxuIgotICAgICIuaWZkZWYgX2NtYWlu
OyAuc2V0IHN0YXJ0ID0gX3N0YXJ0ID0gX19zdGFydCA9IF9jbWFpblxuLmVuZGlmXG4iCi0pOwog
dm9pZCBjbWFpbiAodm9pZCk7CiB2b2lkCiBjbWFpbiAodm9pZCkKZGlmZiAtLWdpdCBhL2NvbmZp
Z3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCA0NWYxOWYxODguLjIwOWMwZmIxMSAxMDA2NDQK
LS0tIGEvY29uZmlndXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTQ2MSw2ICsxNDYxLDcg
QEAgZWxpZiB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfY2NfbGlua19mb3JtYXQgPSB4LW1pMzg2cGUg
fHwgdGVzdCB4JGdydWJfY3ZfdGFyZ2V0X2MKICAgVEFSR0VUX0lNR19MRFNDUklQVD0nJCh0b3Bf
c3JjZGlyKSciL2NvbmYvaTM4Ni1jeWd3aW4taW1nLWxkLnNjIgogICBUQVJHRVRfSU1HX0xERkxB
R1M9Ii1XbCwtVCR7VEFSR0VUX0lNR19MRFNDUklQVH0iCiAgIFRBUkdFVF9JTUdfTERGTEFHU19B
Qz0iLVdsLC1UJHtzcmNkaXJ9L2NvbmYvaTM4Ni1jeWd3aW4taW1nLWxkLnNjIgorICBUQVJHRVRf
SU1HX0JBU0VfTERPUFQ9Ii1XbCwtVHRleHQiCiAgIFRBUkdFVF9JTUdfQ0ZMQUdTPQogZWxzZQog
ICBUQVJHRVRfQVBQTEVfTElOS0VSPTAKQEAgLTE0NjgsNiArMTQ2OSw3IEBAIGVsc2UKICAgVEFS
R0VUX0lNR19MRFNDUklQVD0KICAgVEFSR0VUX0lNR19MREZMQUdTPSctV2wsLU4nCiAgIFRBUkdF
VF9JTUdfTERGTEFHU19BQz0nLVdsLC1OJworICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwt
VHRleHQiCiAgIFRBUkdFVF9JTUdfQ0ZMQUdTPQogZmkKIApAQCAtMTc5MywxOCArMTc5NSw2IEBA
IExJQlM9IiIKIGdydWJfQVNNX1VTQ09SRQogZ3J1Yl9QUk9HX1RBUkdFVF9DQwogaWYgdGVzdCAi
eCRUQVJHRVRfQVBQTEVfTElOS0VSIiAhPSB4MSA7IHRoZW4KLUFYX0NIRUNLX0xJTktfRkxBRyhb
LVdsLC0taW1hZ2UtYmFzZSwweDQwMDAwMF0sCi0gICAgW1RBUkdFVF9JTUdfQkFTRV9MRE9QVD0i
LVdsLC0taW1hZ2UtYmFzZSJdLAotICAgIFtUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwtVHRl
eHQiXSwKLSAgICBbXSwKLSAgICBbQUNfTEFOR19TT1VSQ0UoWwotYXNtICgiLmdsb2JsIHN0YXJ0
OyBzdGFydDoiKTsKLWFzbSAoIi5nbG9ibCBfc3RhcnQ7IF9zdGFydDoiKTsKLWFzbSAoIi5nbG9i
bCBfX3N0YXJ0OyBfX3N0YXJ0OiIpOwotdm9pZCBfX21haW4gKHZvaWQpOwotdm9pZCBfX21haW4g
KHZvaWQpIHt9Ci1pbnQgbWFpbiAodm9pZCk7Ci0gICAgXSldKQogZ3J1Yl9QUk9HX09CSkNPUFlf
QUJTT0xVVEUKIGZpCiBncnViX1BST0dfTERfQlVJTERfSURfTk9ORQotLSAKMi41My4wCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
