Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71EA2C7115C
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 07:06:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUKCe-0004jW-72; Wed, 25 Jun 2025 03:05:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUKCK-0004hX-PS
 for grub-devel@gnu.org; Wed, 25 Jun 2025 03:05:39 -0400
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUKCH-0004tS-HA
 for grub-devel@gnu.org; Wed, 25 Jun 2025 03:05:32 -0400
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-408e0986303so4108464b6e.2
 for <grub-devel@gnu.org>; Wed, 25 Jun 2025 00:05:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750835126; x=1751439926; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=fgDoP4st51ilQFJn+g9JF3Vwl7Gz8xLS3IS1LtOwrCc=;
 b=cUTI0Zv//zAj6yPjWjeBX/n+B5OwAC6V7o5NQcUnYUZB4sG/VS/oJ5JKTvqq89BT36
 rztYmYjb+d5XzCGmcBsBKxGuV51YSVYGITDTZdrIGZEpVtqBkKUGyK7MMLS6HrH1j5DF
 4mhrY3p7ApdyaNaGw/K9DYLHEtGetgsyOTAZY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750835126; x=1751439926;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=fgDoP4st51ilQFJn+g9JF3Vwl7Gz8xLS3IS1LtOwrCc=;
 b=bBVLDvWotBc90fR/Nz1L4NlOlFFxfdZ3eCSP8hQSVhpv3n/enxeVezaxnmL6l8ZsqX
 kVEw9E1JywKnCpkrrmnlp1IyVFSqx5p2Kt6t7voqRxH/3SVWll1QmmtmXH3EGBXmauRb
 BiQKuj4jYD05UdWR4sUmgC7vaNM32QmMd+o7UbQ/OrpP0sCW219wAnxEF/19v+qiyoth
 BZbBbGQo2BizYrNZw+p0BbQuJa85TfC3frdbMSFQD8P90kwQ5gwqPCHbSQXsEI2ALMtC
 TIkNdrWU25X2FPe73VaQoGCQPNsz4peI8rKX810/zRyGT/qz0YFi15IcdivSNGi0rOEC
 UJgg==
X-Gm-Message-State: AOJu0YyxOu3H5SDAbwtyeYo4FHKnMXRWVBgVPDduT+gN+bSSeIpAFYHj
 SYaWeMFM2GseRU7VzgKHTW+1JM7oaDl3jG4ZxkoyBc7wYBbA752ZXCJqzfvVBu/K3F6GuiV5tH5
 s2GRihmahVmfFIAM6978Cs6u5MEbEqG8VlahSuo49tD4DhHx2ZG6zfYQ=
X-Gm-Gg: ASbGncsOBUQQsAuRz5g0iivaeDhJigguWLmXM6Y3c0ITI0UkHumxyEcu06tnG6iO/UM
 F+nWPb+M44z5MjLbWv6pEtyf8r2bICWcKeS9gwWsCY2IlQgZabfSFxDVjhA3ivKOb9HDzZXHO2O
 6q0yI7vpUQqB5+1w0qchgFhZW4MZ2VCsyfpPLvmlrdEGNTQ5nq8cI=
X-Google-Smtp-Source: AGHT+IG8qTOZp42yWrZ2qn/6jLZ0WWgTNAE5vB6nRCk+9xilYzbD561IZT100daE791sQGPTKjpAPmQvDB+wbAyajbI=
X-Received: by 2002:a05:6870:bb08:b0:29e:65ed:5c70 with SMTP id
 586e51a60fabf-2efb2965725mr1391726fac.30.1750835126131; Wed, 25 Jun 2025
 00:05:26 -0700 (PDT)
MIME-Version: 1.0
References: <20250624080116.192089-1-frediano.ziglio@cloud.com>
 <20250624154815.ct5yrcfm74c6more@tomti.i.net-space.pl>
