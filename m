Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17137C25B76
	for <grub-devel@archiver.kernel.org>; Sat,  8 Jun 2024 17:43:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sG05P-0005r8-Pv; Sat, 08 Jun 2024 13:42:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG05M-0005p7-50
 for grub-devel@gnu.org; Sat, 08 Jun 2024 13:42:37 -0400
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG05K-0005yx-4t
 for grub-devel@gnu.org; Sat, 08 Jun 2024 13:42:35 -0400
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-440581d6a50so2971441cf.0
 for <grub-devel@gnu.org>; Sat, 08 Jun 2024 10:42:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1717868552;
 x=1718473352; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Eb/SvlMbuvy+mio2YzOTybyzfQCGdVxrLU1oljZakEk=;
 b=2XhZnREiB2fUeC+0idx1PeAQYB9NeWtkJZophqE/LnfeDrke29puRavESQi2CMdBMX
 I7yeWAOHTAgnhr+QzXHrWkPOJFqemizomyChfoFU8kw7M4LN5RzLjykq4Fn6WcXrqP46
 HKjWAxIXU93lUGiIajnZ9mkTbj5FKl2awj0W36eDEvG7f++gKvTnoS5/x7H1EstVSdgk
 hOwaBhwy6otUdSWge41pP9htbo1tdj3zCGCBYoJjpraQPmxmjocth1FYyUDNyJ5424RV
 iRV8V6XkiDT9Css9jZEGBdAUW7rlEDOkgSOZBvyKHMch5DYQKGM4LirUzQuJaYOXO8QR
 i/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717868552; x=1718473352;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Eb/SvlMbuvy+mio2YzOTybyzfQCGdVxrLU1oljZakEk=;
 b=ADwvNQLzcG+YLK6tWmt3zF2Ws3kGKCvbTiZtRwr6E6aciQpTLwLsQ0xi520P2QHMPj
 kOyknz/qKnZ17j67ZS9Cv6hEFMo1BF4DA14Ue/6iPvfa4h/QHqqLkA7OaPIPxCxQT4x0
 EFoD1RdwKNU68V7+sGcX+H+MqF6eB3jILzwVTzAP+ahTLzXXLy5ImMZR90NMiUR3rL0f
 YjmjQHN39CmVC2ir3RGvcqCsZrH0N94lFvCsDFQoSGh8Cm/jU+olxCcOcWMdt/+9jmM/
 TEfD9c7Cgbaw+dUTU9/QPjs79g1QgJoxQbrgLHICOBeW9gkM5h8M0hkTYZgYjqzdGK7p
 3tkw==
X-Forwarded-Encrypted: i=1;
 AJvYcCU+XQWCyH4buGNwnON2kUApDBMA2kxHlCjs8RMa0ciWSi4+mklh9EMw0JdpooFbhx35DISQUCMFlorKuYui0Lw3hkY=
X-Gm-Message-State: AOJu0YwjUEO8U8CudHNhc+etPnUMfyYrzyjAMF5FlfllTJIwv67blCCN
 Ld3+PPZy4qEjWzJklCqYftGlkcka5f6acTKPfuKT9eQYVKpiFj6AEerngFbeVA==
X-Google-Smtp-Source: AGHT+IECf1jpqWULGMhXG7CJ0aLJc0nLEFwE4N8WvZ7B5RFy8+jLGJl/evv8zYtoir456zlDOiGCeg==
X-Received: by 2002:ac8:7d54:0:b0:43a:ac99:4bb5 with SMTP id
 d75a77b69052e-44041cb8336mr56516851cf.51.1717868551931; 
 Sat, 08 Jun 2024 10:42:31 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-44038b59429sm22321291cf.80.2024.06.08.10.42.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Jun 2024 10:42:31 -0700 (PDT)
Date: Sat, 8 Jun 2024 12:42:21 -0500
From: Glenn Washburn <development@efficientek.com>
To: Udo Steinberg <udo@hypervisor.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org, Benjamin
 Herrenschmidt <benh@amazon.com>
