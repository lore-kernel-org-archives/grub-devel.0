Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8760CF65DB
	for <grub-devel@archiver.kernel.org>; Mon, 26 Jan 2026 12:01:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkLH2-00009w-6D; Mon, 26 Jan 2026 07:00:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vkLGN-0007xO-GB
 for grub-devel@gnu.org; Mon, 26 Jan 2026 07:00:18 -0500
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vkLGL-0003dh-3a
 for grub-devel@gnu.org; Mon, 26 Jan 2026 07:00:10 -0500
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-8c6a001e3bfso251824185a.1
 for <grub-devel@gnu.org>; Mon, 26 Jan 2026 04:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1769428807; x=1770033607; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=l6GDg1VrbrytzYD++6ka69ARPnwZzs5tRE+/gAcmkuA=;
 b=dQrnepEIdS6CG/y2wgxJfSBXJD5HS/owTE49+og3TAeDC08iGMxkLy5LOOIl41ncaB
 3DlAhZP5+KgSnH/qyf7juBv0fdCZFkQ3S+w6jP8WiVwOEX4WBNAZWsMawuBwP6NC9up1
 Q+Q5CXzCdGaH0Lzl4ANKKdmrv+cKs9w6PYDdze67St31m0Hwfm8x1MgjDGEIiwm4/eqx
 PuQiqM0VhrFVK7nDqfAcW7u2qKM6HQE5m8fist4YhmZ7Z3iD/XIID1w3fn/zxL05j2na
 bKFMTaT4NKWWCLe6sNGhUTHyh5mIWxygnLkW3hTZRFW3RZoD55LcB3xu3C4VbSKhqlSE
 E5pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769428807; x=1770033607;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=l6GDg1VrbrytzYD++6ka69ARPnwZzs5tRE+/gAcmkuA=;
 b=WbtPOb2V4dHCd5fq1PwSMxO2Jo+15zxvdXqNSadFlb7T8go78A3TSASkI68TVohvci
 DdKLDffSmIn3ArwbtmJibyirtoRnij+gT1RTDz/Lec3L0P839A+cyVtR//ZcCb2F0H7d
 gLLFWNcDYnIUGiMuRnBRP3jQNLAZBfBZo88FzJ/K4k1La/lSuUkUqmTmP6ocU5Q9WCD1
 12sO7ro1OCtqp+kcI6g9oj1QRx/GL1V5yq9FWFAzT6HM5u4eSFp/ckg6FvIPBAp5Xeqx
 JtFbSsTiMJ/OmVAsycI9IhP8UIxSsNggdj/eaZyi6zO3FR65u8NmvwsouFOPrMx9DnRf
 p90Q==
X-Gm-Message-State: AOJu0YwZVUaldPA3Fswz992Ljef6CGix7v/JAP/KPk4qQs54EdlvDLe7
 hsyfLfCWAljjStvcMzNE7mVNdiK1N43RXlw6RX4ZoAN/R2j8sDN6gXmujB6Q2g==
X-Gm-Gg: AZuq6aJ9aZWAAD7JYs0umuUigf3sVXK20q1pMXKt1S3FXs4MZTm1CiV/JnVkOZKSyV7
 SurZp1odwF3NHgWAk9CW/S2WII7GaqoPovqt1Tpf1QFwP4SuVWIGU4TplfmIvs83CTnvuHnYQhz
 8O1FDw5h9SENnJQ9URpTeePdUMor3uaVtjJoUHghxoSD34ZWQN3SabYTcdjbbvtBkALolnng8Vl
 eGguQ7UTGahsQFGFmSZfR1Pi0rizz2PznQVMDWLsw1DMQynflH4c0FtZrHcIqA73JCQa0v2pPvB
 qenvKcsK0F6zWXHL5iGDynPEYLDVYyNuJN8Epn1mPlNKXxspwFD8GWk6lsWt8SQyBeEe6kR/SXf
 SpHENRuBNY9sCdmmwdP3O1WBlRRsMl4ywQCenFosA8NBZQkIu03kWNsHNX4x3b78yPefRAJlf11
 DxKaPS1hhDzPdTvjdmn+LOEi4=
X-Received: by 2002:a05:620a:17a9:b0:8c6:ac29:70ff with SMTP id
 af79cd13be357-8c6f9614ddcmr476832585a.52.1769428807043; 
 Mon, 26 Jan 2026 04:00:07 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8949196e497sm92988126d6.55.2026.01.26.04.00.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 26 Jan 2026 04:00:06 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH 1/5] i386/pc/int.h: conditionally apply regparm attr.
Date: Mon, 26 Jan 2026 06:59:32 -0500
Message-ID: <05ecb61534f2aefab5d89fdbb7e99c273879e8c6.1769419912.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1769419912.git.nvinson234@gmail.com>
References: <cover.1769419912.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x72a.google.com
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

TW9kZXJuIGNvbXBpbGVycyBhcmUgYmVjb21pbmcgbW9yZSBzdHJpY3QgYW5kIGFyZSBzdGFydGlu
ZyB0byB3YXJuIHdoZW4KY2VydGFpbiBhdHRyaWJ1dHMgYXJlIGlnbm9yZWQuIFRoZSByZWdwYXJh
bSBhdHRyaWJ1dGUgaXMgc3VjaCBhbgphdHRyaWJ1dGUuCgpVcGRhdGUgdGhlIGNvZGUgc28gdGhl
IHJlZ3BhcmFtIGF0dHJpYnV0ZSBpcyBvbmx5IGFwcGxlZCB3aGVuIGJ1aWxkaW5nCmFnYWluc3Qg
aTM4NiB0YXJnZXRzIGFzIHRoYXQgaXMgdGhlIG9ubHkgc2NlbmFyaW8gd2hlbiBpdCBpcyBub3QK
aWdub3JlZC4KClNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFp
bC5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2kzODYvcGMvaW50LmggfCA1ICsrKystCiAxIGZpbGUg
Y2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL2kzODYvcGMvaW50LmggYi9pbmNsdWRlL2dydWIvaTM4Ni9wYy9pbnQuaAppbmRl
eCBhNjAxMDQwMDEuLjRiNTY5Y2EyNSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvcGMv
aW50LmgKKysrIGIvaW5jbHVkZS9ncnViL2kzODYvcGMvaW50LmgKQEAgLTI0LDcgKzI0LDEwIEBA
CiAKIHZvaWQgRVhQT1JUX0ZVTkMgKGdydWJfYmlvc19pbnRlcnJ1cHQpIChncnViX3VpbnQ4X3Qg
aW50bm8sCiAJCQkJCXN0cnVjdCBncnViX2Jpb3NfaW50X3JlZ2lzdGVycyAqcmVncykKLSAgICAg
X19hdHRyaWJ1dGVfXyAoKHJlZ3Bhcm0oMykpKTsKKyNpZiBkZWZpbmVkKF9faTM4Nl9fKSAmJiAh
ZGVmaW5lZChfX3g4Nl82NF9fKQorICAgICBfX2F0dHJpYnV0ZV9fICgocmVncGFybSgzKSkpCisj
ZW5kaWYKKzsKIAogI2lmZGVmIEdSVUJfTUFDSElORV9QQ0JJT1MKIGV4dGVybiBzdHJ1Y3QgZ3J1
Yl9pMzg2X2lkdCAqRVhQT1JUX1ZBUihncnViX3JlYWxpZHQpOwotLSAKMi41Mi4wCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
