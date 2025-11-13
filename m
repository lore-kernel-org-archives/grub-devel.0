Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59D94CD4F3E
	for <grub-devel@archiver.kernel.org>; Thu, 13 Nov 2025 03:12:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJNkJ-0006Os-2B; Wed, 12 Nov 2025 22:11:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJNkF-0006JO-Vm
 for grub-devel@gnu.org; Wed, 12 Nov 2025 22:11:36 -0500
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJNkE-0003NY-5R
 for grub-devel@gnu.org; Wed, 12 Nov 2025 22:11:35 -0500
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-b727f452fffso226323066b.1
 for <grub-devel@gnu.org>; Wed, 12 Nov 2025 19:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763003492;
 x=1763608292; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=s5UxC8g4QDw3qovAtcJ4F0tBV2Byy0IPqfRL0e3ZB1c=;
 b=jqKvHi15PGl46/JYy64WnMYLZjXgpKobNE/jPAWJ4afD2ZB2Z+CUc2oq+AZdk6osjo
 1S65THEyJsYWuFEgrlwMi8+uyxlNlyDoI16hLH2FxlnnsOhjxnEnIKGxb3Gmbeb9aLEe
 4C5wbeptvSIb9Hg/gw8Bj/r92nTcn1iXQqIbl4ppTF21D/tFTjECFqJ0fiopj0uKvmJA
 rXXJHKMjEpthCzXIMGrq2WA/OfUCMASPPbfUnU56lvilQqAvQzBv29v81Cmoy0D0GM+1
 3KeLTufhQ6lfAe4h/ulAygLKgMeB6GGee32Klht5+YWsO8gTIcMxt8qtyzsmwt4TH++z
 4W8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763003492; x=1763608292;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=s5UxC8g4QDw3qovAtcJ4F0tBV2Byy0IPqfRL0e3ZB1c=;
 b=ER0ld6oa11qdEtZDC8PmqXeNek4xBtsZc453JgYrCIBVEDt8qJ2Z0Xc62ZvVL8+oWI
 i1f8Qv0JUxvIwytN9SZQaZX6Z8pnWiwbxvG5tebidZQejIPjEj0sqxiQ71Y3JfctX6/I
 sas9+9/Tf4rZIOdhiHsnZomtbIaLDphqzAx2WiQa0PpE7PIUtq2QQTPhqzTXBgTzx71A
 bSWvo1bYpqCmhmecjpYxLmo8RZxc9HCzLVNlSSRianL5Ov1xCD164wi1mtvsWf8V5pwd
 NkfjpgmqsXbfTBmt22gxwiguKp1aEzJ7Q3fr0zAqB2oXJkkmWOvN53OockuvsQee+CX7
 OBoQ==
X-Gm-Message-State: AOJu0YwQHWnp5vyk3EYPtuICrcD5D6EWnufOJd7QRyJDmjVZBisnTvrr
 8Cylyz3AWDxmg+6Kvtn0rF7QkU1YXkZLvRDEX29Y1gv74k8y9I4fxoRPCfYz9DN4Jz8GeocsDmn
 zGdI=
X-Gm-Gg: ASbGncso7VO//wtodqsT80n/TxVbyEA0WAGEqrHXNSSQZLBsDJ4hoRsR1LaCiyN221d
 C6eLyPE3pvWdxa5MmKtU7D2YHJlWb2c3X89yrjPChZW0v6kODHNbnYw7hYl8vXtfr6m1b8RdL8T
 iZmZek0JSqjjqDq5/LWKdqZkGmqBMWbAnzoy/mW1RthNm8sGx7aRJC4T1nCiW6CoqoNmjQw0z7A
 BzSfgED0E5zLaOCElS9XcqmOLT2dqrnedl6l5wBDJ37IBTFIRDX5Y6IZVLWL5T04sqndi7QLVIE
 5C3YhOcTNxFJd7ZD7J07KhfHsq9w09TGCuafmIQSVo76wBTreWadRLcU3QoTPJ7VYSwqvqygchM
 fbc2nGcMTHWgQagwFSXfYdeNQgKojROfz48M08uYoWq6VDcTpiz379jbxLcIGlX+UFAzvAWnNLf
 ZS6m7oQjGEDFxH42GzdjCBeb/kqqIcEWajkOM=
