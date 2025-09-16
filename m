Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B5918CAC599
	for <grub-devel@archiver.kernel.org>; Tue, 16 Sep 2025 12:07:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyUSP-0007Sz-UY; Tue, 16 Sep 2025 08:06:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uyUSK-0007Sf-OF
 for grub-devel@gnu.org; Tue, 16 Sep 2025 08:06:45 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uyUSB-0006NN-0D
 for grub-devel@gnu.org; Tue, 16 Sep 2025 08:06:40 -0400
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-b0415e03e25so682814466b.0
 for <grub-devel@gnu.org>; Tue, 16 Sep 2025 05:06:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1758024389; x=1758629189; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RpBO1O5BMbragaEeB8qJor4BaImiCWctS6xzrItTrIc=;
 b=egthvC0gSrfmyEnf0CmmZ7dnHgbE24friGhMH8QgdIEG+xTbsUvIPopUeHmcbmVLJP
 YpUxj5ad0cZaA69vyokrlm6gDauvtPNSUszMyHJNDyrJriEqRqdRdRtqNCC8QdW0/UCv
 K3fWbAuPdqvTFMlH66Ge2XvMTDxrhJIrfpG7cIz+aMKX98TaPIWQn40ezbWFbhpzP7Uy
 d5pTgt8Ehr6xECjmO9ivG/kMDuW2DZI3sL8+mYv1RXdji14nGM0srsg2n3zLBcuIqqDr
 Ue2oyw/wbCgfzpFw9thxbgAGO3aCyYqyeT5BAfdQOBOrRcG7X5e0BsXzlHk5sRhFDjIm
 xksA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758024389; x=1758629189;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RpBO1O5BMbragaEeB8qJor4BaImiCWctS6xzrItTrIc=;
 b=uuQ74m0C7PnoZ4svznf1+raqOOD/cBs4cUP2R6ctt0ZbaeQj/XEDAllpNEambuEq1q
 xn7vMGd4Uzdv+KHmduL5TvzFp8HS78eWl6ovT6TRLwOmslyoO5vc0MEuS+u4KLMoc6nW
 sry+Iwnk8n9SLjgVvn2RTx4HKdIGd/QRMq+B+Xwhd7pfsgSrgFIrgshcth5Ypw3EIfJk
 9J+6pkmF7mhKhwk4xWKQQ1RZN8xooZYAerdm5hAgtuuRSylEA4t2k3UJC5EJ71lfjTWo
 /CbDoyuuiHTZfMIPvHmxTePERTJf8zRKQtiKYYebPhVN97kOyH031SzAIkSMNbXdkk9j
 m/yA==
X-Gm-Message-State: AOJu0Yw4Gt1haI5AQrqRqsKcoMsFlc2GCTPG8hJ6ZG00SXEp7uUjxrqp
 CKzHFw580nLxu8mpybxlvhXFOZOF3uUIeqd05+pUYse9DqVY4miX4AM8/pHmIHu1gt4/RhLYyNc
 1lbNy3COiD7FslnqV8pZ7cEuWmwa6P0A=
X-Gm-Gg: ASbGncv6PZr+cOsdshOTkEp/g2J3czUbc6i3KxQFU3EO29XBIoQ3ZSXPcxqqQR0hMMX
 /WFtGzatMxBE13icXNh0XFgt+UAdnN4PHB4fUoOdpQsla6XTfEelKEVJ67FwDuG3NiQm/M/9JqI
 su2U6P2q6std62vvKZp37U1RaHnr7JK6ukUOv+q8sYBbNq7LohJhqIzlg1FVivrcZmO27xMX0TY
 2QpjUSKf5UJjWVg9SEsepOyb8LigktbULwipqc=
X-Google-Smtp-Source: AGHT+IHRQxyaV4Kgn7v3Il5kretfehTmU6cKT2pl7/wzuoF51GqLHNHZsXrdN2jNGCh9sMHPF6JFecF+ujbejngCdKA=
X-Received: by 2002:a17:907:76a5:b0:b07:c90a:8ade with SMTP id
 a640c23a62f3a-b07c90acd21mr1206575366b.20.1758024388436; Tue, 16 Sep 2025
 05:06:28 -0700 (PDT)
MIME-Version: 1.0
References: <20250915090848.131937-1-mchang@suse.com>
In-Reply-To: <20250915090848.131937-1-mchang@suse.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Tue, 16 Sep 2025 08:05:51 -0400
X-Gm-Features: AS18NWBWR0bd6FMJotjwQcOC1ha7bUEDuNlcLtmqql7CeBznyiQjfT87hraqT0g
Message-ID: <CAEg-Je8Xreyx9XyvQVki7Lcd=3eSAOmKRFpHcgYLDHZ7JS7=4A@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] Add support for external environment block on Btrfs
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Marta Lewandowska <mlewando@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x62a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

