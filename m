Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B2741CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 06:59:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4DH2-0003jG-RB; Thu, 02 Oct 2025 02:58:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4DGz-0003im-Ay
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:58:41 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4DGq-0002Sz-IW
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:58:41 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3ee13baf2e1so371314f8f.3
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 23:58:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759388301; x=1759993101; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hhiIOBU5POBOJwrt4thzUqe4IS5RbSWxqXfbeCmntMw=;
 b=OYmbSk8be5pMg+hoWQYTiQ2I5UkhvGTttamJhJCe4Pfl0tg+ppv2i8wvviQOjXmS7C
 DZXTyGWRGA8WToqTAJDiHNl/5LZjKDldFr3NvNXYIMJRAv+iW/4wktsxgSct0sRdbWQJ
 Mi3qOSIASeGtYkfCBzKHTZ6pVbPe6A8ZwFABZHTJG/5Hd33nok/HFlsu591JjsCWA+ax
 mwcvBKsJRc1jSursCgcp+4Gb7u/IdUs4EX6GjzwdYK7GyCOP2mIQS3g5RJ+N6nU+wxo9
 qi24rPuHRzgJwOipzVtjX1GuT5Okku4A+Mf++cO+gc+v1wWZbBDo44SXdG3ek6EqDyW8
 U9RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759388301; x=1759993101;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=hhiIOBU5POBOJwrt4thzUqe4IS5RbSWxqXfbeCmntMw=;
 b=NppgvtLjloYH5epRxRjWj/Rv62btyuLdxCEXhbvsCcKM26Ebcmipl2o/SOQVa72qI2
 /ysShQKIgatcMA1BAWc7Jm3Gjqs8q2lUdZGbQ4fEoEUyhI9/bIe6qBLTYI8rR6a1eU63
 88l3IbrluJZRQJlAwGXJ8xczG1r6bnW7JSLvGE+VFyevakxS4i15BzRMzEgvmd9V5TRr
 cgej69+fZkveA13OP0sWexsaR9lgCKcNGqzIm7T392sxI9q7C2Kxd0MkZSCgzgxPEaM/
 sDpNjPxBGOT4YzwQk1HL8fai7zphHI1X+OuVUmS49fTMKxDpBtFnyM9CB0zogaRNLLyQ
 +8Xg==
X-Gm-Message-State: AOJu0YxjDqo5uMl5C6VgQdPuJA6YviZGoeBg3L98fBZ/1MnkBFVTWsmt
 ez5d4ybvgtO1mBLhUCCQxaqRDCL8B6VLT2YPXwajDpY780rdPuUWi9afK6vGgwUguzUGQmFlui6
 r2p1Ze3Y=
X-Gm-Gg: ASbGncs5w6wNja/Z9RwXymA65ARW0dxJvBdZ+nMmHPl7l8YIwZ2AU2RPK/c9MU4aiZv
 yHyPvmATa+y6gprNtxbQU+3ygjltrnqv5lksP/Wmj91wbadxc3YI6zk1QmRufAm0qd1MJfr9Yr4
 19a9YA3tE0jtRJlcQdB4W0k6Jd8WRsbJjiY44TKCeWAIwEoSFZnthgXRBY7kM3NPAwgm3Q3Q6M4
 QDfxPutr5CjIXjaT+rukMO9vmWOmjubKC/FSNSxzpNO7M3CRnaM2RpUWbihfP5++9DJfJOfliRQ
 kVO7/jUZ6iJp3xsdRrNL24vv2ozZg/5tjjYJCBKVXpFl56+xztLz1U1JpQepAtpI5xaEAPFlwfl
 Bdv9cKvMpQU4pk6s64N/fajCk6P6dev4j9Lxb46/koJUbYhwJePIpQvN5NrZ2BVNmL6nhz9bS8E
 2wDUtAthQCHq4uzWPVORwD5X1FtB9yxtit8IRUDZU=
X-Google-Smtp-Source: AGHT+IEReW2lZo16drGGtFjIafg/n6N7HjuaIjgFAup7CW3izrDQBVUBAC43oF+NTrZDS8oWPn3otg==
X-Received: by 2002:a05:6000:2482:b0:3e5:6dbd:2114 with SMTP id
 ffacd0b85a97d-4255781e5d9mr3853048f8f.59.1759388301532; 
 Wed, 01 Oct 2025 23:58:21 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-39cc-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:39cc:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-78b0209603asm1476501b3a.91.2025.10.01.23.58.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 23:58:21 -0700 (PDT)
