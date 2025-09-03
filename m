Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5EB3ACA0FF2
	for <grub-devel@archiver.kernel.org>; Wed,  3 Sep 2025 04:56:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utfWr-0000Vz-F6; Wed, 03 Sep 2025 00:55:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1utfWo-0000VX-Ul
 for grub-devel@gnu.org; Wed, 03 Sep 2025 00:55:27 -0400
Received: from mail-ua1-x931.google.com ([2607:f8b0:4864:20::931])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1utfWm-0004MM-F9
 for grub-devel@gnu.org; Wed, 03 Sep 2025 00:55:26 -0400
Received: by mail-ua1-x931.google.com with SMTP id
 a1e0cc1a2514c-8900fcc0330so427720241.0
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 21:55:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1756875322;
 x=1757480122; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=rWjOlZYbqv7tT7wpDz9liQXZW24QwRqo7EaFu1xxIUw=;
 b=ERVWxUwDVJTbUm0ijn3igxEyMkSTVSLGfmcXVGiaOW/HYb2pX/RyzX0VJD5ihjqPiu
 sY/pLHXE+Y/BKCiagP43yWNU6clI+K06VSoIE1UJg9fbpWeDw36eqKd+Z5zWUsd3VCn8
 4aHgiRTdlh9f/6M216KO6OD/0kaT3OMlKwMSpM9iu0kj+RUzfYuJ+U3/qpftSiCaUKvR
 86Rtf6YvEuI/kFw8EzYu26ByknyLd2PbQ+uw1gM3wL9aTgsfxElgQpnjB8YVJt4Twxxg
 Xlzj0NznTdDYuSRurBesqnoDWbzfV9LNGPx6oGEY67jM4ktzSz/dT+8Q6i/RvaQKXrBm
 UR/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756875322; x=1757480122;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=rWjOlZYbqv7tT7wpDz9liQXZW24QwRqo7EaFu1xxIUw=;
 b=t8o8pNeLkq+bEfR/AynFS3EyWhiBX6JBoU1FkHiG+9fUCBHkPe7EeVeynmoN9Fgyuq
 iKkdS5OxLLJV4WMKrh6Brct7Z6OAH9A5x3K27bjZpugA4agOUymvTeYk6n5kSrd180kz
 VSXs0vKLl6FjqM0xXl2vogTz11PknOymVIC/MbzGiOX1vwHdi0W/71KXh5f00WDcaZ5H
 R0WL6lgxGi3Il4i+wEi4bjjGIXKTY7JB7vY3lQkawd3kJ6Qmk+fev5qYmXqBRKvEEO75
 l5HnGiCXost3KFvX29NkBF0qnpFvkvfR9YUByZkIAPVpsyHJxlqwxz2hNE9orWmoTOIH
 Ubcw==
X-Gm-Message-State: AOJu0Yw9QJ+efH7YyJASYtn/vIksXDNkEzIyKKYrhFju9T6vVeHODtpC
 DV5Sj2o+ua9jO5+L/Hlv03ZTuaGqc9E+rXl4Tn9IrOyEnnorMh8eEGfgCfaVRDDdfiYaNHN6IkE
 PchY=
X-Gm-Gg: ASbGncvPUAcD/NdB9FAdTjfY1oYAZtXMtmSY0S7Oc5StSmjXDP+lj7YnKnnWwRUHdfv
 kky6V/cQ+efm3ElamEold5XD5WatQuUeCMj3Cj7bKzeM8JIljYDrdfkPtA+TA8zMOFd3XOoDiyV
 6SVgVzUsMYEYp2dgS5HS0hZGDZrWp5QzRTnKgTUr3SBeommHRyHY2mEh8ON1BEVUh0z4o9TES6m
 8Jt7k2i5pSZf+PMsjvisanumWJSqNUc4UmbOV0zOpRf3y6dBTu8B5NkxFpuu9kUZmxoVCA3vxVx
 Lc1cxLm6pvMWj099co0oGUBlKu/gOa+Y/nrqAf4rXteGjtp2ew43+qaadVQbyYzpM2ZIX6tEdna
 3Uzg3GTbO6dm8e+6VBlCUqGVMVJ50stFT+SWRfcEz+/R5TQFYZ4zOTGc=
