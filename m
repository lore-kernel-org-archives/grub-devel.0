Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8AD0CCEACF9
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 23:43:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vK3RO-0002dH-61; Fri, 14 Nov 2025 18:42:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vK3P4-0001UY-98
 for grub-devel@gnu.org; Fri, 14 Nov 2025 18:40:30 -0500
Received: from mail-io1-xd2a.google.com ([2607:f8b0:4864:20::d2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vK3P1-0006kh-Cl
 for grub-devel@gnu.org; Fri, 14 Nov 2025 18:40:29 -0500
Received: by mail-io1-xd2a.google.com with SMTP id
 ca18e2360f4ac-948cda204a7so181136739f.3
 for <grub-devel@gnu.org>; Fri, 14 Nov 2025 15:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763163621; x=1763768421; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=J1/mBVtHiWhjyB8xPzcfJCCbU7qFoNYTFVcGCBWTSng=;
 b=NQu4jIVZsr1S/bObKTj1w6O3JFCBtKspTIljZKDpw3vvVzgfWR74mKY0ms5qRV2dxg
 H7jiM1vTejN0bt58sFns8GWyLQx1ApULhy7o2yhBKVauxBST1s3+su27D6IoS8mNSJIW
 Ar2P+DAf50SJydvFmTmr4+jCOzMre16/pN1PrnNnJV9eTPWtMNFUaImMan3DGIYV9K9O
 +F1HCtFV78b6v+LU3iE8AhAwx/KRC9KaXTqEZ4g//7RXKvX53ekLNQcHikxIiAhEKG5U
 9Edcx235H5+jlH5u4dgavfuOv/yT62XrzkoNttepUXbc6FZXiSNwAKpxJRDVA21x0r3Q
 fe8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763163621; x=1763768421;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=J1/mBVtHiWhjyB8xPzcfJCCbU7qFoNYTFVcGCBWTSng=;
 b=L7wR0zAbxlB++dD4BuE8aJng+aGFa8m8zU8Zsl5zhGZo3M5KNXpsUG2cQgLb8AWTCi
 aBq21enCBzd2fVSym+mpwmB0FbiBNQvhNpTZBYIuApal927dq2kPTSuPBfRt+lzSkaBz
 L3PZ02/fZcto7b6GClWVFLcTY3kBdnSJBwZO5xiC6mbADdVSdksGlB3LaGoEsscclXcK
 nKbg9TEBI4kc1FqZuKKOEzktGKFCPkrhwaMrB+eEVL/HlSMzAnHPxIGZnznlCIZq36R5
 LjoptvcetGffJO7MTV8pLSDKD1RC/AeMGZL+opr6mFU3riYjyoALpBK9xTdeDnlEKnVd
 xYxQ==
X-Gm-Message-State: AOJu0YxuYbZwJic7V0x/D1we9CP2PZrI4/4ZSSdxQv/J0FxiEylrGkjG
 ZvDTJaScZebK9qHVTyv/Ooq8vErC11Iq09ygp5LyOpu8Yg2PS20RSWrP3A0zV6pw
X-Gm-Gg: ASbGncs1atuE7fosx64wRAD1L7YTw8mab0GM09eUaNiFxabGvL4blGFck3Dep0tqygx
 K5KDQsgs0XoZriY0WHAzlRMVncmsZSuzyb+TuSzspWUtdT4nNn9UOqccC+eAL3T88wMqbLJUKTQ
 cwgjCpbSX/BES7dOu9Q+SVrNc+FlKVw6oDdVNN0qkLgVzJnYbWsHD/Dz7Nq4kOMyLXvEqDkeXBy
 cX2sfmQ74epUHS8x+5F/cZkAEm2ha1c8ZiNAkVRsx3PVqaaC3U0bVQ2O4SBeYNwgclad4YYlP3m
 sEHXOTbgvFEapF24NAHMHjKekwPTVB3MndhU23YhuKIBtFWg2inzrmbfVVPMoE+WdnbF/kIDH3W
 2Yz5noOSmnOSVx39NDYwgyPdaHUvsxpkRC2zXLltnbv7TUHrm6jcib//HHL6LvonUepp4m4gJ1T
 IbeBO29nz9CCmzkrBkb5Rpc9/4MsEm5AI4cGf1sKY9duT59aaciqo8qquzUMbPD6aUMOP1GJaM
X-Google-Smtp-Source: AGHT+IGQLtkiS1xZfB3eAkXncssbp/roRd44Wqz/fTzBmr8bTZiy8U+A+qVhsa5Vsh3F3FSRQei9Fg==
X-Received: by 2002:a05:6638:8322:b0:5b7:d710:661b with SMTP id
 8926c6da1cb9f-5b7d71066efmr374847173.22.1763163621143; 
 Fri, 14 Nov 2025 15:40:21 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-199.cgn.imoncommunications.net. [204.144.198.199])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-5b7bd3113c3sm1443680173.34.2025.11.14.15.40.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Nov 2025 15:40:20 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v7 1/3] tests: Split ZFS ZSTD Test Into New File
Date: Fri, 14 Nov 2025 17:40:08 -0600
Message-ID: <20251114234012.32925-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251114234012.32925-1-adhamilt@gmail.com>
References: <20251114234012.32925-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2a;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2a.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
IHRoZQp0ZXN0IGFuZCBmYWlsIHRoZSB0ZXN0IGlmIG5vdC4gSXQgc2VlbXMgYXQgbGVhc3Qgc29t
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
bGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi44Y2FmY2VhYWYKLS0tIC9kZXYvbnVsbAor
KysgYi90ZXN0cy96ZnNfenN0ZF90ZXN0LmluCkBAIC0wLDAgKzEsMzAgQEAKKyMhQEJVSUxEX1NI
RUJBTkdACisKK3NldCAtZQorCitpZiBbICJ4JEVVSUQiID0gIngiIF0gOyB0aGVuCisgIEVVSUQ9
YGlkIC11YAorZmkKKworaWYgWyAiJEVVSUQiICE9IDAgXSA7IHRoZW4KKyAgIGV4aXQgOTkKK2Zp
CisKK2lmICEgd2hpY2ggenBvb2wgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCisgICBlY2hvICJ6cG9v
bCBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgorICAgZXhpdCA5OQorZmkKKworaWYg
ISB3aGljaCB6ZnMgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCisgICBlY2hvICJ6ZnMgbm90IGluc3Rh
bGxlZDsgY2Fubm90IHRlc3QgemZzLiIKKyAgIGV4aXQgOTkKK2ZpCisKKyMgSWYgWkZTIFpTVEQg
Y29tcHJlc3Npb24gaXMgbm90IHN1cHBvcnRlZCAoYXMgaXMgdGhlIGNhc2Ugd2l0aCB6ZnMtZnVz
ZQorIyBmb3IgZXhhbXBsZSBhdCB0aGUgdGltZSBvZiB3cml0aW5nKSB0aGVuIGZhaWwgZWFybHkg
dGhlIFpTVEQgY29tcHJlc3Npb24gdGVzdGluZy4KK2lmICEgemZzIGdldCAyPiYxIHwgZ3JlcCAt
cSAiY29tcHJlc3Npb24uKnpzdGQiOyB0aGVuCisgICBlY2hvICJ6ZnMgenN0ZCBjb21wcmVzc2lv
biBub3Qgc3VwcG9ydGVkOyBjYW5ub3QgdGVzdCB6ZnMgenN0ZC4iCisgICBleGl0IDk5CitmaQor
CisiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pzdGQKLS0gCjIuNDMuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
