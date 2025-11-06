Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A376CCCFA13
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 04:05:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGrF1-0002gN-CJ; Wed, 05 Nov 2025 23:04:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGrEz-0002fa-FZ
 for grub-devel@gnu.org; Wed, 05 Nov 2025 23:04:53 -0500
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGrEx-0000gw-Sc
 for grub-devel@gnu.org; Wed, 05 Nov 2025 23:04:53 -0500
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-4ecee8ce926so4170051cf.1
 for <grub-devel@gnu.org>; Wed, 05 Nov 2025 20:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762401890; x=1763006690; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5OS3+yGhOB1wHySGfEsIzm+LHiupVPFdbkjYyKiuEZw=;
 b=igVK4RsOQiKBRzmRwkl3ZUgEvYu9SWe8DzO9J2PTLDZcu4f7VhbUpuYwxRnTHHhyi/
 w50k6eTz2uFzUEPUboufUZGxlDs19QMT+uOw5GeAf6glmEMlf8ZZXIjpR+WML1D6f8P7
 j+nX0tlVf5e13EyghCqr7V01LWX3i7tq3Jla+AZGrfiIV6iAVBK0eJtm1jl55sZCKQG+
 eqmV7Syj5iZ04ZlVbDpWIW6FGwssPs8KqtBtvfB21WAI8eyjDyL8KJUjZerC7Ee2Ddk6
 Y2m1tXLJoaOTjcyydPxtw8LV5yXeZR43wquUFM/Rv37Dy3MNIFF0oUv9JExBefFycsbh
 AisA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762401890; x=1763006690;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5OS3+yGhOB1wHySGfEsIzm+LHiupVPFdbkjYyKiuEZw=;
 b=LHT1c5IH8coITsX8kp+PQbnqOM+ZNzokqpviGw0g1RwY82f+AGXNXeOyOU8ns++36o
 ko3yu3WAGiqwRQE1BXH0b48KufILggkywf4OpgEVjdNF1doKt1EMgQg5FUZZkUvrsMh8
 FCtx2YNbHuFdoHacXiCtMEz+Su8kLVdulWm7EX+cgyXeQA0UZknm8GZ590zx7pnyRG7h
 USVWMM6fPW8g/+oIibP+BaR5wwNbySlPEYEWfevBqMeCcZwrvbdmsRmPMjuQOcgbNixm
 be4cZWrS7nZKM1097GEibqm+smmxU+obC58mAisGN1Y1KJaANhJSxVNuxlVLwdYN9jmT
 mY2g==
X-Gm-Message-State: AOJu0Yx+j4t8I1h1fiQDW9ZD/eBhIzYO8SWfIIPV6aWin4FEY1W96qxJ
 3QrVitXFilMNTiKnJmTSR9YRFc8de9NvSPzQQgzE30CkLEk/ofXb1Q6xc+3li+VK
X-Gm-Gg: ASbGnctehBxNKfxtYGCwaIkz2v5bChLaE5R800nqmU6UXjgqVWHGTOVmvZYE85h7SrK
 INVh+pa3PHzGOzhJ4aSH4ebKNcLjH3+T91VdytKz6E6g3/bMix/lUH8Xyunt1/pEK2lSNAmprDD
 uy2SeCRfCQxgnqyNHR3rgWP05gB+2pJeuuHFwYf1heZhjNtAdmKSsj4XBRYFoZ4OH5ZDnRIBLhJ
 J1aqJTDmVzjwJcwcBTQ/bXgn/c9SEWJ3iFI3rlah8fmbTswEMj3gN3gFaV4Da0zm5q4PpR1neZ2
 Ci9wtwpoF9NGvCQ2T/WEaQNpCioDrCLgh+QqMwaxBZtiLbLmxce/PGkoCirWlkdTxj70NWpL+P1
 6YKeaQYdN9gedJy1HxuOWJxhl/3EPy/MsWq/rSqlke0VZ2q9gAcMVl10yJYeA5HYZYdlIS7c9CT
 5IHnApgBMhRH8gRN4ejSgE+Id8YGxNnM+2UcNHkjkT4XSAba39Ky3LcQE5
X-Google-Smtp-Source: AGHT+IFWZTk6O3pCNJphjVbU8gmW23fRddu2aS6rGgc68pzZtAXfevPfctKjCBDJKOd6kPRLKgmdng==
X-Received: by 2002:ac8:5d03:0:b0:4ed:65d9:162a with SMTP id
 d75a77b69052e-4ed723576f5mr73068841cf.34.1762401890448; 
 Wed, 05 Nov 2025 20:04:50 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-880829f7a3asm11293346d6.40.2025.11.05.20.04.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 Nov 2025 20:04:49 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v4 1/3] tests: Split ZFS ZSTD Test Into New File
Date: Wed,  5 Nov 2025 22:04:25 -0600
Message-ID: <20251106040435.146539-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251106040435.146539-1-adhamilt@gmail.com>
References: <20251106040435.146539-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=adhamilt@gmail.com; helo=mail-qt1-x832.google.com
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
YWtlZmlsZS51dGlsLmRlZgppbmRleCA5MTcyMGU2MjcuLjdiOTFjMGI2MSAxMDA2NDQKLS0tIGEv
TWFrZWZpbGUudXRpbC5kZWYKKysrIGIvTWFrZWZpbGUudXRpbC5kZWYKQEAgLTkxNCw2ICs5MTQs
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
dGVzdGVyIiB6ZnNfenN0ZAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
