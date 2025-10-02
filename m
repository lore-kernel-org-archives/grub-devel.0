Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00104CAC5B0
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 05:55:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4CGR-0000Mn-G6; Thu, 02 Oct 2025 01:54:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4CGJ-0000KP-Ni
 for grub-devel@gnu.org; Thu, 02 Oct 2025 01:53:55 -0400
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4CG5-0004f3-Jl
 for grub-devel@gnu.org; Thu, 02 Oct 2025 01:53:54 -0400
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-46e5980471eso2760625e9.2
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 22:53:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759384415; x=1759989215; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=CPNlj4ygHL7t4Jeo2P8ffZx5Pg69y0ca27orLteiKL8=;
 b=ayIXQdI8qjHkh7hSr+kXPsRhxwQ9Wlp+MlhD+R6v9jo04krtGOF65spiGYFmF9qOtC
 ksLDQy6P0m5wXTtRdEbCfKZAhr4RWLP4yYzbMB6ixGKm/cAan0IQS/qscxgRHSBTs5l1
 Ib17/x/VoGZ6KdNPsxYMxijDML8f4BQzsBQ5nlX+BQarS0+u1iMknM28I/3/FfvW7/22
 2VKC9mmbPxO9ijqoXPZpq7sfQIG/tOPGrKhWEUn6vCDjED/7uHhMyfIVmYVPUasA/V09
 69bEf9W9X2pqx/Qy9eqXtvA7CEYadhCNPZ0ksyrOJcuf/4vkJXXYTqBAGVl9LrPQCtJr
 bqKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759384415; x=1759989215;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=CPNlj4ygHL7t4Jeo2P8ffZx5Pg69y0ca27orLteiKL8=;
 b=Ng6dKgaQiwyvzNGItWO+oE1z/CzYkkJKe6tBfYFSEUtDBNZORxRYNjNH/6zJsgluDi
 dkS1JUfUivR5ZlCqeVlFomc6P8EDJoItz6i4JkPm6j6/HcfXGnL/9rK2scRECflRGvcn
 oKgyk5hcFUECKjufAW1dm+WEnAB/7kMIr8657Wg74QSHIMEXnXy249WRAtGC7P0phfK5
 Y/C+J1r3mCJnNvmHD7vSBYTem6m3YsiZCu6qN+MFk8zO2IoDJ1JVPtPQw5ScerWfkokH
 KptR2E/uu8eReOYOLnP1ZYxjzxT4Ww4yckofse9RgY+WgQlKCIDOC3xTZJensYwu/Tkt
 IgvA==
X-Gm-Message-State: AOJu0YzdfONAZ6UUZRQkIpUaoAeCW0D4dIWjgsWciu9ghOWdo4IHvbM6
 rq8GyiHhjwnMaA6dKM4mvFyV5zibCY4XMEo0qE3Rqi4DZHHp+GHvKNar2bFcoOknf7G1PA4Rd9T
 WmHllqyc=
X-Gm-Gg: ASbGnctGWo4ccV6xMsADmOExqJmkiiA3BucfYyklqKTs56DsXOLcs9oJf+PHsPHczRI
 sYPXgERP1jTcDYrqb2SK85EGGnEjYgNHAM7QrYxtkVN+AuN9ep3LKk+oqbtNfaBuzi1loDcvm/J
 SVP5JAEkrykPkKRIL/clKFXbGojOgX6mr/hFcN//scBuJhWCXxvfVxYjC31B0CEJM+egH2NZdQ8
 Kb/CwLtbbDozfwYt16xx0+Ofs8nhDLeAmA1UL1TlWld1HMq73k/mr186mNfBmOtGbKzQtG0jsvR
 0dXOU/OUtDMAaddn12+ViYUTTb2o6Dn+CWFuVvSvjFAoJ+ofgmDYpuxZYOyKNsIAs4IRwhN1u0C
 9/bdy+EVOZb/j3RU+uyliN2VWasiB52jdOA+eGmKuzrtXUwaQ0jiMcioTU7yalcKVsjTKYisDza
 Th90kFFHk2SBB8dkla562Z9NAJYj7wr6b6M/Gwzec=
