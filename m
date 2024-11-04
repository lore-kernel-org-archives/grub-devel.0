Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0C3AED11199
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 01:08:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7lZh-0004PL-8O; Sun, 03 Nov 2024 20:08:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t7lZf-0004P9-KP
 for grub-devel@gnu.org; Sun, 03 Nov 2024 20:08:07 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t7lZd-0007ZL-Q9
 for grub-devel@gnu.org; Sun, 03 Nov 2024 20:08:07 -0500
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-a9e44654ae3so473001866b.1
 for <grub-devel@gnu.org>; Sun, 03 Nov 2024 17:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1730682483; x=1731287283; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=pIsxnjRVNMI3M0dAnHR+vdAu2mxvq8tWmYvkRiVdX+Y=;
 b=I2tlHGaSVV3Zsh6EripqWHQ5ZZUmdOvBVkKw47WxM9gieAztr/SOjr0olOjiu8P1SR
 G1EdELHqlvOgKkbXzIANg7bn0bBew+hUFYyJ0N760Y5dLLogJ1+abjZs4aFkUcyrnkmv
 Lu1pYW/V7rRMzxGbPdjYFFpGp5/vHkQoCh2TcNH3t2co0rY/GUVfTftwPcYnl+eOTanm
 Z0EOyYuY4vIJzetaj6H+CoyHZhqxn9TWWrxpoDlHWH6ukghhXyDyzLgMTNw9pYoilUrD
 pQ4Cbuho27XcfrpvRLUOcBmfEQ5hqAMu1ti6HQdc+7AuiJyhSvveMORxGTkiSkp/vxb1
 J79g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730682483; x=1731287283;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=pIsxnjRVNMI3M0dAnHR+vdAu2mxvq8tWmYvkRiVdX+Y=;
 b=qZUoDYdrHuUdgEY+qbHVeXnMs03m1kDGFM4UYvlVC4BnX0HHmW0zOuppoc0iUtLC+0
 xaj4Cwif9ArulsDuHKgoECHbEmRkGCXz0purxGcVg9fLHsurp5vAxPrMRmwBnUeWwjtn
 GYxR+encvVg+TEXZQZqcOcr0+Pv5U5Y1le61CJEvg0D5ViI9cnB9vsgzyZSCN1VBi0gR
 0KIXlSp3i3U45F4xq5JbKfJbSMNzxXGygz8mddlz3R0YHMZc2hoifE63el/KoJKniAUJ
 J4W1IulbpLum5DLxshoE5oPZCpxETjjV3wpIpeAn/k7iffRkPLVmL3WJJP6fJAiLGZpT
 bF/A==
X-Gm-Message-State: AOJu0YydXYYHc87rAZzQo1o2vycsTNxknQko7XdvQxFbNwZbm0ayPRBC
 ma/0oP2lU3nVS0/iNx/qwdMwKORrLE9xGHyp0jEWwn7xjr0RO664rRpATj0CSsZpDzD+mFyNjf8
 DjUx0ALKeBWax3UipLfdQr6tZX2BDucCS
X-Google-Smtp-Source: AGHT+IHySCV2QHFUTDrjHqDRT0ZPICX+OUKOHTxjURdh6ZyHZaVSlRMx9/8nKqqB69pXz2FbXI728cRfYYK2ynz47Os=
X-Received: by 2002:a17:907:3f2a:b0:a9a:4cf:5cea with SMTP id
 a640c23a62f3a-a9e50cace53mr1416517066b.54.1730682483184; Sun, 03 Nov 2024
 17:08:03 -0800 (PST)
MIME-Version: 1.0
References: <20241031194258.246417-1-lsandova@redhat.com>
 <20241031194258.246417-12-lsandova@redhat.com>
In-Reply-To: <20241031194258.246417-12-lsandova@redhat.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Sun, 3 Nov 2024 20:07:26 -0500
Message-ID: <CAEg-Je-+6Yur_fiQ8XgD2p_myAnNJnvOKeY1zhWOW+PwSN+7OQ@mail.gmail.com>
Subject: Re: [PATCH v1 11/15] grub-install: disable support for EFI platforms
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x62e.google.com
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

