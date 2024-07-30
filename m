Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A684C3DA61
	for <grub-devel@archiver.kernel.org>; Tue, 30 Jul 2024 04:08:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sYe9c-0004r5-3p; Tue, 30 Jul 2024 00:08:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arjunbarrett@gmail.com>)
 id 1sYe9a-0004qO-JF
 for grub-devel@gnu.org; Tue, 30 Jul 2024 00:08:02 -0400
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arjunbarrett@gmail.com>)
 id 1sYe9Z-0000Yv-57
 for grub-devel@gnu.org; Tue, 30 Jul 2024 00:08:02 -0400
Received: by mail-vk1-xa2c.google.com with SMTP id
 71dfb90a1353d-4f2c8e99c0fso1384567e0c.1
 for <grub-devel@gnu.org>; Mon, 29 Jul 2024 21:08:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1722312479; x=1722917279; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=nWrHUcYukiivOD31rygNdjW1YfjOPHP2PEKk45Nmg7U=;
 b=FnNuAEQcZk9+O24FbQ+G80Vq55V0ZhpxTSZ/82T2JLNkSunaTowmCyRuqcPqfdMqGV
 OtPNH+R2bawL1G9lgYyq9wPs0crF1NiCjJ3c73GminsjtY7O8PJC167/3KkY2fs1u9XD
 MGDElzsn6yIckuTju1Ng60pBJvJEgQU8FmsQAGhZkNvuDE0I5vDmhwSh8fkFICO/ET9b
 3wLTfb3sTM7ZBX/xZtBZSUJQ13kNLzUEzZUJencpM6tcY0MnEFoaOHMEjFShzLGI9LCw
 CUXPHfUH/Fucx3ScN1b0xO1B0z/lcMnir/8HRzmDCAFOBhIAezxd9cFY19jGofEy2ezk
 sfJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1722312479; x=1722917279;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=nWrHUcYukiivOD31rygNdjW1YfjOPHP2PEKk45Nmg7U=;
 b=nky0bWvG9XDplyA4qwdqRHx2MdOZp/8FYz/xdc55t5HXfo3keAX7bhi1kWrZxZBOpc
 E5cs40i6iP3OrKspgvsEkUWXbWphLJvipuSjGWS0rlFBtKm/sj8w9+zGbvYc2HzPxwt6
 PwRqafzH4U5XDF9mH1Fd9DbLS8tc1AwobpIwqbfmp38wzWSwLOaZ7X1rM5c7vEsAKjhI
 MG56uOycuOcUfEi9yAblxU6WThQRuJoNTmb6ZIIbgNHsmCKuxkxjazac1KRfgD1eYvuv
 /QC5iCdxPYtudEC/iunJYS/wU0cOZoRAGfN5NgAxclGVH35JhcFHHQAH+DtC1KRRQTLI
 7W0A==
X-Gm-Message-State: AOJu0Yy1e3ifHtBJTlcTS8E94idx/xgdte8IX3U3SGwohBnu1ExKHfoI
 1UxudAQtu5QzYhhQUrDC198L/4FaDDcdZDdnFfBDF7OYstcoOgM4XxT4pONTfEohKNkk/8p26G6
 UzaJUZeHCamMz4z9ZFs3O3BC1a651Zo2j
X-Google-Smtp-Source: AGHT+IHIpWvf4KJuRTNNO397ePm5qEgEBFNsM+uX1MRELZISj195LNUvTcqJyGz1tsDKTgK2oBIrf54rnlrjDQZ90cA=
X-Received: by 2002:a05:6122:3bd1:b0:4ef:65b6:f3b5 with SMTP id
 71dfb90a1353d-4f6e6980cdbmr10871732e0c.10.1722312479115; Mon, 29 Jul 2024
 21:07:59 -0700 (PDT)
MIME-Version: 1.0
From: Arjun <arjunbarrett@gmail.com>
Date: Mon, 29 Jul 2024 21:07:48 -0700
Message-ID: <CAHTbo8Fx9vKogE72bxGUEsO5=fOLSn49GiH+dAzteiCjQojuzQ@mail.gmail.com>
Subject: [PATCH] Fix integer overflow in badram_iter
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2c;
 envelope-from=arjunbarrett@gmail.com; helo=mail-vk1-xa2c.google.com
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

