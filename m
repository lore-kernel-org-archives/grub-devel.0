Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C23B1CAC5AA
	for <grub-devel@archiver.kernel.org>; Tue, 23 Sep 2025 01:53:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v0sD2-0005Xi-Ht; Mon, 22 Sep 2025 21:52:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v0sD1-0005X6-3G
 for grub-devel@gnu.org; Mon, 22 Sep 2025 21:52:47 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v0sCt-0006Ob-R7
 for grub-devel@gnu.org; Mon, 22 Sep 2025 21:52:46 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-b2ac72dbf48so315848866b.0
 for <grub-devel@gnu.org>; Mon, 22 Sep 2025 18:52:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1758592355; x=1759197155; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=9eecK3Vacq28mpJ8/ybnQktLayEbUt4qBGxciC0HQTo=;
 b=Bx8/3xgXno45ouFfaJRlJ2qZtjkhodQbAZFFb+3sm8aC9PaGLHNY+Fjm9XH6ISP+9t
 h3/IghZIEDjo8q5oFGE6m3jsI7Tmh1jSHkU77WFnkzZ/MQNThoEiJs1skVRlXE0fK9yl
 oPzkvfj7gJsLQcgw2ia9vNDGJ6RAWRFIpd6V5KddxM+Z/oXyzSdlcQh01ruMx8yZubJk
 j5OlU2xpC6tpYOuxqX25jBpMYVGUBxb8x7XAnK0QT7Ab0mwumpj5TTr0HmOnuEedHdjN
 daPdCsqKN63GmdMHaXxMQfTFDV8oDpF+msvZ/OXkdxLNHtBZqSuYPdLLyLuDqzkUoQo7
 tcjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758592355; x=1759197155;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=9eecK3Vacq28mpJ8/ybnQktLayEbUt4qBGxciC0HQTo=;
 b=AMDQL3WJXhnMKBumkDu7jmLYt9lkvkpj4gOtVMiYUliX3V/VKoA4LvAgLgOKEyqiq9
 qjCqhgm02M0vODqKHm70ZgrleZ2Nu7Tw468dr9b1GVfvgMf9lXMWhhi27c7S7lmXIesO
 XlH2wHVl6ISTy3M9cCaOyCSJZsqLRIms+6GJwesA6ZCBb5eCirF0LRv+3GgDDX4gCKkC
 QWbkEeq+Cu1AX6v1igRGrd0ZP8rV7oJwnMIhWZ5Urqk06cobsUTpKyk+yHRzpkXRjq0m
 zpIBgsg8BFoTcGrcnjJf8uqKw8dVAMscMCzYo9YFcrRTOqJle/EJwZBfuyFKucflshqH
 vzrg==
X-Gm-Message-State: AOJu0YxW19ruTyHtMHcy68egq3ju3kt7i46mOvmiprD59Ce9s4qlhuIW
 aahL7qQRTtI9OT87CJH1PtiLyQ84wyDNtGcQGuCiE6ZGOAizNXcYp7yWwhOPzI3qP4NxbdrTn35
 afd4PnleQ0Se0ctOeK642KoX2bjcw82qzf15JutQ=
X-Gm-Gg: ASbGncuAU6e3SlZNBXSVh6gDZhtRSSqoZFzLbfRBi0W6JLDPGrOtdzdo6oOJy9UIJcZ
 7XqABFA38XP187NBn29qpxj8/En2P7PPTqPTDk/An43alPbxBpCG5mNTZxlPxpFlIMhHq23vo8u
 NFj5azrIduggqSjL2F9gLmaUALdTWD6EttEbT0l62qIR9kTmhsQneGTHTZU5a6/GfBwluF0bise
 HzH0Pc=
X-Google-Smtp-Source: AGHT+IGQS/upF/HNUYYtX9/r6+Drgr731m2/iS8ja8DYvHeBdfhMZYj8FZAT+dJQYkL5yQvp++vr5Y0qLjTa7fAthio=
X-Received: by 2002:a17:906:6a0f:b0:b2a:e961:6e2b with SMTP id
 a640c23a62f3a-b302669f098mr68996766b.5.1758592354935; Mon, 22 Sep 2025
 18:52:34 -0700 (PDT)
MIME-Version: 1.0
References: <20250922060246.119796-1-ssrish@linux.ibm.com>
In-Reply-To: <20250922060246.119796-1-ssrish@linux.ibm.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 22 Sep 2025 20:52:23 -0500
X-Gm-Features: AS18NWAJKn_5UzBEEHWKnbmCq5QgJnnqDqyB1iywszyU-0zwxHVr-K6cFS09yOc
Message-ID: <CA+04=DZ2AWr0M5sd1TFPaGh52+A3_F52fSzvHBAmmgkzYKL1jA@mail.gmail.com>
Subject: Re: [PATCH v3] command/extcmd: perform explicit NULL check in both
 the unregister helpers
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com, 
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com, 
 ssrish@linux.ibm.com
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62f.google.com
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

