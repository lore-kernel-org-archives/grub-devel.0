Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A969FCA5531
	for <grub-devel@archiver.kernel.org>; Wed, 13 Sep 2023 10:15:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgMtW-0001Vr-Gx; Wed, 13 Sep 2023 06:14:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qgMtV-0001VZ-7k
 for grub-devel@gnu.org; Wed, 13 Sep 2023 06:14:49 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qgMtS-00080P-LE
 for grub-devel@gnu.org; Wed, 13 Sep 2023 06:14:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1694600085;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FroTbcLSYFb+adDswueBgiYPFgeJ2ubjpXDKw5t7Ch4=;
 b=AQ0fosvQMyO8WeKwTZZCmKGbzu2bUbjMSPpF+4QqnIVPGj0Nr3N1X6cdRk3pukOzZtL/9H
 VTt8bNSXHUi69MFx3ouQAKxzqtibd7WNdqJErImQeCy6CXQTBT7DpAEdc+fJmgXJPi0g2U
 q3eXAXxsssgYZJyzawxRhEI8WE0gcKQ=
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-590-sDPmeUirNLyQ-n7rfymFjg-1; Wed, 13 Sep 2023 06:14:44 -0400
X-MC-Unique: sDPmeUirNLyQ-n7rfymFjg-1
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-2b6ff15946fso74442271fa.2
 for <grub-devel@gnu.org>; Wed, 13 Sep 2023 03:14:44 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694600082; x=1695204882;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=FroTbcLSYFb+adDswueBgiYPFgeJ2ubjpXDKw5t7Ch4=;
 b=lttZbDu37Enj6b+KbqmfcQhjYrIOsruXR3enFkxlFPMVxklbLDuosndWuTpdnwGnnH
 bqB+cq/WHI64PXVW52M0wrw141z8E6BPXkDGnb+e3k7fXb8A0NiWyiTDm/RV3bexZZZu
 gUHfIMP33QHxJtgEFF39twcQJYXmt7TNRNyrtzYrCWdgoCrhRBND/HN04as/PACS1B+r
 QQ+WCS4H/+NrLukQqqxAF1smi+G+xY5/f6axklr1m2lP4YZoVioJRLpzm6F1TdSjXz6G
 XbiKbaOToX+psoV/pkF6B+1p6I1+VnjmtUcHGSn7M4FbDHMzutx0St0ezDiF24TN5gXf
 w5Yg==
X-Gm-Message-State: AOJu0YzE2eLN2eZ7QcfBUjq6R8w4VwnsGNDkgPws+fPYorpNTiuKZbYp
 Rz13MlN1WUGAT6Ee1jKiHb6BYM4itWyF92dpw9jyRFJwhVAkT4lFq4eTU9AxCQN58FW0OHVT/zH
 3ZN8NS/nyWtgUoGdZ8F7EWWQuissOkVCqJD8=
X-Received: by 2002:a2e:a28c:0:b0:2bc:b9cd:8bc2 with SMTP id
 k12-20020a2ea28c000000b002bcb9cd8bc2mr2018451lja.4.1694600082633; 
 Wed, 13 Sep 2023 03:14:42 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IG6smygudFoaB7sAyzSB4mtDQRNAtOw3JOBIJRyWyEqB7xRdu+h++kJHLGHZ9e5H/LiBbKb4xnG0+xwWu+gPww=
X-Received: by 2002:a2e:a28c:0:b0:2bc:b9cd:8bc2 with SMTP id
 k12-20020a2ea28c000000b002bcb9cd8bc2mr2018433lja.4.1694600082336; Wed, 13 Sep
 2023 03:14:42 -0700 (PDT)