Rml4ZXMgc3VwcG9ydCBmb3IgNjQtYml0IGJhZHJhbSBlbnRyaWVzLiBQcmV2aW91c2x5LCB3aGVu
ZXZlciB0aGUgc3RhcnQgYWRkcmVzcwpvZiBhbiBtbWFwIHJlZ2lvbiBleGNlZWRlZCB0aGUgbWF4
aW11bSBhZGRyZXNzIGF0dGFpbmFibGUgdmlhIGFuIGFkZHIsbWFzayBwYWlyLApHUlVCIHdvdWxk
IGVycm9uZW91c2x5IGF0dGVtcHQgdG8gYmluYXJ5LXNlYXJjaCB1cCB0byB0aGUgaW50ZWdlciBs
aW1pdCBmb3IgYW4KdW5zaWduZWQgNjQtYml0IGludGVnZXIgaW4gc2VhcmNoIG9mIHRoZSAic3Rh
cnQiIG9mIGl0cyBpdGVyYXRvciBvdmVyIGJhZHJhbQpsb2NhdGlvbnMgaW4gdGhlIGN1cnJlbnQg
cmFuZ2UuCgpPbiBpdHMgb3duIHRoaXMgd291bGRuJ3QgYmUgYW4gaXNzdWUsIGFzIHRoZSBpdGVy
YXRvciBzaG91bGQgYmUgZW1wdHkgYW55d2F5IGluCnRoaXMgY2FzZS4gSG93ZXZlciwgdGhlIGJp
bmFyeSBzZWFyY2ggY29kZSBkaXJlY3RseSBhZGRzIHR3byA2NC1iaXQgdW5zaWduZWQKaW50ZWdl
cnMgYXMgYW4gaW50ZXJtZWRpYXRlIHN0ZXAsIGNhdXNpbmcgYW4gaW50ZWdlciBvdmVyZmxvdyBh
bmQgYSBzdWJzZXF1ZW50CmluZmluaXRlIGxvb3AuCgpUaGlzIHBhdGNoIGZpeGVzIHRoaXMgYmVo
YXZpb3Igd2l0aCB0d28gY2hhbmdlczoKICAxLiBXZSBzZXQgdGhlIGluaXRpYWwgdXBwZXIgYm91
bmQgb2YgdGhlIGJpbmFyeSBzZWFyY2ggdG8gdGhlIGFjdHVhbCBtYXhpbXVtCiAgICAgcG9zc2li
bGUgaW5kZXggZm9yIHRoZSBpdGVyYXRvciB0byBzdGFydCBhdCAoaS5lLiAoMSA8PCB2YXIpIC0g
MSksIHJhdGhlcgogICAgIHRoYW4gdGhlIDY0LWJpdCB1bnNpZ25lZCBpbnRlZ2VyIGxpbWl0Lgog
IDIuIFdlIGF2b2lkIGFueSBpbnRlZ2VyIG92ZXJmbG93cyBpbiB0aGUgYmluYXJ5IHNlYXJjaCBi
eSBhZGRpbmcgdGhlIGhpZ2ggYW5kCiAgICAgbG93IG9wZXJhbmRzIG1vcmUgY2FyZWZ1bGx5LgoK
VGhlIHVzZXItZmFjaW5nIGVmZmVjdCBvZiB0aGlzIGlzIHRoYXQgNjQtYml0IGJhZHJhbSBlbnRy
aWVzIG5vIGxvbmdlciBjYXVzZQpHUlVCIHRvIGhhbmcgaW5kZWZpbml0ZWx5LiBUaGlzIGNoYW5n
ZSBoYXMgYmVlbiB0ZXN0ZWQgYW5kIHZlcmlmaWVkIHdvcmtpbmcgb24KeDg2XzY0IEVGSS4KCi0t
LQpncnViLWNvcmUvbW1hcC9tbWFwLmMgfCA1ICsrKy0tCjEgZmlsZSBjaGFuZ2VkLCAzIGluc2Vy
dGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL21tYXAvbW1h
cC5jIGIvZ3J1Yi1jb3JlL21tYXAvbW1hcC5jCmluZGV4IGM4YzgzMTJjNS4uY2UwMmQ4ZTY2IDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvbW1hcC9tbWFwLmMKKysrIGIvZ3J1Yi1jb3JlL21tYXAvbW1h
cC5jCkBAIC0zOTYsMTMgKzM5NiwxNCBAQCBiYWRyYW1faXRlciAoZ3J1Yl91aW50NjRfdCBhZGRy
LCBncnViX3VpbnQ2NF90IHNpemUsCiAgZWxzZQogICAgewogICAgICBsb3cgPSAwOwotICAgICAg
aGlnaCA9IH4wVUxMOworICAgICAgaGlnaCA9IHZhciA8IDY0ID8gKDFVTEwgPDwgdmFyKSAtIDFV
TEwgOiB+MFVMTDsKKwogICAgICAvKiBGaW5kIHN0YXJ0aW5nIHZhbHVlLiBLZWVwIGxvdyBhbmQg
aGlnaCBzdWNoIHRoYXQKICAgICAgICBmaWxsX21hc2sgKGxvdykgPCBhZGRyIGFuZCBmaWxsX21h
c2sgKGhpZ2gpID49IGFkZHI7CiAgICAgICovCiAgICAgIHdoaWxlIChoaWdoIC0gbG93ID4gMSkK
ICAgICAgIHsKLSAgICAgICAgIGN1ciA9IChsb3cgKyBoaWdoKSAvIDI7CisgICAgICAgICBjdXIg
PSBsb3cgLyAyICsgaGlnaCAvIDIgKyAobG93ICYgaGlnaCAmIDFVTEwpOwogICAgICAgICBpZiAo
ZmlsbF9tYXNrIChlbnRyeSwgY3VyKSA+PSBhZGRyKQogICAgICAgICAgIGhpZ2ggPSBjdXI7CiAg
ICAgICAgIGVsc2UKLS0gCjIuNDUuMgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
