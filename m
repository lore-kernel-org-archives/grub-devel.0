Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4D103C3DA64
	for <grub-devel@archiver.kernel.org>; Sun,  4 Aug 2024 16:34:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1saeB3-0004iq-B1; Sun, 04 Aug 2024 12:33:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1saeB1-0004iQ-TC
 for grub-devel@gnu.org; Sun, 04 Aug 2024 12:33:48 -0400
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1saeB0-00063r-7f
 for grub-devel@gnu.org; Sun, 04 Aug 2024 12:33:47 -0400
Received: by mail-qv1-xf33.google.com with SMTP id
 6a1803df08f44-6b7aed340daso61176036d6.3
 for <grub-devel@gnu.org>; Sun, 04 Aug 2024 09:33:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1722789225; x=1723394025; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=lWiXOtnfDuR2IYCvSnYdYmJfb1nAIB1NC2gT3Ro76G8=;
 b=EwyD9MoFvESGl8djXuVF/Uev9zr5sThMH27tRn4j0Y8ZiMgaRj3sNQkjDV8TIjXK5G
 5Wpi2Y5Tj4Wax5kU/QvbTsw9Ef3pw61U8ag7sEFne6I6wn8f9GRiFud0fRYPNGxxO9uz
 cGGWQfS3uAXHmTitlOQP0Q6LOyr1SZTKoWqV6j9PYpybhvCYqt+UDTI5YBQar99Bxj0V
 qpTqlw9pceBOG38Fh7WqA3BbSkHn8P11ZXk+ES6XZVaf3UWw0lS08DtVFPNK3krgvqVZ
 rAXrGw04hvSagWcD5cu6l+ky7YHJOHPz7dfZFCFu9mFHs0keZaw8k76/DEWmQA1uc2q8
 ohTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1722789225; x=1723394025;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=lWiXOtnfDuR2IYCvSnYdYmJfb1nAIB1NC2gT3Ro76G8=;
 b=sSnKNukABppMLk9j7IXruQYN4FAvtGwrG5fMvArQSrY1FpmdqCaxD1500f2JUhVRJA
 SH0gG6FcxkOGFRDW0YzdQdXGnWSJWsFLvm5sT29Ek9HQLHXqCcqWspWiNu+KyISGYFEs
 L0iw+Syp0xWKn3PdCKWWkc78kN5CeZjBJQX8/ex88v8+Cig/64tC4zI+mUxSLuqtK/P7
 0nAxgKANM/0YH2VjgjrshFvV3Cj6xxopngAmbld59Lz0NPFa60BmmOnBhHA4lXyMKf13
 MZCU4uSZhNEUKSppFJjetOwi2yPSNr+1kEhym3p+jr0Oxd8C2Ghclorvafah42i8S0na
 UiYQ==
X-Gm-Message-State: AOJu0YyzKf+tNXqbSDBOUtx3ZHUXR7vOMe99EMkCA3onXtR7WGH6sE7J
 aHa20W8eEwxtMXMaxeACDc2jVD8Pk9RJjqzoRGvrhunWhihwrTJMYPXu0A==
X-Google-Smtp-Source: AGHT+IG3rsi19gzlr+2KnUVuD3pDkpMiHYM7On/9TtYT7YkUemhwl3qmsUKZMW0RKYd4sMTT0RaXIw==
X-Received: by 2002:a05:6214:5b05:b0:6b5:17a2:887c with SMTP id
 6a1803df08f44-6bb98379afamr149105516d6.10.1722789224598; 
 Sun, 04 Aug 2024 09:33:44 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-214.cgn.imoncommunications.net. [204.144.197.214])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6bb9c839fa0sm27118986d6.93.2024.08.04.09.33.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 Aug 2024 09:33:44 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/1] docs: Document all GRUB modules
Date: Sun,  4 Aug 2024 11:32:50 -0500
Message-Id: <20240804163251.4676-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf33.google.com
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