T24gVGh1LCBPY3QgMzEsIDIwMjQgYXQgMzo0M+KAr1BNIExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFA
cmVkaGF0LmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBKYW4gSGxhdmFjIDxqaGxhdmNAcmVkaGF0LmNv
bT4KPgo+IEZvciBlYWNoIHBsYXRmb3JtLCBHUlVCIGlzIHNoaXBwZWQgYXMgYSBrZXJuZWwgaW1h
Z2UgYW5kIGEgc2V0IG9mCj4gbW9kdWxlcy4gVGhlc2UgZmlsZXMgYXJlIHRoZW4gdXNlZCBieSB0
aGUgZ3J1Yi1pbnN0YWxsIHV0aWxpdHkgdG8KPiBpbnN0YWxsIEdSVUIgb24gYSBzcGVjaWZpYyBk
ZXZpY2UuIEhvd2V2ZXIsIGluIG9yZGVyIHRvIHN1cHBvcnQgVUVGSQo+IFNlY3VyZSBCb290LCB0
aGUgcmVzdWx0aW5nIEVGSSBiaW5hcnkgbXVzdCBiZSBzaWduZWQgYnkgYSByZWNvZ25pemVkCj4g
cHJpdmF0ZSBrZXkuIEZvciB0aGlzIHJlYXNvbiwgZm9yIEVGSSBwbGF0Zm9ybXMsIG1vc3QgZGlz
dHJpYnV0aW9ucyBhbHNvCj4gc2hpcCBwcmVidWlsdCBFRkkgYmluYXJpZXMgc2lnbmVkIGJ5IGEg
ZGlzdHJpYnV0aW9uLXNwZWNpZmljIHByaXZhdGUKPiBrZXkuIEluIHRoaXMgY2FzZSwgaG93ZXZl
ciwgdGhlIGdydWItaW5zdGFsbCB1dGlsaXR5IHNob3VsZCBub3QgYmUgdXNlZAo+IGJlY2F1c2Ug
aXQgd291bGQgb3ZlcndyaXRlIHRoZSBzaWduZWQgRUZJIGJpbmFyeS4KPgo+IFRoZSBjdXJyZW50
IGZpeCBpcyBzdWJvcHRpbWFsIGJlY2F1c2UgaXQgcHJlc2VydmVzIGFsbCBFRkktcmVsYXRlZCBj
b2RlLgo+IEEgYmV0dGVyIHNvbHV0aW9uIGNvdWxkIGJlIHRvIG1vZHVsYXJpemUgdGhlIGNvZGUg
YW5kIHByb3ZpZGUgYQo+IGJ1aWxkLXRpbWUgb3B0aW9uLgo+Cj4gUmVzb2x2ZXM6IHJoYnojMTcz
NzQ0NAo+Cj4gU2lnbmVkLW9mZi1ieTogSmFuIEhsYXZhYyA8amhsYXZhY0ByZWRoYXQuY29tPgo+
IFtyaGFyd29vZDogZHJvcCBtYW4gcGFnZV0KPiAtLS0KPiAgZG9jcy9ncnViLnRleGkgICAgICB8
ICA3ICsrKysrKysKPiAgdXRpbC9ncnViLWluc3RhbGwuYyB8IDQxICsrKysrKysrKysrKysrKysr
KystLS0tLS0tLS0tLS0tLS0tLS0tLS0tCj4gIDIgZmlsZXMgY2hhbmdlZCwgMjYgaW5zZXJ0aW9u
cygrKSwgMjIgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9k
b2NzL2dydWIudGV4aQo+IGluZGV4IGEyMjVmOWE4OC4uYmM5NzkxNzk0IDEwMDY0NAo+IC0tLSBh
L2RvY3MvZ3J1Yi50ZXhpCj4gKysrIGIvZG9jcy9ncnViLnRleGkKPiBAQCAtNzA4MCw2ICs3MDgw
LDEzIEBAIGdydWItaW5zdGFsbCBAdmFye2luc3RhbGxfZGV2aWNlfQo+ICBUaGUgZGV2aWNlIG5h
bWUgQHZhcntpbnN0YWxsX2RldmljZX0gaXMgYW4gT1MgZGV2aWNlIG5hbWUgb3IgYSBHUlVCCj4g
IGRldmljZSBuYW1lLgo+Cj4gK0luIG9yZGVyIHRvIHN1cHBvcnQgVUVGSSBTZWN1cmUgQm9vdCwg
dGhlIHJlc3VsdGluZyBHUlVCIEVGSSBiaW5hcnkgbXVzdAo+ICtiZSBzaWduZWQgYnkgYSByZWNv
Z25pemVkIHByaXZhdGUga2V5LiBGb3IgdGhpcyByZWFzb24sIGZvciBFRkkKPiArcGxhdGZvcm1z
LCBtb3N0IGRpc3RyaWJ1dGlvbnMgYWxzbyBzaGlwIHByZWJ1aWx0IEdSVUIgRUZJIGJpbmFyaWVz
Cj4gK3NpZ25lZCBieSBhIGRpc3RyaWJ1dGlvbi1zcGVjaWZpYyBwcml2YXRlIGtleS4gSW4gdGhp
cyBjYXNlLCBob3dldmVyLAo+ICtAY29tbWFuZHtncnViMi1pbnN0YWxsfSBzaG91bGQgbm90IGJl
IHVzZWQgYmVjYXVzZSBpdCB3b3VsZCBvdmVyd3JpdGUKPiArdGhlIHNpZ25lZCBFRkkgYmluYXJ5
Lgo+ICsKPiAgQGNvbW1hbmR7Z3J1Yi1pbnN0YWxsfSBhY2NlcHRzIHRoZSBmb2xsb3dpbmcgb3B0
aW9uczoKPgo+ICBAdGFibGUgQG9wdGlvbgo+IGRpZmYgLS1naXQgYS91dGlsL2dydWItaW5zdGFs
bC5jIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+IGluZGV4IGMyNDVkOTM1OS4uZWU2MWIwNDJiIDEw
MDY0NAo+IC0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPiArKysgYi91dGlsL2dydWItaW5zdGFs
bC5jCj4gQEAgLTkxMCw2ICs5MTAsMjUgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkK
Pgo+ICAgIHBsYXRmb3JtID0gZ3J1Yl9pbnN0YWxsX2dldF90YXJnZXQgKGdydWJfaW5zdGFsbF9z
b3VyY2VfZGlyZWN0b3J5KTsKPgo+ICsgIHN3aXRjaCAocGxhdGZvcm0pCj4gKyAgICB7Cj4gKyAg
ICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9BUk1fRUZJOgo+ICsgICAgY2FzZSBHUlVCX0lO
U1RBTExfUExBVEZPUk1fQVJNNjRfRUZJOgo+ICsgICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZP
Uk1fSTM4Nl9FRkk6Cj4gKyAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9JQTY0X0VGSToK
PiArICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX0xPT05HQVJDSDY0X0VGSToKPiArICAg
IGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX1JJU0NWMzJfRUZJOgo+ICsgICAgY2FzZSBHUlVC
X0lOU1RBTExfUExBVEZPUk1fUklTQ1Y2NF9FRkk6Cj4gKyAgICBjYXNlIEdSVUJfSU5TVEFMTF9Q
TEFURk9STV9YODZfNjRfRUZJOgo+ICsgICAgICBpc19lZmkgPSAxOwo+ICsgICAgICBncnViX3V0
aWxfZXJyb3IgKF8oInRoaXMgdXRpbGl0eSBjYW5ub3QgYmUgdXNlZCBmb3IgRUZJIHBsYXRmb3Jt
cyIKPiArICAgICAgICAgICAgICAgICAgICAgICAgICIgYmVjYXVzZSBpdCBkb2VzIG5vdCBzdXBw
b3J0IFVFRkkgU2VjdXJlIEJvb3QiKSk7Cj4gKyAgICAgIGJyZWFrOwo+ICsgICAgZGVmYXVsdDoK
PiArICAgICAgaXNfZWZpID0gMDsKPiArICAgICAgYnJlYWs7Cj4gKyAgICB9Cj4gKwo+ICAgIHsK
PiAgICAgIGNoYXIgKnBsYXRuYW1lID0gZ3J1Yl9pbnN0YWxsX2dldF9wbGF0Zm9ybV9uYW1lIChw
bGF0Zm9ybSk7Cj4gICAgICBmcHJpbnRmIChzdGRlcnIsIF8oIkluc3RhbGxpbmcgZm9yICVzIHBs
YXRmb3JtLlxuIiksIHBsYXRuYW1lKTsKPiBAQCAtMTAyNCwyNyArMTA0Myw2IEBAIG1haW4gKGlu
dCBhcmdjLCBjaGFyICphcmd2W10pCj4gICAgZ3J1Yl9ob3N0ZnNfaW5pdCAoKTsKPiAgICBncnVi
X2hvc3RfaW5pdCAoKTsKPgo+IC0gIHN3aXRjaCAocGxhdGZvcm0pCj4gLSAgICB7Cj4gLSAgICBj
YXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9JMzg2X0VGSToKPiAtICAgIGNhc2UgR1JVQl9JTlNU
QUxMX1BMQVRGT1JNX1g4Nl82NF9FRkk6Cj4gLSAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9S
TV9BUk1fRUZJOgo+IC0gICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fQVJNNjRfRUZJOgo+
IC0gICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fTE9PTkdBUkNINjRfRUZJOgo+IC0gICAg
Y2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fUklTQ1YzMl9FRkk6Cj4gLSAgICBjYXNlIEdSVUJf
SU5TVEFMTF9QTEFURk9STV9SSVNDVjY0X0VGSToKPiAtICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BM
QVRGT1JNX0lBNjRfRUZJOgo+IC0gICAgICBpc19lZmkgPSAxOwo+IC0gICAgICBicmVhazsKPiAt
ICAgIGRlZmF1bHQ6Cj4gLSAgICAgIGlzX2VmaSA9IDA7Cj4gLSAgICAgIGJyZWFrOwo+IC0KPiAt
ICAgICAgLyogcGFjaWZ5IHdhcm5pbmcuICAqLwo+IC0gICAgY2FzZSBHUlVCX0lOU1RBTExfUExB
VEZPUk1fTUFYOgo+IC0gICAgICBicmVhazsKPiAtICAgIH0KPiAtCj4gICAgc3dpdGNoIChwbGF0
Zm9ybSkKPiAgICAgIHsKPiAgICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX0kzODZfSUVF
RTEyNzU6Cj4gQEAgLTEwNjAsNyArMTA1OCw2IEBAIG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2
W10pCj4gICAgICB9Cj4KPiAgICAvKiBGaW5kIHRoZSBFRkkgU3lzdGVtIFBhcnRpdGlvbi4gICov
Cj4gLQo+ICAgIGlmIChpc19lZmkpCj4gICAgICB7Cj4gICAgICAgIGdydWJfZnNfdCBmczsKPiAt
LQo+IDIuNDYuMgoKVGhpcyBwYXRjaCBzaG91bGQgbm90IGJlIHVwc3RyZWFtZWQgYXMtaXMsIHNp
bmNlIGl0IGNvbXBsZXRlbHkgYnJlYWtzCnRoZSBhYmlsaXR5IHRvIGdlbmVyYXRlIGdydWItZWZp
IGJpbmFyaWVzIG9uIHRoZSBzeXN0ZW0gd2l0aCB0aGUKYXNzdW1wdGlvbiB0aGF0IHByZS1leGlz
dGluZyBvbmVzIGhhdmUgYmVlbiBzaGlwcGVkIGJ5IGEgZGlzdHJpYnV0b3IuCgpUaGUgcmV3b3Jr
IG1lbnRpb25lZCBpbiB0aGUgY29tbWl0IG1lc3NhZ2UgYm9keSBuZWVkcyB0byBoYXBwZW4gaGVy
ZSwKYmVjYXVzZSBpdCdzIHVuYWNjZXB0YWJsZSB0byBqdXN0IGNvbXBsZXRlbHkgYnJlYWsgc3R1
ZmYuCgoKCi0tIArnnJ/lrp/jga/jgYTjgaTjgoLkuIDjgaTvvIEvIEFsd2F5cywgdGhlcmUncyBv
bmx5IG9uZSB0cnV0aCEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
