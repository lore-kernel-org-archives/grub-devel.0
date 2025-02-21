Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1EF54C021B2
	for <grub-devel@archiver.kernel.org>; Fri, 21 Feb 2025 01:15:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tlHda-0001La-Q3; Thu, 20 Feb 2025 20:15:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tlHdZ-0001LD-4n
 for grub-devel@gnu.org; Thu, 20 Feb 2025 20:15:29 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1tlHdX-00085v-41
 for grub-devel@gnu.org; Thu, 20 Feb 2025 20:15:28 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-38f22fe8762so776662f8f.2
 for <grub-devel@gnu.org>; Thu, 20 Feb 2025 17:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1740100524; x=1740705324; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=pjuKitezQYg+ohnahM/ctu1I/SLR4Yemlj3FuY+HQvw=;
 b=cgz2DK4T/+4RgknhKvKQSZ0VIgea0bcflthdQ37k3NEE5bOChWYnDQo0EYkE7550IU
 hUDJYkSyzNaXnnWUlu1y3JMVG9X5Qt1oeztXNI9W6uYpHQd52dvQpeGZaE35nB2rqWe7
 ZnW4tyZh6cmuHP+lZjW9DPQQ5IwJvJ091rIq3mYZss6C+HCFSOfh+yL2lTVKa3LBCeF4
 yCVBWN+KurNw733ADXsB7Tzp1/yBIk/QChNVLwxPywQvsW+91MR/cpEOJIHTjY8HvbS4
 NnD0CJQJdrT8IeEnkCzvCrY1bhSZA0ITH8OrC/uBJMdGKPR+Xv3H8TwrbTJBaeoZvA+e
 /DRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740100524; x=1740705324;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=pjuKitezQYg+ohnahM/ctu1I/SLR4Yemlj3FuY+HQvw=;
 b=BDkU0b7nLVDL6T2lKMQrsdyU0yuuMigLuiGy+A+RolxDoKe4MjhxXtYu8eNqLM9i2t
 9p0CGGmP4j27aNj5DKGDqgXf93LqCaO55lmj4lgyucjFuAwFHjZdYdjlTo50/WGUrnLt
 UF5XIQOKPuOur1sYGRS+BcK515IBTDHrzlEzDVhr++4KVXeM+34lPy5ZhHQKC0df/fl9
 j+stwXy8D4pVWt4253aVJnd6YQbTNrthJhAJ7W351OgtEQrRvK4M50Y6Q6EIlvez6ZdL
 tQ6uPcFDzNZ9I0YxsdokXf+TmVwQqMV5h3fLMK4Z3fx9jyRGGCt8Km4KnCNpoS/M/DJO
 tuEA==
X-Gm-Message-State: AOJu0YzHUE8FAzsdM57zk7lDxLZ57ia6heQQD5EmYLPq/7Ynky14Mk32
 hvMXzQziIzEf0DSTmXs73oqA9ZSGg921kJWhR4uLIaXotZLKdCISyBf8zvotH3OGgevlXSL9UmP
 x
X-Gm-Gg: ASbGncu1sYNvaTyN+g3ToEM0VGFOb93+hiApqh2zBX18Ys2+8Z1zNkERChVc6PjmEhh
 2up5Ae9LuSpR0cIbyf0qqobo2YvU0ffArDlRt7gOmDjFWBaibZBy9UzfGEkNLiFycfadbpamXzH
 SGyOMh1v3pgmC/4IIqIdAsV1/PdG4BryfJCuglejd4D6O5LDc1pIsSa2U4wzc25sCotssZt1CtV
 v7W9LOG3Ss9L9tAa5dMBkSGB7t3RFNahAOiUFqPaV4+k0AfKZfK0fWh3ZQiuL65BhOk+wckZhI2
 cacJq4lGYWGb1C0VPkhgKvjTKqPyCCS1VkLYtrI2mXpJ/8vBwVuWModr/PLVYh1NIo4LIfF0s9m
 ELWb05Ew=
X-Google-Smtp-Source: AGHT+IGzIog3D7LJ8bzY//L7i3O00mvW0HWEQPGB9UMfri5FbQ7WazAjjBPo8GSXyvDpS1uhjDO5+w==
X-Received: by 2002:a5d:6d82:0:b0:38f:2b49:7bfe with SMTP id
 ffacd0b85a97d-38f6f0ae7eamr1004824f8f.47.1740100524033; 
 Thu, 20 Feb 2025 17:15:24 -0800 (PST)
