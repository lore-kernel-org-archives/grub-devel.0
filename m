Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EC352EDEC46
	for <grub-devel@archiver.kernel.org>; Wed, 13 Sep 2023 11:49:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgOMO-0002rw-8T; Wed, 13 Sep 2023 07:48:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qgOMJ-0002rc-TD
 for grub-devel@gnu.org; Wed, 13 Sep 2023 07:48:40 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qgOMH-0003et-5L
 for grub-devel@gnu.org; Wed, 13 Sep 2023 07:48:39 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1694605716;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PvslBlmTQthDLQRHsLd1qQwk9STGIyS6fWToq6KdV7I=;
 b=bYN+/O+w+a9wHHSzrDu9+bPUZBx5R5bCsNyfht+hWCdFAaisWz2nzZ5VWv8zVc8UWO7sbj
 R9wHNG6jBRzXzHNeCZUtyWKxOvdgahT+sxOF+n17sdaOQ2os9xjFhDzen1gEroDqmmMRLf
 jm6gp+tEbT9xutOtTBfGv2/1pYmWfYY=
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-172-rxAxaZ5mPlC3Fu4ewQdvmw-1; Wed, 13 Sep 2023 07:48:35 -0400
X-MC-Unique: rxAxaZ5mPlC3Fu4ewQdvmw-1
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-2bfb9db0397so7383501fa.3
 for <grub-devel@gnu.org>; Wed, 13 Sep 2023 04:48:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694605713; x=1695210513;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=PvslBlmTQthDLQRHsLd1qQwk9STGIyS6fWToq6KdV7I=;
 b=vyAfYki87msLksqVKZ+JLZjgYZVBDMpLrps1gJXyx+tLICK35FtMy02HCCNM5DcRek
 DdcBShMdOTjV/MP64Uym7uwhfTMmx9Fs3rjD/gBJXrg5k8Qk+L6nnDMf7KYIdIchjoDl
 K4+T0+TyQXSWSMySAvd5NkYyiDI3u/kfu0/7FV8o3QIdfFzoo6wG6FIzFd+4xr3n5JHj
 y7JBOjU1g4nWNiftJA/6m6VHl92zQG543klgQcK29ACJGNpTpgDgrwUivGCrpHI8bDzu
 mrSBzS21WKqMf0lWoWdhnnKrzju5UC8hlQaVrofTmnBZ2iODbQzNlCmOj28lTG1LLOFb
 UeGw==
X-Gm-Message-State: AOJu0YwJNJOxMKrfnqvjWRagcjDNZxMeh9WKu9yAjtARkm7J/8y++iem
 0bRbglY6U1qC+5b1T5+IaAkIy8OdAFMqRF0Z0B7wh4TdPrKLrS1GPZOb+VLvGGmalK2SeS7+8tE
 TiUtkD4B/GL4NHFkJw/FyzQ/D1waDhKxCyhA1pg==
X-Received: by 2002:a2e:900e:0:b0:2bc:ce85:2de2 with SMTP id
 h14-20020a2e900e000000b002bcce852de2mr2380888ljg.37.1694605713347; 
 Wed, 13 Sep 2023 04:48:33 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEopQQN6hidflH/GBkxy5QD7xWurlarcZLNwdzw3IeMWrJKlN89n0OpBH9EfqrjtykR9N+QLMMmMuVWVqKxR28=
X-Received: by 2002:a2e:900e:0:b0:2bc:ce85:2de2 with SMTP id
 h14-20020a2e900e000000b002bcce852de2mr2380871ljg.37.1694605712939; Wed, 13
 Sep 2023 04:48:32 -0700 (PDT)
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
 <CA+bRGFqdbMgXV4YqHadt71GQ8pk6k-ZkNcxhYC2F58S2tu0zXQ@mail.gmail.com>
 <0f7d88bce3d1d5a4b879f273cdfa8934c686e73a.camel@physik.fu-berlin.de>
 <CAMj1kXEyfs3-y+GpuOXhaUOD+SM5i5cLH1UW-c7__usENXnkZQ@mail.gmail.com>
 <CAEaD8JOFV_wDUb=c2ComeCVviiHD=5ENRCwPch=TcxGz2PLvqg@mail.gmail.com>
 <CAMj1kXF-uZd5uBFkSMfX5YhWhCM5hZWYwy+prPztix0fc+zYAA@mail.gmail.com>
In-Reply-To: <CAMj1kXF-uZd5uBFkSMfX5YhWhCM5hZWYwy+prPztix0fc+zYAA@mail.gmail.com>
From: Oliver Steffen <osteffen@redhat.com>
Date: Wed, 13 Sep 2023 13:48:21 +0200
Message-ID: <CA+bRGFo+bsu8VJ4H3-ud5OprtYYe0phUTEi1DOfhSJ5fqdEuJQ@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>, 
 Laszlo Ersek <lersek@redhat.com>, Frank Scheiner <frank.scheiner@web.de>, 
 Gerd Hoffmann <kraxel@redhat.com>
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

