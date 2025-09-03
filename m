Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B7AAFCA1009
	for <grub-devel@archiver.kernel.org>; Wed,  3 Sep 2025 09:12:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utjWz-0001He-6Q; Wed, 03 Sep 2025 05:11:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1utjWt-0001GT-NC
 for grub-devel@gnu.org; Wed, 03 Sep 2025 05:11:47 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1utjWr-0001xZ-7c
 for grub-devel@gnu.org; Wed, 03 Sep 2025 05:11:47 -0400
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 90AC63F675
 for <grub-devel@gnu.org>; Wed,  3 Sep 2025 09:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1756890701;
 bh=JvwztE2nWYMLzz3OUotN58QavMK/eH3d16bTmOoChyk=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=YZaGEE3flXBBJwdywo6JBLRlb4AwRiFfKNMRbTICXmvQqEwK32hY3SBMwue9nBxST
 +3rS0OxTu5nnismyOp8WQOb9XR24qKb93Gb4TkHpk+4mRfpzq2RKTPxkPyaFTM4e82
 6e5dvKbDb6TMU2RlqlNf3YvBSeMOh3owDdTGvfgVD28fhD2onDfFu0y8alZCj8k00b
 Y9KU8Ln0TpZ0xevnv1zUZBhJ9iI5OHbVg70bILoQVHn34cy4vENpl8QdSup2MsXwap
 8oPOMFi7/lnyxCD2Kk2ZFQ8dKaKYS2Y0Lbqbvl4k989DgaiYCEiwpfyTKjkWx+67tZ
 rpW3IS0aFzHEA==
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-b04124943bcso247157866b.2
 for <grub-devel@gnu.org>; Wed, 03 Sep 2025 02:11:41 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756890701; x=1757495501;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JvwztE2nWYMLzz3OUotN58QavMK/eH3d16bTmOoChyk=;
 b=D/WrYAMddL/Pgm6DH7MT/eZBobgZGvP4S5mZLM0c9Wu7rDE11dSwxwOEEZPQu8bec7
 QvM+zoBYWROVKgNRSLZmMIrB6Lcni22WGmsRiN1ukxUzNWNyv1hHWxjY7NmlkTHyafeH
 2Cdov726Kk5XscX3JRaroPqb5nKYFlMBbgvqF3+g9VV+7hWDYGzC7z935HinJPa1ZTnL
 GLGst7Dda+/Iz1nb/p4V4j6uMymZtnPtZYbf6IEoaVG8PD/f/Qt+du7Qso9LWnnUdwRj
 nyCq63Y7THmbEBOPh19CWS4hOaDDiX2d90TKLOMYPqszWCNp/ROUeJUbRfm5mmPM+2Q0
 1nFA==
X-Gm-Message-State: AOJu0Ywwnmui2pRO8jAkho8jApYdmamdso3iRCeNthB+Hw8uzsekLRF8
 tRkdGQKQDhWPUMkoDvlHV6GeN9mDoyR6Sw8T01cDjrH4QkTw87LzhoODnuSin0fXjq+PHcJJeSY
 O/fd8DoOwOnCdL7fSzJ21atVQ/VmOZEUsyUMGGtVCYxgKlkNMEvt4p4FCQkRd1RqhsQaS0FDEKF
 G1pRJUfReWdXU+7ChS1U6v9p7UJv+YP1EmeUpsEEOwojuVXlyDJlIK6g==
X-Gm-Gg: ASbGncvRC93FEEn6YALvX9DNHlrzDxreIJykeVqYbkxKok8txVNrIV4gPajiOSvGtJP
 R9e2QS78x1tcs9GbEY2mkN/nSc46ZLb+nx+RxkZfxDGs19vJGo8L1Ad2+eB1aJPZiSh9CiQi+rP
 FND5gSiZk7eGT0J6H1tag=
X-Received: by 2002:a17:907:948a:b0:afe:b2be:6109 with SMTP id
 a640c23a62f3a-b01f20cc03emr1181194766b.59.1756890700985; 
 Wed, 03 Sep 2025 02:11:40 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHqrDH9y+ZT6ayiyYM3QbxKZ+hPXB3fwJ8nWE5Bn2aeIpXNxKvhUcSEZpym2co5AXnpVrezgBqGNYPs7653DeM=