Q3VycmVudGx5IHRoZSBHUlVCIE1hbnVhbCBpcyBtaXNzaW5nIGRvY3VtZW50YXRpb24gb24gbW9z
dCBvZiB0aGUgbW9kdWxlcwphdmFpbGFibGUgaW4gR1JVQi4gVGhpcyBtYWtlcyBpdCBkaWZmaWN1
bHQgZm9yIHVzZXJzIHRvIHVuZGVyc3RhbmQgd2hhdApmZWF0dXJlcyAvIGNhcGFiaWxpdGllcyBl
eGlzdCBhbmQgdG8gZmluZS10dW5lIHdoaWNoIG1vZHVsZXMgdGhlaXIgc3lzdGVtCmluY2x1ZGVz
LgoKQmFzZWQgb24gcG9zaXRpdmUgZmVlZGJhY2sgcmVjZWl2ZWQgZnJvbSAyMDI0LTA2IC8gMjAy
NC0wNyBtYWlsIHRocmVhZAoiSWRlYSAvIEZlZWRiYWNrIFJlcXVlc3Q6IEdSVUIgTWFudWFsIC0g
TW9kdWxlcyBEb2N1bWVudGF0aW9uIEltcHJvdmUiCihodHRwczovL2xpc3RzLmdudS5vcmcvYXJj
aGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNC0wNy9tc2cwMDAyMy5odG1sKSAKSSBoYXZlIHByb2Nl
ZWRlZCB3aXRoIGFkZGluZyBkb2N1bWVudGF0aW9uIG9mIHRoZSBHUlVCIG1vZHVsZXMuIEkgaGF2
ZSAKYXR0ZW1wdGVkIHRvIGNhcHR1cmUgc29tZSBkb2N1bWVudGF0aW9uIGZvciBhbGwgR1JVQiBt
b2R1bGVzIEkgd2FzIGFibGUKdG8gc2VlIGluIHRoZSBjdXJyZW50IHNvdXJjZSB0cmVlLiBXaGVu
ZXZlciBwb3NzaWJsZSAtIEkgcG9pbnRlZCB0byAKZGV0YWlsZWQgZG9jdW1lbnRhdGlvbiBvbiBj
b21tYW5kcyAoY3Jvc3MgcmVmZXJlbmNlIGZyb20gdGhlIG1vZHVsZSB0bwp0aGUgY29tbWFuZCBk
b2N1bWVudGF0aW9uKSB3aGVuIHN1Y2ggZG9jdW1lbnRhdGlvbiB3YXMgYXZhaWxhYmxlLiBJIGRp
ZApteSBiZXN0IHRvIGludGVycHJldCB0aGUgc291cmNlIGNvZGUgdG8gcHJvdmlkZSBhIGJhc2lj
IGhpZ2ggbGV2ZWwgc3VtbWFyeQpvZiB0aGUgbW9kdWxlJ3MgcHVycG9zZS4KCkZyb20gdXNlciBw
ZXJzcGVjdGl2ZSwgdGhpcyBwYXRjaCB3aWxsIGdyZWF0bHkgZXhwYW5kIChJIGNvdW50ZWQgYSBi
aXQKbW9yZSB0aGFuIDMwMCBtb2R1bGVzIHRvZGF5KSBzZWN0aW9uIDE2IChNb2R1bGVzKSBvZiB0
aGUgR1JVQiBNYW51YWwsIGFuZApJIGFsc28gYWRkZWQgc29tZSBkZXRhaWwgb24gdGhlICJmaWxl
IiBjb21tYW5kIChtb3ZlZCBpdCBmcm9tIAp1bmRvY3VtZW50ZWQpLgoKCkFuZHJldyBIYW1pbHRv
biAoMSk6CiAgZG9jczogRG9jdW1lbnQgYWxsIEdSVUIgbW9kdWxlcwoKIGRvY3MvZ3J1Yi50ZXhp
IHwgMjExOCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0K
IDEgZmlsZSBjaGFuZ2VkLCAyMTE0IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgotLSAK
Mi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