T24gV2VkLCBTZXAgMTMsIDIwMjMgYXQgMTo0M+KAr1BNIEFyZCBCaWVzaGV1dmVsIDxhcmRiQGtl
cm5lbC5vcmc+IHdyb3RlOgo+Cj4gT24gV2VkLCAxMyBTZXB0IDIwMjMgYXQgMTM6NDIsIFZsYWRp
bWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvCj4gPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKPiA+
Cj4gPgo+ID4KPiA+IExlIG1lci4gMTMgc2VwdC4gMjAyMywgMTI6MzMsIEFyZCBCaWVzaGV1dmVs
IDxhcmRiQGtlcm5lbC5vcmc+IGEgw6ljcml0IDoKPiA+Pgo+ID4+IE9uIFdlZCwgMTMgU2VwdCAy
MDIzIGF0IDEyOjE4LCBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6Cj4gPj4gPGdsYXViaXR6QHBo
eXNpay5mdS1iZXJsaW4uZGU+IHdyb3RlOgo+ID4+ID4KPiA+PiA+IEhpIE9saXZlciEKPiA+PiA+
Cj4gPj4gPiBPbiBXZWQsIDIwMjMtMDktMTMgYXQgMTI6MTQgKzAyMDAsIE9saXZlciBTdGVmZmVu
IHdyb3RlOgo+ID4+ID4gPiBPbiBXZWQsIFNlcCAxMywgMjAyMyBhdCA2OjEw4oCvQU0gUGVkcm8g
TWlndWVsIEp1c3RvIDxwbXNqdEB0ZXhhaXIubmV0PiB3cm90ZToKPiA+PiA+ID4gPgo+ID4+ID4g
PiA+Cj4gPj4gPiA+ID4gSSBjYW4gY29uZmlybSB0aGF0LCB0YWtpbmcgWzFdWzJdIGFuZCBtYWtp
bmcgWzNdIG9uIHRvcCBvZiBpdCwgbXkgTW9udHZhbGUtYmFzZWQgcngyNjYwIG1hY2hpbmUgc3Rp
bGwgYm9vdHMgZmluZS4KPiA+PiA+ID4KPiA+PiA+ID4gV29uZGVyZnVsISBUaGFua3MgZm9yIHRl
c3RpbmchCj4gPj4gPgo+ID4+ID4gQXJlIHlvdSBnb2luZyB0byBzdWJtaXQgYSBwYXRjaCB0byBm
aXggdGhlIGlzc3VlIHdpdGggdGhlIG5ldyBpbmZvcm1hdGlvbj8KPiA+PiA+Cj4gPj4gPiBXb3Vs
ZCBiZSBncmVhdCBpZiB0aGUgYnVnIGNvdWxkIGJlIGZpeGVkIGJlZm9yZSB0aGUgMi4xMiByZWxl
YXNlLgo+ID4+ID4KPiA+Pgo+ID4+IFllcywgdGhpcyBuZWVkcyB0byBiZSBmaXhlZC4gVGhlIEVG
SSBHVUlEIHR5cGUgc2hvdWxkIG5vdCBoYXZlIHRoZQo+ID4+IHBhY2tlZCBhdHRyaWJ1dGUgaW4g
dGhlIGdlbmVyYWwgY2FzZSwgb25seSBpbiBwbGFjZXMgd2hlcmUgaXQgY291bGQKPiA+PiByZWFs
bHkgYXBwZWFyIG1pc2FsaWduZWQgKGUuZy4sIGluIGRldmljZSBwYXRoIG5vZGVzKSwgYWx0aG91
Z2ggSQo+ID4+IHN1c3BlY3QgdGhhdCBhZGRpbmcgdGhlIHBhY2tlZCBhdHRyaWJ1dGUgdG8gdGhl
IG91dGVyIHN0cnVjdCB3b3VsZCBiZQo+ID4+IHN1ZmZpY2llbnQgdGhlcmUgKGdpdmVuIHRoYXQg
dGhlIGd1aWQgc3RydWN0IGhhcyBubyBpbnRlcm5hbCBwYWRkaW5nCj4gPj4gc28gdGhlIGF0dHJp
YnV0ZSBvbmx5IGFmZmVjdHMgaXRzIG1pbmltdW0gYWxpZ25tZW50KQo+ID4+Cj4gPj4gRS5nLAo+
ID4+Cj4gPj4gc3RydWN0IGdydWJfZWZpX3ZlbmRvcl9kZXZpY2VfcGF0aAo+ID4+IHsKPiA+PiAg
IGdydWJfZWZpX2RldmljZV9wYXRoX3QgaGVhZGVyOwo+ID4+ICAgZ3J1Yl9ndWlkX3QgdmVuZG9y
X2d1aWQ7Cj4gPj4gICBncnViX2VmaV91aW50OF90IHZlbmRvcl9kZWZpbmVkX2RhdGFbMF07Cj4g
Pj4gfSBHUlVCX1BBQ0tFRDsKPiA+Cj4gPiBUcmllZCB0aGlzLiBDb21waWxlciBkb2Vzbid0IGFs
bG93IGl0Cj4KPiBUcmllZCB3aGF0IGV4YWN0bHk/IFRoaXMgaXMganVzdCBjb3B5L3Bhc3RlIGZy
b20gdGhlIGV4aXN0aW5nIHRyZWUKCldpdGgKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdHlw
ZXMuaCBiL2luY2x1ZGUvZ3J1Yi90eXBlcy5oCmluZGV4IDBkOTYwMDZmZS4uZmIwZGZjOGI2IDEw
MDY0NAotLS0gYS9pbmNsdWRlL2dydWIvdHlwZXMuaAorKysgYi9pbmNsdWRlL2dydWIvdHlwZXMu
aApAQCAtMzc2LDcgKzM3Niw3IEBAIHN0cnVjdCBncnViX2d1aWQKICAgZ3J1Yl91aW50MTZfdCBk
YXRhMjsKICAgZ3J1Yl91aW50MTZfdCBkYXRhMzsKICAgZ3J1Yl91aW50OF90IGRhdGE0WzhdOwot
fSBHUlVCX1BBQ0tFRDsKK307CiB0eXBlZGVmIHN0cnVjdCBncnViX2d1aWQgZ3J1Yl9ndWlkX3Q7
CiAjZW5kaWYgLyogISBHUlVCX1RZUEVTX0hFQURFUiAqLwoKSSBnZXQ6CgpbLi4uXQpjb21tYW5k
cy9lZmkvbG9hZGJpb3MuYzogSW4gZnVuY3Rpb24g4oCYZmFrZV9iaW9zX2RhdGHigJk6CmNvbW1h
bmRzL2VmaS9sb2FkYmlvcy5jOjEwOTo5OiB3YXJuaW5nOiB0YWtpbmcgYWRkcmVzcyBvZiBwYWNr
ZWQKbWVtYmVyIG9mIOKAmHN0cnVjdCBncnViX2VmaV9jb25maWd1cmF0aW9uX3RhYmxl4oCZIG1h
eSByZXN1bHQgaW4gYW4KdW5hbGlnbmVkIHBvaW50ZXIgdmFsdWUgWy1XYWRkcmVzcy1vZi1wYWNr
ZWQtbWVtYmVyXQogIDEwOSB8ICAgICAgICAgJmdydWJfZWZpX3N5c3RlbV90YWJsZS0+Y29uZmln
dXJhdGlvbl90YWJsZVtpXS52ZW5kb3JfZ3VpZDsKICAgICAgfCAgICAgICAgIF5+fn5+fn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn4KY29tbWFuZHMv
cHJvYmUuYzogSW4gZnVuY3Rpb24g4oCYZ3J1Yl9jbWRfcHJvYmXigJk6CmNvbW1hbmRzL3Byb2Jl
LmM6MTMyOjIyOiB3YXJuaW5nOiB0YWtpbmcgYWRkcmVzcyBvZiBwYWNrZWQgbWVtYmVyIG9mCuKA
mHN0cnVjdCBncnViX2dwdF9wYXJ0ZW50cnnigJkgbWF5IHJlc3VsdCBpbiBhbiB1bmFsaWduZWQg
cG9pbnRlciB2YWx1ZQpbLVdhZGRyZXNzLW9mLXBhY2tlZC1tZW1iZXJdCiAgMTMyIHwgICAgICAg
ICAgICAgICBndWlkID0gJmVudHJ5Lmd1aWQ7CiAgICAgIHwgICAgICAgICAgICAgICAgICAgICAg
Xn5+fn5+fn5+fn4KWy4uLl0KCmFsc28gaW4gYSBjb3VwbGUgb2Ygb3RoZXIgcGxhY2VzLgoKCiAg
c3RydWN0IGdydWJfZWZpX2NvbmZpZ3VyYXRpb25fdGFibGUKICB7CiAgICBncnViX2d1aWRfdCB2
ZW5kb3JfZ3VpZDsKICAgIHZvaWQgKnZlbmRvcl90YWJsZTsKICB9IEdSVUJfUEFDS0VEOwoKYW5k
CgogIHN0cnVjdCBncnViX2dwdF9wYXJ0ZW50cnkKICB7CiAgICBncnViX2d1aWRfdCB0eXBlOwog
ICAgZ3J1Yl9ndWlkX3QgZ3VpZDsKICAgIGdydWJfdWludDY0X3Qgc3RhcnQ7CiAgICBncnViX3Vp
bnQ2NF90IGVuZDsKICAgIGdydWJfdWludDY0X3QgYXR0cmliOwogICAgY2hhciBuYW1lWzcyXTsK
ICB9IEdSVUJfUEFDS0VEOwoKCgpJcyB0aGlzIHdoYXQgeW91IG1lYW4sIFZsYWRpbWlyPwoKT2xp
dmVyCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