Subject: Re: [PATCH] term/ns8250-spcr: Add one more 16550 debug type.
Message-ID: <20240608124221.0aa04441@crass-HP-ZBook-15-G2>
In-Reply-To: <20240607235714.6c24b573@x220.hypervisor.org>
References: <20240607235714.6c24b573@x220.hypervisor.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82f.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

T24gRnJpLCA3IEp1biAyMDI0IDIzOjU3OjE0ICswMjAwClVkbyBTdGVpbmJlcmcgPHVkb0BoeXBl
cnZpc29yLm9yZz4gd3JvdGU6Cgo+IEhpIGFsbCwKPiAKPiBiZWxvdyBpcyBhIHBhdGNoIGZvciBw
aWNraW5nIHVwIHRoZSBjb3JyZWN0IFVBUlQgYWRkcmVzcyBmcm9tIHRoZSBBQ1BJIFNQQ1IKPiB0
YWJsZSBvbiBtb2Rlcm4gQVdTIGJhcmUtbWV0YWwgaW5zdGFuY2VzLgo+IAo+IENDOiBCZW5qYW1p
biBhbmQgR2xlbm4gZm9yIHJldmlldy4KPiAKPiBDaGVlcnMsCj4gVWRvCgpMR1RNIGZvciB0aGUg
Y2hhbmdlcyBpdHNlbGYuIEkgZG9uJ3QgdGhpbmsgeW91IHVzZWQgZ2l0IHRvIHNlbmQgdGhlCnBh
dGNoLCBidXQgdGhpcyBpcyBzbWFsbCBlbm91Z2ggdGhhdCBwZXJoYXBzIERhbmllbCB3b24ndCBo
YXZlIGFuIGlzc3VlCmFwcGx5aW5nIGl0LgoKUmV2aWV3ZWQtYnk6IEdsZW5uIFdhc2hidXJuIDxk
ZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+CgpHbGVubiBXYXNoYnVybgoKPiAKPiAtLQo+IAo+
IEZyb20gZGRiMmIwZjBkYTRmNWY2YmUxM2E3MGQ1YThkN2RmZjZmOTBlMjIwOCBNb24gU2VwIDE3
IDAwOjAwOjAwIDIwMDEKPiBGcm9tOiBVZG8gU3RlaW5iZXJnIDx1ZG9AaHlwZXJ2aXNvci5vcmc+
Cj4gRGF0ZTogRnJpLCA3IEp1biAyMDI0IDIzOjQ0OjQzICswMjAwCj4gU3ViamVjdDogW1BBVENI
XSB0ZXJtL25zODI1MC1zcGNyOiBBZGQgb25lIG1vcmUgMTY1NTAgZGVidWcgdHlwZS4KPiAKPiBU
eXBlIDB4MSB3YXMgaW50cm9kdWNlZCB3aXRoIHRoZSBBQ1BJIERCR1AgdGFibGUgYW5kIHR5cGUg
MHgxMiB3YXMgaW50cm9kdWNlZAo+IHdpdGggdGhlIEFDUEkgREJHMiB0YWJsZS4gVHlwZSAweDEy
IGlzIHVzZWQgYnkgdGhlIEFDUEkgU1BDUiB0YWJsZSBvbiByZWNlbnQKPiBBV1MgYmFyZS1tZXRh
bCBpbnN0YW5jZXMgKGM2aS9jN2kpLiBBbHNvIGdpdmUgZWFjaCBkZWJ1ZyB0eXBlIGEgcHJvcGVy
IG5hbWUuCj4gCj4gU2lnbmVkLW9mZi1ieTogVWRvIFN0ZWluYmVyZyA8dWRvQGh5cGVydmlzb3Iu
b3JnPgo+IC0tLQo+ICBncnViLWNvcmUvdGVybS9uczgyNTAtc3Bjci5jIHwgMyArKy0KPiAgaW5j
bHVkZS9ncnViL2FjcGkuaCAgICAgICAgICB8IDUgKysrLS0KPiAgMiBmaWxlcyBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29y
ZS90ZXJtL25zODI1MC1zcGNyLmMgYi9ncnViLWNvcmUvdGVybS9uczgyNTAtc3Bjci5jCj4gaW5k
ZXggZDUyYjUyYzI2Li40ZWZhYWY3NjggMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL3Rlcm0vbnM4
MjUwLXNwY3IuYwo+ICsrKyBiL2dydWItY29yZS90ZXJtL25zODI1MC1zcGNyLmMKPiBAQCAtMzgs
NyArMzgsOCBAQCBncnViX25zODI1MF9zcGNyX2luaXQgKHZvaWQpCj4gICAgICBncnViX2Rwcmlu
dGYgKCJzZXJpYWwiLCAiU1BDUiB0YWJsZSByZXZpc2lvbiAlZCA8IDIsIGNvbnRpbnVpbmcgYW55
d2F5XG4iLAo+ICAJCSAgKGludCkgc3Bjci0+aGRyLnJldmlzaW9uKTsKPiAgICBpZiAoc3Bjci0+
aW50Zl90eXBlICE9IEdSVUJfQUNQSV9TUENSX0lOVEZfVFlQRV8xNjU1MCAmJgo+IC0gICAgICBz
cGNyLT5pbnRmX3R5cGUgIT0gR1JVQl9BQ1BJX1NQQ1JfSU5URl9UWVBFXzE2NTUwWCkKPiArICAg
ICAgc3Bjci0+aW50Zl90eXBlICE9IEdSVUJfQUNQSV9TUENSX0lOVEZfVFlQRV8xNjU1MF9EQkdQ
ICYmCj4gKyAgICAgIHNwY3ItPmludGZfdHlwZSAhPSBHUlVCX0FDUElfU1BDUl9JTlRGX1RZUEVf
MTY1NTBfREJHMikKPiAgICAgIHJldHVybiBOVUxMOwo+ICAgIC8qIEZvciBub3csIHdlIG9ubHkg
c3VwcG9ydCBieXRlIGFjY2Vzc2VzLiAqLwo+ICAgIGlmIChzcGNyLT5iYXNlX2FkZHIuYWNjZXNz
X3NpemUgIT0gR1JVQl9BQ1BJX0dFTkFERFJfU0laRV9CWVRFICYmCj4gZGlmZiAtLWdpdCBhL2lu
Y2x1ZGUvZ3J1Yi9hY3BpLmggYi9pbmNsdWRlL2dydWIvYWNwaS5oCj4gaW5kZXggZjI4NjJkYTc0
Li4xMDQ2ZjIyZDcgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2FjcGkuaAo+ICsrKyBiL2lu
Y2x1ZGUvZ3J1Yi9hY3BpLmgKPiBAQCAtMjAwLDggKzIwMCw5IEBAIHN0cnVjdCBncnViX2FjcGlf
Z2VuYWRkciB7Cj4gIHN0cnVjdCBncnViX2FjcGlfc3BjciB7Cj4gICAgc3RydWN0IGdydWJfYWNw
aV90YWJsZV9oZWFkZXIgaGRyOwo+ICAgIGdydWJfdWludDhfdCBpbnRmX3R5cGU7Cj4gLSNkZWZp
bmUgR1JVQl9BQ1BJX1NQQ1JfSU5URl9UWVBFXzE2NTUwICAweDAwCj4gLSNkZWZpbmUgR1JVQl9B
Q1BJX1NQQ1JfSU5URl9UWVBFXzE2NTUwWCAweDAxCj4gKyNkZWZpbmUgR1JVQl9BQ1BJX1NQQ1Jf
SU5URl9UWVBFXzE2NTUwICAgICAgMHgwMAo+ICsjZGVmaW5lIEdSVUJfQUNQSV9TUENSX0lOVEZf
VFlQRV8xNjU1MF9EQkdQIDB4MDEKPiArI2RlZmluZSBHUlVCX0FDUElfU1BDUl9JTlRGX1RZUEVf
MTY1NTBfREJHMiAweDEyCj4gICAgZ3J1Yl91aW50OF90IHJlc2VydmVkXzBbM107Cj4gICAgc3Ry
dWN0IGdydWJfYWNwaV9nZW5hZGRyIGJhc2VfYWRkcjsKPiAgICBncnViX3VpbnQ4X3QgaW50ZXJy
dXB0X3R5cGU7CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