X-Google-Smtp-Source: AGHT+IEv/x8OL8AUrfpWz/neWDXnD4IoagxDgHvbzasKIS1YL6RaFSWWpoDkjztAi6elC10cZ2b2Gg==
X-Received: by 2002:a17:907:971c:b0:b73:37aa:87c0 with SMTP id
 a640c23a62f3a-b73485d3e53mr139475266b.23.1763003492584; 
 Wed, 12 Nov 2025 19:11:32 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b734fd80a11sm62644166b.39.2025.11.12.19.11.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Nov 2025 19:11:32 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 4/4] tests/erofs_test: Improve accuracy of FSTIME check
Date: Wed, 12 Nov 2025 21:10:42 -0600
Message-Id: <46dd18499a81d9b3a48b57fccb05aeab0c5333a0.1763003164.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763003164.git.development@efficientek.com>
References: <cover.1763003164.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=development@efficientek.com; helo=mail-ej1-x630.google.com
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

T24gcmVzb3VyY2UgY29uc3RyYWluZWQgdGVzdCBydW5zLCB0aGUgbGFzdCBtb2RpZmljYXRpb24g
dGltZSBvbiB0aGUKaW1hZ2UgaXMgYW4gdW5yZWxpYWJsZSBkYXRlIHRvIGNoZWNrIGFnYWluc3Qg
dGhlIGZpbGVzeXN0ZW0gY3JlYXRpb24KdGltZS4gVXNlIGR1bXAuZXJvZnMgdG8gZ2V0IHRoZSBm
aWxlc3lzdGVtIGNyZWF0aW9uIHRpbWUgZnJvbSB0aGUKc3VwZXJibG9jay4gVGhpcyBzaG91bGQg
Z2V0IHRoZSB0aW1lc3RhbXAgYXMgc2hvd24gYnkgR1JVQidzIGxzIC1sLgoKU2lnbmVkLW9mZi1i
eTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KUmV2aWV3ZWQt
Ynk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbiB8IDYgKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRp
b25zKCspCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rlc3Rz
L3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KaW5kZXggZWYwZDdlMDg1OTNlLi4wMGU1ZTIyZTE3OTMg
MTAwNjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbgpAQCAtMTQ5NSw2ICsxNDk1LDEyIEBAIGZvciBMT0dTRUNTSVpF
IGluICQocmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQkJ
IyBXaXRoIHNvbWUgYWJzdHJhY3Rpb25zIGxpa2UgbWRyYWlkIGZsdXNoaW5nIHRvIGRpc2sKIAkJ
CSMgbWF5IGJlIGRlbGF5ZWQgZm9yIGEgbG9uZyB0aW1lLgogCQkJRlNUSU1FPSIkVU1PVU5UX1RJ
TUUiOzsKKwkJICAgIHgiZXJvZnNfIiopCisJCQkjIENyZWF0aW5nIHRoZSBlcm9mcyBpbWFnZSBt
YXkgdGFrZSBtb3JlIHRoYW4gYSBmZXcKKwkJCSMgc2Vjb25kcy4gVXNlIHRoZSBtb3JlIGFjY3Vy
YXRlIHRpbWVzdGFtcCBmcm9tIHRoZQorCQkJIyBzdXBlcmJsb2NrLgorCQkJRlNUSU1FPSIkKGR1
bXAuZXJvZnMgLXMgIiR7RlNJTUFHRVB9MC5pbWciIHwgZ3JlcCBeIkZpbGVzeXN0ZW0gY3JlYXRl
ZDoiIHwgKHJlYWQgXyBfIFJFU1Q7IGVjaG8gJFJFU1QpICkiCisJCQlGU1RJTUU9IiQoZGF0ZSAt
ZCAiJEZTVElNRSIgLXUgJyslWS0lbS0lZCAlSDolTTolUycpIjs7CiAJCSAgICB4c3F1YXNoKikK
IAkJCSMgQ3JlYXRpbmcgdGhlIHNxdWFzaCBpbWFnZSBtYXkgdGFrZSBtb3JlIHRoYW4gYSBmZXcK
IAkJCSMgc2Vjb25kcy4gVXNlIHRoZSBtb3JlIGFjY3VyYXRlIHRpbWVzdGFtcCBmcm9tIHRoZQot
LSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
