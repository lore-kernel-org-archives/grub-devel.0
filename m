Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 54042C4345F
	for <grub-devel@archiver.kernel.org>; Sun, 14 Apr 2024 20:02:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rw62n-0005pl-9y; Sun, 14 Apr 2024 16:01:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1rw62c-0005ow-Gm
 for grub-devel@gnu.org; Sun, 14 Apr 2024 16:01:31 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1rw62a-0005O1-KH
 for grub-devel@gnu.org; Sun, 14 Apr 2024 16:01:30 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2d4a8bddc21so29226681fa.0
 for <grub-devel@gnu.org>; Sun, 14 Apr 2024 13:01:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1713124885; x=1713729685; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=S9oqyLVx4D4b84ItKkvzQGWcBmO8Z0/Aycx6gP0pwI8=;
 b=fi5fUxtYPtNWf6/Y5Ow6O2JSMiDKrhmXeuKU0IkYVYvbmWjRPDRy7IQfTXlfVDqCNI
 n0VC+RG6LdIZbAktrv4a1NZ+n6krntQwVINSnx5BrtHfbUzkgvEh/5WufqPli7/ACQUQ
 tgeegKdKODcmwXo9LU2wPBL2WXIDv7vd0Xg+wJO3/C5m8u6UDYQ13b+KT7Ycmtkm4ukQ
 Y0f/dIIYzLCMej+otR0HzAvBfidcetwx7Iof/dRyZYKWoLKGgvKuGaP8+zaADElZyw+E
 2gxyX7GjKh6TX9VqJvy3qYKYKT5ci6R7bzYvNzIBNxCReszrqSPG198+8lRBDLEDMchS
 TVFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713124885; x=1713729685;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=S9oqyLVx4D4b84ItKkvzQGWcBmO8Z0/Aycx6gP0pwI8=;
 b=ioP0QLQIo3FRWwvIW/zkwbvPQU4a1fP2f05+RJoj55ALSk9eGJk3BoHh/d+JH4eyFE
 6EcPWeJxice49VtDhOUlWXNID0y2PmXlcJbgrWykdSqZoomebaTv228jNb0Lc3GDQPDs
 rDOmbaqmbv6GHXToiJAsmYafdqYpvXrCtjWdxpUVS3MehBtBgG/OnUBX9YS91LoZX9S3
 B4iUpwzELIfgsWhJPG2B4skUklhl+iUgkcJIzeqxGfCnuCdQvOdQc888oa9S1bEI4/GZ
 93jV7EinNYJUmvcJFTMatn07KnIBs55pV6Bsln2EnlDZ8Wi4+h0XVxwePeGNllBvm1cD
 fNIw==
X-Gm-Message-State: AOJu0YwJAy3YP5Vg2ZGEnNF8qIyvfTF6Rc0aa1Vbx1eGKI6A7uLWRRw+
 1Cerojuh119ai5LPoMHZn71q8rmj2vc4ThAoeKRK+7HrOtQEjsYUXYgwsSDmPIFArDeBBXgFlCX
 WzPbpgCcQyznO55ghhsFGIKkCeO5dsOVw
X-Google-Smtp-Source: AGHT+IH6Pk2Dh1cz3DXkpNLLC3C9Ti4Jjcv43nh6PafTSLYBLw2Q+Ha4hAQXTijtKLyT6KLJVQMs+t1u0pxfEwxv5BI=
X-Received: by 2002:a2e:7310:0:b0:2d6:cbf2:ed2b with SMTP id
 o16-20020a2e7310000000b002d6cbf2ed2bmr5390825ljc.30.1713124884676; Sun, 14
 Apr 2024 13:01:24 -0700 (PDT)
MIME-Version: 1.0
References: <20240414110356.30794-1-culu.gyx@gmail.com>
In-Reply-To: <20240414110356.30794-1-culu.gyx@gmail.com>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sun, 14 Apr 2024 16:01:13 -0400
Message-ID: <CAOCpoWdRrKpfzN4tO=Gq387HAoois13GE5=My5akW_Gfp9iJoQ@mail.gmail.com>
Subject: Re: [PATCH] grub_diskfilter_memberlist: recurse into lv nodes.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Yixuan Guo <gyx@google.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=simonpatp@gmail.com; helo=mail-lj1-x234.google.com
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

