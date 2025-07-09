Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 79227C83F03
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 10:48:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZSKy-0004Al-Ju; Wed, 09 Jul 2025 06:47:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1uZSKv-00044o-JK
 for grub-devel@gnu.org; Wed, 09 Jul 2025 06:47:37 -0400
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1uZSKt-00079H-9N
 for grub-devel@gnu.org; Wed, 09 Jul 2025 06:47:37 -0400
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-73a5c41a71aso2847586a34.0
 for <grub-devel@gnu.org>; Wed, 09 Jul 2025 03:47:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1752058053; x=1752662853; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=116RXPBtY+Ffta6FkTWagqBSQYwMHpAWZnO1QL9ikz8=;
 b=K13ZItNl6/1G2vqJbkAAsCNHGcXbuJRqzXs++IFVru6Tw1I9NASLNqyzf+Uwm2PVaS
 QwU6agkTz5eW1SBrWIem6HX5bRNHxejFqOHKwu6e1GgUW696VVxtd4CEfxhIemeDNKLs
 sBNCVzDSSC36PzYLwYiBv/rukp8tnsZKNk3Jg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752058053; x=1752662853;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=116RXPBtY+Ffta6FkTWagqBSQYwMHpAWZnO1QL9ikz8=;
 b=MGAcKfGIDejPKAbMJM1hBfywp/iuosNOqymTM0qDXctpdyjpf3PQoeib5XGaCCqo59
 6TYcsNYte22YTZ0nmUqypGBxyXLDWhksX3Srz9wr8rQVFpFkmofRJqgEIpekU1uGDnWC
 FRJYG+L6YMjmeAfRKKTXlzeOdhYSz5xW2aYmQBPXLDTpwlmaVegnHOvV0fVj6+aK1jcu
 L5RvuYkMv20USaXXk+FBAWnyoPt9r+oAbqUA3nI+VmevKOkAdt8h1MxmcqykJs0ql0cP
 gtiCWnorVpxvmEdNUBrmN1gFWIJGXXYotbk7Yc+BfGyqqYYZnZHqVNFwMd5QbnThSKCE
 6Knw==
X-Gm-Message-State: AOJu0Yx95HHs/UZtbUe0Mwk3o3e6ZUPlKRQ5L3Ih41JnakMdKI9TBO3h
 zmuJqllkBRUHY+hcAPbwhr2VcJrgOmuvwWSMlBCgs4W30L+zWIZTH9W8G9ws4vTjCtUKfllnIbV
 FB11zXbZzwbe2Rzbtdm6wOLuWotLhDafSq0U0DLAHPeIAfbmUReFkZg==
X-Gm-Gg: ASbGncu2oFWWHAi7VwxYn4QdGbxtujqpW6i2xFAuHFzNS0Xd6iFo+58K0325d+wqtQi
 lKEcxRXSzJqXjMo5zxB34qn0uJj8B2UK2FD1M05Y4eovevekD0CHHWsM+WRp/ob3YAnEG0vrgjJ
 Ojr7wJq/1EIUdz6cFHkmi1GmmRpYpIOGdLqTQUChtYhw==
X-Google-Smtp-Source: AGHT+IGk5zaIi+paD4P99pCHvDxqfn3dRVe+v+HbO6TJYUFy9XdNu/Z0lGY7QO2b042aHH0/sUrVZQDCxI8tI4txz2s=
X-Received: by 2002:a05:6808:3023:b0:404:e2fe:ee91 with SMTP id
 5614622812f47-412b9f4fe2amr1306370b6e.8.1752058053221; Wed, 09 Jul 2025
 03:47:33 -0700 (PDT)
MIME-Version: 1.0
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
 <20250708104340.20020-6-frediano.ziglio@cloud.com>
In-Reply-To: <20250708104340.20020-6-frediano.ziglio@cloud.com>
Date: Wed, 9 Jul 2025 11:47:22 +0100
X-Gm-Features: Ac12FXxM_VXvZvUqhLmGoBjdaBGFvWgdRr8Ka8emphhnfoHfe1XWiVJGHj-IB_w
Message-ID: <CAG7k0EqSAbJ2yX5gfkF5gKkafFhfvO=_0h8D8H0FFm9dXdqwAg@mail.gmail.com>
Subject: Re: [RFC PATCH 5/5] arm64/xen: Allows to use kernel command line from
 first module
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::32a;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-ot1-x32a.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.039, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
 Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdWwgOCwgMjAyNSBhdCA4OjI24oCvUE0gRnJlZGlhbm8gWmlnbGlvIHZpYSBHcnVi
LWRldmVsCjxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+Cj4gRm9yIEFSTTY0IGNvbW1hbmQg
bGluZXMgYXJlIHBhc3NlZCB1c2luZyBkZXZpY2UgdHJlZSwgZm9yCj4geDg2XzY0IHdlIG5lZWQg
dG8gdXNlIExvYWRPcHRpb25zIHB1dHRpbmcgYm90aCBYZW4gYW5kIGtlcm5lbAo+IGFyZ3VtZW50
cy4KPiBPbiB4ODZfNjQgdGhlIExvYWRPcHRpb25zIGlzIGNvbXBvc2VkIGJ5IDIgcGFydHMsIEVG
SSBvcHRpb25zCj4gYW5kIFhlbiBvcHRpb25zLiBUaGUgWGVuIG9wdGlvbnMgaXMgY29tcG9zZWQg
YnkgWGVuIG9wdGlvbnMgYW5kLAo+IG9wdGlvbmFsbHksIGtlcm5lbCBvcHRpb25zLgo+IEluIG9y
ZGVyIHRvIGhhdmUgb3B0aW9ucyBmb3IgYm90aCBYZW4gKHhlbl9oeXBlcnZpc29yKSBhbmQga2Vy
bmVsCj4gKGZpcnN0IHhlbl9tb2R1bGUpIGNvbXBvc2UgdGhlIGNvbW1hbmQgbGluZXMuCj4KPiBT
aWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5jb20+
Cj4gLS0tCj4gIGdydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYyB8IDI1ICsrKysrKysr
KysrKysrKysrKysrKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDI0IGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9i
b290LmMgYi9ncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMKPiBpbmRleCA2NGY2ODVk
ZTYuLmJmNjZkYjNlYiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9i
b290LmMKPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMKPiBAQCAtMzAy
LDYgKzMwMiwyOSBAQCBmYWlsOgo+Cj4gICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0lP
LCAiZmFpbGVkIHRvIGluc3RhbGwvdXBkYXRlIEZEVCIpOwo+ICAjZWxzZQo+ICsgIGNvbnN0IGNo
YXIgKnhlbl9jbWRsaW5lLCAqc3RhcnQgPSAicGxhY2Vob2xkZXIgLS0gIjsKPiArICBjaGFyICpu
ZXdfY21kbGluZTsKPiArCj4gKyAgLyogQ29uY2F0ZW5hdGUgWGVuIGNvbW1hbmQgbGluZSB3aXRo
IGtlcm5lbCBjb21tYW5kIGxpbmUgKi8KPiArICBpZiAoIW1vZHVsZV9oZWFkIHx8ICFtb2R1bGVf
aGVhZC0+Y21kbGluZSB8fCAhbW9kdWxlX2hlYWQtPmNtZGxpbmVfc2l6ZSkKPiArICAgIHJldHVy
biBHUlVCX0VSUl9OT05FOwo+ICsKPiArICB4ZW5fY21kbGluZSA9IHhlbl9oeXBlcnZpc29yLT5j
bWRsaW5lID8geGVuX2h5cGVydmlzb3ItPmNtZGxpbmUgOiAiIjsKPiArICBpZiAoZ3J1Yl9zdHJu
Y21wKHhlbl9jbWRsaW5lLCAiLS0gIiwgMykgPT0gMCB8fAo+ICsgICAgICBncnViX3N0cnN0cih4
ZW5fY21kbGluZSwgIiAtLSAiKSAhPSBOVUxMKQo+ICsgICAgc3RhcnQgPSAiIjsKPiArICBuZXdf
Y21kbGluZSA9Cj4gKyAgICBncnViX3hhc3ByaW50ZiAoIiVzJXMgLS0gJXMiLCBzdGFydCwgeGVu
X2NtZGxpbmUsIG1vZHVsZV9oZWFkLT5jbWRsaW5lKTsKPiArICBpZiAoIW5ld19jbWRsaW5lKQo+
ICsgICAgcmV0dXJuIGdydWJfZXJybm87Cj4gKwo+ICsgIGdydWJfZnJlZSAoeGVuX2h5cGVydmlz
b3ItPmNtZGxpbmUpOwo+ICsgIGdydWJfZnJlZSAobW9kdWxlX2hlYWQtPmNtZGxpbmUpOwo+ICsg
IHhlbl9oeXBlcnZpc29yLT5jbWRsaW5lID0gbmV3X2NtZGxpbmU7Cj4gKyAgeGVuX2h5cGVydmlz
b3ItPmNtZGxpbmVfc2l6ZSA9IGdydWJfc3RybGVuIChuZXdfY21kbGluZSk7CgpJIHRoaW5rIHRo
aXMgaXMgc3VwcG9zZWQgdG8gaW5jbHVkZSB0aGUgTlVMIHRlcm1pbmF0b3IuCgpSb3NzCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
