Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4320FC36018
	for <grub-devel@archiver.kernel.org>; Tue,  1 Apr 2025 10:28:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tzYpi-0005Fm-9g; Tue, 01 Apr 2025 06:27:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tzYpg-0005Eq-Bs
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:27:00 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tzYpe-0002HN-CP
 for grub-devel@gnu.org; Tue, 01 Apr 2025 06:27:00 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id F30AC3F31F
 for <grub-devel@gnu.org>; Tue,  1 Apr 2025 10:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1743503208;
 bh=pX+6PVZtbCORUX43UqbZNyOFabIN2oUSA3+xIa05s9c=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=CMq/4Al/bWJ4ixUjAVFom+r9u8HCSCTANLeKdBYWBHFQuiw7AsQMZyrfQiS+AdUt8
 7IVcXJErn+3/wA+ZgVj7fC2sVFtjf811/XMEk14egL3Zk+3L0tW1Cj+ZXnfW9oIIMf
 6oTwnpOQR68ygo/4UpLv2LG9B5lnUevYhuKUiQHj5Yzm4WC8OYbyR7cwJ9M8G4zpfi
 3lZIx1MhHc7k7eJq5JrrOBevkyzxPSxnFcGilSjwBKkTmEEtz+PBcKXoipvWYAVQyX
 MF2aKu8ZaKy11ZPrW9g0yyGC4tRLwR5ZRihsu6RlIT+a7XMdDB7/DH8mK+dsL/uQBF
 uFmMjz4/xfksA==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-39c1b1c0969so1557804f8f.1
 for <grub-devel@gnu.org>; Tue, 01 Apr 2025 03:26:48 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743503208; x=1744108008;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=pX+6PVZtbCORUX43UqbZNyOFabIN2oUSA3+xIa05s9c=;
 b=XL/UAUKaoKkwl8gGfF02dtKOlBik25tZY2ips0NWLHTJmEs955khismgDnPLCEeTQc
 D4MmeWjUlol2t3BldDC04MJwkrh+8YMHaHIgkPzRjccqFDLDEN9dB8hppRCVooBKaK/7
 S0YF67e6vpDxJgRonZAWSiyL5r1yf8yoXUx2qQPCEv3gXOPA+VaEjTFJSaRH+6dqDCl5
 Zou1zB0dimlcZNWJDOj+bhYQcHHRVBdOLucV+v7Cv0tqoiFpuj4sFbpCyRNyxV2SCXTx
 abJeaxGV0VFMFstet5T2ilQHJ/1WpWvX6bcmjppTwR7sOp0z9fwawxyCV79bv0/W+Rwh
 DBaw==
X-Gm-Message-State: AOJu0Yx7EAZLbG3BWYsqnHInHS+INWvfiyjhnlvUPB+J8ed4tNsy/kls
 XbBWj1u7Phf+Qs/64FD4je9S+NkzNi5Vp0zDKBN6XDQqeRLPHXxcxuL6DdgLLZl8TBDF1SOD10L
 /rR22v8XgB9jnGWSCe+wUbEx1+IhvtaXg9oDZV0GUBm1afwyRfwbhrqVMz5JaxqmjEGaTFfex
X-Gm-Gg: ASbGncujmJA+gkD02TkzckelJhTjKVU+dC6xs81d29R2xRbYfJJTzMNO4M+FeVwu6e3
 W7qOZKuke1vzr0rkl8GWFNZnba3F7Ufxr5yU4BcQEP1wkt/qdIHQtVGTWry6uLEn6QqX9bqEVbU
 iRKg9YXErr6/uwAxsBPFSFD5L91bmu+V3GrtmTVmpuH037Vjxl0v56c02flBOaP+PCFStjpPbix
 Izs0zyPcpeNZO/2Cl7x3plLmXG9EUdW1pgdPJND6KO7X+xw58nj1Y4QQwBSzIg6Xcx3heAVNN0v
 vrwU+hFga20PkPku2bqt4ajNhETY6kfe4T0r+csSeSZFBdBqxA5lSZSZ3GNWryw6xIV10x34gD7
 lxsNe90SW5qyA7HIRm8MZu2o=