In-Reply-To: <20250624154815.ct5yrcfm74c6more@tomti.i.net-space.pl>
Date: Wed, 25 Jun 2025 08:05:10 +0100
X-Gm-Features: AX0GCFsXoaAbeazk6nIm2TYXrnWdaoJ-l_mkiNwkDzs2aaq7QRoIlRGHLjCUduQ
Message-ID: <CACHz=ZiU39a4g4OcC5bjnW4o1e4c-DAwZLinmVduZyPz5XF4LA@mail.gmail.com>
Subject: Re: [PATCH v2] loader/efi/linux: Correctly terminate LoadOptions field
To: Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::229;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-oi1-x229.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdW4gMjQsIDIwMjUgYXQgNDo0OOKAr1BNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4KPiBPbiBUdWUsIEp1biAyNCwgMjAyNSBhdCAwOTowMToxNEFN
ICswMTAwLCBGcmVkaWFubyBaaWdsaW8gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBJZiBhIHNp
bXBsZSBzdHJpbmcgZm9yIGFyZ3VtZW50cyBhcmUgcGFzc2VkIGl0IHNob3VsZCBiZSBOVUwKPiA+
IHRlcm1pbmF0ZWQuIFRoaXMgaXMgdHJ1ZSBmb3Igb3RoZXIgY29kZSBidXQgbm90IGZvciAibGlu
dXgiCj4gPiBjb21tYW5kLgo+ID4gU2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVk
aWFuby56aWdsaW9AY2xvdWQuY29tPgo+ID4gLS0tCj4gPiBDaGFuZ2VzIHNpbmNlIHYxCj4gPiAt
IHJlbW92ZSB1c2VsZXNzIGFzc2lnbm1lbnQuCj4gPiAtLS0KPiA+ICBncnViLWNvcmUvbG9hZGVy
L2VmaS9saW51eC5jIHwgMTMgKysrKysrKy0tLS0tLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA3IGlu
c2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCj4gPgo+ID4gZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCj4gPiBp
bmRleCA3OGVhMDdjYTguLjBjMTRmNmQ4ZiAxMDA2NDQKPiA+IC0tLSBhL2dydWItY29yZS9sb2Fk
ZXIvZWZpL2xpbnV4LmMKPiA+ICsrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiA+
IEBAIC0xOTAsNyArMTkwLDcgQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdlIChncnVi
X2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQo+ID4gICAgZ3J1Yl9l
ZmlfYm9vdF9zZXJ2aWNlc190ICpiOwo+ID4gICAgZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVzOwo+
ID4gICAgZ3J1Yl9lZmlfbG9hZGVkX2ltYWdlX3QgKmxvYWRlZF9pbWFnZTsKPiA+IC0gIGludCBs
ZW47Cj4gPiArICBncnViX3NpemVfdCBsZW47Cj4KPiBJcyBpdCByZWFsbHkgbmVlZD8gSWYgeWVz
IHRoaXMgY2hhbmdlIHNob3VsZCBiZSBleHBsYWluZWQgaW4KPiB0aGUgY29tbWl0IG1lc3NhZ2Uu
Cj4KCkFkZGVkIGEgY29tbWl0IGV4cGxhaW5pbmcgd2h5IHRoaXMgd2FzIGNoYW5nZWQuCgo+ID4g
ICAgbWVtcGF0aCA9IGdydWJfbWFsbG9jICgyICogc2l6ZW9mIChncnViX2VmaV9tZW1vcnlfbWFw
cGVkX2RldmljZV9wYXRoX3QpKTsKPiA+ICAgIGlmICghbWVtcGF0aCkKPiA+IEBAIC0yMjMsMTYg
KzIyMywxNyBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFk
ZHIsIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCj4gPiAgICAgICAgZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfQkFEX0ZJUk1XQVJFLCAibWlzc2luZyBsb2FkZWRfaW1hZ2UgcHJvdG8iKTsKPiA+
ICAgICAgICBnb3RvIHVubG9hZDsKPiA+ICAgICAgfQo+ID4gLSAgbG9hZGVkX2ltYWdlLT5sb2Fk
X29wdGlvbnNfc2l6ZSA9IGxlbiA9Cj4gPiAtICAgIChncnViX3N0cmxlbiAoYXJncykgKyAxKSAq
IHNpemVvZiAoZ3J1Yl9lZmlfY2hhcjE2X3QpOwo+ID4gKyAgbGVuID0gKGdydWJfc3RybGVuIChh
cmdzKSArIDEpICogc2l6ZW9mIChncnViX2VmaV9jaGFyMTZfdCk7Cj4gPiAgICBsb2FkZWRfaW1h
Z2UtPmxvYWRfb3B0aW9ucyA9Cj4gPiAgICAgIGdydWJfZWZpX2FsbG9jYXRlX2FueV9wYWdlcyAo
R1JVQl9FRklfQllURVNfVE9fUEFHRVMgKGxlbikpOwo+ID4gICAgaWYgKCFsb2FkZWRfaW1hZ2Ut
PmxvYWRfb3B0aW9ucykKPiA+ICAgICAgcmV0dXJuIGdydWJfZXJybm87Cj4gPgo+ID4gLSAgbG9h
ZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9Cj4gPiAtICAgIDIgKiBncnViX3V0ZjhfdG9f
dXRmMTYgKGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zLCBsZW4sCj4gPiAtICAgICAgICAgICAg
ICAgICAgICAgICAgIChncnViX3VpbnQ4X3QgKikgYXJncywgbGVuLCBOVUxMKTsKPiA+ICsgIGxl
biA9IGdydWJfdXRmOF90b191dGYxNiAobG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMsIGxlbiwK
PiA+ICsgICAgICAgICAgICAgICAgICAgICAgICAgKGdydWJfdWludDhfdCAqKSBhcmdzLCAoZ3J1
Yl9zaXplX3QpIC0xLCBOVUxMKTsKPiA+ICsgIC8qIE5VTCB0ZXJtaW5hdGUgKi8KPiA+ICsgICgo
Z3J1Yl9lZmlfY2hhcjE2X3QqKWxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zKVtsZW4rK10gPSAw
Owo+Cj4gSW5jb3JyZWN0bHkgZm9ybWF0dGVkIGNhc3QuLi4KPgo+ICgoZ3J1Yl9lZmlfY2hhcjE2
X3QgKikgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMpW2xlbisrXSA9IDA7Cj4KCkRvbmUuCgo+
ID4gKyAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnNfc2l6ZSA9IGxlbiAqIHNpemVvZiAoZ3J1
Yl9lZmlfY2hhcjE2X3QpOwo+Cj4gSW4gZ2VuZXJhbCBJIGFtIG5vdCBoYXBweSB3aXRoIHRoZSBj
b2RlIHNodWZmbGluZyB3aGljaCB5b3UgYXJlIGRvaW5nIGluCj4gdGhpcyBwYXRjaC4gWW91IGhh
dmUgdHdvIG9wdGlvbnMgaGVyZTogeW91IHNob3VsZCBleHBsYWluIGluIHRoZSBjb21taXQKPiBt
ZXNzYWdlIHdoeSB0aGUgc2h1ZmZsaW5nIGlzIG5lZWRlZCBvciBzcGxpdCBwYXRjaCBpbnRvIHR3
byBhbmQgZG8KPiByZXF1aXJlZCBzaHVmZmxpbmcsIHdpdGggcHJvcGVyIGNvbW1pdCBtZXNzYWdl
LCBpbiB0aGUgZmlyc3Qgb25lIGFuZCBhZGQKPiBOVUwgdGVybWluYXRvciBpbiB0aGUgc2Vjb25k
Lgo+CgpJIHNwbGl0IHRoZSB2YXJpb3VzIGNoYW5nZXMsIHNlZSB2MyBzZXJpZXMuCgo+IERhbmll
bAoKRnJlZGlhbm8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
