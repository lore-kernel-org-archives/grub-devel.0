Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D388CCFA05
	for <grub-devel@archiver.kernel.org>; Fri,  7 Nov 2025 03:42:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHDMR-0001Al-G1; Thu, 06 Nov 2025 22:42:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHDMM-00019w-Th
 for grub-devel@gnu.org; Thu, 06 Nov 2025 22:41:59 -0500
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHDMC-0007JF-Nq
 for grub-devel@gnu.org; Thu, 06 Nov 2025 22:41:58 -0500
Received: by mail-qk1-x72b.google.com with SMTP id
 af79cd13be357-89c81839de7so19303085a.1
 for <grub-devel@gnu.org>; Thu, 06 Nov 2025 19:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762486907; x=1763091707; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=euaKg/gj/5NBrdu2aFmBMB4UyNTfBE8OJPbZrCDrrOA=;
 b=OmzThSivnL3Zjdv6c8p/un3MTC1aca82uOSh95AVRP8R8oKP8L1alQHxPBoaRfH0zM
 PXep4zC+4H/0P8SGOc3ZKULRT3h4EE7U9dZk5lsReqrsIseUeHzR2vLaRDt23k2jqztK
 42guqdJVadPPN8eK21V3zZXT5zdPJ8Zya3ZuWrqPPMc7c3TFj0SY1RJoXuiqgFLV2a18
 RFGFElubAtUeZZ0Ttb579MEygw/2/Lizk23yRPn04EYpWfK+dG/isuRAlVigoYOBVlOn
 zPPVBV5l8Q9l+ggi/UQkgceZe/fEYfjFVgPRyYfyXD5GYEh08FeulJidHccVNjl4pnpP
 GvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762486907; x=1763091707;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=euaKg/gj/5NBrdu2aFmBMB4UyNTfBE8OJPbZrCDrrOA=;
 b=HJcRdG/ZnhJ2OqhARtG2OXl7lg1EQf9ePf4DNA+rbRzkCByMXgq7y3JYvHpycfcts/
 qg6yLa5kLa9RyUXw7UTHJV7WHOZuQqTyuszkD7ZwZIkzSdffhk65oFx2Px2q3SITMg5L
 T9tll2pcBy6Ts3dUtfNZlucREqEtSz5166rQyyInzNIOKE+9A+beIKhagzwom9tgDWzP
 qBGokQw5ll7VKhcXVSdaWv8JWpY1zyUOYP/BX5072WOHxgtYDeCq5sYvh0hGLr+0olkM
 YAsP0ul5tBIpyJsnibR/HATYgfx2+mcRrySD2RP6N3uB7akf2d/ebayICNR7jyH1uaEA
 eMaQ==
X-Gm-Message-State: AOJu0Yy7M25Hsmixu1DjLhQN3+Td3pIbE+ikDvDRksDJxphoJzwRcdZj
 w9ag07PzzENo0xc2+b1GEIJribf6On/2oY2QRgxwmnvCH+wjtnjyeG7Li/g1zCWC
X-Gm-Gg: ASbGncuvekXBeqJxNfeUaEeoTAgPvdpHOnR0NhCaqxpebN23SiZMRF0QhBow4L6xHg1
 wNd6AUZAtXJx5W2/RwpAyYwYGdtLPujjZbC9WilbzhpBJb/oaDainxzCgem1tNweNcsqcQ6C447
 4ag0ptm2m0BgOWT/lXT2vqI8C7Xby7zi74KvyYRyvatg8ji839foDI8cxL5Wjv0jjZW+nB471xP
 XWknokJQN+Tl6tgHOejv47P4yCAWg+tWiRj3v54lVTiaXOkmDXlfox4jXj9ivnuGw4trd6O7dUF
 On7S7HoOH3w7OM0JiZelg5AzMGCRnsaekU13Gz3SILPzgXPOSNKkCVitnvcXUmGya8qzE92JVKx
 jOKwkgxPVEBC3g+bYUw8jagwrRC8zMhXVowSqiyhfb5a+4SWxrWfoXbOZ2nelsnMSRc3VkJ4MLi
 nhVJmNn57mcFPPl/rzQKzx6vB9NasL73JyIo5zse4Fhb724BDf2nT1M2SbEHS72fIdmSw=