X-Received: by 2002:a17:907:948a:b0:afe:b2be:6109 with SMTP id
 a640c23a62f3a-b01f20cc03emr1181192966b.59.1756890700578; Wed, 03 Sep 2025
 02:11:40 -0700 (PDT)
MIME-Version: 1.0
References: <05f4c4e7-6d2e-4c91-b7ba-80ff21b16fdd@googlemail.com>
 <b6fb1de4-1b8e-4e48-a099-67b885813d67@googlemail.com>
In-Reply-To: <b6fb1de4-1b8e-4e48-a099-67b885813d67@googlemail.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Wed, 3 Sep 2025 10:11:29 +0100
X-Gm-Features: Ac12FXx7uopAmYFU2RUfi0FiHe15eFQ7CqENew_KxdgAqGZ2Mo4Vowx_ZbIn1YM
Message-ID: <CAAfJHtpKAZYDTs6ASWUbpTQXz=uE+yzoXSgRzHFK-i_cJycBiw@mail.gmail.com>
Subject: Re: BUG: Bisection finished: Re: Cannot boot from IA32 system a 64bit
 x86_64 kernel.
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

VGhhdCBjYW5ub3QgYmUgcmV2ZXJ0ZWQgYmVjYXVzZSBpdCB3aWxsIGJyZWFrIE5YIHN1cHBvcnQu
IFlvdSBuZWVkIHRvCmZpbmQgdGhlIHJvb3QgY2F1c2UuCgpPbiBUdWUsIFNlcCAyLCAyMDI1IGF0
IDEwOjA04oCvUE0gVG9iaWFzIFBvd2Fsb3dza2kgdmlhIEdydWItZGV2ZWwKPGdydWItZGV2ZWxA
Z251Lm9yZz4gd3JvdGU6Cj4KPiBBbSAzMS4wOC4yNSB1bSAxNzoyNiBzY2hyaWViIFRvYmlhcyBQ
b3dhbG93c2tpOgo+ID4gSGksCj4gPgo+ID4gSSBqdXN0IHN0dW1ibGVkIG92ZXIgdGhpcyBlcnJv
ciBpbiBteSBhcmNoYm9vdCBwcm9qZWN0Ogo+ID4KPiA+IE91dHB1dCBmcm9tIHFlbXUgc2VyaWFs
IGNvbnNvbGU6Cj4gPgo+ID4gISEhISBJQTMyIEV4Y2VwdGlvbiBUeXBlIC0gMEUoI1BGIC0gUGFn
ZS1GYXVsdCkgIENQVSBBcGljIElEIC0KPiA+IDAwMDAwMDAwICEhISEKPiA+IEV4Y2VwdGlvbkRh
dGEgLSAwMDAwMDAwMyAgSTowIFI6MCBVOjAgVzoxIFA6MSBQSzowIFNTOjAgU0dYOjAKPiA+IEVJ
UCAgLSBCQjBFMDIwOSwgQ1MgIC0gMDAwMDAwMTAsIEVGTEFHUyAtIDAwMjEwMDQ2Cj4gPiBFQVgg
IC0gMDAwMDAwMDEsIEVDWCAtIEJCNjc4MzEwLCBFRFggLSBCRkU5RjQ2QywgRUJYIC0gMDAwMDAw
MDAKPiA+IEVTUCAgLSBCRkU5RjQ2MCwgRUJQIC0gQkZFOUY0ODgsIEVTSSAtIEJCQjIzRUUwLCBF
REkgLSAwMDAwMDBEMAo+ID4gRFMgICAtIDAwMDAwMDA4LCBFUyAgLSAwMDAwMDAwOCwgRlMgIC0g
MDAwMDAwMDgsIEdTICAtIDAwMDAwMDA4LCBTUyAtCj4gPiAwMDAwMDAwOAo+ID4gQ1IwICAtIDgw
MDEwMDMzLCBDUjIgLSBCQjBFMDcwQSwgQ1IzIC0gQkZDMDEwMDAsIENSNCAtIDAwMDAwNjYwCj4g
PiBEUjAgIC0gMDAwMDAwMDAsIERSMSAtIDAwMDAwMDAwLCBEUjIgLSAwMDAwMDAwMCwgRFIzIC0g
MDAwMDAwMDAKPiA+IERSNiAgLSBGRkZGMEZGMCwgRFI3IC0gMDAwMDA0MDAKPiA+IEdEVFIgLSBC
RjlEQzAwMCAwMDAwMDA0NywgSURUUiAtIEJGNTM4MDEwIDAwMDAwN0ZGCj4gPiBMRFRSIC0gMDAw
MDAwMDAsIFRSIC0gMDAwMDAwMDAKPiA+IEZYU0FWRV9TVEFURSAtIEJGRTlGMUEwCj4gPiAhISEh
IEZpbmQgaW1hZ2UgYmFzZWQgb24gSVAoMHhCQjBFMDIwOSkgKE5vIFBEQikKPiA+IChJbWFnZUJh
c2U9MDAwMDAwMDBCQjBDNkZFMCwgRW50cnlQb2ludD0wMDAwMDAwMEJCRkU5QTM1KSAhISEhCj4g
Pgo+ID4gSSBhbSBubyBsb25nZXIgYWJsZSB0byBzdXBwb3J0IFVFRkkgTUlYRUQgTU9ERS4KPiA+
Cj4gPiBBbnkgaWRlYSBob3cgdG8gZnVydGhlciBkZWJ1Zy4gU2VlbXMgbm90IG1hbnkgcGVvcGxl
IGRvIE1JWCBNT0RFCj4gPiBib290aW5nIGFueW1vcmUuCj4gPgo+ID4gR3J1YiBWZXJzaW9uIGlz
IHN0YW5kYXJkIEFyY2ggTGludXg6IDIuMTIucjI5Mi5nNzNkMWM5NTktMQo+ID4KPiA+IDIuMTIt
MyBmcm9tIEphbnVhcnkgZGlkbid0IHN1ZmZlciBmcm9tIHRoaXMgYnVnLgo+ID4KPiA+IFRoYW5r
cyBpbiBhZHZhbmNlLgo+ID4KPiA+IEJlc3QgcmVnYXJkcwo+ID4KPiA+IHRwb3dhCj4gPgo+IE9r
IGJpc2VjdGluZyBzaG93cyB0aGlzIGNvbW1pdCBhcyBlcnJvciBzb3VyY2U6Cj4KPiBodHRwczov
L2NnaXQuZ2l0LnNhdmFubmFoLmdudS5vcmcvY2dpdC9ncnViLmdpdC9jb21taXQvP2lkPWQ3MjIw
ODQyM2RjYWJmOWViNGEzYmNiMTdiNmIzMTg4ODM5NmJkNDkKPgo+IEJ5IHJldmVydGluZyB0aGlz
IGNvbW1pdCBvbiBsYXRlc3QgbWFzdGVyIGl0IGRvZXMgbm90IHNob3cgdGhlIGFib3ZlCj4gZXJy
b3IgYW5kIGl0IGJvb3RzIGFnYWluLgo+Cj4gQmVzdCByZWdhcmRzCj4KPiB0cG93YQo+Cj4gLS0K
PiBUb2JpYXMgUG93YWxvd3NraQo+IEFyY2ggTGludXggRGV2ZWxvcGVyICh0cG93YSkKPiBodHRw
czovL3d3dy5hcmNobGludXgub3JnCj4gdHBvd2FAYXJjaGxpbnV4Lm9yZwo+Cj4gQXJjaGJvb3Qg
RGV2ZWxvcGVyCj4gaHR0cHM6Ly9hcmNoYm9vdC5jb20KPgo+IFN0LiBNYXJ0aW4tQXBvdGhla2UK
PiBIZXJ6b2ctR2VvcmctU3RyLiAyNQo+IDg5NDE1IExhdWluZ2VuCj4gaHR0cHM6Ly93d3cuc3Qt
bWFydGluLWFwby5kZQo+IGluZm9Ac3QtbWFydGluLWFwby5kZQo+Cj4KPiBfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBs
aXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