X-Google-Smtp-Source: AGHT+IG/3GtVVIzOzWpdX5BjqCyEN2sunZmcU9Arr/rwNHmdnWz2wGOiy8qY9xCfoghBGR4PHHHzXw==
X-Received: by 2002:a05:6102:5e8e:b0:50d:feb0:316e with SMTP id
 ada2fe7eead31-52aeb7798e1mr4838060137.2.1756875322271; 
 Tue, 02 Sep 2025 21:55:22 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([89.187.173.173])
 by smtp.gmail.com with ESMTPSA id
 a1e0cc1a2514c-899a902b2cesm1190088241.14.2025.09.02.21.55.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Sep 2025 21:55:22 -0700 (PDT)
Date: Tue, 2 Sep 2025 23:55:16 -0500
From: Glenn Washburn <development@efficientek.com>
To: Tobias Powalowski via Grub-devel <grub-devel@gnu.org>
Cc: b@horn.uk, Daniel Kiper <dkiper@net-space.pl>, Tobias Powalowski
 <tobias.powalowski@googlemail.com>
Subject: Re: BUG: Bisection finished: Re: Cannot boot from IA32 system a
 64bit x86_64 kernel.
Message-ID: <20250902235516.779ab31a@crass-HP-ZBook-15-G2>
In-Reply-To: <b6fb1de4-1b8e-4e48-a099-67b885813d67@googlemail.com>
References: <05f4c4e7-6d2e-4c91-b7ba-80ff21b16fdd@googlemail.com>
 <b6fb1de4-1b8e-4e48-a099-67b885813d67@googlemail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::931;
 envelope-from=development@efficientek.com; helo=mail-ua1-x931.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gVHVlLCAyIFNlcCAyMDI1IDIzOjAzOjM5ICswMjAwClRvYmlhcyBQb3dhbG93c2tpIHZpYSBH
cnViLWRldmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgoKPiBBbSAzMS4wOC4yNSB1bSAx
NzoyNiBzY2hyaWViIFRvYmlhcyBQb3dhbG93c2tpOgo+ID4gSGksCj4gPgo+ID4gSSBqdXN0IHN0
dW1ibGVkIG92ZXIgdGhpcyBlcnJvciBpbiBteSBhcmNoYm9vdCBwcm9qZWN0Ogo+ID4KPiA+IE91
dHB1dCBmcm9tIHFlbXUgc2VyaWFsIGNvbnNvbGU6Cj4gPgo+ID4gISEhISBJQTMyIEV4Y2VwdGlv
biBUeXBlIC0gMEUoI1BGIC0gUGFnZS1GYXVsdCnCoCBDUFUgQXBpYyBJRCAtIAo+ID4gMDAwMDAw
MDAgISEhIQo+ID4gRXhjZXB0aW9uRGF0YSAtIDAwMDAwMDAzwqAgSTowIFI6MCBVOjAgVzoxIFA6
MSBQSzowIFNTOjAgU0dYOjAKPiA+IEVJUMKgIC0gQkIwRTAyMDksIENTwqAgLSAwMDAwMDAxMCwg
RUZMQUdTIC0gMDAyMTAwNDYKPiA+IEVBWMKgIC0gMDAwMDAwMDEsIEVDWCAtIEJCNjc4MzEwLCBF
RFggLSBCRkU5RjQ2QywgRUJYIC0gMDAwMDAwMDAKPiA+IEVTUMKgIC0gQkZFOUY0NjAsIEVCUCAt
IEJGRTlGNDg4LCBFU0kgLSBCQkIyM0VFMCwgRURJIC0gMDAwMDAwRDAKPiA+IERTwqAgwqAtIDAw
MDAwMDA4LCBFU8KgIC0gMDAwMDAwMDgsIEZTwqAgLSAwMDAwMDAwOCwgR1PCoCAtIDAwMDAwMDA4
LCBTUyAtIAo+ID4gMDAwMDAwMDgKPiA+IENSMMKgIC0gODAwMTAwMzMsIENSMiAtIEJCMEUwNzBB
LCBDUjMgLSBCRkMwMTAwMCwgQ1I0IC0gMDAwMDA2NjAKPiA+IERSMMKgIC0gMDAwMDAwMDAsIERS
MSAtIDAwMDAwMDAwLCBEUjIgLSAwMDAwMDAwMCwgRFIzIC0gMDAwMDAwMDAKPiA+IERSNsKgIC0g
RkZGRjBGRjAsIERSNyAtIDAwMDAwNDAwCj4gPiBHRFRSIC0gQkY5REMwMDAgMDAwMDAwNDcsIElE
VFIgLSBCRjUzODAxMCAwMDAwMDdGRgo+ID4gTERUUiAtIDAwMDAwMDAwLCBUUiAtIDAwMDAwMDAw
Cj4gPiBGWFNBVkVfU1RBVEUgLSBCRkU5RjFBMAo+ID4gISEhISBGaW5kIGltYWdlIGJhc2VkIG9u
IElQKDB4QkIwRTAyMDkpIChObyBQREIpIAo+ID4gKEltYWdlQmFzZT0wMDAwMDAwMEJCMEM2RkUw
LCBFbnRyeVBvaW50PTAwMDAwMDAwQkJGRTlBMzUpICEhISEKPiA+Cj4gPiBJIGFtIG5vIGxvbmdl
ciBhYmxlIHRvIHN1cHBvcnQgVUVGSSBNSVhFRCBNT0RFLgo+ID4KPiA+IEFueSBpZGVhIGhvdyB0
byBmdXJ0aGVyIGRlYnVnLiBTZWVtcyBub3QgbWFueSBwZW9wbGUgZG8gTUlYIE1PREUgCj4gPiBi
b290aW5nIGFueW1vcmUuCgpXaGF0IGlzIHRoZSBHUlVCIHRhcmdldCBhbmQgcGxhdGZvcm0gdGhh
dCB5b3UncmUgYnVpbGRpbmcgZm9yIGFuZCB3aGF0CmFyZSB0aGUgcWVtdSBvcHRpb25zIGFyZSB5
b3UgdXNpbmcgdG8gZ2V0IHRoZSBhYm92ZT8gRG9lcyB0aGlzCmV4Y2VwdGlvbiBoYXBwZW4gdmVy
eSBlYXJseSBpbiB0aGUgYm9vdCwgbGlrZSBiZWZvcmUgYW55IG90aGVyIG91dHB1dApieSBHUlVC
PyBJIGFzayB0aGlzIGJlY2F1c2UsIGlmIHZhbGlkLCB0aGlzIHNob3VsZCBpZGVhbGx5IGhhdmUg
YmVlbgpjYXVnaHQgYnkgdGhlIENJLgoKR2xlbm4KCj4gPgo+ID4gR3J1YiBWZXJzaW9uIGlzIHN0
YW5kYXJkIEFyY2ggTGludXg6IDIuMTIucjI5Mi5nNzNkMWM5NTktMQo+ID4KPiA+IDIuMTItMyBm
cm9tIEphbnVhcnkgZGlkbid0IHN1ZmZlciBmcm9tIHRoaXMgYnVnLgo+ID4KPiA+IFRoYW5rcyBp
biBhZHZhbmNlLgo+ID4KPiA+IEJlc3QgcmVnYXJkcwo+ID4KPiA+IHRwb3dhCj4gPgo+IE9rIGJp
c2VjdGluZyBzaG93cyB0aGlzIGNvbW1pdCBhcyBlcnJvciBzb3VyY2U6Cj4gCj4gaHR0cHM6Ly9j
Z2l0LmdpdC5zYXZhbm5haC5nbnUub3JnL2NnaXQvZ3J1Yi5naXQvY29tbWl0Lz9pZD1kNzIyMDg0
MjNkY2FiZjllYjRhM2JjYjE3YjZiMzE4ODgzOTZiZDQ5Cj4gCj4gQnkgcmV2ZXJ0aW5nIHRoaXMg
Y29tbWl0IG9uIGxhdGVzdCBtYXN0ZXIgaXQgZG9lcyBub3Qgc2hvdyB0aGUgYWJvdmUgCj4gZXJy
b3IgYW5kIGl0IGJvb3RzIGFnYWluLgo+IAo+IEJlc3QgcmVnYXJkcwo+IAo+IHRwb3dhCj4gCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
