Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5B063E93701
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 10:39:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoLlC-00057d-Lk; Thu, 05 Oct 2023 06:39:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qoLlB-00057D-Dq
 for grub-devel@gnu.org; Thu, 05 Oct 2023 06:39:13 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qoLl6-0007gs-45
 for grub-devel@gnu.org; Thu, 05 Oct 2023 06:39:13 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1696502346;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ubYWLaEf4DRFDFFOw7OSRDdIg0bKOEzqXDLaY8znpIw=;
 b=E5qFRhZaAZVAF2wUnQOQk13ZarLyeNqfRdq1Pyq+hvz58uQrNxTgYNTpUPRtFhUJIWE5vX
 wcZIim+5JYsrkj1wWYQkECepbaPJDIv3io1rhanQCgIIcgCDloKa6iDEGzYjAXmd9a5Mz9
 +6f131zDqPjwz1xrgNInNaNnp5chLnA=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-610-9woJ3OEbO4-yLtbgLX3lFg-1; Thu, 05 Oct 2023 06:39:04 -0400
X-MC-Unique: 9woJ3OEbO4-yLtbgLX3lFg-1
Received: by mail-lj1-f197.google.com with SMTP id
 38308e7fff4ca-2c296e65035so7687711fa.3
 for <grub-devel@gnu.org>; Thu, 05 Oct 2023 03:39:04 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696502343; x=1697107143;
 h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
 :from:references:in-reply-to:mime-version:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=ubYWLaEf4DRFDFFOw7OSRDdIg0bKOEzqXDLaY8znpIw=;
 b=juYEWBMmPW/MoM9jhu/nJgsPO/uPjRnethdFWcLO89wIq7vTx0kGofly9X5B7iBNXz
 gHz8HpyG6Pgv8HfnMqP5wLXQTQSXKp9dXAsmVPBe9SCGxKKJLDYLRses95ntJ8tbhiyb
 biEGO2cpp/HWVBhoPxHMbHY06fKHFzuUTQ/ouw85KX3cx77CWDpA3srzcAZD38UtliHv
 ISQRmqxKuHtoALjbTwkVSdSOrQ8WQLcl/7BBNReh6PnviBE2cWzf0aU5dWpOE1K23olx
 VJia73BAlEEHbeQT/kvXDz2XLA8lKZHexMa8ZrE0olQ23vnHlTpVn2s57ccGI08WGSy5
 7wJg==
X-Gm-Message-State: AOJu0Yxask4fiZRJtvHAPPTMHGz2oCkM0PH22LKUTK2hYhdFMUfgK7eD
 fI2Lkp4PEpXCrgf5ded37Kd6s3pNf1rwqR9HZscRHOmlr87XTsl4my8NueZudGe1u/Cx7tqmthp
 j76u984FOb8wjVAFWu8dH5Hel/gQ8kpqIokg=
X-Received: by 2002:a2e:b348:0:b0:2bc:f41a:d9bc with SMTP id
 q8-20020a2eb348000000b002bcf41ad9bcmr4384638lja.25.1696502342929; 
 Thu, 05 Oct 2023 03:39:02 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEUXCcHIqgLUMLKXtct2M1X/77n20Sy/e3PwfShBe5lLBoLP1GDznqkew5Zwr7ViTqWzsf37ux9oSWsceATYuw=
X-Received: by 2002:a2e:b348:0:b0:2bc:f41a:d9bc with SMTP id
 q8-20020a2eb348000000b002bcf41ad9bcmr4384622lja.25.1696502342607; Thu, 05 Oct
 2023 03:39:02 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 5 Oct 2023 03:39:02 -0700
MIME-Version: 1.0
In-Reply-To: <CA+bRGFo+bsu8VJ4H3-ud5OprtYYe0phUTEi1DOfhSJ5fqdEuJQ@mail.gmail.com>
References: <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <6EDC334A-4B71-421A-8CCB-C073FD221E6C@texair.net>
 <92b5c74b2e7d3e2e8953d53a2339bcd300f85203.camel@physik.fu-berlin.de>
 <C7D8328D-4917-4587-9BDB-CBDC30902DED@texair.net>
 <CA+bRGFqdbMgXV4YqHadt71GQ8pk6k-ZkNcxhYC2F58S2tu0zXQ@mail.gmail.com>
 <0f7d88bce3d1d5a4b879f273cdfa8934c686e73a.camel@physik.fu-berlin.de>
 <CAMj1kXEyfs3-y+GpuOXhaUOD+SM5i5cLH1UW-c7__usENXnkZQ@mail.gmail.com>
 <CAEaD8JOFV_wDUb=c2ComeCVviiHD=5ENRCwPch=TcxGz2PLvqg@mail.gmail.com>
 <CAMj1kXF-uZd5uBFkSMfX5YhWhCM5hZWYwy+prPztix0fc+zYAA@mail.gmail.com>
 <CA+bRGFo+bsu8VJ4H3-ud5OprtYYe0phUTEi1DOfhSJ5fqdEuJQ@mail.gmail.com>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Thu, 5 Oct 2023 03:39:02 -0700