X-Google-Smtp-Source: AGHT+IGdYj5jue4MfCCH5qaYv+TCfiT4Vug+5CobM8HA547wQCUj+qGqJ79GBzF6R/K4iOtYldwmcw==
X-Received: by 2002:a05:6000:2002:b0:415:7a6c:6a38 with SMTP id
 ffacd0b85a97d-42557821a1bmr4285548f8f.59.1759384415256; 
 Wed, 01 Oct 2025 22:53:35 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-39cc-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:39cc:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-78b01fb16e4sm1374814b3a.21.2025.10.01.22.53.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 22:53:34 -0700 (PDT)
Date: Thu, 2 Oct 2025 13:53:32 +0800
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v2 3/9] util/grub-editenv: add fs_envblk write helper
Message-ID: <gkhikcymhujom7r3ap5hhhxhxdxinhbi3utjzr2xbolu33vx7k@55h3eh5bunq3>
Mail-Followup-To: Avnish Chouhan <avnish@linux.ibm.com>, 
 grub-devel@gnu.org, ngompa13@gmail.com, mlewando@redhat.com, 
 Daniel Kiper <daniel.kiper@oracle.com>
References: <mailman.4306.1757927367.1200.grub-devel@gnu.org>
 <69bf54feabed8c47dc40f6981eb9ed5b@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <69bf54feabed8c47dc40f6981eb9ed5b@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=mchang@suse.com; helo=mail-wm1-x334.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org, ngompa13@gmail.com,
 mlewando@redhat.com, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgQXZuaXNoLAoKVGhhbmtzIGEgbm90IGZvciB0aGUgcmV2aWV3LCBwbGVhc2UgY2hlY2sgbXkg