MIME-Version: 1.0
References: <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
 <fbcf98aa7ef1f81a6e7dc8face33f0415c4bdd97.camel@physik.fu-berlin.de>
 <676F045B-C5F6-4AF4-9C5F-90337DC97052@texair.net>
 <20230907200259.xjkpnkl62buqgfla@tomti.i.net-space.pl>
 <6EDC334A-4B71-421A-8CCB-C073FD221E6C@texair.net>
 <92b5c74b2e7d3e2e8953d53a2339bcd300f85203.camel@physik.fu-berlin.de>
 <C7D8328D-4917-4587-9BDB-CBDC30902DED@texair.net>
In-Reply-To: <C7D8328D-4917-4587-9BDB-CBDC30902DED@texair.net>
From: Oliver Steffen <osteffen@redhat.com>
Date: Wed, 13 Sep 2023 12:14:31 +0200
Message-ID: <CA+bRGFqdbMgXV4YqHadt71GQ8pk6k-ZkNcxhYC2F58S2tu0zXQ@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Pedro Miguel Justo <pmsjt@texair.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Laszlo Ersek <lersek@redhat.com>, 
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 Ard Biesheuvel <ardb@kernel.org>, 
 Frank Scheiner <frank.scheiner@web.de>, Gerd Hoffmann <kraxel@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gV2VkLCBTZXAgMTMsIDIwMjMgYXQgNjoxMOKAr0FNIFBlZHJvIE1pZ3VlbCBKdXN0byA8cG1z
