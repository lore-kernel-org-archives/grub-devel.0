Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 733A1C5320E
	for <grub-devel@archiver.kernel.org>; Sun, 18 Aug 2024 05:13:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sfYDg-0000pO-0X; Sun, 18 Aug 2024 01:12:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arjunbarrett@gmail.com>)
 id 1sfYB6-0000Yr-HZ
 for grub-devel@gnu.org; Sun, 18 Aug 2024 01:10:08 -0400
Received: from mail-vk1-xa35.google.com ([2607:f8b0:4864:20::a35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arjunbarrett@gmail.com>)
 id 1sfYB4-0008LP-F6
 for grub-devel@gnu.org; Sun, 18 Aug 2024 01:10:08 -0400
Received: by mail-vk1-xa35.google.com with SMTP id
 71dfb90a1353d-4f6d01961a7so1084119e0c.2
 for <grub-devel@gnu.org>; Sat, 17 Aug 2024 22:10:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723957805; x=1724562605; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=byCA54Vf+fsLOnYciJt3d5rqMvVXDNb97ll79CtbTIY=;
 b=Sdu7xry2xF+amsHW9Gi6zORnHvglNw4kIEixF5Rk9E0dCHBKvH+W6OPUrlSh/29uPK
 zS8ehqaluWdp7RlClEKmtOM/Q/d0CR7CKyk2Adffa/J+MX/6tEnbOVOT6Vqx4LkibabZ
 /+oD295A4cq+keowTJM929zuwbjDr1C5cwbD2bm7e+TxYAJPkJ3GtDj/+dJSiYd9mIwV
 SyFM/EZ3e2FpKwYcnVwIxjPfkUh3aCPj2dzops/ws+TDA5lhTKj/mr/R6uGX+ax18wWL
 dwQFbqdDcwkSNoNVQ3JUuXTtKXYPnCIjYdvZIQSFj7AcO0pcShh7cdMffkAHWI6+bbGp
 w60A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723957805; x=1724562605;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=byCA54Vf+fsLOnYciJt3d5rqMvVXDNb97ll79CtbTIY=;
 b=KsaM179Lnr0CJ9LqQU+DliwpiQz0kPYg0VSaWdRBHWIc0yog4uN/3fuTD9vnWrQbx0
 zKIAFAOJ7/gLeHRMnkBhpBUujNsuytfMFHclThpxkBkseRGq0IQLEMvQbkmYPe4omTb7
 bqxR0cjkG0MpMueyRlfVtuuS9QLlqZSDW/l1mP/UkaEU28Hvsxulhipz/Ly8ji3rYQ9j
 VTX9+NWzCSTLt+DWQXtNabx3ASHdQ4XHa5nkU/ZL8YmkDZCe1Czs2H63P1KJzeR/wbnd
 SzUskhJW5BhcCQ6eWACEf4+dxoNc0Ch69EOw14yhLzeK9UxdDvVnRkSK/5tGMcI3w7Z+
 +fKQ==
X-Gm-Message-State: AOJu0YwzZmnV/52105k/TGWBeSPyft6WzyevVwfBFEHqXgVUybYJ7I4l
 w1v1hStIiF4ZGLEykKiePRbU1We73tNx8d4DwWiL9vZv8HXzP3VtpmkODDRKCBe62ZHUd36mVrJ
 pRpbIGgh3n5bqL71Q/NPXIEWtiSw=
X-Google-Smtp-Source: AGHT+IECwsoTpA7HYMyGjLPuhBa7k5cUDj/6ntInCHaha38C/OIbH5GyYKMd4ARxwnpAJ3P8AyQUWx5+Fz446toc8PQ=
X-Received: by 2002:a05:6122:251f:b0:4f2:e9eb:951e with SMTP id
 71dfb90a1353d-4fc84badfebmr5378401e0c.10.1723957804760; Sat, 17 Aug 2024
 22:10:04 -0700 (PDT)
MIME-Version: 1.0
References: <CAHTbo8Fx9vKogE72bxGUEsO5=fOLSn49GiH+dAzteiCjQojuzQ@mail.gmail.com>
 <20240813142601.ecbej3mfqaihrizb@tomti.i.net-space.pl>
In-Reply-To: <20240813142601.ecbej3mfqaihrizb@tomti.i.net-space.pl>
From: Arjun <arjunbarrett@gmail.com>
Date: Sat, 17 Aug 2024 22:09:53 -0700
Message-ID: <CAHTbo8EJZJLTH4bKMZDguh51bW2AS6KRVHDPOAUgC86TQkobfA@mail.gmail.com>
Subject: Re: [PATCH] Fix integer overflow in badram_iter
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::a35;
 envelope-from=arjunbarrett@gmail.com; helo=mail-vk1-xa35.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhlIHN1cnJvdW5kaW5nIGNvZGUgYWxyZWFkeSB1c2VzIFVMTCBpbnN0ZWFkIG9mIGdydWJfdWlu
dDY0X3QuIFVMTAphbHJlYWR5IGlzIGd1YXJhbnRlZWQgPj0gNjQgYml0cyBzbyBJIHdvdWxkIGV4
cGVjdCB0aGlzIHRvIHdvcmsgZmluZQphcyBpcy4gQ291bGQgeW91IGV4cGxhaW4gd2h5IGdydWJf
dWludDY0X3QgY2FzdCBpcyByZWNvbW1lbmRlZD8KCkFtZW5kZWQgcGF0Y2ggd2l0aCBzaWdub2Zm
IGJlbG93LgoKU2lnbmVkLW9mZi1ieTogQXJqdW4gQmFycmV0dCA8YXJqdW5iYXJyZXR0QGdtYWls
LmNvbT4KLS0tCiBncnViLWNvcmUvbW1hcC9tbWFwLmMgfCA1ICsrKy0tCiAxIGZpbGUgY2hhbmdl
ZCwgMyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9tbWFwL21tYXAuYyBiL2dydWItY29yZS9tbWFwL21tYXAuYwppbmRleCBjOGM4MzEyYzUuLmNl
MDJkOGU2NiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL21tYXAvbW1hcC5jCisrKyBiL2dydWItY29y
ZS9tbWFwL21tYXAuYwpAQCAtMzk2LDEzICszOTYsMTQgQEAgYmFkcmFtX2l0ZXIgKGdydWJfdWlu
dDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBzaXplLAogICBlbHNlCiAgICAgewogICAgICAgbG93
ID0gMDsKLSAgICAgIGhpZ2ggPSB+MFVMTDsKKyAgICAgIGhpZ2ggPSB2YXIgPCA2NCA/ICgxVUxM
IDw8IHZhcikgLSAxVUxMIDogfjBVTEw7CisKICAgICAgIC8qIEZpbmQgc3RhcnRpbmcgdmFsdWUu
IEtlZXAgbG93IGFuZCBoaWdoIHN1Y2ggdGhhdAogIGZpbGxfbWFzayAobG93KSA8IGFkZHIgYW5k
IGZpbGxfbWFzayAoaGlnaCkgPj0gYWRkcjsKICAgICAgICovCiAgICAgICB3aGlsZSAoaGlnaCAt
IGxvdyA+IDEpCiAgewotICAgY3VyID0gKGxvdyArIGhpZ2gpIC8gMjsKKyAgIGN1ciA9IGxvdyAv
IDIgKyBoaWdoIC8gMiArIChsb3cgJiBoaWdoICYgMVVMTCk7CiAgICBpZiAoZmlsbF9tYXNrIChl
bnRyeSwgY3VyKSA+PSBhZGRyKQogICAgICBoaWdoID0gY3VyOwogICAgZWxzZQotLSAKMi40NS4y
CgpPbiBUdWUsIEF1ZyAxMywgMjAyNCBhdCA3OjI24oCvQU0gRGFuaWVsIEtpcGVyIDxka2lwZXJA
bmV0LXNwYWNlLnBsPiB3cm90ZToKPgo+IE9uIE1vbiwgSnVsIDI5LCAyMDI0IGF0IDA5OjA3OjQ4
UE0gLTA3MDAsIEFyanVuIHdyb3RlOgo+ID4gRml4ZXMgc3VwcG9ydCBmb3IgNjQtYml0IGJhZHJh
bSBlbnRyaWVzLiBQcmV2aW91c2x5LCB3aGVuZXZlciB0aGUgc3RhcnQgYWRkcmVzcwo+ID4gb2Yg
YW4gbW1hcCByZWdpb24gZXhjZWVkZWQgdGhlIG1heGltdW0gYWRkcmVzcyBhdHRhaW5hYmxlIHZp
YSBhbiBhZGRyLG1hc2sgcGFpciwKPiA+IEdSVUIgd291bGQgZXJyb25lb3VzbHkgYXR0ZW1wdCB0
byBiaW5hcnktc2VhcmNoIHVwIHRvIHRoZSBpbnRlZ2VyIGxpbWl0IGZvciBhbgo+ID4gdW5zaWdu
ZWQgNjQtYml0IGludGVnZXIgaW4gc2VhcmNoIG9mIHRoZSAic3RhcnQiIG9mIGl0cyBpdGVyYXRv
ciBvdmVyIGJhZHJhbQo+ID4gbG9jYXRpb25zIGluIHRoZSBjdXJyZW50IHJhbmdlLgo+ID4KPiA+
IE9uIGl0cyBvd24gdGhpcyB3b3VsZG4ndCBiZSBhbiBpc3N1ZSwgYXMgdGhlIGl0ZXJhdG9yIHNo
b3VsZCBiZSBlbXB0eSBhbnl3YXkgaW4KPiA+IHRoaXMgY2FzZS4gSG93ZXZlciwgdGhlIGJpbmFy
eSBzZWFyY2ggY29kZSBkaXJlY3RseSBhZGRzIHR3byA2NC1iaXQgdW5zaWduZWQKPiA+IGludGVn
ZXJzIGFzIGFuIGludGVybWVkaWF0ZSBzdGVwLCBjYXVzaW5nIGFuIGludGVnZXIgb3ZlcmZsb3cg
YW5kIGEgc3Vic2VxdWVudAo+ID4gaW5maW5pdGUgbG9vcC4KPiA+Cj4gPiBUaGlzIHBhdGNoIGZp
eGVzIHRoaXMgYmVoYXZpb3Igd2l0aCB0d28gY2hhbmdlczoKPiA+ICAgMS4gV2Ugc2V0IHRoZSBp
bml0aWFsIHVwcGVyIGJvdW5kIG9mIHRoZSBiaW5hcnkgc2VhcmNoIHRvIHRoZSBhY3R1YWwgbWF4
aW11bQo+ID4gICAgICBwb3NzaWJsZSBpbmRleCBmb3IgdGhlIGl0ZXJhdG9yIHRvIHN0YXJ0IGF0
IChpLmUuICgxIDw8IHZhcikgLSAxKSwgcmF0aGVyCj4gPiAgICAgIHRoYW4gdGhlIDY0LWJpdCB1
bnNpZ25lZCBpbnRlZ2VyIGxpbWl0Lgo+ID4gICAyLiBXZSBhdm9pZCBhbnkgaW50ZWdlciBvdmVy
Zmxvd3MgaW4gdGhlIGJpbmFyeSBzZWFyY2ggYnkgYWRkaW5nIHRoZSBoaWdoIGFuZAo+ID4gICAg
ICBsb3cgb3BlcmFuZHMgbW9yZSBjYXJlZnVsbHkuCj4gPgo+ID4gVGhlIHVzZXItZmFjaW5nIGVm
ZmVjdCBvZiB0aGlzIGlzIHRoYXQgNjQtYml0IGJhZHJhbSBlbnRyaWVzIG5vIGxvbmdlciBjYXVz
ZQo+ID4gR1JVQiB0byBoYW5nIGluZGVmaW5pdGVseS4gVGhpcyBjaGFuZ2UgaGFzIGJlZW4gdGVz
dGVkIGFuZCB2ZXJpZmllZCB3b3JraW5nIG9uCj4gPiB4ODZfNjQgRUZJLgo+Cj4gTWlzc2luZyBT
aWduZWQtb2ZmLWJ5OiAuLi4KPgo+ID4gLS0tCj4gPiBncnViLWNvcmUvbW1hcC9tbWFwLmMgfCA1
ICsrKy0tCj4gPiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQo+ID4KPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbW1hcC9tbWFwLmMgYi9ncnViLWNvcmUv
bW1hcC9tbWFwLmMKPiA+IGluZGV4IGM4YzgzMTJjNS4uY2UwMmQ4ZTY2IDEwMDY0NAo+ID4gLS0t
IGEvZ3J1Yi1jb3JlL21tYXAvbW1hcC5jCj4gPiArKysgYi9ncnViLWNvcmUvbW1hcC9tbWFwLmMK
PiA+IEBAIC0zOTYsMTMgKzM5NiwxNCBAQCBiYWRyYW1faXRlciAoZ3J1Yl91aW50NjRfdCBhZGRy
LCBncnViX3VpbnQ2NF90IHNpemUsCj4gPiAgIGVsc2UKPiA+ICAgICB7Cj4gPiAgICAgICBsb3cg
PSAwOwo+ID4gLSAgICAgIGhpZ2ggPSB+MFVMTDsKPiA+ICsgICAgICBoaWdoID0gdmFyIDwgNjQg
PyAoMVVMTCA8PCB2YXIpIC0gMVVMTCA6IH4wVUxMOwo+Cj4gSW5zdGVhZCBvZiBVTEwgeW91IHNo
b3VsZCB1c2UgZ3J1Yl91aW50NjRfdCBjYXN0Lgo+Cj4gPiAgICAgICAvKiBGaW5kIHN0YXJ0aW5n
IHZhbHVlLiBLZWVwIGxvdyBhbmQgaGlnaCBzdWNoIHRoYXQKPiA+ICAgICAgICAgZmlsbF9tYXNr
IChsb3cpIDwgYWRkciBhbmQgZmlsbF9tYXNrIChoaWdoKSA+PSBhZGRyOwo+ID4gICAgICAgKi8K
PiA+ICAgICAgIHdoaWxlIChoaWdoIC0gbG93ID4gMSkKPiA+ICAgICAgICB7Cj4gPiAtICAgICAg
ICAgY3VyID0gKGxvdyArIGhpZ2gpIC8gMjsKPiA+ICsgICAgICAgICBjdXIgPSBsb3cgLyAyICsg
aGlnaCAvIDIgKyAobG93ICYgaGlnaCAmIDFVTEwpOwo+Cj4gRGl0dG8uLi4KPgo+IERhbmllbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
