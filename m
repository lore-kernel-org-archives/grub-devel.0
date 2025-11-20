Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7CD18CF8545
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 06:26:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLy7J-0007SK-KP; Thu, 20 Nov 2025 01:26:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vLy7G-0007Ri-Bg
 for grub-devel@gnu.org; Thu, 20 Nov 2025 01:26:02 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vLy7C-00025I-5M
 for grub-devel@gnu.org; Thu, 20 Nov 2025 01:26:00 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-477ba2c1ca2so2616835e9.2
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 22:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763619953; x=1764224753; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=ruilBK6ij7tLnoWrM3zeNHgZwdSIjC6wHRrYRad+ahs=;
 b=P4syWfIRIhP+aJq0/OpEro0a6S0z2SHk6LClylEWYedGPzY+EmyUVlGKBFds6CtgvL
 9mOjRoa3Ovwz2uYcWCDpdCA1VXtXKiyeWwtLzX/agaiFhTJZXifpcTNYrfzBB/o2i8h6
 Wrvm4I1kW15aX+BTxPqY+/5TLfajiphxbK5IJJI0rBZD33krRqNpyJcJdpP8NsLTPQK6
 iz9f+S8E/h1HqARq9HueEfGGoHNpYH64z0E3aGTeHdoHz4gmISbTTvJqaeV9K1yA2+1J
 spBoV1WzPt+WoW4huEAkcovPKR0rZ8cxs3EDXW+L+SOwlYe4+RtLEqF2OMUCmbtQUIPe
 iTgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763619953; x=1764224753;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ruilBK6ij7tLnoWrM3zeNHgZwdSIjC6wHRrYRad+ahs=;
 b=f0nWnQcQOjcPZ4tDPu4GRQWDBofnI+hsNuDIVPSaInAFB+OlOArGX67VDmHIqq/NH9
 82Gw2L//VV2m6Y3HWfVUdJHYoIJdAw1mJebXsOa5yUDCxre/ORcId/boA73piSOH0VEy
 JQODxr6Kz00t7bTgobI5LhX7zQl+cIsG4AHIjj5gkUazf6Wi4FocxfGWfMAWNI1gERra
 xKQ88OaH2q0qLIw8Wib7FJHRNOJH3grwbPnVsNn8slkal+MVctVHKn/sxBmO7tKfGyhx
 CifhIaLK1Ru8J6O9BTRHQd0y25WWtrKvMQWWGVAczq6UdWxcGXJf3n7RK1ik6jqDoVbB
 YnhQ==
X-Gm-Message-State: AOJu0YypmBAn69TLmjiyMnCf7SRLnD6jE0Olco2/F0gQT3wJL1WhlnbD
 GHB0vHk0Fzk7v+bsi1iMmk/O6aHtm5dXq6goD+S3eTuw/5zHvNlIxyftKbNYUZwmmW2r0LgRRIC
 PVPKZ
X-Gm-Gg: ASbGncvKn0q83ZaYA1FHb66+9DNxm/SdthHz/0Lp1GUf5W/sOLYdAoMebwU8knz8xp/
 jlC3wE6THscGiwC6JdkkNftNGjUrWyzjpDj28yHtCrG4g0hUi1d0sBa+8xZ2kWWoeIwFi3rUe58
 2Wu18qJlKITpTAmmFWw1QGZxSIi9p1Hpo94URq7WOb/dqf+J/+8EfGEKfVbbE3KZY52UdxH4hZG
 5U/+hgCu5I3O/hZMhv1psV5LrWv1Zn6m+4ZrR4behUzbp+bpgUHGyrip1tbcXGOVXSujKt1vvNW
 MEhzar3Sl0suXKEs0MeDb37npvUBxONeP5NiGk8dgUaCiiS/VrdAStROPIiK4tRitSVl0E4Qbqz
 FeUH9nYL1lDZ0w9vXK1lK8M68pPAp+WsLro60FdHf95gFIaLttY8fn4GEw8rvBRX94jsdoVT02y
 0nqbTuMxCihmn1teU2QiczXQAe85EluYB97islogdiBwO08iqfPwjeWm+N9sp1S2Me4/ao5ZLYP
 P40CDM=