Received: from localhost
 (2001-b011-300c-18bf-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:18bf:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-220d556c704sm128864575ad.164.2025.02.20.17.15.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Feb 2025 17:15:23 -0800 (PST)
Date: Fri, 21 Feb 2025 09:15:20 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [SECURITY PATCH 14/73] fs/ext2: Fix out-of-bounds read for
 inline extents
Message-ID: <7uajwthpnhca4peknvczesk2dfgryv36qct4im77w2sddhd3zx@xkrd7cebc2ky>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>, 
 Daniel Kiper <daniel.kiper@oracle.com>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-14-daniel.kiper@oracle.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250218180119.16617-14-daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=mchang@suse.com; helo=mail-wr1-x436.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkKClVuZm9ydHVuYXRlbHkgdGhpcyBmaXggZGlkIG5vdCBnbyB0aHJvdWdoIGFuZCBtYXkgY2F1
c2UgaXNzdWVzIHdoZW4KcmVhZGluZyBsYXJnZXIgZmlsZXMsIHN1Y2ggYXMgdGhlIGluaXRpYWwg
cmFtZGlzay4gSSBoYXZlIHBvc3RlZCBhIG5ldwpwYXRjaCBpbiB0aGUgaG9wZSB0aGF0IHRoZSBw
cm9ibGVtIHdpbGwgYmUgY29ycmVjdGx5IGFkZHJlc3NlZCB0aGlzCnRpbWUuCgpTb3JyeSBmb3Ig
dGhlIHRyb3VibGUuCgpNaWNoYWVsCgpPbiBUdWUsIEZlYiAxOCwgMjAyNSBhdCAwNzowMDoyMFBN
ICswMTAwLCBEYW5pZWwgS2lwZXIgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gRnJvbTogTWljaGFl
bCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgo+IAo+IFdoZW4gaW5saW5lIGV4dGVudHMgYXJlIHVz
ZWQsIGkuZS4gdGhlIGV4dGVudCB0cmVlIGRlcHRoIGVxdWFscyB6ZXJvLAo+IGEgbWF4aW11bSBv
ZiBmb3VyIGVudHJpZXMgY2FuIGZpdCBpbnRvIHRoZSBpbm9kZSdzIGRhdGEgYmxvY2suIElmIHRo
ZQo+IGV4dGVudCBoZWFkZXIgc3RhdGVzIGEgbnVtYmVyIG9mIGVudHJpZXMgZ3JlYXRlciB0aGFu
IGZvdXIgdGhlIGN1cnJlbnQKPiBleHQyIGltcGxlbWVudGF0aW9uIGNhdXNlcyBhbiBvdXQtb2Yt
Ym91bmRzIHJlYWQuIEZpeCB0aGlzIGlzc3VlIGJ5Cj4gY2FwcGluZyB0aGUgbnVtYmVyIG9mIGV4
dGVudHMgdG8gZm91ciB3aGVuIHJlYWRpbmcgaW5saW5lIGV4dGVudHMuCj4gCj4gUmVwb3J0ZWQt
Ynk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hh
ZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2ZzL2V4dDIuYyB8IDEw
ICsrKysrKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlv
bigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvZXh0Mi5jIGIvZ3J1Yi1jb3JlL2Zz
L2V4dDIuYwo+IGluZGV4IGUxY2M1ZTYyYS4uM2Y5ZjZiMjA4IDEwMDY0NAo+IC0tLSBhL2dydWIt
Y29yZS9mcy9leHQyLmMKPiArKysgYi9ncnViLWNvcmUvZnMvZXh0Mi5jCj4gQEAgLTQ5NSw2ICs0
OTUsOCBAQCBncnViX2V4dDJfcmVhZF9ibG9jayAoZ3J1Yl9mc2hlbHBfbm9kZV90IG5vZGUsIGdy
dWJfZGlza19hZGRyX3QgZmlsZWJsb2NrKQo+ICAgICAgICBzdHJ1Y3QgZ3J1Yl9leHQ0X2V4dGVu
dCAqZXh0Owo+ICAgICAgICBpbnQgaTsKPiAgICAgICAgZ3J1Yl9kaXNrX2FkZHJfdCByZXQ7Cj4g
KyAgICAgIGdydWJfdWludDE2X3QgbmVudDsKPiArICAgICAgY29uc3QgZ3J1Yl91aW50MTZfdCBt
YXhfaW5saW5lX2V4dCA9IHNpemVvZiAoaW5vZGUtPmJsb2NrcykgLyBzaXplb2YgKCpleHQpIC0g
MTsgLyogTWludXMgMSBleHRlbnQgaGVhZGVyLiAqLwo+ICAKPiAgICAgICAgaWYgKGdydWJfZXh0
NF9maW5kX2xlYWYgKGRhdGEsIChzdHJ1Y3QgZ3J1Yl9leHQ0X2V4dGVudF9oZWFkZXIgKikgaW5v
ZGUtPmJsb2Nrcy5kaXJfYmxvY2tzLAo+ICAJCQkgICAgICAgZmlsZWJsb2NrLCAmbGVhZikgIT0g
R1JVQl9FUlJfTk9ORSkKPiBAQCAtNTA4LDcgKzUxMCwxMyBAQCBncnViX2V4dDJfcmVhZF9ibG9j
ayAoZ3J1Yl9mc2hlbHBfbm9kZV90IG5vZGUsIGdydWJfZGlza19hZGRyX3QgZmlsZWJsb2NrKQo+
ICAgICAgICAgIHJldHVybiAwOwo+ICAKPiAgICAgICAgZXh0ID0gKHN0cnVjdCBncnViX2V4dDRf
ZXh0ZW50ICopIChsZWFmICsgMSk7Cj4gLSAgICAgIGZvciAoaSA9IDA7IGkgPCBncnViX2xlX3Rv
X2NwdTE2IChsZWFmLT5lbnRyaWVzKTsgaSsrKQo+ICsKPiArICAgICAgbmVudCA9IGdydWJfbGVf
dG9fY3B1MTYgKGxlYWYtPmVudHJpZXMpOwo+ICsKPiArICAgICAgaWYgKGxlYWYtPmRlcHRoID09
IDApCj4gKwluZW50ID0gZ3J1Yl9taW4gKG5lbnQsIG1heF9pbmxpbmVfZXh0KTsKPiArCj4gKyAg
ICAgIGZvciAoaSA9IDA7IGkgPCBuZW50OyBpKyspCj4gICAgICAgICAgewo+ICAgICAgICAgICAg
aWYgKGZpbGVibG9jayA8IGdydWJfbGVfdG9fY3B1MzIgKGV4dFtpXS5ibG9jaykpCj4gICAgICAg
ICAgICAgIGJyZWFrOwo+IC0tIAo+IDIuMTEuMAo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBH
cnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