T24gTW9uLCBTZXAgMTUsIDIwMjUgYXQgNTowOOKAr0FNIE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0Bz
dXNlLmNvbT4gd3JvdGU6Cj4KPiBUaGlzIHBhdGNoIHNlcmllcyBhZGRzIHN1cHBvcnQgZm9yIHN0
b3JpbmcgdGhlIEdSVUIgZW52aXJvbm1lbnQgYmxvY2sgaW4KPiBhIHJlc2VydmVkIGFyZWEgb2Yg
dGhlIEJ0cmZzIGhlYWRlci4gT24gY29weSBvbiB3cml0ZSBmaWxlc3lzdGVtcyBzdWNoCj4gYXMg
QnRyZnMsIHRoZSBub3JtYWwgZmlsZSBiYXNlZCBlbnZibGsgY2Fubm90IGJlIHVwZGF0ZWQgc2Fm
ZWx5IGF0Cj4gcnVudGltZSBiZWNhdXNlIGJsb2NrIGFkZHJlc3NlcyBhcmUgbm90IHN0YWJsZS4g
VGhlIHJlc2VydmVkIGFyZWEKPiBwcm92aWRlcyBhIGZpeGVkIGxvY2F0aW9uIHRoYXQgR1JVQiBj
YW4gd3JpdGUgZGlyZWN0bHksIGFsbG93aW5nCj4gY29tbWFuZHMgc3VjaCBhcyBncnViLXJlYm9v
dCBhbmQgc2F2ZWRlZmF1bHQgdG8gd29yayBvbiBCdHJmcyB2b2x1bWVzLgo+Cj4gVGhlIHNlcmll
cyBwcm9jZWVkcyBpbiBzbWFsbCBjaHVua3MgdG8ga2VlcCBlYWNoIGNoYW5nZSBidWlsZGFibGUg
YW5kCj4gZWFzaWVyIHRvIHJldmlldy4gVGhlIGZpcnN0IHBhdGNoZXMgYWRkIG5ldyBkYXRhIHN0
cnVjdHVyZXMgYW5kIGhlbHBlcnMKPiBmb3IgY3JlYXRpbmcsIG9wZW5pbmcsIGFuZCB3cml0aW5n
IGFuIGVudmlyb25tZW50IGJsb2NrIGluIHRoZSByZXNlcnZlZAo+IGFyZWEuIExhdGVyIHBhdGNo
ZXMgdXBkYXRlIHNldF92YXJpYWJsZXMsIHVuc2V0X3ZhcmlhYmxlcywgYW5kCj4gbGlzdF92YXJp
YWJsZXMgc28gdGhleSBjYW4gdXNlIHRoZSBleHRlcm5hbCBibG9jayB3aGVuIGl0IGlzIHByZXNl
bnQuIEFuCj4gZW50cnkgaXMgYWRkZWQgdG8gdGhlIEJ0cmZzIGhlYWRlciB0byByZXNlcnZlIHNw
YWNlIGF0IDI1NiBLaUIgZm9yIHRoZQo+IGVudmlyb25tZW50IGJsb2NrLiBGaW5hbGx5LCBncnVi
LmNmZyBpcyBtb2RpZmllZCBzbyB0aGF0IGxvYWRfZW52IGFuZAo+IHNhdmVfZW52IHVzZSB0aGUg
ZXh0ZXJuYWwgYmxvY2sgYXV0b21hdGljYWxseSB3aGVuIGVudl9ibG9jayBpcyBkZWZpbmVkLgo+
Cj4gdjI6Cj4gLSBEZWZpbmUgRU5WX0JUUkZTX09GRlNFVCBhcyAyNTYqMTAyNAo+IC0gRG8gbm90
IGNvbmZsYXRlIHR5cGUgYW5kIHZhcmlhYmxlIGRlZmluaXRpb25zCj4gLSBBbGlnbiB0eXBlZGVm
IHdpdGggc3RydWN0IGRlY2xhcmF0aW9uIHRvIGZvbGxvdyBjb2Rpbmcgc3R5bGUKPiAtIFVzZSBi
b29sIGFzIHRoZSByZXR1cm4gdHlwZSBvZiBpc19hYnN0cmFjdGlvbigpCj4gLSBBZGQgImlmIChk
ZXYtPmRpc2sgIT0gTlVMTCkiIGNoZWNrIGluIGlzX2Fic3RyYWN0aW9uKCkKPiAtIFJlZmluZSB0
aGUgbG9vcCBsb2dpYyBpbiBpc19hYnN0cmFjdGlvbigpIHRlc3RzCj4gLSBSZW1vdmUgZXh0cmEg
aW5kZW50YXRpb24gYW5kIHJlZHVuZGFudCBsaW5lcyBpbiByZWFkX2VudmJsa19mcwo+IC0gVXNl
IG9mZl90IGFuZCBzaXplX3QgZm9yIG9mZnNldCBhbmQgc2l6ZSB2YXJpYWJsZXMsIGZpeCBzaW1p
bGFyIGNhc2VzCj4gICB0aHJvdWdob3V0Cj4gLSBVc2UgZXhwbGljaXQgY2hlY2sgIihmcCA9PSBO
VUxMKSIgaW5zdGVhZCBvZiAiKCEgZnApIiwgZml4IHNpbWlsYXIKPiAgIGNhc2VzIHRocm91Z2hv
dXQKPiAtIFVzZSBib29sIGZvciB0aGUgImZvdW5kIiBmaWVsZCBpbiB2YXJfbG9va3VwX2N0eAo+
IC0gQWRkIGRvY3VtZW50YXRpb24gZGVzY3JpYmluZyB0aGUgQnRyZnMgZW52aXJvbm1lbnQgYmxv
Y2sgYW5kIHNwZWNpYWwKPiAgIGVudmlyb25tZW50IGJsb2NrIHZhcmlhYmxlcwo+Cj4gTWljaGFl
bCBDaGFuZyAoOSk6Cj4gICB1dGlsL2dydWItZWRpdGVudjogYWRkIGJhc2ljIHN0cnVjdHVyZXMg
YW5kIHByb2JlIGNhbGwgZm9yIGV4dGVybmFsCj4gICAgIGVudmJsawo+ICAgdXRpbC9ncnViLWVk
aXRlbnY6IGFkZCBmc19lbnZibGsgb3BlbiBoZWxwZXIKPiAgIHV0aWwvZ3J1Yi1lZGl0ZW52OiBh
ZGQgZnNfZW52YmxrIHdyaXRlIGhlbHBlcgo+ICAgdXRpbC9ncnViLWVkaXRlbnY6IHdpcmUgc2V0
X3ZhcmlhYmxlcyB0byBvcHRpb25hbCBmc19lbnZibGsKPiAgIHV0aWwvZ3J1Yi1lZGl0ZW52OiB3
aXJlIHVuc2V0X3ZhcmlhYmxlcyB0byBvcHRpb25hbCBmc19lbnZibGsKPiAgIHV0aWwvZ3J1Yi1l
ZGl0ZW52OiB3aXJlIGxpc3RfdmFyaWFibGVzIHRvIG9wdGlvbmFsIGZzX2VudmJsawo+ICAgYnRy
ZnM6IGFkZCBlbnZpcm9ubWVudCBibG9jayB0byByZXNlcnZlZCBoZWFkZXIgYXJlYQo+ICAgMDBf
aGVhZGVyLmluOiB3aXJlIGdydWIuY2ZnIHRvIHVzZSBlbnZfYmxvY2sgd2hlbiBwcmVzZW50Cj4g
ICBkb2NzOiBhZGQgQnRyZnMgZW52IGJsb2NrIGFuZCBzcGVjaWFsIGVudiB2YXJzCj4KPiAgZG9j
cy9ncnViLnRleGkgICAgICAgICAgIHwgIDYwICsrKysrKwo+ICBncnViLWNvcmUvZnMvYnRyZnMu
YyAgICAgfCAgIDMgKy0KPiAgaW5jbHVkZS9ncnViL2ZzLmggICAgICAgIHwgICAyICsKPiAgdXRp
bC9ncnViLWVkaXRlbnYuYyAgICAgIHwgMzkzICsrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrLQo+ICB1dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4gfCAgMjYgKystCj4gIDUgZmls
ZXMgY2hhbmdlZCwgNDc3IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCj4KPiAtLQo+IDIu
NTEuMAo+CgpUaGUgcGF0Y2hlcyBsb29rIHJlYXNvbmFibGUgdG8gbWUgYW5kIHRoaW5ncyBzdGls
bCBzZWVtIHRvIHdvcmsuIEl0IGlzCm11Y2ggZWFzaWVyIHRvIHVuZGVyc3RhbmQgYWxsIHRoZSBw
aWVjZXMgd2l0aCB0aGlzIHNlcmllcyBicmVha291dC4gOikKClJldmlld2VkLWJ5OiBOZWFsIEdv
bXBhIDxuZ29tcGExM0BnbWFpbC5jb20+CgoKLS0gCuecn+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8
gS8gQWx3YXlzLCB0aGVyZSdzIG9ubHkgb25lIHRydXRoIQoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