TG9va3MgZ29vZCB0byBtZSwgdGhhbmsgeW91LgoKUmV2aWV3ZWQtYnk6IEFuZHJldyBIYW1pbHRv
biA8YWRoYW1pbHRAZ21haWwuY29tPgoKT24gTW9uLCBTZXAgMjIsIDIwMjUgYXQgMTowNOKAr0FN
IFNyaXNoIFNyaW5pdmFzYW4gPHNzcmlzaEBsaW51eC5pYm0uY29tPiB3cm90ZToKPgo+IER1cmlu
ZyBjb21tYW5kIHJlZ2lzdHJhdGlvbiwgZ3J1Yl9yZWdpc3Rlcl9jb21tYW5kX3ByaW8KPiByZXR1
cm5zIGEgMCB3aGVuIHRoZXJlIGlzIGEgZmFpbHVyZSBpbiBtZW1vcnkgYWxsb2NhdGlvbi4KPiBJ
biBzdWNoIGEgc2l0dWF0aW9uLCBjYWxscyB0byBncnViX3VucmVnaXN0ZXJfe2NvbW1hbmQoKSwK
PiBleHRjbWQoKX0gZHVyaW5nIGNvbW1hbmQgdW5yZWdpc3RyYXRpb24gd2lsbCByZXN1bHQgaW4K
PiBkZXJlZmVyZW5jaW5nIGEgTlVMTCBwb2ludGVyLgo+Cj4gUGVyZm9ybSBleHBsaWNpdCBOVUxM
IGNoZWNrIGluIGJvdGggdGhlIHVucmVnaXN0ZXIgaGVscGVycyB0bwo+IHByZXZlbnQgdW5kZWZp
bmVkIGJlaGF2aW91ciBkdWUgdG8gYSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UuCj4KPiBTaWdu
ZWQtb2ZmLWJ5OiBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGludXguaWJtLmNvbT4KPiBSZXZp
ZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IFJl
dmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4g
IGdydWItY29yZS9jb21tYW5kcy9leHRjbWQuYyB8IDMgKysrCj4gIGdydWItY29yZS9rZXJuL2Nv
bW1hbmQuYyAgICB8IDMgKysrCj4gIDIgZmlsZXMgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspCj4K
PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2V4dGNtZC5jIGIvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2V4dGNtZC5jCj4gaW5kZXggYzIzNmJlMTNhLi43ZjhjYjNmNjcgMTAwNjQ0Cj4gLS0t
IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2V4dGNtZC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2V4dGNtZC5jCj4gQEAgLTEzOSw2ICsxMzksOSBAQCBncnViX3JlZ2lzdGVyX2V4dGNtZF9sb2Nr
ZG93biAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9leHRjbWRfZnVuY190IGZ1bmMsCj4gIHZvaWQK
PiAgZ3J1Yl91bnJlZ2lzdGVyX2V4dGNtZCAoZ3J1Yl9leHRjbWRfdCBleHQpCj4gIHsKPiArICBp
ZiAoZXh0ID09IE5VTEwpCj4gKyAgICByZXR1cm47Cj4gKwo+ICAgIGdydWJfdW5yZWdpc3Rlcl9j
b21tYW5kIChleHQtPmNtZCk7Cj4gICAgZ3J1Yl9mcmVlIChleHQpOwo+ICB9Cj4gZGlmZiAtLWdp
dCBhL2dydWItY29yZS9rZXJuL2NvbW1hbmQuYyBiL2dydWItY29yZS9rZXJuL2NvbW1hbmQuYwo+
IGluZGV4IDU4MTJlMTMxYy4uYTFiNGM4MWE5IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9rZXJu
L2NvbW1hbmQuYwo+ICsrKyBiL2dydWItY29yZS9rZXJuL2NvbW1hbmQuYwo+IEBAIC0xMDQsNiAr
MTA0LDkgQEAgZ3J1Yl9yZWdpc3Rlcl9jb21tYW5kX2xvY2tkb3duIChjb25zdCBjaGFyICpuYW1l
LAo+ICB2b2lkCj4gIGdydWJfdW5yZWdpc3Rlcl9jb21tYW5kIChncnViX2NvbW1hbmRfdCBjbWQp
Cj4gIHsKPiArICBpZiAoY21kID09IE5VTEwpCj4gKyAgICByZXR1cm47Cj4gKwo+ICAgIGlmICgo
Y21kLT5wcmlvICYgR1JVQl9DT01NQU5EX0ZMQUdfQUNUSVZFKSAmJiAoY21kLT5uZXh0KSkKPiAg
ICAgIGNtZC0+bmV4dC0+cHJpbyB8PSBHUlVCX0NPTU1BTkRfRkxBR19BQ1RJVkU7Cj4gICAgZ3J1
Yl9saXN0X3JlbW92ZSAoR1JVQl9BU19MSVNUIChjbWQpKTsKPiAtLQo+IDIuNTEuMAo+Cj4gX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVs
IG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
