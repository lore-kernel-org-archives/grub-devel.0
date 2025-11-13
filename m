Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 87066CD4F48
	for <grub-devel@archiver.kernel.org>; Thu, 13 Nov 2025 03:12:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJNkJ-0006PP-Ck; Wed, 12 Nov 2025 22:11:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJNk9-00066d-Pp
 for grub-devel@gnu.org; Wed, 12 Nov 2025 22:11:30 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJNk7-0003Lf-LY
 for grub-devel@gnu.org; Wed, 12 Nov 2025 22:11:29 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-b472842981fso34844366b.1
 for <grub-devel@gnu.org>; Wed, 12 Nov 2025 19:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763003486;
 x=1763608286; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/0B252CZcUecNdbUvkFpb6DzgKFSIKDqqJDyhCBM4uY=;
 b=Z7L0vsriG86AFMa+H62UQOliVyhtcfFRGhAdbEGb4lMVDiS+UNsMPKAtrwCSG4fEew
 sKb7WiYV0MBrqooRB6TCouP3MxgfCx//ppmB5EF6iE+13n9mMkh+ncvqfr30nAkNc/Oz
 SK8XuJ5z+POxMaPWt0kSLnp8EuiuxMKy/UNkRkpRa6rmupoUdUlosP2Z7KgZ0chU7tSA
 uR0TZbaQbfkIBIRQjOL1gBgW2l02kHoFA4Udg3vCEDJuDJhXnqZvLAfgV2BqJOspVYQV
 d4sfpX4Qu5qMxNj5DuUCrkukuXU9kY/kupyGu2RH67mwAY4kooeCqF2PlO+3g8bQJihp
 vYng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763003486; x=1763608286;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=/0B252CZcUecNdbUvkFpb6DzgKFSIKDqqJDyhCBM4uY=;
 b=TYRiREdXdI8htjDkphFlT9JRs5xvC9XhULlFvjKtRodMbOLGUg9gB+Tw7B59zCq+SA
 06EcwdiYFb0WN3JakbjL+dB8eXRZrAvo06P975j+ECD903fT+2yy6gYQph04mpGNFCuZ
 sGIyomz1TziGYNiTkeRxPpfIu4z807nn4cJUH1tC7qVsO/ppm3FSmAwAMqUq0ckq2jMG
 YfQ8lude4a8LnSlASCJJzCP0RI2+gXHy+ohX4zsNET9pItvNiU8NMbMjq1l22ENEo3LD
 kW2LZZkXPzF7bvui2EzZEMjnQYd7mcM1kiJskJnwaDJXriKr6cT2YF5MG57hoS+n0z69
 y6RQ==
X-Gm-Message-State: AOJu0YzY0QBfXL38iAHYCG8I6V6YIhNapNL8+wCCCo4YWE7ElXcFeWy6
 ZRJ11osNhABXerDGvSopbiRIDbnju0pvqxisKhXlo58PqzpuoAO/Gkz2P/KCy8IG+stDsknQpcC
 PIO4=
X-Gm-Gg: ASbGncultsl4rG6IHuzHaoVj6+hIfvhkHPdaSDCoRLEuvP9tq+Q6wq5FgkgILCnI9/E
 Jk2Wlt+f7dVFqL+8D7/SpaqByyPIu6Ne4hlrNUvTYv59dnnvamPahi2maIUTZwm1vkoP96nirnS
 ErlBVL8/4QtWWPimntx8ltc2zcr5GOe6aCVLGvEhGDTIZeTfDLTgCBcFO0e+XCwo3LzX6iKY5RL
 y9Ogy6hamIiyJhvZFsGnvv6CLlwpOsycB1FWuBHOc/5pLRyr7v4rgwZGCzL9trXdzY2jUzuv5V0
 oAX39TPhQ4yaCdupIBh9T1ZbOb2zUZ6zqggcriBh9eS5QBn9Q1IEMUXBGZdHofgqJaWjX9Wl/HQ
 xOVVhU1PXHad90mOHCRmGWgrVw2nGqjiCVBPGp13dhr7r/0vwH9z5586NGTrrj2zcw3XLmymDDD
 +EjCiknAURK79HuLJy0Btf3dYg
X-Google-Smtp-Source: AGHT+IHn9Qqx99s1hiKmhJflJH3GTWq1uW80yDlPjkDidPfvycqrDXxFLImWKobpslKEFyPJbArkIQ==
X-Received: by 2002:a17:907:869e:b0:b6d:6d66:e8e9 with SMTP id
 a640c23a62f3a-b7331aec3bemr466790966b.61.1763003486100; 
 Wed, 12 Nov 2025 19:11:26 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b734fd80a11sm62644166b.39.2025.11.12.19.11.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Nov 2025 19:11:25 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 2/4] tests/erofs_test: Remove root check
Date: Wed, 12 Nov 2025 21:10:40 -0600
Message-Id: <742e1e6abe494b9f125050b51f1c58d287574b2e.1763003164.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763003164.git.development@efficientek.com>
References: <cover.1763003164.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=development@efficientek.com; helo=mail-ej1-x631.google.com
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

VGhlIGVyb2ZzIHRlc3RzIGRvIG5vdCBldmVyIG1vdW50IHRoZSBnZW5lcmF0ZWQgZXJvZnMgaW1h
Z2UuIFNvIHJvb3QgaXMKbm90IG5lZWRlZCwgYXMgd2l0aCB0aGUgc3F1YXNoZnMgYW5kIGlzbzk2
NjAgZmlsZXN5c3RlbXMuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1l
bnRAZWZmaWNpZW50ZWsuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4KLS0tCiB0ZXN0cy9lcm9mc190ZXN0LmluIHwgOCAtLS0tLS0tLQogMSBm
aWxlIGNoYW5nZWQsIDggZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvZXJvZnNfdGVz
dC5pbiBiL3Rlc3RzL2Vyb2ZzX3Rlc3QuaW4KaW5kZXggNTExMTE2MjdhY2VjLi41Yjc2NzhiMWUy
MzQgMTAwNjQ0Ci0tLSBhL3Rlc3RzL2Vyb2ZzX3Rlc3QuaW4KKysrIGIvdGVzdHMvZXJvZnNfdGVz
dC5pbgpAQCAtMiwxNCArMiw2IEBACiAKIHNldCAtZQogCi1pZiBbICJ4JEVVSUQiID0gIngiIF0g
OyB0aGVuCi0gIEVVSUQ9YGlkIC11YAotZmkKLQotaWYgWyAiJEVVSUQiICE9IDAgXSA7IHRoZW4K
LSAgIGV4aXQgOTkKLWZpCi0KIGlmICEgd2hpY2ggbWtmcy5lcm9mcyA+L2Rldi9udWxsIDI+JjE7
IHRoZW4KICAgIGVjaG8gIm1rZnMuZXJvZnMgbm90IGluc3RhbGxlZDsgY2Fubm90IHRlc3QgZXJv
ZnMuIgogICAgZXhpdCA5OQotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
