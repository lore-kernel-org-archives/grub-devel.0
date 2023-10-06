Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A0B6E92FEB
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 06:24:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoeFE-0003zP-PR; Fri, 06 Oct 2023 02:23:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qoeF4-0003g7-VS
 for grub-devel@gnu.org; Fri, 06 Oct 2023 02:23:19 -0400
Received: from mail-vs1-xe32.google.com ([2607:f8b0:4864:20::e32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qoeF2-0003Uu-5i
 for grub-devel@gnu.org; Fri, 06 Oct 2023 02:23:18 -0400
Received: by mail-vs1-xe32.google.com with SMTP id
 ada2fe7eead31-45260b91a29so793443137.2
 for <grub-devel@gnu.org>; Thu, 05 Oct 2023 23:23:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696573395;
 x=1697178195; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Rp4P4BYDgxtyL6NrigRjZHej2/WJpUP0b+sFRGl1JjY=;
 b=Nqs2+vHbqpMMMP0DpXoxzmjpN5EYhbbR9TxwE90W+HXFX6dts+RloCaFtIB1wr2ByS
 6ncNsoNr+zM4vYiFZz9mcHPfhxDeVIIZL+L207V5AubdAe/5hUrjfY/y5RsKHmiYmx5A
 9HbR3AcIT8exPUSXHTVpLGBKV3mh/kzbmUL4E/zM8w0d8Vq657KUlx4ticaqdlJ8InRM
 dLKQZzoklbj2gRA5bukkRr5EsQbdJYRzKNjE1y8ChjpfjrfDInUahnEPohMvR5Dw/MNO
 R++2eXkGJqoj4C3gtDm4g7rAEFMlSu5BsHWY5hJtO8PBz/y5WVv5HrjS4lLP4NsHjw9O
 rcQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696573395; x=1697178195;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Rp4P4BYDgxtyL6NrigRjZHej2/WJpUP0b+sFRGl1JjY=;
 b=E1xhRwqd7fjz+mB48EXdbSFPvTdG5rU4y6eeEmQDnFfwuunh0Efw2iB7LIgEEPAn5A
 Wut0uv623texishVMl/UVyWReUTDtDg5EQzIa4k7B23Avl6Lmss8NozxHnUMJ+S6Jde9
 brVNAbzf7WDsqYNTthGGerNaDdmBN9MkZs1Mt0JEfSBcVeSCA7EP9egbD7H9nsE6Z0N1
 vOhI7v0phgJaBprpmB842SMEn5zzd+coHYn+rPHL6dfql+PyGC773zcXftsmCut6i1aW
 ZmNiOczgYE+abvCvSE7cPHYcIX/1/nXfrkKgOJcplZ9HxLDOztr4TcAavK+hoRkWqPja
 HdPQ==
X-Gm-Message-State: AOJu0Yy6avyFzGdmyE/Ksj8eTMyR/Z+I/vaGpIKzSVAgplhshB3KlMlH
 t2lmj5SdoOXN2nSO+BWGX0j1njDN/nzu7wxOizQ=
X-Google-Smtp-Source: AGHT+IHnkS/cAEa7yf9eP8Wt3+nkC4vKQw0BbmQqkRqlSnxYzXQrRvN3wa6URTQa5yFRXDoQskA4uQ==
X-Received: by 2002:a67:b142:0:b0:452:5b2d:7787 with SMTP id
 z2-20020a67b142000000b004525b2d7787mr6102882vsl.0.1696573394867; 
 Thu, 05 Oct 2023 23:23:14 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 s27-20020a67c39b000000b0044e97414232sm626987vsj.33.2023.10.05.23.23.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 05 Oct 2023 23:23:14 -0700 (PDT)
Date: Fri, 6 Oct 2023 01:23:05 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] misc: Set grub_errno on all failures in grub_xvasprintf()
Message-ID: <20231006012305.3a6d8844@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JPjW9hLBX1_h+mOP4YLtROVkUbXmis=9-swqr91sUuf8Q@mail.gmail.com>
References: <20230902021624.3518323-1-development@efficientek.com>
 <CAEaD8JPjW9hLBX1_h+mOP4YLtROVkUbXmis=9-swqr91sUuf8Q@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e32;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe32.google.com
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

T24gU2F0LCAyIFNlcCAyMDIzIDIyOjAzOjA4ICswMjAwCiJWbGFkaW1pciAncGhjb2RlcicgU2Vy
YmluZW5rbyIgPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKCj4gMiBwcm9ibGVtczoKPiAxKSBE
aWQgeW91IGF1ZGl0IHRoYXQgYWxsIGNhbGwgcGxhY2VzIGVpdGhlciBjbGVhciBvciBwcm9wYWdh
dGUgZXJyb3I/CgpBbSBJIGNvcnJlY3QgaW4gdW5kZXJzdGFuZGluZyB0aGF0IHlvdSdyZSBhc2tp
bmcgaWYgYWxsIGNhbGxzIHRvCmdydWJfeHZhc3ByaW50ZigpIHdpdGggY2xlYXIgZ3J1Yl9lcnJu
byBvciByZXR1cm4gaXQ/IEkgaGF2ZSBub3QKY2hlY2tlZCB0aGF0LiBUaGVyZSdzIG5vdCBtYW55
IGNhbGxzIG9mIGdydWJfeHZhc3ByaW50ZigpLCBidXQgdGhlcmUncwoxMzggY2FsbHMgdG8gZ3J1
Yl94YXNwcmludGYoKS4gSSBoYXZlIGNoZWNrZWQgYSBmZXcgYW5kIGl0IGxvb2tzIGxpa2UKbWFu
eSByZXR1cm4gZ3J1Yl9lcnJubyB3aGVuIGdydWJfeGFzcHJpbnRmKCkgcmV0dXJucyBOVUxMIHJp
Z2h0IG5vdy4KU28gdGhvc2Ugd291bGQgY3VycmVudGx5IGJlIHJldHVybmluZyBlaXRoZXIgU1VD
Q0VTUyB3aGVuIHRoZXkKc2hvdWxkbid0IG9yIGEgZmFpbHVyZSBjb2RlIHRoYXQgaXMgbm90IHdo
YXQgaXQgc2hvdWxkIGJlLiBUaG9zZQphbHJlYWR5IGFzc3VtZSB0aGF0IGdydWJfeHZhc3ByaW50
ZigpIHdvcmtzIGFzIGlmIHRoaXMgcGF0Y2ggd2VyZQphcHBsaWVkLgoKSXMgeW91ciBjb25jZXJu
IHRoYXQgdGhlcmUgaXMgY29kZSB0aGF0IHJlbGllcyBvbiB0aGlzCmJ1ZyBpbiBncnViX3h2YXNw
cmludGYoKT8gRm9yIGluc3RhbmNlLCB0aGF0IHNvbWUgZnVuY3Rpb24gcmV0dXJucwpncnViX2Vy
cm5vIGFmdGVyIGEgZmFpbGVkIGdydWJfeHZhc3ByaW50ZigpLCBidXQgdGhlIGNhbGxlZSBleHBl
Y3RzIHRvCnJlY2VpdmUgc29tZSBwcmlvciBlcnJvciBjb2RlIGluc3RlYWQgb2YgdGhlIG91dCBv
ZiBtZW1vcnkgZXJyb3I/Cgo+IDIpIFdlIHVzZSBzdGFuZGFyZCBlcnJvciBtZXNzYWdlICJvdXQg
b2YgbWVtb3J5Ii4gVGhpcyBhbGxvd3MgaXQgdG8gYmUKPiB0cmFuc2xhdGVkIGFuZCBub3QgYmUg
dG9vIHRlY2huaWNhbC4KCkkgbWFkZSBpdCBtb3JlIHNwZWNpZmljIHNvIGl0cyBlYXNpZXIgdG8g
dGVsbCB3aGVyZSB0aGUgb3V0IG9mIG1lbW9yeQppcyBjb21pbmcgZnJvbS4gSSBzdXBwb3NlIHRo
aXMgY291bGQgYmUgZG9uZSBiZXR0ZXIgaW4gb3RoZXIgd2F5cywgZm9yCmluc3RhbmNlIGFkZGlu
ZyBmaWxlIGFuZCBsaW5lIG51bWJlciB0byBhbGwgZ3J1Yl9lcnJvciBjYWxscyBsaWtlIGlzCmRv
bmUgaW4gcmVkaGF0J3MgZ3J1YiByZXBvLiBTbyBJJ2xsIGNoYW5nZSB0aGlzLgoKR2xlbm4KCj4g
TGUgc2FtLiAyIHNlcHQuIDIwMjMsIDA0OjE3LCBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRA
ZWZmaWNpZW50ZWsuY29tPiBhCj4gw6ljcml0IDoKPiAKPiA+IFdoZW4gZmFpbGluZyB0byBhbGxv
Y2F0ZSB0aGUgcHJlYWxsb2NhdGUgYnVmZmVyLCBncnViX3h2YXNwcmludGYoKQo+ID4gcmV0dXJu
cyBOVUxMLCBidXQgZG9lcyBub3Qgc2V0IGdydWJfZXJybm8uIFJldHVybmluZyBOVUxMIGlzIHN1
ZmZpY2llbnQKPiA+IGZvciBhIGNhbGxlciB0byBkZXRlcm1pbmUgdGhlcmUgd2FzIGFuIGVycm9y
LiBIb3dldmVyLCBzb21lIHVzYWdlcyBvZgo+ID4gZ3J1Yl94dmFzcHJpbnRmKCkgY2hlY2sgZm9y
IGEgTlVMTCByZXR1cm4gdmFsdWUgYW5kIHRoZW4gcmV0dXJuCj4gPiBncnViX2Vycm5vLCB3aGlj
aCBjb3VsZCByZXR1cm4gc29tZSBwcmV2aW91c2x5IHNldCBlcnJvciBjb2RlIG9yCj4gPiBwb3Rl
bnRpYWxseSBldmVuIGEgc3VjY2VzcyBjb2RlLgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEdsZW5u
IFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4gPiAtLS0KPiA+ICBncnVi
LWNvcmUva2Vybi9taXNjLmMgfCAxICsKPiA+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24o
KykKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIGIvZ3J1Yi1jb3Jl
L2tlcm4vbWlzYy5jCj4gPiBpbmRleCBiNTcyNDlhY2I4MWIuLmFmYjQxYmQ2M2E2YSAxMDA2NDQK
PiA+IC0tLSBhL2dydWItY29yZS9rZXJuL21pc2MuYwo+ID4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4v
bWlzYy5jCj4gPiBAQCAtMTIzMiw2ICsxMjMyLDcgQEAgZ3J1Yl94dmFzcHJpbnRmIChjb25zdCBj
aGFyICpmbXQsIHZhX2xpc3QgYXApCj4gPiAgICAgICAgaWYgKCFyZXQpCj4gPiAgICAgICAgIHsK
PiA+ICAgICAgICAgICBmcmVlX3ByaW50Zl9hcmdzICgmYXJncyk7Cj4gPiArICAgICAgICAgZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgImdydWJfeHZhc3ByaW50ZiBmYWlsZWQg
dG8KPiA+IGFsbG9jYXRlIG1lbW9yeSBvZiBzaXplICUiIFBSSXVHUlVCX1NJWkUsIGFzKTsKPiA+
ICAgICAgICAgICByZXR1cm4gTlVMTDsKPiA+ICAgICAgICAgfQo+ID4KPiA+IC0tCj4gPiAyLjM0
LjEKPiA+Cj4gPgo+ID4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KPiA+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gPiBHcnViLWRldmVsQGdudS5vcmcK
PiA+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKPiA+
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
