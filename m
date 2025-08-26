Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C79A9CA0FE7
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 00:29:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqhYc-0007wN-O6; Mon, 25 Aug 2025 20:29:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqhYX-0007ud-F4
 for grub-devel@gnu.org; Mon, 25 Aug 2025 20:28:57 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqhYK-0002hY-RX
 for grub-devel@gnu.org; Mon, 25 Aug 2025 20:28:57 -0400
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-88432ccadeaso424465339f.0
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 17:28:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756168117; x=1756772917; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ugDo1Ln88T5MpHI1f/HxGNuOesh1akZ7vZXSxVu5xxw=;
 b=JPJM1zSdW3f045sa/3ArzwQVtm2e3bS0wVNuXxE5gYUQR+0kk9xCuntut7xYPi5FIc
 qaHZkL+oUe5sJvu8DfVZ7wTaw9NPm6iGpcFwEgbnOVX5PEvPTDF5+OqyClpmBv5+y104
 ZoS7EvE+427MHQzvUou8+ejkP8DELw/EfyMBMeOpqdUOuJ/xljzej2QjZGGV/Ul5Q3th
 tCbngTkXaMPr3MA5bE6NQ2vKvs4ybegwFg+nINJCsxPyvCva2TFwQ6Lyin+DutWDUHFU
 WlXObSvaQ3T14XXP+j2IE4FfMuandoa4ITHNPCUrmxeMzLg2LRj+TOA8ZTqEk/yyzQrw
 nHfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756168117; x=1756772917;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ugDo1Ln88T5MpHI1f/HxGNuOesh1akZ7vZXSxVu5xxw=;
 b=Juq4MRKKzzzTHYdbadOmonvcr4JCvldGGkRY3bhJ8yW1ehKl+xlG+/kRIbdny14l8K
 M/91IaqA+yZeky8Tnn1vGniBOvH0rij1EF4hhbClz7NN8t3p6Ps1lpjKerkZORU0vM0o
 8DwufIQPWphRzSx2y3gqxw4qjhK4SAo0xGqGliWNbjiy8RbS7187safICHrcqfxcV5Il
 Tcq9oYeKxRvFFqxC9bceHcwZtTv9p738Oilq0syDdI/Ppmb8KD4lzBlLa5BVNY9eGWea
 aeA7RBwpiPUPRK1N2vYolYjO0dAXW/VQstc8J4fyZ8XbROypru38g7G30UnUcNTPmtUm
 eBCA==
X-Gm-Message-State: AOJu0Yx+6gICSKR79Jfrdx7CNFr98PgrSaBo/YzdqtGwBw+eUYYIAR2q
 xiw1ua2mGGGPmMRAZXixBuajGj5yLgirsZAW1hjkshDQGdz2tyDVDyctX6+JbDPA
X-Gm-Gg: ASbGncvYnQGPOHKG39G03dns/qWussVNnKGjX/H1iO/TdSQnQi+NOzxK9q+jwz078HS
 op/PeB4kDDO/wPvUUMvhrhzS7crzDQefMzVNA9piXKT0zmOwv8/c8qpKXykq6aLCJK9tfnTJ0aY
 F7/F5/FYIxHx7l7bq71tmnypIGiYg6nXyDcWAhU25DKRuh0A6kDtiI6G8oOep3ChlxTAkLse0dV
 n2pvCz1T1eQQ4h4CAiIas1sA4vndKr1N3bLGA5TBUFNo/0Qc6jog6xXIcU+h6DmIaPkuQBDyVKS
 rNFRff0oX/2tVtuQ63wF5nkMB4y/SMYSFgn/JiMUMeyoad0FCVCftja9GzBgoFJMyxvJfEUaI9A
 gIdXkIQ2XmGknraXIkTIBVkMmpirZpVuR6FHyNf6Zi+N/OW8OOsTJJIWDgNzZdr91EaCCxVlIyi
 UWr6moaN+d2A==
X-Google-Smtp-Source: AGHT+IFWyUEF5HCEvJDnskSWl3X8ggTqiHhhjxyYgRX5DV0u6g+E1+WigdjtDr/jBd8kKW2rFaQJeg==
X-Received: by 2002:a6b:e21a:0:b0:884:183:e55e with SMTP id
 ca18e2360f4ac-886bd1d26c4mr1644802339f.9.1756168117042; 
 Mon, 25 Aug 2025 17:28:37 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-886cf7a8c82sm460611939f.16.2025.08.25.17.28.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 17:28:35 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 1/3] tests: Split ZFS ZSTD Test Into New File