X-Received: by 2002:a05:6000:144e:b0:39a:c832:4f46 with SMTP id
 ffacd0b85a97d-39c120e38femr9244842f8f.26.1743503208571; 
 Tue, 01 Apr 2025 03:26:48 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHEuDr1gcfCYiH6j5w3XOz3oPhrjDfgm5+Hjk/HumxxuSqSCYAEmYDbFwYbD5XmTUMFUrCTuA==
X-Received: by 2002:a05:6000:144e:b0:39a:c832:4f46 with SMTP id
 ffacd0b85a97d-39c120e38femr9244831f8f.26.1743503208287; 
 Tue, 01 Apr 2025 03:26:48 -0700 (PDT)
Received: from lungo.pbs.mkukri.xyz
 (3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.2.4.0.0.0.b.8.1.0.b.8.0.1.0.0.2.ip6.arpa.
 [2001:8b0:18b0:42::3]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-39c1845e66esm7766464f8f.18.2025.04.01.03.26.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Apr 2025 03:26:47 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v3 0/5] shim loader protocol changes
Date: Tue,  1 Apr 2025 11:26:40 +0100
Message-Id: <20250401102645.126390-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -55
X-Spam_score: -5.6
X-Spam_bar: -----
X-Spam_report: (-5.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.198,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

SnVsaWFuIEFuZHJlcyBLbG9kZSAoMSk6CiAgZWZpOiBQcm92aWRlIHdyYXBwZXJzIGZvciBsb2Fk
X2ltYWdlLCBzdGFydF9pbWFnZSwgdW5sb2FkX2ltYWdlCgpNYXRlIEt1a3JpICg0KToKICBlZmkv
c2I6IEFkZCBzdXBwb3J0IGZvciB0aGUgc2hpbSBsb2FkZXIgcHJvdG9jb2wKICBlZmkvc2I6IEFk
ZCBBUEkgZm9yIHJldHJpZXZpbmcgc2hpbSBsb2FkZXIgaW1hZ2UgaGFuZGxlcwogIGxvYWRlci9l
ZmkvY2hhaW5sb2FkZXI6IFVzZSBzaGltIGxvYWRlciBpbWFnZSBoYW5kbGUgd2hlcmUgYXZhaWxh
YmxlCiAgbG9hZGVyL2VmaS9saW51eDogVXNlIHNoaW0gbG9hZGVyIGltYWdlIGhhbmRsZSB3aGVy
ZSBhdmFpbGFibGUKCiBncnViLWNvcmUva2Vybi9lZmkvZWZpLmMgICAgICAgICAgIHwgNTcgKysr
KysrKysrKysrKysrKysrKysrKysKIGdydWItY29yZS9rZXJuL2VmaS9zYi5jICAgICAgICAgICAg
fCA3NCArKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0KIGdydWItY29yZS9sb2FkZXIvZWZp
L2NoYWlubG9hZGVyLmMgfCAzMCArKysrKystLS0tLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xp
bnV4LmMgICAgICAgfCAyNiArKysrKystLS0tLQogaW5jbHVkZS9ncnViL2VmaS9hcGkuaCAgICAg
ICAgICAgICB8ICA1ICsrCiBpbmNsdWRlL2dydWIvZWZpL2VmaS5oICAgICAgICAgICAgIHwgNDIg
KysrKysrKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9lZmkvc2IuaCAgICAgICAgICAgICAgfCAg
NiArKy0KIDcgZmlsZXMgY2hhbmdlZCwgMTg3IGluc2VydGlvbnMoKyksIDUzIGRlbGV0aW9ucygt
KQoKLS0gCjIuMzkuNQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
