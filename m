Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AF915C3ABA5
	for <grub-devel@archiver.kernel.org>; Fri,  2 May 2025 04:08:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAhgy-0008Pj-90; Fri, 02 May 2025 00:08:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uAhgw-0008PS-1f
 for grub-devel@gnu.org; Fri, 02 May 2025 00:08:02 -0400
Received: from mail-yb1-xb34.google.com ([2607:f8b0:4864:20::b34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uAhgt-0004PS-I9
 for grub-devel@gnu.org; Fri, 02 May 2025 00:08:01 -0400
Received: by mail-yb1-xb34.google.com with SMTP id
 3f1490d57ef6-e732386e4b7so1546075276.1
 for <grub-devel@gnu.org>; Thu, 01 May 2025 21:07:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1746158878;
 x=1746763678; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=7L/088OvDCc9L8OLWyE7FnLkplyvT7MWHvut3TCYrfY=;
 b=mqHZ5FGkYVsc9wonsGE4GELZQCPvaS3ZJftX5lcNq8qNWqhVXydeAwjn0nyvMdaItC
 9cFILPk9MvIodPxBqZp9ZUvT/1iz4ZQjZTvvSv9ZavyvukULfurNxFr9cXjnvoorF3OV
 eT0r6f6JiuvZef0zq3Xyg0gVMVVgS2wTPQr7h3AHnyTGYfE1tXFdDVKxEBUQFTmfACKx
 x4kJ0qIr6xE0gQxzOaEJXrPjyVYOnBcNcVQYw7d4uNXJaOagDKJ56XBG0pWksG/tMMet
 EsKu5mDAq7YqMOYuf4u4/fGwD9uCP1wJEHP8w75yVkOdWM+Q6AiFMBx8xjs/d9uojR8O
 dN2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746158878; x=1746763678;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=7L/088OvDCc9L8OLWyE7FnLkplyvT7MWHvut3TCYrfY=;
 b=K5xTqtuqzvWV3zKHAncou6TuSP4XjZjUZT8t8JDWm5h1l6IxInYaDJB78sQGlh/QBL
 j6VBZoI6vshRZvqJUGBkFPh59lWrElx83Oh5pkKkVf7HEdcEDxhHAQu3y60ytIXpjJbx
 ikQerItBQO5+OuPnrUgMGp/7ddoYtnRJncIx+/U/5nRXwaeq7f1ciAyqJlc6Ik60zvIs
 h2INxCWgGro8sW/GHzIdmgVYcnUCSW9UeU0GTKGrVqaSDhbcLhsPB7eGKk9DUkYsoy74
 TRX/4urnfSrIHr0MCfyzi/lgvCXzzSHGTWtlEBIcLRZlJBZQZK1HjL5anz+AAFVfisl7
 MT4w==
X-Gm-Message-State: AOJu0Yy6YI3mb4SIEmQ/jS4GM7NH79p7ZwD4EdYN66AabbYP2Vs8PE2d
 jHT17LbOxeJC2zVcPOKX4lTmY0Y+e3Io6lAKecJO24CCRL05Gv3kDcg8TnnbcA==
X-Gm-Gg: ASbGnctIsH9VNfUXwNDnM2uWeBGmuryb+Zfc2jomtxDG9qGyFCUVVb35wkUSK7a0Lfu
 gnrbxc8Ix6NnOgI9wPNDDkb//ZnOkyilmMqhirqZXu5GaQDw0/VGa6osdGsqVb+V4oYndcxHmrQ
 SlCL5o79l/ho/i84MNWDSd3aOT5wqUFxj6lX5KZxLzTHAus8RqcxSPtO3h2v/JSLbh7oeMymRzj
 YKeRrCU1XK3Mq+xsrRKah5tZx8uJUaAejKXL58JIjN0rqEwSqBLkZCYOJTn/PFtr90esHHFASry
 g5cMy0q+T5vW53p623t+keEusOukvjOFZRxdXL+y5qannW3ZQLKmQzfjfRXi
X-Google-Smtp-Source: AGHT+IHb6zqwOCBjKf8Glf5UNx0Q0iF2PwojlFCYhQagOSgYbWYft6xmAOxyLS+hbqLrhK/XgJW9xw==
X-Received: by 2002:a05:6902:1448:b0:e75:61dd:d709 with SMTP id
 3f1490d57ef6-e756562a4f1mr1883690276.46.1746158877946; 
 Thu, 01 May 2025 21:07:57 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 3f1490d57ef6-e755e7a897asm458126276.38.2025.05.01.21.07.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 01 May 2025 21:07:57 -0700 (PDT)
Date: Thu, 1 May 2025 23:07:50 -0500
From: Glenn Washburn <development@efficientek.com>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, b@horn.uk,
 dkiper@net-space.pl, phcoder@gmail.com, mlewando@redhat.com,
 andreas.klauer@metamorpher.de, eric.valette@gmail.com, fzielcke@z-51.de,
 mate.kukri@canonical.com
Subject: Re: [PATCH v3] fs/ntfs: Correct NULL Deref / Possible Infinite Loop
Message-ID: <20250501230750.6e9f02d3@crass-HP-ZBook-15-G2>
In-Reply-To: <CA+04=DZuSAO2dFpMBcrWqBKF4=Nj1VRiai64jN=9+D8jODAYTQ@mail.gmail.com>
References: <20250320232800.4395-1-adhamilt@gmail.com>
 <20250501175048.736e7bff@crass-HP-ZBook-15-G2>
 <CA+04=DZuSAO2dFpMBcrWqBKF4=Nj1VRiai64jN=9+D8jODAYTQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::b34;
 envelope-from=development@efficientek.com; helo=mail-yb1-xb34.google.com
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

T24gVGh1LCAxIE1heSAyMDI1IDE5OjI0OjMzIC0wNTAwCkFuZHJldyBIYW1pbHRvbiA8YWRoYW1p
bHRAZ21haWwuY29tPiB3cm90ZToKCj4gSGkgR2xlbm4sCj4gCj4gVGhpcyBwYXRjaCB3YXMgZm9j
dXNlZCBvbiB0aGUgbW9zdCBzZXJpb3VzIGlzc3VlIGJlaW5nIHNlZW4gYnkgcGVvcGxlIHdoZXJl
Cj4gR1JVQiBtaWdodCBoYW5nIGR1cmluZyBzdGFydHVwIGFuZCBncnViLW1vdW50IG1heSBjcmFz
aC4KPiAKPiBUaGVyZSBhcmUgcmVtYWluaW5nIGlzc3VlcyBpbiBOVEZTLCBJIHNhdyB0aGUgc2Ft
ZSBmYWlsdXJlcyB5b3UgYXJlIHNlZWluZwo+IGZyb20gdGhlIGZpbGVzeXN0ZW0gdGVzdHMuCj4g
Cj4gSSBoYXZlIGJlZW4gd29ya2luZyBvbiBmaXhpbmcgdGhlIHJlc3Qgb2YgdGhlIGdydWItZnN0
ZXN0IGZhaWx1cmVzLCBidXQgaXQKPiBoYXMgdHVybmVkIG91dCB0byBiZSBxdWl0ZSBpbnZvbHZl
ZCBzbyBpdCdzIHRha2luZyBzb21lIHRpbWUuICBUaGVyZSBhcmUKPiBzb21lIGlzc3VlcyBpbiB0
aGUgdmFsaWRhdGVfYXR0cmlidXRlIGZ1bmN0aW9uIChsaWtlIHRoZSBydW4gc2l6ZQo+IGNhbGN1
bGF0aW9uIHNlZW1zIHdyb25nKSBhbmQgYWxzbyBob3cgdmFsaWRhdGVfYXR0cmlidXRlIGlzIHVz
ZWQgaW4gc29tZQo+IHBsYWNlcyAoSSB0aGluayBpdCdzIGJlaW5nIG1peGVkIGJldHdlZW4gYXR0
cmlidXRlcyBhbmQgYXR0cmlidXRlLWxpc3RzKS4KPiBJdCBpcyBjb21wbGljYXRlZCBieSB0cnlp
bmcgdG8gZml4IHRoZSByZWdyZXNzaW9uIHdoaWxlIGFsc28gdHJ5aW5nIHRvCj4gYXZvaWQgcmVp
bnRyb2R1Y2luZyB0aGUgZnV6emluZyBpZGVudGlmaWVkIGlzc3VlcyB0aGF0IHdlcmUgYmVpbmcg
Zml4ZWQKPiBvcmlnaW5hbGx5Lgo+IAo+IEknbSBzdGlsbCB3b3JraW5nIGF0IGl0LCBhbmQgaW50
ZW5kIHRvIHN1Ym1pdCBhIG5ldyBwYXRjaCB3aGVuIEkgaGF2ZSBpdC4KPiBTb3JyeSBmb3IgdGhl
IHNsb3duZXNzLCBpdCdzIHNvbWV0aGluZyBJIHRyeSB0byBkbyB3aGVuZXZlciBJIGhhdmUgc29t
ZQo+IGZyZWUgdGltZS4gIElmIGFueW9uZSBpcyBhbiBOVEZTIGV4cGVydCBJJ2QgYmUgbW9yZSB0
aGFuIGhhcHB5IHRvIGhhbmQgaXQKPiBvZmYgOykKClRoYW5rcyBmb3IgdGhlIGNsYXJpZmljYXRp
b24uIE15IGVtYWlsIHdhcyBzZW5kIHRvIHJhaXNlIGF3YXJlbmVzcywgYXMKSSBoYWRuJ3Qgc2Vl
biB0aGlzIGlzc3VlIGJlaW5nIGRpc2N1c3NlZCBvbiB0aGUgbGlzdC4gR2xhZCB0byBrbm93IHRo
YXQKdGhpcyBpc3N1ZSBpcyBrbm93biBhbmQgYmVpbmcgd29ya2VkIG9uLiBNdWNoIGFwcHJlY2lh
dGVkLCBjYXJyeSBvbi4KCkdsZW5uCgo+IAo+IAo+IFRoYW5rcywKPiBBbmRyZXdrZXJuZWwvcHJp
bnRrL3ByaW50ay5jCj4gCj4gT24gVGh1LCBNYXkgMSwgMjAyNSBhdCA1OjUw4oCvUE0gR2xlbm4g
V2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KPiB3cm90ZToKPiAKPiA+IE9u
IFRodSwgMjAgTWFyIDIwMjUgMTg6Mjg6MDAgLTA1MDAKPiA+IEFuZHJldyBIYW1pbHRvbiA8YWRo
YW1pbHRAZ21haWwuY29tPiB3cm90ZToKPiA+Cj4gPiA+IEEgcmVncmVzc2lvbiB3YXMgaW50cm9k
dWNlZCByZWNlbnRseSBhcyBhIHBhcnQgb2YgdGhlIHNlcmllcyBvZgo+ID4gPiBmaWxlc3lzdGVt
IHJlbGF0ZWQgcGF0Y2hlcyB0byBhZGRyZXNzIHNvbWUgQ1ZFcyBmb3VuZCBpbiBHUlVCLgo+ID4g
Pgo+ID4gPiBUaGlzIGlzc3VlIG1heSBjYXVzZSBlaXRoZXIgYW4gaW5maW5pdGUgbG9vcCBhdCBz
dGFydHVwIHdoZW4KPiA+ID4gYWNjZXNzaW5nIGNlcnRhaW4gdmFsaWQgTlRGUyBmaWxlIHN5c3Rl
bXMsIG9yIG1heSBjYXVzZSBhIGNyYXNoCj4gPiA+IGR1ZSB0byBhIE5VTEwgcG9pbnRlciBkZWZl
cmVuY2Ugb24gc3lzdGVtcyB3aGVyZSAiTlVMTCIgYWRkcmVzcwo+ID4gPiBpcyBpbnZhbGlkIChz
dWNoIGFzIG1heSBoYXBwZW4gd2hlbiBjYWxsaW5nIGdydWItbW91bnQgZnJvbQo+ID4gPiB0aGUg
b3BlcmF0aW5nIHN5c3RlbSBsZXZlbCkuCj4gPiA+Cj4gPiA+IENvcnJlY3QgdGhpcyBpc3N1ZSBi
eSBjaGVja2luZyB0aGF0IGF0LT5hdHRyX2N1ciBpcyB3aXRoaW4gYm91bmRzCj4gPiA+IGluc2lk
ZSBmaW5kX2F0dHIuCj4gPiA+Cj4gPiA+IEZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcv
YnVncy8/NjY4NTUKPiA+Cj4gPiBUaGUgTlRGUyBmaWxlc3lzdGVtIHRlc3QgaXMgZmFpbGluZyBl
dmVuIHRob3VnaCB0aGlzIGNoYW5nZSBpcwo+ID4gaW5jbHVkZWQuIGdydWItZnN0ZXN0IGlzIGZh
aWxpbmcgdG8gZGV0ZWN0IHRoZSBnZW5lcmF0ZWQgTlRGUwo+ID4gZmlsZXN5c3RlbSBhcyBOVEZT
LiBUaGUgZGVidWcgbG9nIHNob3dzIHRoZXNlIGxpbmVzOgo+ID4KPiA+IGdydWItY29yZS9rZXJu
L2ZzLmM6NTY6ZnM6IERldGVjdGluZyBudGZzLi4uCj4gPiBncnViLWNvcmUvZnMvbnRmcy5jOjIx
MjpudGZzOiBzcGFyZT04MDAgbWluX3NpemU9NzMgYXR0cl9zaXplPTcyCj4gPiBncnViLWNvcmUv
a2Vybi9mcy5jOjc5OmZzOiBlcnJvcjogbm8gJElOREVYX1JPT1QuCj4gPiBncnViLWNvcmUva2Vy
bi9mcy5jOjgwOmZzOiBudGZzIGRldGVjdGlvbiBmYWlsZWQuCj4gPgo+ID4gQmFzZWQgb24gd2hl
cmUgdGhpcyBlcnJvciBtZXNzYWdlIGlzIGdlbmVyYXRlZCwgaXQgbG9va3MgbGlrZSB0aGUgaXNz
dWUKPiA+IGlzIGluIGZpbmRfYXR0cigpLiBTbyB0aGlzIGNoYW5nZSBsb29rcyBsaWtlIGEgcGFy
dGlhbCBmaXguCj4gPgo+ID4gR2xlbm4KPiA+Cj4gPiA+IENvLWF1dGhvcmVkLWJ5OiBCIEhvcm4g
PGJAaG9ybi51az4KPiA+ID4gQ28tYXV0aG9yZWQtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1p
bHRAZ21haWwuY29tPgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4KPiA+ID4gLS0tCj4gPiA+IFYyIC0+IFYzOiBDaGFuZ2VkIE5VTEwgY2hl
Y2sgdG8gPj0gYXQtPm1mdC0+YnVmCj4gPiA+Cj4gPiA+ICBncnViLWNvcmUvZnMvbnRmcy5jIHwg
MyArKy0KPiA+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24o
LSkKPiA+ID4KPiA+ID4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9udGZzLmMgYi9ncnViLWNv
cmUvZnMvbnRmcy5jCj4gPiA+IGluZGV4IDk2MDgzM2EzNC4uNzY3YjkzYzIxIDEwMDY0NAo+ID4g
PiAtLS0gYS9ncnViLWNvcmUvZnMvbnRmcy5jCj4gPiA+ICsrKyBiL2dydWItY29yZS9mcy9udGZz
LmMKPiA+ID4gQEAgLTM4Nyw3ICszODcsOCBAQCBmaW5kX2F0dHIgKHN0cnVjdCBncnViX250ZnNf
YXR0ciAqYXQsIGdydWJfdWludDhfdAo+ID4gYXR0cikKPiA+ID4gICAgICB9Cj4gPiA+ICAgIGF0
LT5hdHRyX2N1ciA9IGF0LT5hdHRyX254dDsKPiA+ID4gICAgbWZ0X2VuZCA9IGF0LT5tZnQtPmJ1
ZiArIChhdC0+bWZ0LT5kYXRhLT5tZnRfc2l6ZSA8PAo+ID4gR1JVQl9OVEZTX0JMS19TSFIpOwo+
ID4gPiAtICB3aGlsZSAoYXQtPmF0dHJfY3VyIDwgbWZ0X2VuZCAmJiAqYXQtPmF0dHJfY3VyICE9
IDB4RkYpCj4gPiA+ICsgIHdoaWxlIChhdC0+YXR0cl9jdXIgPj0gYXQtPm1mdC0+YnVmICYmIGF0
LT5hdHRyX2N1ciA8IG1mdF9lbmQKPiA+ID4gKyAgICAgICAgICYmICphdC0+YXR0cl9jdXIgIT0g
MHhGRikKPiA+ID4gICAgICB7Cj4gPiA+ICAgICAgICBhdC0+YXR0cl9ueHQgPSBuZXh0X2F0dHJp
YnV0ZSAoYXQtPmF0dHJfY3VyLCBhdC0+ZW5kKTsKPiA+ID4gICAgICAgIGlmICgqYXQtPmF0dHJf
Y3VyID09IEdSVUJfTlRGU19BVF9BVFRSSUJVVEVfTElTVCkKPiA+CgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