Date: Thu, 2 Oct 2025 14:58:18 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] loader/i386/linux: Transfer EDID information to kernel
Message-ID: <ljzda65ryixp22rkdvwzqookqn2mrab5h3cusci3v4plyiqr6k@unollsd6jqun>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>
References: <20250916114900.266846-1-tzimmermann@suse.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250916114900.266846-1-tzimmermann@suse.de>
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=mchang@suse.com; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
Cc: Michael Chang <mchang@suse.com>, Thomas Zimmermann <tzimmermann@suse.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBTZXAgMTYsIDIwMjUgYXQgMDE6NDg6NDVQTSArMDIwMCwgVGhvbWFzIFppbW1lcm1h
bm4gd3JvdGU6Cj4gVGhlIExpbnV4IGtlcm5lbCdzIHN0cnVjdCBib290cGFyYW1zIHByb3ZpZGVz
IGEgZmllbGQgYXQgb2Zmc2V0IDB4MTQwCj4gZm9yIHN0b3JpbmcgYW4gRURJRCBoZWFkZXIuIENv
cHkgdGhlIHZpZGVvIGFkYXB0ZXIncyBkYXRhIHRvIHRoZSBmaWVsZC4KPiAKPiBUaGUgZWRpZF9p
bmZvIGZpZWxkIHdhcyBhZGRlZCBpbiAyMDAzIChzZWUgIltGQkRFVl0gRURJRCBzdXBwb3J0IGZy
b20KPiBPcGVuRmlybXdhcmUgb24gUFBDIHBsYXRvZm9ybXMgYW5kIGZyb20gdGhlIEJJT1Mgb24g
aW50ZWwgcGxhdGZvcm1zLiIpLAo+IGJ1dCBvbmx5IGdvdCB1c2VhYmxlIGluIDIwMDQgKHNlZSAi
W1BBVENIXSBGaXggRURJRF9JTkZPIGluIHplcm8tcGFnZSIpLgo+IFRoZSBib290IHByb3RvY29s
IHdhcyBhdCB2ZXJzaW9uIDIuMDMgYXQgdGhhdCB0aW1lLgo+IAo+IFRoZSBmaWVsZCB3YXMgbmV2
ZXIgdXNlZCBtdWNoLCBidXQgd2l0aCB0aGUgcmVjZW50IGFkZGl0aW9uIG9mIHRoZSBlZmlkcm0K
PiBhbmQgdmVzYWRybSBkcml2ZXJzIHRvIHRoZSBrZXJuZWwsIGl0IGJlY29tZXMgbXVjaCBtb3Jl
IHVzZWZ1bC4gQXMgd2l0aAo+IHRoZSBpbml0aWFsIHNjcmVlbiBzZXR1cCwgdGhlc2UgZHJpdmVy
cyBjYW4gbWFrZSB1c2Ugb2YgdGhlIHByb3ZpZGVkCj4gRURJRCBpbmZvcm1hdGlvbiBmb3IgYmFz
aWMgZGlzcGxheSBvdXRwdXQuCj4gCj4gU2lnbmVkLW9mZi1ieTogVGhvbWFzIFppbW1lcm1hbm4g
PHR6aW1tZXJtYW5uQHN1c2UuZGU+CgpSZXZpZXdlZC1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5n
QHN1c2UuY29tPgoKVGhhbmtzLApNaWNoYWVsCgo+IC0tLQo+ICBncnViLWNvcmUvbG9hZGVyL2kz
ODYvbGludXguYyB8IDE2ICsrKysrKysrKysrKysrKysKPiAgZ3J1Yi1jb3JlL3ZpZGVvL3ZpZGVv
LmMgICAgICAgfCAyMSArKysrKysrKysrKysrKysrKysrKysKPiAgaW5jbHVkZS9ncnViL3ZpZGVv
LmggICAgICAgICAgfCAgMiArKwo+ICAzIGZpbGVzIGNoYW5nZWQsIDM5IGluc2VydGlvbnMoKykK
PiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMgYi9ncnViLWNv
cmUvbG9hZGVyL2kzODYvbGludXguYwo+IGluZGV4IDEyNzMxZmViMi4uYWZjODY5OWJmIDEwMDY0
NAo+IC0tLSBhL2dydWItY29yZS9sb2FkZXIvaTM4Ni9saW51eC5jCj4gKysrIGIvZ3J1Yi1jb3Jl
L2xvYWRlci9pMzg2L2xpbnV4LmMKPiBAQCAtMjM0LDYgKzIzNCw3IEBAIGdydWJfZTgyMF9hZGRf
cmVnaW9uIChzdHJ1Y3QgZ3J1Yl9ib290X2U4MjBfZW50cnkgKmU4MjBfZW50cnksIGludCAqZTgy
MF9udW0sCj4gIHN0YXRpYyBncnViX2Vycl90Cj4gIGdydWJfbGludXhfc2V0dXBfdmlkZW8gKHN0
cnVjdCBsaW51eF9rZXJuZWxfcGFyYW1zICpwYXJhbXMpCj4gIHsKPiArICBzdHJ1Y3QgZ3J1Yl92
aWRlb19lZGlkX2luZm8gZWRpZF9pbmZvOwo+ICAgIHN0cnVjdCBncnViX3ZpZGVvX21vZGVfaW5m
byBtb2RlX2luZm87Cj4gICAgdm9pZCAqZnJhbWVidWZmZXI7Cj4gICAgZ3J1Yl9lcnJfdCBlcnI7
Cj4gQEAgLTI0NSw2ICsyNDYsMTkgQEAgZ3J1Yl9saW51eF9zZXR1cF92aWRlbyAoc3RydWN0IGxp
bnV4X2tlcm5lbF9wYXJhbXMgKnBhcmFtcykKPiAgICBpZiAoZHJpdmVyX2lkID09IEdSVUJfVklE
RU9fRFJJVkVSX05PTkUpCj4gICAgICByZXR1cm4gMTsKPiAgCj4gKyAgZXJyID0gZ3J1Yl92aWRl
b19nZXRfZWRpZCAoJmVkaWRfaW5mbyk7Cj4gKyAgaWYgKGVycikKPiArICAgIGdydWJfbWVtc2V0
ICgmZWRpZF9pbmZvLCAwLCBzaXplb2YgKGVkaWRfaW5mbykpOwo+ICsKPiArICAvKgo+ICsgICAq
IFdlIGNhbm5vdCB0cmFuc2ZlciBhbnkgZXh0ZW5zaW9ucy4gVGhlcmVmb3JlIGNsZWFyCj4gKyAg
ICogdGhlIGV4dGVuc2lvbiBmbGFnIGZyb20gdGhlIGNoZWNrc3VtIGFuZCBzZXQgdGhlCj4gKyAg
ICogZmllbGQgdG8gemVyby4gQWRkaW5nIHRoZSBleHRlbnNpb24gZmxhZyB0byB0aGUKPiArICAg
KiBjaGVja3N1bSBkb2VzIHRoZSB0cmljay4KPiArICAgKi8KPiArICBlZGlkX2luZm8uY2hlY2tz
dW0gKz0gZWRpZF9pbmZvLmV4dGVuc2lvbl9mbGFnOwo+ICsgIGVkaWRfaW5mby5leHRlbnNpb25f
ZmxhZyA9IDA7Cj4gKwo+ICAgIGVyciA9IGdydWJfdmlkZW9fZ2V0X2luZm9fYW5kX2ZpbmkgKCZt
b2RlX2luZm8sICZmcmFtZWJ1ZmZlcik7Cj4gIAo+ICAgIGlmIChlcnIpCj4gQEAgLTMzOCw2ICsz
NTIsOCBAQCBncnViX2xpbnV4X3NldHVwX3ZpZGVvIChzdHJ1Y3QgbGludXhfa2VybmVsX3BhcmFt
cyAqcGFyYW1zKQo+ICAgICAgfQo+ICAjZW5kaWYKPiAgCj4gKyAgZ3J1Yl9tZW1jcHkgKHBhcmFt
cy0+ZWRpZF9pbmZvLCAmZWRpZF9pbmZvLCBzaXplb2YgKHBhcmFtcy0+ZWRpZF9pbmZvKSk7Cj4g
Kwo+ICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+ICB9Cj4gIAo+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvdmlkZW8vdmlkZW8uYyBiL2dydWItY29yZS92aWRlby92aWRlby5jCj4gaW5kZXggODkz
N2RhNzQ1Li5iOTJiNzAzNmQgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL3ZpZGVvL3ZpZGVvLmMK
PiArKysgYi9ncnViLWNvcmUvdmlkZW8vdmlkZW8uYwo+IEBAIC04OSw2ICs4OSwyNyBAQCBncnVi
X3ZpZGVvX2dldF9pbmZvX2FuZF9maW5pIChzdHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gKm1v
ZGVfaW5mbywKPiAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiAgfQo+ICAKPiArLyogR2V0IGlu
Zm9ybWF0aW9uIGFib3V0IGNvbm5lY3RlZCBkaXNwbGF5LiAgKi8KPiArZ3J1Yl9lcnJfdAo+ICtn
cnViX3ZpZGVvX2dldF9lZGlkIChzdHJ1Y3QgZ3J1Yl92aWRlb19lZGlkX2luZm8gKmVkaWRfaW5m
bykKPiArewo+ICsgIGdydWJfZXJyX3QgZXJyOwo+ICsKPiArICBpZiAoISBncnViX3ZpZGVvX2Fk
YXB0ZXJfYWN0aXZlKQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJ
Q0UsICJubyB2aWRlbyBtb2RlIGFjdGl2YXRlZCIpOwo+ICsKPiArICBpZiAoZ3J1Yl92aWRlb19h
ZGFwdGVyX2FjdGl2ZS0+Z2V0X2VkaWQpCj4gKyAgICB7Cj4gKyAgICAgIGVyciA9IGdydWJfdmlk
ZW9fYWRhcHRlcl9hY3RpdmUtPmdldF9lZGlkIChlZGlkX2luZm8pOwo+ICsgICAgICBpZiAoZXJy
KQo+ICsJcmV0dXJuIGVycjsKPiArICAgIH0KPiArICBlbHNlCj4gKyAgICBncnViX21lbXNldCAo
ZWRpZF9pbmZvLCAwLCBzaXplb2YgKCplZGlkX2luZm8pKTsKPiArCj4gKyAgcmV0dXJuIEdSVUJf
RVJSX05PTkU7Cj4gK30KPiArCj4gIC8qIERldGVybWluZSBvcHRpbWl6ZWQgYmxpdHRpbmcgZm9y
bWF0aW9uIGZvciBzcGVjaWZpZWQgdmlkZW8gbW9kZSBpbmZvLiAgKi8KPiAgZW51bSBncnViX3Zp
ZGVvX2JsaXRfZm9ybWF0Cj4gIGdydWJfdmlkZW9fZ2V0X2JsaXRfZm9ybWF0IChzdHJ1Y3QgZ3J1
Yl92aWRlb19tb2RlX2luZm8gKm1vZGVfaW5mbykKPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnVi
L3ZpZGVvLmggYi9pbmNsdWRlL2dydWIvdmlkZW8uaAo+IGluZGV4IDlkYWMwZjM3OS4uNzYxZWU5
OTRhIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi92aWRlby5oCj4gKysrIGIvaW5jbHVkZS9n
cnViL3ZpZGVvLmgKPiBAQCAtNDQ1LDYgKzQ0NSw4IEBAIGdydWJfZXJyX3QgRVhQT1JUX0ZVTkMg
KGdydWJfdmlkZW9fZ2V0X2luZm8pIChzdHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gKm1vZGVf
Cj4gIGdydWJfZXJyX3QgRVhQT1JUX0ZVTkMgKGdydWJfdmlkZW9fZ2V0X2luZm9fYW5kX2Zpbmkp
IChzdHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gKm1vZGVfaW5mbywKPiAgCQkJCQkgdm9pZCAq
KmZyYW1lYnVmZmVyKTsKPiAgCj4gK2dydWJfZXJyX3QgRVhQT1JUX0ZVTkMgKGdydWJfdmlkZW9f
Z2V0X2VkaWQpIChzdHJ1Y3QgZ3J1Yl92aWRlb19lZGlkX2luZm8gKmVkaWRfaW5mbyk7Cj4gKwo+
ICBlbnVtIGdydWJfdmlkZW9fYmxpdF9mb3JtYXQgRVhQT1JUX0ZVTkMoZ3J1Yl92aWRlb19nZXRf
YmxpdF9mb3JtYXQpIChzdHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gKm1vZGVfaW5mbyk7Cj4g
IAo+ICBncnViX2Vycl90IGdydWJfdmlkZW9fc2V0X3BhbGV0dGUgKHVuc2lnbmVkIGludCBzdGFy
dCwgdW5zaWduZWQgaW50IGNvdW50LAo+IC0tIAo+IDIuNTEuMAo+IAo+IAo+IF9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