Message-ID: <CA+bRGFoHQpnX+ZfTZYcWkdg48WP7Dpy8S7chdK3jtW55X=844g@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Ard Biesheuvel <ardb@kernel.org>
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
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

cmUtYWRkaW5nIEFyZCwgd2hvIHdhcyBkcm9wcGVkIGR1ZSB0byBhIGJ1ZyBpbiBteSBNVUEgLSBz
b3JyeS4KCkkgc2VlbXMgdGhhdCByZW1vdmluZyB0aGUgcGFja2VkIGF0dHJpYnV0ZSBmcm9tIHRo
ZSBHVUlEIHN0cnVjdCBhbG9uZQpkb2VzIG5vdCBzb2x2ZSBpdC4KCkkgYW0gYWJvdXQgdG8gcG9z
dCBhIHJldmVydCBvZiB0aGUgd2hvbGUgR1VJRCB0aGluZyBzbyB3ZSBjYW4gbW92ZSBvbgp3aXRo
IHRoZSAyLjEyIHJlbGVhc2UuIElmIHdlIHdhbnQgdGhpcyBmZWF0dXJlLCBJIGNhbiBzcGVuZCBz
b21lIHRpbWUgb24KR1VJRHMgYWZ0ZXIgdGhlIHJlbGVhc2UuCgpPbGl2ZXIKClF1b3RpbmcgT2xp
dmVyIFN0ZWZmZW4gKDIwMjMtMDktMTMgMTM6NDg6MjEpCj4gT24gV2VkLCBTZXAgMTMsIDIwMjMg
YXQgMTo0M+KAr1BNIEFyZCBCaWVzaGV1dmVsIDxhcmRiQGtlcm5lbC5vcmc+IHdyb3RlOgo+ID4K
PiA+IE9uIFdlZCwgMTMgU2VwdCAyMDIzIGF0IDEzOjQyLCBWbGFkaW1pciAncGhjb2RlcicgU2Vy
YmluZW5rbwo+ID4gPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKPiA+ID4KPiA+ID4KPiA+ID4K
PiA+ID4gTGUgbWVyLiAxMyBzZXB0LiAyMDIzLCAxMjozMywgQXJkIEJpZXNoZXV2ZWwgPGFyZGJA
a2VybmVsLm9yZz4gYSDDqWNyaXQgOgo+ID4gPj4KPiA+ID4+IE9uIFdlZCwgMTMgU2VwdCAyMDIz
IGF0IDEyOjE4LCBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6Cj4gPiA+PiA8Z2xhdWJpdHpAcGh5
c2lrLmZ1LWJlcmxpbi5kZT4gd3JvdGU6Cj4gPiA+PiA+Cj4gPiA+PiA+IEhpIE9saXZlciEKPiA+
ID4+ID4KPiA+ID4+ID4gT24gV2VkLCAyMDIzLTA5LTEzIGF0IDEyOjE0ICswMjAwLCBPbGl2ZXIg
U3RlZmZlbiB3cm90ZToKPiA+ID4+ID4gPiBPbiBXZWQsIFNlcCAxMywgMjAyMyBhdCA2OjEw4oCv
QU0gUGVkcm8gTWlndWVsIEp1c3RvIDxwbXNqdEB0ZXhhaXIubmV0PiB3cm90ZToKPiA+ID4+ID4g
PiA+Cj4gPiA+PiA+ID4gPgo+ID4gPj4gPiA+ID4gSSBjYW4gY29uZmlybSB0aGF0LCB0YWtpbmcg
WzFdWzJdIGFuZCBtYWtpbmcgWzNdIG9uIHRvcCBvZiBpdCwgbXkgTW9udHZhbGUtYmFzZWQgcngy
NjYwIG1hY2hpbmUgc3RpbGwgYm9vdHMgZmluZS4KPiA+ID4+ID4gPgo+ID4gPj4gPiA+IFdvbmRl
cmZ1bCEgVGhhbmtzIGZvciB0ZXN0aW5nIQo+ID4gPj4gPgo+ID4gPj4gPiBBcmUgeW91IGdvaW5n
IHRvIHN1Ym1pdCBhIHBhdGNoIHRvIGZpeCB0aGUgaXNzdWUgd2l0aCB0aGUgbmV3IGluZm9ybWF0
aW9uPwo+ID4gPj4gPgo+ID4gPj4gPiBXb3VsZCBiZSBncmVhdCBpZiB0aGUgYnVnIGNvdWxkIGJl
IGZpeGVkIGJlZm9yZSB0aGUgMi4xMiByZWxlYXNlLgo+ID4gPj4gPgo+ID4gPj4KPiA+ID4+IFll
cywgdGhpcyBuZWVkcyB0byBiZSBmaXhlZC4gVGhlIEVGSSBHVUlEIHR5cGUgc2hvdWxkIG5vdCBo
YXZlIHRoZQo+ID4gPj4gcGFja2VkIGF0dHJpYnV0ZSBpbiB0aGUgZ2VuZXJhbCBjYXNlLCBvbmx5
IGluIHBsYWNlcyB3aGVyZSBpdCBjb3VsZAo+ID4gPj4gcmVhbGx5IGFwcGVhciBtaXNhbGlnbmVk
IChlLmcuLCBpbiBkZXZpY2UgcGF0aCBub2RlcyksIGFsdGhvdWdoIEkKPiA+ID4+IHN1c3BlY3Qg
dGhhdCBhZGRpbmcgdGhlIHBhY2tlZCBhdHRyaWJ1dGUgdG8gdGhlIG91dGVyIHN0cnVjdCB3b3Vs
ZCBiZQo+ID4gPj4gc3VmZmljaWVudCB0aGVyZSAoZ2l2ZW4gdGhhdCB0aGUgZ3VpZCBzdHJ1Y3Qg
aGFzIG5vIGludGVybmFsIHBhZGRpbmcKPiA+ID4+IHNvIHRoZSBhdHRyaWJ1dGUgb25seSBhZmZl
Y3RzIGl0cyBtaW5pbXVtIGFsaWdubWVudCkKPiA+ID4+Cj4gPiA+PiBFLmcsCj4gPiA+Pgo+ID4g
Pj4gc3RydWN0IGdydWJfZWZpX3ZlbmRvcl9kZXZpY2VfcGF0aAo+ID4gPj4gewo+ID4gPj4gICBn
cnViX2VmaV9kZXZpY2VfcGF0aF90IGhlYWRlcjsKPiA+ID4+ICAgZ3J1Yl9ndWlkX3QgdmVuZG9y
X2d1aWQ7Cj4gPiA+PiAgIGdydWJfZWZpX3VpbnQ4X3QgdmVuZG9yX2RlZmluZWRfZGF0YVswXTsK
PiA+ID4+IH0gR1JVQl9QQUNLRUQ7Cj4gPiA+Cj4gPiA+IFRyaWVkIHRoaXMuIENvbXBpbGVyIGRv
ZXNuJ3QgYWxsb3cgaXQKPiA+Cj4gPiBUcmllZCB3aGF0IGV4YWN0bHk/IFRoaXMgaXMganVzdCBj
b3B5L3Bhc3RlIGZyb20gdGhlIGV4aXN0aW5nIHRyZWUKPgo+IFdpdGgKPgo+IGRpZmYgLS1naXQg
YS9pbmNsdWRlL2dydWIvdHlwZXMuaCBiL2luY2x1ZGUvZ3J1Yi90eXBlcy5oCj4gaW5kZXggMGQ5
NjAwNmZlLi5mYjBkZmM4YjYgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL3R5cGVzLmgKPiAr
KysgYi9pbmNsdWRlL2dydWIvdHlwZXMuaAo+IEBAIC0zNzYsNyArMzc2LDcgQEAgc3RydWN0IGdy
dWJfZ3VpZAo+ICAgIGdydWJfdWludDE2X3QgZGF0YTI7Cj4gICAgZ3J1Yl91aW50MTZfdCBkYXRh
MzsKPiAgICBncnViX3VpbnQ4X3QgZGF0YTRbOF07Cj4gLX0gR1JVQl9QQUNLRUQ7Cj4gK307Cj4g
IHR5cGVkZWYgc3RydWN0IGdydWJfZ3VpZCBncnViX2d1aWRfdDsKPiAgI2VuZGlmIC8qICEgR1JV
Ql9UWVBFU19IRUFERVIgKi8KPgo+IEkgZ2V0Ogo+Cj4gWy4uLl0KPiBjb21tYW5kcy9lZmkvbG9h
ZGJpb3MuYzogSW4gZnVuY3Rpb24g4oCYZmFrZV9iaW9zX2RhdGHigJk6Cj4gY29tbWFuZHMvZWZp
L2xvYWRiaW9zLmM6MTA5Ojk6IHdhcm5pbmc6IHRha2luZyBhZGRyZXNzIG9mIHBhY2tlZAo+IG1l
bWJlciBvZiDigJhzdHJ1Y3QgZ3J1Yl9lZmlfY29uZmlndXJhdGlvbl90YWJsZeKAmSBtYXkgcmVz
dWx0IGluIGFuCj4gdW5hbGlnbmVkIHBvaW50ZXIgdmFsdWUgWy1XYWRkcmVzcy1vZi1wYWNrZWQt
bWVtYmVyXQo+ICAgMTA5IHwgICAgICAgICAmZ3J1Yl9lZmlfc3lzdGVtX3RhYmxlLT5jb25maWd1
cmF0aW9uX3RhYmxlW2ldLnZlbmRvcl9ndWlkOwo+ICAgICAgIHwgICAgICAgICBefn5+fn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+Cj4gY29tbWFu
ZHMvcHJvYmUuYzogSW4gZnVuY3Rpb24g4oCYZ3J1Yl9jbWRfcHJvYmXigJk6Cj4gY29tbWFuZHMv
cHJvYmUuYzoxMzI6MjI6IHdhcm5pbmc6IHRha2luZyBhZGRyZXNzIG9mIHBhY2tlZCBtZW1iZXIg
b2YKPiDigJhzdHJ1Y3QgZ3J1Yl9ncHRfcGFydGVudHJ54oCZIG1heSByZXN1bHQgaW4gYW4gdW5h
bGlnbmVkIHBvaW50ZXIgdmFsdWUKPiBbLVdhZGRyZXNzLW9mLXBhY2tlZC1tZW1iZXJdCj4gICAx
MzIgfCAgICAgICAgICAgICAgIGd1aWQgPSAmZW50cnkuZ3VpZDsKPiAgICAgICB8ICAgICAgICAg
ICAgICAgICAgICAgIF5+fn5+fn5+fn5+Cj4gWy4uLl0KPgo+IGFsc28gaW4gYSBjb3VwbGUgb2Yg
b3RoZXIgcGxhY2VzLgo+Cj4KPiAgIHN0cnVjdCBncnViX2VmaV9jb25maWd1cmF0aW9uX3RhYmxl
Cj4gICB7Cj4gICAgIGdydWJfZ3VpZF90IHZlbmRvcl9ndWlkOwo+ICAgICB2b2lkICp2ZW5kb3Jf
dGFibGU7Cj4gICB9IEdSVUJfUEFDS0VEOwo+Cj4gYW5kCj4KPiAgIHN0cnVjdCBncnViX2dwdF9w
YXJ0ZW50cnkKPiAgIHsKPiAgICAgZ3J1Yl9ndWlkX3QgdHlwZTsKPiAgICAgZ3J1Yl9ndWlkX3Qg
Z3VpZDsKPiAgICAgZ3J1Yl91aW50NjRfdCBzdGFydDsKPiAgICAgZ3J1Yl91aW50NjRfdCBlbmQ7
Cj4gICAgIGdydWJfdWludDY0X3QgYXR0cmliOwo+ICAgICBjaGFyIG5hbWVbNzJdOwo+ICAgfSBH
UlVCX1BBQ0tFRDsKPgo+Cj4KPiBJcyB0aGlzIHdoYXQgeW91IG1lYW4sIFZsYWRpbWlyPwo+Cj4g
T2xpdmVyCgotLQrwn46pT2xpdmVyIFN0ZWZmZW4gKGhlL2hpbSkgLSBTb2Z0d2FyZSBFbmdpbmVl
ciwgVmlydHVhbGl6YXRpb24KUmVkIEhhdCBHbWJIIDxodHRwczovL3d3dy5yZWRoYXQuY29tL2Rl
L2dsb2JhbC9kYWNoPiwKUmVnaXN0ZXJlZCBzZWF0OiBXZXJuZXItdm9uLVNpZW1lbnMtUmluZyAx
MiwgRC04NTYzMCBHcmFzYnJ1bm4sIEdlcm1hbnkKQ29tbWVyY2lhbCByZWdpc3RlcjogQW10c2dl
cmljaHQgTcO8bmNoZW4vTXVuaWNoLCBIUkIgMTUzMjQzLApNYW5hZ2luZyBEaXJlY3RvcnM6IFJ5
YW4gQmFybmhhcnQsIENoYXJsZXMgQ2FjaGVyYSwgTWljaGFlbCBPJ05laWxsLApBbXkgUm9zcwoK
RXZlcnlvbmUgaGFzIGRpZmZlcmVudCB3b3JraW5nIGhvdXJz4oCmIFBsZWFzZSBkbyBub3QgZmVl
bCBvYmxpZ2F0ZWQgdG8KcmVwbHkgb3V0c2lkZSBvZiB5b3VyIG5vcm1hbCB3b3JrIHNjaGVkdWxl
LgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