X-Google-Smtp-Source: AGHT+IEpH7PSh1yr1xT+97FO/efmS0JTKkYeIG7gBi2goMR/y8M6c0iz4MuTtfX+DcHrNFf1tDqUhw==
X-Received: by 2002:a05:600c:3ba8:b0:475:dd7f:f6cd with SMTP id
 5b1f17b1804b1-477b8d8eec1mr18168655e9.35.1763619953523; 
 Wed, 19 Nov 2025 22:25:53 -0800 (PST)
Received: from localhost
 (2001-b011-300c-d125-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:d125:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29b5b25deefsm14326385ad.56.2025.11.19.22.25.52
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Nov 2025 22:25:52 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4] blsuki: Fix grub_errno leakage in blsuki_is_default_entry()
Date: Thu, 20 Nov 2025 14:25:50 +0800
Message-ID: <20251120062550.35922-1-mchang@suse.com>
X-Mailer: git-send-email 2.51.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGdydWJfc3RydG9sKCkgY2FsbCBpbiBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSgpIGNhbiBz
ZXQgZ3J1Yl9lcnJubwp0byBlaXRoZXIgR1JVQl9FUlJfQkFEX05VTUJFUiBvciBHUlVCX0VSUl9P
VVRfT0ZfUkFOR0UgaWYgdGhlIGlucHV0CnN0cmluZyBpcyBpbnZhbGlkIG9yIG91dCBvZiByYW5n
ZS4KClRoaXMgZXJybm8gdmFsdWUgaXMgY3VycmVudGx5IGxlZnQgdW5jbGVhcmVkLCB3aGljaCBj
YW4gbGVhZCB0bwp1bmV4cGVjdGVkIGJlaGF2aW9yIGluIHN1YnNlcXVlbnQgZnVuY3Rpb25zIHRo
YXQgcmVseSBvbiBjaGVja2luZwpjdXJyZW50IHN0YXRlIG9mIGdydWJfZXJybm8uCgpDbGVhciBn
cnViX2Vycm5vIHVuY29uZGl0aW9uYWxseSB3aGVuIGdydWJfc3RydG9sKCkgcmVwb3J0cyBlcnJv
ciBzbwp0aGF0IHdlIGNhbiBwbHVnIHRoZSBsZWFrLgoKU2lnbmVkLW9mZi1ieTogTWljaGFlbCBD
aGFuZyA8bWNoYW5nQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxz
dWRoYWthckBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlz
aEBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9y
YWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jIHwgNCArKysrCiAxIGZp
bGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2Jsc3VraS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCmluZGV4IDIxZDc2N2Yw
NS4uYzQxMTcyZDNhIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKKysr
IGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCkBAIC0xNTEwLDYgKzE1MTAsMTAgQEAgYmxz
dWtpX2lzX2RlZmF1bHRfZW50cnkgKGNvbnN0IGNoYXIgKmRlZl9lbnRyeSwgZ3J1Yl9ibHN1a2lf
ZW50cnlfdCAqZW50cnksIGludAogICAgIHJldHVybiB0cnVlOwogCiAgIGRlZl9pZHggPSBncnVi
X3N0cnRvbCAoZGVmX2VudHJ5LCAmZGVmX2VudHJ5X2VuZCwgMCk7CisKKyAgLyogQ2xlYXIgZ3J1
Yl9lcnJubyBzbyB3ZSBjYW4gcGx1ZyB0aGUgbGVhayAqLworICBncnViX2Vycm5vID0gR1JVQl9F
UlJfTk9ORTsKKwogICBpZiAoKmRlZl9lbnRyeV9lbmQgIT0gJ1wwJyB8fCBkZWZfaWR4IDwgMCB8
fCBkZWZfaWR4ID4gR1JVQl9JTlRfTUFYKQogICAgIHJldHVybiBmYWxzZTsKIAotLSAKMi41MS4x
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