Y29tbWVudHMgYmVsb3cuCgpPbiBXZWQsIFNlcCAxNywgMjAyNSBhdCAwNDozNDo1MlBNICswNTMw
LCBBdm5pc2ggQ2hvdWhhbiB3cm90ZToKPiBPbiAyMDI1LTA5LTE1IDE0OjM5LCBncnViLWRldmVs
LXJlcXVlc3RAZ251Lm9yZyB3cm90ZToKPiAgPiBNZXNzYWdlOiA0Cj4gPiBEYXRlOiBNb24sIDE1
IFNlcCAyMDI1IDE3OjA4OjQyICswODAwCj4gPiBGcm9tOiBNaWNoYWVsIENoYW5nIDxtY2hhbmdA
c3VzZS5jb20+Cj4gPiBUbzogVGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVCIDxncnViLWRldmVs
QGdudS5vcmc+Cj4gPiBDYzogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPiwJTWFydGEg
TGV3YW5kb3dza2EKPiA+IAk8bWxld2FuZG9AcmVkaGF0LmNvbT4KPiA+IFN1YmplY3Q6IFtQQVRD
SCB2MiAzLzldIHV0aWwvZ3J1Yi1lZGl0ZW52OiBhZGQgZnNfZW52YmxrIHdyaXRlIGhlbHBlcgo+
ID4gTWVzc2FnZS1JRDogPDIwMjUwOTE1MDkwODQ4LjEzMTkzNy00LW1jaGFuZ0BzdXNlLmNvbT4K
PiA+IAo+ID4gVGhpcyBwYXRjaCBhZGRzIHRoZSBmdW5jdGlvbiBmc19lbnZibGtfd3JpdGUgdG8g
dXBkYXRlIHRoZSByZXNlcnZlZAo+ID4gZW52aXJvbm1lbnQgYmxvY2sgb24gZGlzay4gVGhlIGhl
bHBlciB0YWtlcyBhbiBpbiBtZW1vcnkgZW52YmxrIGJ1ZmZlcgo+ID4gYW5kIHdyaXRlcyBpdCBi
YWNrIHRvIHRoZSBkZXZpY2UgYXQgdGhlIGxvY2F0aW9uIGRlZmluZWQgYnkgdGhlCj4gPiBmc19l
bnZibGsgc3BlY2lmaWNhdGlvbi4gSXQgcGVyZm9ybXMgc2l6ZSBjaGVja3MgYW5kIHVzZXMgZmls
ZSBzeW5jIHRvCj4gPiBlbnN1cmUgdGhhdCB0aGUgdXBkYXRlZCBkYXRhIGlzIGZsdXNoZWQuCj4g
PiAKPiA+IFRoZSBoZWxwZXIgaXMgYWxzbyBhZGRlZCBpbnRvIHRoZSBmc19lbnZibGsgb3BzIHRh
YmxlLCB0b2dldGhlciB3aXRoIHRoZQo+ID4gb3BlbiBoZWxwZXIgZnJvbSB0aGUgcHJldmlvdXMg
cGF0Y2guIFdpdGggdGhpcyBjaGFuZ2UgdGhlIGJhc2ljIGlucHV0Cj4gPiBhbmQgb3V0cHV0IHBh
dGggZm9yIGFuIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIGlzIGNvbXBsZXRlLiBUaGUKPiA+
IGNob2ljZSBvZiB3aGljaCB2YXJpYWJsZXMgc2hvdWxkIGJlIHdyaXR0ZW4gZXh0ZXJuYWxseSB3
aWxsIGJlIGhhbmRsZWQKPiA+IGJ5IGxhdGVyIHBhdGNoZXMuCj4gPiAKPiA+IFNpZ25lZC1vZmYt
Ynk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiA+IC0tLQo+ID4gIHV0aWwvZ3J1
Yi1lZGl0ZW52LmMgfCAzOCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLQo+
ID4gIDEgZmlsZSBjaGFuZ2VkLCAzNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4gPiAK
PiA+IGRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVudi5jIGIvdXRpbC9ncnViLWVkaXRlbnYu
Ywo+ID4gaW5kZXggNGU1ZGZmYTg2Li4yNmE4MWQyZDAgMTAwNjQ0Cj4gPiAtLS0gYS91dGlsL2dy
dWItZWRpdGVudi5jCj4gPiArKysgYi91dGlsL2dydWItZWRpdGVudi5jCj4gPiBAQCAtMTMxLDkg
KzEzMSwxMSBAQCBzdHJ1Y3QgZnNfZW52YmxrX3NwZWMgewo+ID4gIHR5cGVkZWYgc3RydWN0IGZz
X2VudmJsa19zcGVjICpmc19lbnZibGtfc3BlY190Owo+ID4gCj4gPiAgc3RhdGljIGdydWJfZW52
YmxrX3QgZnNfZW52YmxrX29wZW4gKGdydWJfZW52YmxrX3QgZW52YmxrKTsKPiA+ICtzdGF0aWMg
dm9pZCBmc19lbnZibGtfd3JpdGUgKGdydWJfZW52YmxrX3QgZW52YmxrKTsKPiA+IAo+ID4gIHN0
cnVjdCBmc19lbnZibGtfb3BzIHsKPiA+ICAgIGdydWJfZW52YmxrX3QgKCpvcGVuKSAoZ3J1Yl9l
bnZibGtfdCk7Cj4gPiArICB2b2lkICgqd3JpdGUpIChncnViX2VudmJsa190KTsKPiA+ICB9Owo+
ID4gCj4gPiAgc3RydWN0IGZzX2VudmJsayB7Cj4gPiBAQCAtMTQ0LDcgKzE0Niw4IEBAIHN0cnVj
dCBmc19lbnZibGsgewo+ID4gIHR5cGVkZWYgc3RydWN0IGZzX2VudmJsayAqZnNfZW52YmxrX3Q7
Cj4gPiAKPiA+ICBzdGF0aWMgc3RydWN0IGZzX2VudmJsa19vcHMgZnNfZW52YmxrX29wcyA9IHsK
PiA+IC0gIC5vcGVuID0gZnNfZW52YmxrX29wZW4KPiA+ICsgIC5vcGVuID0gZnNfZW52YmxrX29w
ZW4sCj4gPiArICAud3JpdGUgPSBmc19lbnZibGtfd3JpdGUKPiA+ICB9Owo+ID4gCj4gPiAgc3Rh
dGljIHN0cnVjdCBmc19lbnZibGtfc3BlYyBmc19lbnZibGtfc3BlY1tdID0gewo+ID4gQEAgLTM1
OCw2ICszNjEsMzkgQEAgd3JpdGVfZW52YmxrIChjb25zdCBjaGFyICpuYW1lLCBncnViX2VudmJs
a190Cj4gPiBlbnZibGspCj4gPiAgICBmY2xvc2UgKGZwKTsKPiA+ICB9Cj4gPiAKPiA+ICtzdGF0
aWMgdm9pZAo+ID4gK2ZzX2VudmJsa193cml0ZSAoZ3J1Yl9lbnZibGtfdCBlbnZibGspCj4gPiAr
ewo+ID4gKyAgRklMRSAqZnA7Cj4gPiArICBjb25zdCBjaGFyICpkZXZpY2U7Cj4gPiArICBvZmZf
dCBvZmZzZXQ7Cj4gPiArICBzaXplX3Qgc2l6ZTsKPiA+ICsKPiA+ICsgIGlmIChlbnZibGsgPT0g
TlVMTCkKPiA+ICsgICAgcmV0dXJuOwo+ID4gKwo+ID4gKyAgZGV2aWNlID0gZnNfZW52YmxrLT5k
ZXY7Cj4gPiArICBvZmZzZXQgPSBmc19lbnZibGstPnNwZWMtPm9mZnNldDsKPiA+ICsgIHNpemUg
PSBmc19lbnZibGstPnNwZWMtPnNpemU7Cj4gPiArCj4gPiArICBpZiAoZ3J1Yl9lbnZibGtfc2l6
ZSAoZW52YmxrKSA+IHNpemUpCj4gPiArICAgIGdydWJfdXRpbF9lcnJvciAoIiVzIiwgXygiZW52
aXJvbm1lbnQgYmxvY2sgdG9vIHNtYWxsIikpOwo+ID4gKwo+ID4gKyAgZnAgPSBncnViX3V0aWxf
Zm9wZW4gKGRldmljZSwgInIrYiIpOwo+ID4gKwo+ID4gKyAgaWYgKCEgZnApCj4gCj4gSGkgTWlj
aGFlbCwKPiAKPiAoZnAgPT0gTlVMKSB3b3VsZCBiZSBiZXR0ZXIgaGVyZS4KCk9LLiBXaWxsIGJl
IGZpeGVkIGluIHRoZSBuZXh0IHZlcnNpb24uCj4gCj4gPiArICAgIGdydWJfdXRpbF9lcnJvciAo
XygiY2Fubm90IG9wZW4gYCVzJzogJXMiKSwgZGV2aWNlLCBzdHJlcnJvcgo+ID4gKGVycm5vKSk7
Cj4gPiArCj4gPiArICBpZiAoZnNlZWsgKGZwLCBvZmZzZXQsIFNFRUtfU0VUKSA8IDApCj4gCj4g
ZmNsb3NlIChmcCkgbWlzc2luZyBoZXJlIQoKSU1ITyBpdCBpcyBub3QgcmVxdWlyZWQgYXMgZ3J1
Yl91dGlsX2Vycm9yIHdpbGwgdGVybWluYXRlIHByb2dyYW0gd2l0aAp0aGUgZXJyb3IgcmVwb3J0
ZWQuCj4gCj4gPiArICAgIGdydWJfdXRpbF9lcnJvciAoXygiY2Fubm90IHNlZWsgYCVzJzogJXMi
KSwgZGV2aWNlLCBzdHJlcnJvcgo+ID4gKGVycm5vKSk7Cj4gPiArCj4gPiArICBpZiAoZndyaXRl
IChncnViX2VudmJsa19idWZmZXIgKGVudmJsayksIDEsIGdydWJfZW52YmxrX3NpemUKPiA+IChl
bnZibGspLCBmcCkgIT0gZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSkKPiAKPiBmY2xvc2UgKGZw
KSBtaXNzaW5nIGhlcmUhCgpTYW1lIGFzIGFib3ZlLgoKVGhhbmtzLApNaWNoYWVsCgo+IAo+IFRo
YW5rIHlvdSEKPiAKPiBSZWdhcmRzLAo+IEF2bmlzaCBDaG91aGFuCj4gCj4gPiArICAgIGdydWJf
dXRpbF9lcnJvciAoXygiY2Fubm90IHdyaXRlIHRvIGAlcyc6ICVzIiksIGRldmljZSwgc3RyZXJy
b3IKPiA+IChlcnJubykpOwo+ID4gKwo+ID4gKyAgZ3J1Yl91dGlsX2ZpbGVfc3luYyAoZnApOwo+
ID4gKyAgZmNsb3NlIChmcCk7Cj4gPiArfQo+ID4gKwo+ID4gIHN0YXRpYyB2b2lkCj4gPiAgc2V0
X3ZhcmlhYmxlcyAoY29uc3QgY2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiA+
ICB7Cj4gPiAtLQo+ID4gMi41MS4wCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