anRAdGV4YWlyLm5ldD4gd3JvdGU6Cj4KPgo+IEkgY2FuIGNvbmZpcm0gdGhhdCwgdGFraW5nIFsx
XVsyXSBhbmQgbWFraW5nIFszXSBvbiB0b3Agb2YgaXQsIG15IE1vbnR2YWxlLWJhc2VkIHJ4MjY2
MCBtYWNoaW5lIHN0aWxsIGJvb3RzIGZpbmUuCgpXb25kZXJmdWwhIFRoYW5rcyBmb3IgdGVzdGlu
ZyEKCk9saXZlcgoKPgo+IFsxXSAtIGh0dHBzOi8vZ2l0aHViLmNvbS9waGNvZGVyL0dSVUIuZ2l0
Cj4gWzJdIC0gY2ZhMjFiOTRlCj4gWzNdIDoKPgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIv
Z3B0X3BhcnRpdGlvbi5oIGIvaW5jbHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaAo+IGluZGV4IDNj
NzBiMTQ4ZC4uYmRkZjgzMmZhIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9ncHRfcGFydGl0
aW9uLmgKPiArKysgYi9pbmNsdWRlL2dydWIvZ3B0X3BhcnRpdGlvbi5oCj4gQEAgLTc0LDcgKzc0
LDcgQEAgc3RydWN0IGdydWJfZ3B0X3BhcnRlbnRyeQo+ICAgIGdydWJfdWludDY0X3QgZW5kOwo+
ICAgIGdydWJfdWludDY0X3QgYXR0cmliOwo+ICAgIGNoYXIgbmFtZVs3Ml07Cj4gLX0gX19hdHRy
aWJ1dGVfXygoYWxpZ25lZCg4KSkpOwo+ICt9IF9fYXR0cmlidXRlX18oKGFsaWduZWQoNCkpKTsK
PiAgIGdydWJfZXJyX3QKPiAgZ3J1Yl9ncHRfcGFydGl0aW9uX21hcF9pdGVyYXRlIChncnViX2Rp
c2tfdCBkaXNrLAo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdHlwZXMuaCBiL2luY2x1ZGUv
Z3J1Yi90eXBlcy5oCj4gaW5kZXggYzMxYzcwN2UzLi43ZDE2MWU1OWYgMTAwNjQ0Cj4gLS0tIGEv
aW5jbHVkZS9ncnViL3R5cGVzLmgKPiArKysgYi9pbmNsdWRlL2dydWIvdHlwZXMuaAo+IEBAIC0z
NzYsNyArMzc2LDcgQEAgc3RydWN0IGdydWJfZ3VpZAo+ICAgIGdydWJfdWludDE2X3QgZGF0YTI7
Cj4gICAgZ3J1Yl91aW50MTZfdCBkYXRhMzsKPiAgICBncnViX3VpbnQ4X3QgZGF0YTRbOF07Cj4g
LX0gX19hdHRyaWJ1dGVfXyAoKGFsaWduZWQoOCkpKTsKPiArfSBfX2F0dHJpYnV0ZV9fICgoYWxp
Z25lZCg0KSkpOwo+ICB0eXBlZGVmIHN0cnVjdCBncnViX2d1aWQgZ3J1Yl9ndWlkX3Q7Cj4gICBz
dHJ1Y3QgZ3J1Yl9wYWNrZWRfZ3VpZAo+Cj4KPgo+Cj4gPiBPbiBTZXAgOCwgMjAyMywgYXQgMDA6
MTQsIEpvaG4gUGF1bCBBZHJpYW4gR2xhdWJpdHogPGdsYXViaXR6QHBoeXNpay5mdS1iZXJsaW4u
ZGU+IHdyb3RlOgo+ID4KPiA+IEhpIFBlZHJvIQo+ID4KPiA+IE9uIEZyaSwgMjAyMy0wOS0wOCBh
dCAwMzoyNCArMDAwMCwgUGVkcm8gTWlndWVsIEp1c3RvIHdyb3RlOgo+ID4+Cj4gPj4+IE9uIFNl
cCA3LCAyMDIzLCBhdCAxMzowMiwgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3
cm90ZToKPiA+Pj4KPiA+Pj4gUGVkcm8sIEFkcmlhbiwgcGluZz8KPiA+Pgo+ID4+IEp1c3QgdG8g
YmUgb3ZlcnplYWxvdXMgYW5kIGluY3JlZGlibHkgZGVuc2UsIGhlcmUgaXMgbXkgZnVsbCB1bmRl
cnN0YW5kaW5nIG9mIHdoYXQgaXMgYmVpbmcgYXNrZWQgdG8gdGVzdDoKPiA+Pgo+ID4+IDEpIFRh
a2UgdGhlIHBheWxvYWQgdGhhdCB3YXMgdGVzdGVkIGJlZm9yZSBpbiBbMV1bMl0KPiA+PiAyKSBS
ZXBsYWNlIHRoZSAyIGBfX2F0dHJpYnV0ZV9fICgoYWxpZ25lZCg4KSkpYCB0aGF0IHdlcmUgYWRk
ZWQgY29tbWl0cyBbM10gYW5kIFs0XSB3aXRoIGBfX2F0dHJpYnV0ZV9fICgoYWxpZ25lZCg0KSkp
YAo+ID4+IDMpIFNlZSBpZiBpdCBzdGlsbCB3b3Jrcwo+ID4+Cj4gPj4gQ29ycmVjdD8KPiA+Cj4g
PiBJIHdvdWxkIHZlcnkgbXVjaCBhcHByZWNpYXRlIGlmIHlvdSBjb3VsZCB0ZXN0IHRoaXMgcGFy
dGljdWxhciBjaGFuZ2Ugc28gdGhhdAo+ID4gSSBkb24ndCBoYXZlIHRvIGhvb2sgdXAgbXkgUlgy
NjAwIHdoaWNoIGlzIGN1cnJlbnRseSBzdG9yZWQgdW5kZXIgbXkgc29mYSA7LSkuCj4gPgo+ID4g
QWRyaWFuCj4gPgo+ID4gLS0KPiA+IC4nJ2AuICBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6Cj4g
PiA6IDonIDogIERlYmlhbiBEZXZlbG9wZXIKPiA+IGAuIGAnICAgUGh5c2ljaXN0Cj4gPiAgYC0g
ICAgR1BHOiA2MkZGIDhBNzUgODRFMCAyOTU2IDk1NDYgIDAwMDYgNzQyNiAzQjM3IEY1QjUgRjkx
Mwo+ID4KPiA+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Cj4gPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+ID4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gPiBo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4KCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