X-Google-Smtp-Source: AGHT+IGmna8+y8CqVGIfv4hKMI83ZNG3q4Ioe2UVwg0eSelNbTznEULBu0AT4PoSIyl2bXD/HohExA==
X-Received: by 2002:a05:620a:4706:b0:8a3:4887:227d with SMTP id
 af79cd13be357-8b24528137cmr268424785a.5.1762486907325; 
 Thu, 06 Nov 2025 19:41:47 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b2358224d2sm329270885a.49.2025.11.06.19.41.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 06 Nov 2025 19:41:46 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v5 1/3] tests: Split ZFS ZSTD Test Into New File
Date: Thu,  6 Nov 2025 21:41:37 -0600
Message-ID: <20251107034141.578535-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251107034141.578535-1-adhamilt@gmail.com>
References: <20251107034141.578535-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=adhamilt@gmail.com; helo=mail-qk1-x72b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

U3BsaXQgWkZTIFpTVEQgdGVzdCBpbnRvIGl0cyBvd24gdGVzdCBzY3JpcHQuIEFkZCBhIGNoZWNr
CnRvIHRoZSBuZXcgdGVzdCBzY3JpcHQgdG8gc2VlIGlmIHRoZSB6ZnMgdXRpbGl0eSBpbnN0YWxs
ZWQKb24gdGhlIGhvc3Qgc3VwcG9ydHMgInpzdGQiIGNvbXByZXNzaW9uIGJlZm9yZSBydW5uaW5n
IHRoZQp0ZXN0IGFuZCBza2lwIHRoZSB0ZXN0IGlmIG5vdC4gSXQgc2VlbXMgYXQgbGVhc3Qgc29t
ZQp6ZnMtZnVzZSBiaW5hcmllcyBkbyBub3Qgc3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0
aGUgY3VycmVudAp0ZXN0IHdpbGwgZmFpbCBpbiB0aGF0IGNhc2UuIFNwbGl0dGluZyBpbnRvIGEg
bmV3IGZpbGUgd2lsbCBhdm9pZAptYXNraW5nIG90aGVyIHRlc3QgZmFpbHVyZXMgZHVlIHRvIG1p
c3NpbmcgenN0ZCBzdXBwb3J0LgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhh
bWlsdEBnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPgotLS0KIC5naXRpZ25vcmUgICAgICAgICAgICAgfCAgMSArCiBNYWtlZmlsZS51
dGlsLmRlZiAgICAgIHwgIDYgKysrKysrCiB0ZXN0cy96ZnNfdGVzdC5pbiAgICAgIHwgIDEgLQog
dGVzdHMvemZzX3pzdGRfdGVzdC5pbiB8IDMwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KwogNCBmaWxlcyBjaGFuZ2VkLCAzNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCiBjcmVh
dGUgbW9kZSAxMDA2NDQgdGVzdHMvemZzX3pzdGRfdGVzdC5pbgoKZGlmZiAtLWdpdCBhLy5naXRp
Z25vcmUgYi8uZ2l0aWdub3JlCmluZGV4IDUyNGYyZTZkMC4uNjdhZDJkMjZkIDEwMDY0NAotLS0g
YS8uZ2l0aWdub3JlCisrKyBiLy5naXRpZ25vcmUKQEAgLTI4MywzICsyODMsNCBAQCB3aWR0aHNw
ZWMuYmluCiAveGZzX3Rlc3QKIC94emNvbXByZXNzX3Rlc3QKIC96ZnNfdGVzdAorL3pmc196c3Rk
X3Rlc3QKZGlmZiAtLWdpdCBhL01ha2VmaWxlLnV0aWwuZGVmIGIvTWFrZWZpbGUudXRpbC5kZWYK
aW5kZXggOTE3MjBlNjI3Li43YjkxYzBiNjEgMTAwNjQ0Ci0tLSBhL01ha2VmaWxlLnV0aWwuZGVm
CisrKyBiL01ha2VmaWxlLnV0aWwuZGVmCkBAIC05MTQsNiArOTE0LDEyIEBAIHNjcmlwdCA9IHsK
ICAgY29tbW9uID0gdGVzdHMvemZzX3Rlc3QuaW47CiB9OwogCitzY3JpcHQgPSB7CisgIHRlc3Rj
YXNlID0gbmF0aXZlOworICBuYW1lID0gemZzX3pzdGRfdGVzdDsKKyAgY29tbW9uID0gdGVzdHMv
emZzX3pzdGRfdGVzdC5pbjsKK307CisKIHNjcmlwdCA9IHsKICAgdGVzdGNhc2UgPSBuYXRpdmU7
CiAgIG5hbWUgPSBjcGlvX3Rlc3Q7CmRpZmYgLS1naXQgYS90ZXN0cy96ZnNfdGVzdC5pbiBiL3Rl
c3RzL3pmc190ZXN0LmluCmluZGV4IGUxY2I3NjZhNS4uY2Q1NDdiNGQyIDEwMDY0NAotLS0gYS90
ZXN0cy96ZnNfdGVzdC5pbgorKysgYi90ZXN0cy96ZnNfdGVzdC5pbgpAQCAtMTksNyArMTksNiBA
QCBmaQogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19sempiCiAiQGJ1aWxkZGlyQC9n
cnViLWZzLXRlc3RlciIgemZzX2d6aXAKICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNf
emxlCi0iQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pzdGQKICJAYnVpbGRkaXJAL2dy
dWItZnMtdGVzdGVyIiB6ZnNfcmFpZHozCiAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZz
X3JhaWR6MgogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkegpkaWZmIC0tZ2l0
IGEvdGVzdHMvemZzX3pzdGRfdGVzdC5pbiBiL3Rlc3RzL3pmc196c3RkX3Rlc3QuaW4KbmV3IGZp
bGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi4xYjhhMjAyMTIKLS0tIC9kZXYvbnVsbAor
KysgYi90ZXN0cy96ZnNfenN0ZF90ZXN0LmluCkBAIC0wLDAgKzEsMzAgQEAKKyMhQEJVSUxEX1NI
RUJBTkdACisKK3NldCAtZQorCitpZiBbICJ4JEVVSUQiID0gIngiIF0gOyB0aGVuCisgIEVVSUQ9
YGlkIC11YAorZmkKKworaWYgWyAiJEVVSUQiICE9IDAgXSA7IHRoZW4KKyAgIGV4aXQgOTkKK2Zp
CisKK2lmICEgd2hpY2ggenBvb2wgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCisgICBlY2hvICJ6cG9v
bCBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgorICAgZXhpdCA3NworZmkKKworaWYg
ISB3aGljaCB6ZnMgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCisgICBlY2hvICJ6ZnMgbm90IGluc3Rh
bGxlZDsgY2Fubm90IHRlc3QgemZzLiIKKyAgIGV4aXQgNzcKK2ZpCisKKyMgSWYgT3BlblpGUyBp
cyBub3QgaW5zdGFsbGVkIChvbmx5IHpmcy1mdXNlIGZvciBleGFtcGxlKSB0aGVuCisjIHNraXAg
WlNURCBjb21wcmVzc2lvbiB0ZXN0aW5nLgoraWYgISB6ZnMgZ2V0IDI+JjEgfCBncmVwIC1GICJj
b21wcmVzc2lvbiIgfCBncmVwIC1GICJ6c3RkIjsgdGhlbgorICAgZWNobyAiemZzIHpzdGQgY29t
cHJlc3Npb24gbm90IHN1cHBvcnRlZDsgY2Fubm90IHRlc3QgemZzIHpzdGQuIgorICAgZXhpdCA3
NworZmkKKworIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc196c3RkCi0tIAoyLjQzLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