VGhpcyBtYXkgaGF2ZSBzb21lIGludGVyYWN0aW9uIHdpdGggbXkgcGVuZGluZyBMVk0gcGF0Y2hl
cyBmcm9tCkphbnVhcnkgJiBGZWJ1YXJ5IGZvciBhIHN1cGVyZmljaWFsbHkgc2ltaWxhciBpc3N1
ZSBvbiBjb21wbGV4IGx2J3MuCgpNeSBvcmlnaW5hbCBwYXRjaDoKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMDEvbXNnMDAxMTAuaHRtbApHaXRodWIg
YnJhbmNoIHdpdGggc3BsaXQgcGF0Y2hlczoKaHR0cHM6Ly9naXRodWIuY29tL2J5dGVpdDEwMS9n
cnViMi90cmVlL2dydWItbHZtaW50ZWdyaXR5CgpQYXRyaWNrCgpPbiBTdW4sIEFwciAxNCwgMjAy
NCBhdCA3OjA14oCvQU0gR1VPIFlpeHVhbiA8Y3VsdS5neXhAZ21haWwuY29tPiB3cm90ZToKPgo+
IEZyb206IFlpeHVhbiBHdW8gPGd5eEBnb29nbGUuY29tPgo+Cj4gVGhpcyBhcHBsaWVzIHRvIGx2
bTIgTFZzIHdpdGggcmVkdW5kYW5jeSwgd2hpY2ggdXNlIGludGVybmFsIExWcywgc28gaXQncwo+
IG5lY2Vzc2FyeSB0byBnbyBpbnRvIHNlZy0+bm9kZXNbal0ubHYgdG8gZmluZCB0aGUgdW5kZXJs
eWluZyBQVi4KPgo+IEV4YW1wbGUgb2YgYSByYWlkMSBMViBhbmQgaXRzIGludGVybmFsIExWcywg
Y3JlYXRlZCB3aXRoIGx2bTIuCj4KPiDilJzilIB2ZGIzICAgICAgICAgICAgICAgICAgICAgICAg
MjU0OjE5ICAgMCAgOS4zRyAgMCBwYXJ0Cj4g4pSCIOKUlOKUgHZkYjNfY3J5cHQgICAgICAgICAg
ICAgICAgMjUzOjMgICAgMCAgOS4zRyAgMCBjcnlwdAo+IOKUgiAgIOKUnOKUgGNyeXB0LS12Zy1y
b290X3JtZXRhXzAgIDI1MzoxMSAgIDAgICAgNE0gIDAgbHZtCj4g4pSCICAg4pSCIOKUlOKUgGNy
eXB0LS12Zy1yb290ICAgICAgICAyNTM6MTUgICAwICAgIDFHICAwIGx2bQo+IOKUgiAgIOKUlOKU
gGNyeXB0LS12Zy1yb290X3JpbWFnZV8wIDI1MzoxMiAgIDAgICAgMUcgIDAgbHZtCj4g4pSCICAg
ICDilJTilIBjcnlwdC0tdmctcm9vdCAgICAgICAgMjUzOjE1ICAgMCAgICAxRyAgMCBsdm0KPiDi
lJzilIB2ZGI0ICAgICAgICAgICAgICAgICAgICAgICAgMjU0OjIwICAgMCAgOS4zRyAgMCBwYXJ0
Cj4g4pSCIOKUlOKUgHZkYjRfY3J5cHQgICAgICAgICAgICAgICAgMjUzOjQgICAgMCAgOS4zRyAg
MCBjcnlwdAo+IOKUgiAgIOKUnOKUgGNyeXB0LS12Zy1yb290X3JtZXRhXzEgIDI1MzoxMyAgIDAg
ICAgNE0gIDAgbHZtCj4g4pSCICAg4pSCIOKUlOKUgGNyeXB0LS12Zy1yb290ICAgICAgICAyNTM6
MTUgICAwICAgIDFHICAwIGx2bQo+IOKUgiAgIOKUlOKUgGNyeXB0LS12Zy1yb290X3JpbWFnZV8x
IDI1MzoxNCAgIDAgICAgMUcgIDAgbHZtCj4g4pSCICAgICDilJTilIBjcnlwdC0tdmctcm9vdCAg
ICAgICAgMjUzOjE1ICAgMCAgICAxRyAgMCBsdm0KPgo+IEN1cnJlbnRseSwgZ3J1Yi1wcm9iZSBy
ZXR1cm5zIGluY29tcGxldGUgcmVzdWx0cyBmb3IgdGhlc2UgTFZzIGlmIHRoZWlyIFBWcwo+IGFy
ZSBlbmNyeXB0ZWQ6Cj4gJCBncnViLXByb2JlIC10IGFic3RyYWN0aW9uIC1kIC9kZXYvY3J5cHQt
dmcvcm9vdAo+IGx2bQo+Cj4gVGhpcyBwYXRjaCBhbGxvd3MgZ3J1Yi1wcm9iZSB0byBkZXRlY3Qg
dGhlIHVuZGVybHlpbmcgY3J5cHRvZGlzayBjb3JyZWN0bHk6Cj4gJCAuL2dydWItcHJvYmUgLXQg
YWJzdHJhY3Rpb24gLWQgL2Rldi9jcnlwdC12Zy9yb290Cj4gY3J5cHRvZGlzawo+IGx1a3MyCj4g
Z2NyeV9yaWpuZGFlbAo+IGdjcnlfcmlqbmRhZWwKPiBnY3J5X3NoYTI1Ngo+IGNyeXB0b2Rpc2sK
PiBsdWtzMgo+IGdjcnlfcmlqbmRhZWwKPiBnY3J5X3Jpam5kYWVsCj4gZ2NyeV9zaGEyNTYKPiBs
dm0KPgo+IFNpZ25lZC1vZmYtYnk6IFlpeHVhbiBHdW8gPGd5eEBnb29nbGUuY29tPgo+IC0tLQo+
ICBncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMgfCAyNCArKysrKysrKysrKysrKysrKysrKysr
LS0KPiAgMSBmaWxlIGNoYW5nZWQsIDIyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4K
PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jIGIvZ3J1Yi1jb3JlL2Rp
c2svZGlza2ZpbHRlci5jCj4gaW5kZXggMjFlMjM5NTExLi42YzI0Y2FiY2UgMTAwNjQ0Cj4gLS0t
IGEvZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jCj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2svZGlz
a2ZpbHRlci5jCj4gQEAgLTI5MSw5ICsyOTEsOCBAQCBncnViX2Rpc2tmaWx0ZXJfaXRlcmF0ZSAo
Z3J1Yl9kaXNrX2Rldl9pdGVyYXRlX2hvb2tfdCBob29rLCB2b2lkICpob29rX2RhdGEsCj4KPiAg
I2lmZGVmIEdSVUJfVVRJTAo+ICBzdGF0aWMgZ3J1Yl9kaXNrX21lbWJlcmxpc3RfdAo+IC1ncnVi
X2Rpc2tmaWx0ZXJfbWVtYmVybGlzdCAoZ3J1Yl9kaXNrX3QgZGlzaykKPiArZ3J1Yl9kaXNrZmls
dGVyX21lbWJlcmxpc3RfbHYgKHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2KQo+ICB7Cj4g
LSAgc3RydWN0IGdydWJfZGlza2ZpbHRlcl9sdiAqbHYgPSBkaXNrLT5kYXRhOwo+ICAgIGdydWJf
ZGlza19tZW1iZXJsaXN0X3QgbGlzdCA9IE5VTEwsIHRtcDsKPiAgICBzdHJ1Y3QgZ3J1Yl9kaXNr
ZmlsdGVyX3B2ICpwdjsKPiAgICBncnViX2Rpc2tfcHVsbF90IHB1bGw7Cj4gQEAgLTM2Nyw2ICsz
NjYsMjAgQEAgZ3J1Yl9kaXNrZmlsdGVyX21lbWJlcmxpc3QgKGdydWJfZGlza190IGRpc2spCj4g
ICAgICAgICAgIHRtcC0+bmV4dCA9IGxpc3Q7Cj4gICAgICAgICAgIGxpc3QgPSB0bXA7Cj4gICAg
ICAgICB9Cj4gKyAgICAgIGVsc2UgaWYgKHNlZy0+bm9kZXNbal0ubHYgIT0gTlVMTCkKPiArICAg
ICAgIHsKPiArICAgICAgICAgdG1wID0gZ3J1Yl9kaXNrZmlsdGVyX21lbWJlcmxpc3RfbHYoc2Vn
LT5ub2Rlc1tqXS5sdik7Cj4gKyAgICAgICAgIGlmICh0bXAgPT0gTlVMTCkKPiArICAgICAgICAg
ICBnb3RvIGZhaWw7Cj4gKyAgICAgICAgIGlmIChsaXN0ICE9IE5VTEwpCj4gKyAgICAgICAgICAg
ewo+ICsgICAgICAgICAgICAgZ3J1Yl9kaXNrX21lbWJlcmxpc3RfdCB0YWlsID0gdG1wOwo+ICsg
ICAgICAgICAgICAgd2hpbGUgKHRhaWwtPm5leHQgIT0gTlVMTCkKPiArICAgICAgICAgICAgICAg
dGFpbCA9IHRhaWwtPm5leHQ7Cj4gKyAgICAgICAgICAgICB0YWlsLT5uZXh0ID0gbGlzdDsKPiAr
ICAgICAgICAgICB9Cj4gKyAgICAgICAgIGxpc3QgPSB0bXA7Cj4gKyAgICAgICB9Cj4KPiAgICBy
ZXR1cm4gbGlzdDsKPgo+IEBAIC0zODEsNiArMzk0LDEzIEBAIGdydWJfZGlza2ZpbHRlcl9tZW1i
ZXJsaXN0IChncnViX2Rpc2tfdCBkaXNrKQo+ICAgIHJldHVybiBOVUxMOwo+ICB9Cj4KPiArc3Rh
dGljIGdydWJfZGlza19tZW1iZXJsaXN0X3QKPiArZ3J1Yl9kaXNrZmlsdGVyX21lbWJlcmxpc3Qg
KGdydWJfZGlza190IGRpc2spCj4gK3sKPiArICBzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX2x2ICps
diA9IGRpc2stPmRhdGE7Cj4gKyAgcmV0dXJuIGdydWJfZGlza2ZpbHRlcl9tZW1iZXJsaXN0X2x2
KGx2KTsKPiArfQo+ICsKPiAgdm9pZAo+ICBncnViX2Rpc2tmaWx0ZXJfZ2V0X3BhcnRtYXAgKGdy
dWJfZGlza190IGRpc2ssCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICB2b2lkICgqY2Ip
IChjb25zdCBjaGFyICpwbSwgdm9pZCAqZGF0YSksCj4gLS0KPiAyLjQzLjAKPgo+Cj4gX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1h
aWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
