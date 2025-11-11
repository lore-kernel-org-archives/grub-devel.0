Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 286BFCCFA18
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 06:49:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIiC3-000419-Ju; Tue, 11 Nov 2025 01:49:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIiBz-00040j-5w
 for grub-devel@gnu.org; Tue, 11 Nov 2025 01:49:27 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIiBx-0005Zj-FM
 for grub-devel@gnu.org; Tue, 11 Nov 2025 01:49:26 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-471191ac79dso39740605e9.3
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 22:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1762843763; x=1763448563; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=ULG8xmwsTuU5/sEqyjomK9CdowI8qrvse3ZxB6VplP8=;
 b=cdJQSsqwKdO1Z05Ih94nK3hBEkTrJzFapGTlT3a9x34xvLUvt/65aqlCMStGgFSluq
 dKOOPhDXEruqvC7l2burolWHIGHLrfSpgiyYwzkkGmR2LOXE/ZwFDAKjirAGkztHOaOd
 VjLBFydEMm5Xpl9EUj7ve1cr1UKN9tH1vSVNPPjZvIdvOe10VmINMNt+wN4iUy2wt85C
 7Am+pN+KQGk9OaREbJqEqzlNzhTfdb3gMnY2j208dYZKmALkA0NjFjXe6UgwM2LQOmG3
 FxsttciKSdPBhXsiXhvlycaIyCssdcagw61WaHdUCGwdJyML4VFrFTek8IXkwTxPMDFS
 HrIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762843763; x=1763448563;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ULG8xmwsTuU5/sEqyjomK9CdowI8qrvse3ZxB6VplP8=;
 b=sXcKvZI9sYv7Ho8l2JeZaQHRzl/4yWI/kp6lG16Gz+zlrR31Upvq2HVLjKJ3rDfDgP
 bmmgOiG5uIQR+coXXMMOT2SvkDNbHUU41gnQiAVpQYPnQOd0hQ+VpiM4ghH7VtiPzeTJ
 3yKY+9X4IT5SVMB95eXyqNnfX0t2ecUMFM2f+sNUHhcW9WPQZMg3fgwEmuCiu3GYaTku
 a5RnqM8L1JD5v8DjVQiRuDihKcIX3/K0upuawX0R8iBebwpHtVsaNluA4oOdQ4/FZY0a
 iXtJ+2ZnPPYxB79FM13h6jxKQBLuWFdSyrXZyKGG+68osAeMjCDxbTmJIB+7yLZnWkWl
 Bs0w==
X-Gm-Message-State: AOJu0YxLoUNPYpnlOQ4w1qWAZcveIniwooXvNpqIoNtImvHp6rek8DTT
 STfxmlCvFmOxl+/+yAB31A2p7XEFl7ZIwN9CgClVlUn/ieyqJ7+ZV/via85dyguwtoGt9RmTm+P
 wzY2T
X-Gm-Gg: ASbGncsZO0cgUaenPXZAVFvbNxXPlI5BBeChu4EA8gT6Y9ydm44RRkSA+JK6Nuvt/Qq
 Sm28Xsm3Uzz9+JQzoPBkZ5rSA2taY4/EWy15KtjAnwvTDcZ3C6JXEz4dxi5ZTXGhlgYzoM0G6Wh
 +8y63grLi7G+jNVk76s6aE1MXJm12MAnVhNWdGqxwkYjvwXL6om/KLvA2NG6uJKnZKa+3YqGlNc
 46E9Ii1iCZbKsOpg6EHQDTazal1F9FYGl7EFJzzi1DUaQl1dLsal4G9flisfK48PTNJZOh+DWDR
 gpoztrUO7VmHGnU799MCoqn/BYtF9SixGyrYsVneTHaBszlbCKSZe7ERzeHpdY/UYtR73YkcBm5
 u4O68rRBUdbmt0WW1N0m0V/9R2uo8J77/kZH1Q5levZ1r+9TEse98Vh3x2f9Hhesmo88vCUoz05
 EXhrvhUUJhN3ysH+7vUeZwYyGxtLNw2bxXqybn6TXtE4bYJqIVrJAt9W4XF2QZ3f7KL6IFJj3pY
 gFfZoM=
X-Google-Smtp-Source: AGHT+IEkh+WrGjypdAE9HblpcJnBGqnh5kLoa7JrAx/KANVK4wbKechhijuTpFpMGF0esTxJfni80Q==
X-Received: by 2002:a05:600c:1d1c:b0:471:13fa:1b84 with SMTP id
 5b1f17b1804b1-47773230bb9mr103454015e9.12.1762843763360; 
 Mon, 10 Nov 2025 22:49:23 -0800 (PST)
Received: from localhost
 (2001-b011-300c-f29d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f29d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-343c4d2ddf5sm706450a91.4.2025.11.10.22.49.22
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 22:49:22 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2] blsuki: Fix grub_errno leakage in blsuki_is_default_entry()
Date: Tue, 11 Nov 2025 14:49:20 +0800
Message-ID: <20251111064920.199446-1-mchang@suse.com>
X-Mailer: git-send-email 2.51.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=mchang@suse.com; helo=mail-wm1-x334.google.com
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
cnViX2Vycm5vIGFuZCByZXR1cm4gZmFsc2Ugd2hlbiBHUlVCX0VSUl9CQURfTlVNQkVSIG9yCkdS
VUJfRVJSX09VVF9PRl9SQU5HRSBpcyBlbmNvdW50ZXJlZC4gVGhpcyBlbnN1cmVzIHRoYXQgdGhl
IGVycm9yIGlzCmhhbmRsZWQgYXMgZmFsc2UgcmV0dXJuIGFuZCBubyBncnViX2Vycm5vIGxlYWth
Z2UuCgpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmll
d2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmll
d2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL2NvbW1hbmRzL2Jsc3VraS5jIHwgNiArKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2Vy
dGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgYi9ncnVi
LWNvcmUvY29tbWFuZHMvYmxzdWtpLmMKaW5kZXggMjFkNzY3ZjA1Li44YTM0NDYzMzYgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYworKysgYi9ncnViLWNvcmUvY29tbWFu
ZHMvYmxzdWtpLmMKQEAgLTE1MTAsNiArMTUxMCwxMiBAQCBibHN1a2lfaXNfZGVmYXVsdF9lbnRy
eSAoY29uc3QgY2hhciAqZGVmX2VudHJ5LCBncnViX2Jsc3VraV9lbnRyeV90ICplbnRyeSwgaW50
CiAgICAgcmV0dXJuIHRydWU7CiAKICAgZGVmX2lkeCA9IGdydWJfc3RydG9sIChkZWZfZW50cnks
ICZkZWZfZW50cnlfZW5kLCAwKTsKKyAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfQkFEX05V
TUJFUiB8fCBncnViX2Vycm5vID09IEdSVUJfRVJSX09VVF9PRl9SQU5HRSkKKyAgICB7CisgICAg
ICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKyAgICAgIHJldHVybiBmYWxzZTsKKyAgICB9
CisKICAgaWYgKCpkZWZfZW50cnlfZW5kICE9ICdcMCcgfHwgZGVmX2lkeCA8IDAgfHwgZGVmX2lk
eCA+IEdSVUJfSU5UX01BWCkKICAgICByZXR1cm4gZmFsc2U7CiAKLS0gCjIuNTEuMQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