Date: Mon, 25 Aug 2025 19:28:24 -0500
Message-Id: <20250826002826.51477-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250826002826.51477-1-adhamilt@gmail.com>
References: <20250826002826.51477-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd36.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, FREEMAIL_FROM=0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
ZSB6ZnMtZnVzZQpiaW5hcmllcyBkbyBub3Qgc3VwcG9ydCB6c3RkIGNvbXByZXNzaW9uIGFuZCB0
aGUgY3VycmVudCB0ZXN0CndpbGwgZmFpbCBpbiB0aGF0IGNhc2UuIFNwbGl0dGluZyBpbnRvIGEg
bmV3IGZpbGUgd2lsbCBhdm9pZAptYXNraW5nIG90aGVyIHRlc3QgZmFpbHVyZXMgZHVlIHRvIG1p
c3NpbmcgenN0ZCBzdXBwb3J0LgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhh
bWlsdEBnbWFpbC5jb20+Ci0tLQogLmdpdGlnbm9yZSAgICAgICAgICAgICB8ICAxICsKIE1ha2Vm
aWxlLnV0aWwuZGVmICAgICAgfCAgNiArKysrKysKIHRlc3RzL3pmc190ZXN0LmluICAgICAgfCAg
MSAtCiB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluIHwgMzAgKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrCiA0IGZpbGVzIGNoYW5nZWQsIDM3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkK
IGNyZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0cy96ZnNfenN0ZF90ZXN0LmluCgpkaWZmIC0tZ2l0IGEv
LmdpdGlnbm9yZSBiLy5naXRpZ25vcmUKaW5kZXggNTI0ZjJlNmQwLi42N2FkMmQyNmQgMTAwNjQ0
Ci0tLSBhLy5naXRpZ25vcmUKKysrIGIvLmdpdGlnbm9yZQpAQCAtMjgzLDMgKzI4Myw0IEBAIHdp
ZHRoc3BlYy5iaW4KIC94ZnNfdGVzdAogL3h6Y29tcHJlc3NfdGVzdAogL3pmc190ZXN0CisvemZz
X3pzdGRfdGVzdApkaWZmIC0tZ2l0IGEvTWFrZWZpbGUudXRpbC5kZWYgYi9NYWtlZmlsZS51dGls
LmRlZgppbmRleCAwMzgyNTNiMzcuLjcwM2U4YzA4ZCAxMDA2NDQKLS0tIGEvTWFrZWZpbGUudXRp
bC5kZWYKKysrIGIvTWFrZWZpbGUudXRpbC5kZWYKQEAgLTkxMSw2ICs5MTEsMTIgQEAgc2NyaXB0
ID0gewogICBjb21tb24gPSB0ZXN0cy96ZnNfdGVzdC5pbjsKIH07CiAKK3NjcmlwdCA9IHsKKyAg
dGVzdGNhc2UgPSBuYXRpdmU7CisgIG5hbWUgPSB6ZnNfenN0ZF90ZXN0OworICBjb21tb24gPSB0
ZXN0cy96ZnNfenN0ZF90ZXN0LmluOworfTsKKwogc2NyaXB0ID0gewogICB0ZXN0Y2FzZSA9IG5h
dGl2ZTsKICAgbmFtZSA9IGNwaW9fdGVzdDsKZGlmZiAtLWdpdCBhL3Rlc3RzL3pmc190ZXN0Lmlu
IGIvdGVzdHMvemZzX3Rlc3QuaW4KaW5kZXggMGQwYTU3ZjdkLi41OGNjMjViMjIgMTAwNjQ0Ci0t
LSBhL3Rlc3RzL3pmc190ZXN0LmluCisrKyBiL3Rlc3RzL3pmc190ZXN0LmluCkBAIC0xOSw3ICsx
OSw2IEBAIGZpCiAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX2x6amIKICJAYnVpbGRk
aXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfZ3ppcAogIkBidWlsZGRpckAvZ3J1Yi1mcy10ZXN0ZXIi
IHpmc196bGUKLSJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVyIiB6ZnNfenN0ZAogIkBidWlsZGRp
ckAvZ3J1Yi1mcy10ZXN0ZXIiIHpmc19yYWlkejMKICJAYnVpbGRkaXJAL2dydWItZnMtdGVzdGVy
IiB6ZnNfcmFpZHoyCiAiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3JhaWR6CmRpZmYg
LS1naXQgYS90ZXN0cy96ZnNfenN0ZF90ZXN0LmluIGIvdGVzdHMvemZzX3pzdGRfdGVzdC5pbgpu
ZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLjFiOGEyMDIxMgotLS0gL2Rldi9u
dWxsCisrKyBiL3Rlc3RzL3pmc196c3RkX3Rlc3QuaW4KQEAgLTAsMCArMSwzMCBAQAorIyFAQlVJ
TERfU0hFQkFOR0AKKworc2V0IC1lCisKK2lmIFsgIngkRVVJRCIgPSAieCIgXSA7IHRoZW4KKyAg
RVVJRD1gaWQgLXVgCitmaQorCitpZiBbICIkRVVJRCIgIT0gMCBdIDsgdGhlbgorICAgZXhpdCA5
OQorZmkKKworaWYgISB3aGljaCB6cG9vbCA+L2Rldi9udWxsIDI+JjE7IHRoZW4KKyAgIGVjaG8g
Inpwb29sIG5vdCBpbnN0YWxsZWQ7IGNhbm5vdCB0ZXN0IHpmcy4iCisgICBleGl0IDk5CitmaQor
CitpZiAhIHdoaWNoIHpmcyA+L2Rldi9udWxsIDI+JjE7IHRoZW4KKyAgIGVjaG8gInpmcyBub3Qg
aW5zdGFsbGVkOyBjYW5ub3QgdGVzdCB6ZnMuIgorICAgZXhpdCA5OQorZmkKKworIyBJZiBPcGVu
WkZTIGlzIG5vdCBpbnN0YWxsZWQgKG9ubHkgemZzLWZ1c2UgZm9yIGV4YW1wbGUpIHRoZW4KKyMg
c2tpcCBaU1REIGNvbXByZXNzaW9uIHRlc3RpbmcuCitpZiAhIHpmcyBnZXQgMj4mMSB8IGdyZXAg
LUYgImNvbXByZXNzaW9uIiB8IGdyZXAgLUYgInpzdGQiOyB0aGVuCisgICBlY2hvICJ6ZnMgenN0
ZCBjb21wcmVzc2lvbiBub3Qgc3VwcG9ydGVkOyBjYW5ub3QgdGVzdCB6ZnMgenN0ZC4iCisgICBl
eGl0IDc3CitmaQorCisiQGJ1aWxkZGlyQC9ncnViLWZzLXRlc3RlciIgemZzX3pzdGQKLS0gCjIu
MzkuNQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
