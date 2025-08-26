Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53664CA0FF7
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 21:55:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ur1cp-0001U9-Hl; Tue, 26 Aug 2025 17:54:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ur1cn-0001Ty-Mw
 for grub-devel@gnu.org; Tue, 26 Aug 2025 17:54:41 -0400
Received: from mail-io1-xd2b.google.com ([2607:f8b0:4864:20::d2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ur1cl-0004wI-Di
 for grub-devel@gnu.org; Tue, 26 Aug 2025 17:54:41 -0400
Received: by mail-io1-xd2b.google.com with SMTP id
 ca18e2360f4ac-88432e1af6dso445441839f.2
 for <grub-devel@gnu.org>; Tue, 26 Aug 2025 14:54:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756245276; x=1756850076; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=s3JF45QwgLpRlatIuIxO5TSLmEBSPI4HvKyDmJj/0F0=;
 b=k/opVES/veyJe35agjoa6ZK+XRKM2EW3IwyHSxjeBGV0VFhzp5+ECCdBAL1JmzzFqf
 TR5/sYnidyZRmBHCGJfwlOtSkvLIs3fG8m7rRmoiGXKQ77Pr98+bPDdQVaCBDAJjZ/We
 fOlKXTJ+0DT6D8waNbWJIe4q1LqnXeV2OAkbW63J5OeVDO24EmeIqc1PdTu9S/3DJjFy
 OeBvV1uBmJ9TB0njunIrFdvn/VgVfGL2e4DK+drSCT3pqYvAZg71g+lecLF8hmMGqM7U
 qu4Rzq+i4qz10KsfnC7KzpRIxF357milGFB/peN9XoQyAM0Ofty8HECJV0tbowz+G2/6
 9jGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756245276; x=1756850076;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=s3JF45QwgLpRlatIuIxO5TSLmEBSPI4HvKyDmJj/0F0=;
 b=P8lS+3Z4ImrPdVa5xV3SvFeMpIseanZXw2h36E/50A8ZtgpPdtRxTN/VKxh9w5X3+s
 eJcAT6nnbzlYVHhk88GrFhwfgO7/d1W4QoHRG/Ar+Uy5lt5EUMHB618fkrsJb246zsDT
 UF37apqJiiJWlCbqCKYdZXg92a0WbWq+L2LfKuMgPV30FSXXKa3jDKHXwosjxYmOWebf
 0rv/TF1pl9s0C6maDGkRqfeF/e5Krnvk9rJExtG9D1ZWCnmtJeJ0sLWUOAj6Hz7Gw7f5
 +3/6yOfAGBo1xj91B4y1ybVm3sHnPV9BqqAZZc/pn6loPe46PDPGwfSnevTgMAc9p6aU
 i8+g==
X-Gm-Message-State: AOJu0Yx7kwRbEYk++Gwb3ChOY1gR50a31JTo8xKs0jwS9TQcLH6U4yiP
 pZl65ei+nwD7MxEr4p5hrmu5qBt6/21NszFR8PaxOa5fXfExK2Sp/VfdZVhN0J8e
X-Gm-Gg: ASbGncslhx5azXWnwWxTFxqoyCuqHKlIuL4WBgeKZXQ+Nbgyf1i2m1csDctQFdLDioW
 XIlf8OIdoxQsv/0pUJ+mLR2DSrcKt48PhVaH83i3a4yapEg9IAltQ5svfhcFoJdHJvCYDpDwoJt
 xTBCd4S/NWKaD2K7+RL9o4L4hLe6yu589619yMuFxIp604TcLOYUqIyICSHU2vfMvyvYVDz2myN
 aAoPe4E5MNSN6cTctw4jnCxcX1GBnTvBO3Xt9OlfgWiL3kd8VfvTAQqGAbvoPLELjFwl1Xx1GIg
 GUaHEcGVmgjEnCfRlMfXnRYM4Hz1STnReL9sMwUeA0uidJitrcio0dAu8ini4+W1X0gVZklKv7H
 L+z2zJCs4E8Ok2K1xg85pa67UI72vHo/sVi0i2b9/8byfSO5l+gcMlNa+8zvFeFUINIM3qTsvIx
 dgoIYeHcGOdg==
X-Google-Smtp-Source: AGHT+IH+V8diRo0ugHrhvVsGBzvK43DagWeiAPEy5uoNBhCL2GCe4gVmukDqpOc9C635wcai9X5R3Q==
X-Received: by 2002:a05:6602:2ccd:b0:886:f2c1:8ed3 with SMTP id
 ca18e2360f4ac-886f2c1925amr417606239f.17.1756245276530; 
 Tue, 26 Aug 2025 14:54:36 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-886d8779b31sm501878239f.6.2025.08.26.14.54.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 26 Aug 2025 14:54:35 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 1/3] tests: Split ZFS ZSTD Test Into New File
Date: Tue, 26 Aug 2025 16:54:26 -0500
Message-Id: <20250826215430.12865-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250826215430.12865-1-adhamilt@gmail.com>
References: <20250826215430.12865-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2b;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2b.google.com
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
IHRoZQp0ZXN0IGFuZCBza2lwIC8gZXJyb3Itb3V0IHRoZSB0ZXN0IGlmIG5vdC4gSXQgc2VlbXMg
YXQgbGVhc3Qgc29tZQp6ZnMtZnVzZSBiaW5hcmllcyBkbyBub3Qgc3VwcG9ydCB6c3RkIGNvbXBy
ZXNzaW9uIGFuZCB0aGUgY3VycmVudAp0ZXN0IHdpbGwgZmFpbCBpbiB0aGF0IGNhc2UuIFNwbGl0
dGluZyBpbnRvIGEgbmV3IGZpbGUgd2lsbCBhdm9pZAptYXNraW5nIG90aGVyIHRlc3QgZmFpbHVy
ZXMgZHVlIHRvIG1pc3NpbmcgenN0ZCBzdXBwb3J0LgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhh
bWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQogLmdpdGlnbm9yZSAgICAgICAgICAgICB8
ICAxICsKIE1ha2VmaWxlLnV0aWwuZGVmICAgICAgfCAgNiArKysrKysKIHRlc3RzL3pmc190ZXN0
LmluICAgICAgfCAgMSAtCiB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluIHwgMzAgKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrCiA0IGZpbGVzIGNoYW5nZWQsIDM3IGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluCgpk
aWZmIC0tZ2l0IGEvLmdpdGlnbm9yZSBiLy5naXRpZ25vcmUKaW5kZXggNTI0ZjJlNmQwLi42N2Fk
MmQyNmQgMTAwNjQ0Ci0tLSBhLy5naXRpZ25vcmUKKysrIGIvLmdpdGlnbm9yZQpAQCAtMjgzLDMg
KzI4Myw0IEBAIHdpZHRoc3BlYy5iaW4KIC94ZnNfdGVzdAogL3h6Y29tcHJlc3NfdGVzdAogL3pm
c190ZXN0CisvemZzX3pzdGRfdGVzdApkaWZmIC0tZ2l0IGEvTWFrZWZpbGUudXRpbC5kZWYgYi9N
YWtlZmlsZS51dGlsLmRlZgppbmRleCAwMzgyNTNiMzcuLjcwM2U4YzA4ZCAxMDA2NDQKLS0tIGEv
TWFrZWZpbGUudXRpbC5kZWYKKysrIGIvTWFrZWZpbGUudXRpbC5kZWYKQEAgLTkxMSw2ICs5MTEs
MTIgQEAgc2NyaXB0ID0gewogICBjb21tb24gPSB0ZXN0cy96ZnNfdGVzdC5pbjsKIH07CiAKK3Nj
cmlwdCA9IHsKKyAgdGVzdGNhc2UgPSBuYXRpdmU7CisgIG5hbWUgPSB6ZnNfenN0ZF90ZXN0Owor
ICBjb21tb24gPSB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluOworfTsKKwogc2NyaXB0ID0gewogICB0
ZXN0Y2FzZSA9IG5hdGl2ZTsKICAgbmFtZSA9IGNwaW9fdGVzdDsKZGlmZiAtLWdpdCBhL3Rlc3Rz
L3pmc190ZXN0LmluIGIvdGVzdHMvemZzX3Rlc3QuaW4KaW5kZXggMGQwYTU3ZjdkLi41OGNjMjVi
MjIgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3pmc190ZXN0LmluCisrKyBiL3Rlc3RzL3pmc190ZXN0Lmlu
CkBAIC0xOSw3ICsxOSw2IEBAIGZpCiAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX2x6
amIKICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfZ3ppcAogIkBidWlsZGRpckAvZ3J1
Yi1mcy10ZXN0ZXIiIHpmc196bGUKLSJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfenN0
ZAogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkejMKICJAYnVpbGRkaXJAL2dy
dWItZnMtdGVzdGVyIiB6ZnNfcmFpZHoyCiAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZz
X3JhaWR6CmRpZmYgLS1naXQgYS90ZXN0cy96ZnNfenN0ZF90ZXN0LmluIGIvdGVzdHMvemZzX3pz
dGRfdGVzdC5pbgpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLmZhMTg3YjA2
MQotLS0gL2Rldi9udWxsCisrKyBiL3Rlc3RzL3pmc196c3RkX3Rlc3QuaW4KQEAgLTAsMCArMSwz
MCBAQAorIyFAQlVJTERfU0hFQkFOR0AKKworc2V0IC1lCisKK2lmIFsgIngkRVVJRCIgPSAieCIg
XSA7IHRoZW4KKyAgRVVJRD1gaWQgLXVgCitmaQorCitpZiBbICIkRVVJRCIgIT0gMCBdIDsgdGhl
bgorICAgZXhpdCA5OQorZmkKKworaWYgISB3aGljaCB6cG9vbCA+L2Rldi9udWxsIDI+JjE7IHRo
ZW4KKyAgIGVjaG8gInpwb29sIG5vdCBpbnN0YWxsZWQ7IGNhbm5vdCB0ZXN0IHpmcy4iCisgICBl
eGl0IDk5CitmaQorCitpZiAhIHdoaWNoIHpmcyA+L2Rldi9udWxsIDI+JjE7IHRoZW4KKyAgIGVj
aG8gInpmcyBub3QgaW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgorICAgZXhpdCA5OQorZmkK
KworIyBJZiBPcGVuWkZTIGlzIG5vdCBpbnN0YWxsZWQgKG9ubHkgemZzLWZ1c2UgZm9yIGV4YW1w
bGUpIHRoZW4KKyMgcmVwb3J0IGZhaWwgZm9yIFpTVEQgY29tcHJlc3Npb24gdGVzdGluZy4KK2lm
ICEgemZzIGdldCAyPiYxIHwgZ3JlcCAtRiAiY29tcHJlc3Npb24iIHwgZ3JlcCAtRiAienN0ZCI7
IHRoZW4KKyAgIGVjaG8gInpmcyB6c3RkIGNvbXByZXNzaW9uIG5vdCBzdXBwb3J0ZWQ7IGNhbm5v
dCB0ZXN0IHpmcyB6c3RkLiIKKyAgIGV4aXQgOTkKK2ZpCisKKyJAYnVpbGRkaXJAL2dydWItZnMt
dGVzdGVyIiB6ZnNfenN0ZAotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
