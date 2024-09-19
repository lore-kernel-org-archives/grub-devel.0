Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 192BDCE8D58
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 07:45:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srBqu-0004Bd-IF; Thu, 19 Sep 2024 03:45:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1srBqs-0004BQ-N8
 for grub-devel@gnu.org; Thu, 19 Sep 2024 03:45:22 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1srBqq-00033I-LH
 for grub-devel@gnu.org; Thu, 19 Sep 2024 03:45:22 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-374c8cef906so378446f8f.2
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 00:45:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1726731917; x=1727336717; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=gc+GmnQjeUepWl2+TuMvumjf2EcBuGFKHAtyn81SlNM=;
 b=LKhN38AFsnTtyx8CrG0M9DrOaDQPlKm5ulD0EA8qfqVpJf5lTEJJzZJqLyiBHhJA/f
 AzHra9S7wjx5QbWowmh4O/GcNhY5UhhzHZ3+5qDSGY7hwM7xvGpY+FThIIkslwp4vBRU
 rTEzUudDjJ4pC5bO5KDYdNsWxsBX4DUyCnaKa7Ohrp6oIYmITSwVOxHJzwQ6N3QAYg44
 bhxQuulWLofHh9bNhsEbQoRLHdDJlBFd/hyHt7piXTZ6vljfKiuLpRa3KHqjf3lLlxxs
 UZti07NRTJVszdUGoo37amBkpHxb72RM41zTNRlvETbcjHthZIl9RETEB5B2SfiCBXBG
 81BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726731917; x=1727336717;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=gc+GmnQjeUepWl2+TuMvumjf2EcBuGFKHAtyn81SlNM=;
 b=weW2Izb5aKFaqGHqv996CZhAN29xTJLOByJWjNPIXAKoO1h/3jAhpFFNX7bA+CXIrg
 ey49QN8d3a7prHh03hMPBNDSjrs3PVxgjtjKy3kGygJmdtjPTkhwhjx7Bwt/IyTax/rO
 UOpC9nTN2l1xhEmU7cZ+c9akA3zvHOe+uYJg3E5Fi/ZPipsn1/ShAZGs6RNw1K5p/OGh
 FFbY9x2Xpcw24aWCsIa7Mi6FgHXEHK2VE+WPHC4kUKieH6Raeo+jpe+0jXMyuXCYfGqq
 JtPhOvz3C6ATN2LLW2fJgXM3IvYG5O76x4sRyMvUkCgjzzSn9FRX1UGvsoqfrLTPxUAf
 zN3Q==
X-Gm-Message-State: AOJu0YxCP2VvKyNyYvE3Niwymlx2L3TlVrZ+7PWSByno142cWXqj1kDf
 jvP4mMdy0V3k3n4BaNq+UISXVGETCjSI3N05giq7Njs2gtvVd8Uw7MY0FlFf154=
X-Google-Smtp-Source: AGHT+IHD2AaA8GrZ346/iYksGnTg8/Q44dYIB+s0WoAgvX4hp4hFr6R0f/K2966oaxd/l62CPw9cqw==
X-Received: by 2002:a05:6000:1e49:b0:374:c847:852 with SMTP id
 ffacd0b85a97d-378c2d124c8mr13425392f8f.29.1726731917241; 
 Thu, 19 Sep 2024 00:45:17 -0700 (PDT)
Received: from GaryLaptop (111-240-130-156.dynamic-ip.hinet.net.
 [111.240.130.156]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-71944b978a3sm7757513b3a.152.2024.09.19.00.45.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 00:45:16 -0700 (PDT)
Date: Thu, 19 Sep 2024 15:45:09 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v19 22/33] key_protector: Add TPM2 Key Protector
Message-ID: <20240919074509.e6c34lmhlnod6yrq@GaryLaptop>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-23-glin@suse.com>
 <45528d55-0471-433f-804e-d0f4ee216f64@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <45528d55-0471-433f-804e-d0f4ee216f64@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=glin@suse.com; helo=mail-wr1-x431.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBTZXAgMTgsIDIwMjQgYXQgMTE6MjI6MTZBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA5LzYvMjQgNToxMSBBTSwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwg
d3JvdGU6Cj4gPiBGcm9tOiBIZXJuYW4gR2F0dGEgPGhlZ2F0dGFAbGludXgubWljcm9zb2Z0LmNv
bT4KPiA+IAo+ID4gVGhlIFRQTTIga2V5IHByb3RlY3RvciBpcyBhIG1vZHVsZSB0aGF0IGVuYWJs
ZXMgdGhlIGF1dG9tYXRpYyByZXRyaWV2YWwKPiA+IG9mIGEgZnVsbHktZW5jcnlwdGVkIGRpc2sn
cyB1bmxvY2tpbmcga2V5IGZyb20gYSBUUE0gMi4wLgo+ID4gCj4gPiBUaGUgdGhlb3J5IG9mIG9w
ZXJhdGlvbiBpcyBzdWNoIHRoYXQgdGhlIG1vZHVsZSBhY2NlcHRzIHZhcmlvdXMKPiA+IGFyZ3Vt
ZW50cywgbW9zdCBvZiB3aGljaCBhcmUgb3B0aW9uYWwgYW5kIHRoZXJlZm9yZSBwb3NzZXNzIHJl
YXNvbmFibGUKPiA+IGRlZmF1bHRzLiBPbmUgb2YgdGhlc2UgYXJndW1lbnRzIGlzIHRoZSBrZXlm
aWxlL3RwbTJrZXkgcGFyYW1ldGVyLCB3aGljaAo+ID4gaXMgbWFuZGF0b3J5LiBUaGVyZSBhcmUg
dHdvIHN1cHBvcnRlZCBrZXkgZm9ybWF0czoKPiA+IAo+IAo+ID4gK30KPiA+ICsKPiA+ICtncnVi
X2Vycl90Cj4gPiArZ3J1Yl90cG0yX3Byb3RlY3Rvcl9wYXJzZV90cG1faGFuZGxlIChjb25zdCBj
aGFyICp2YWx1ZSwgVFBNX0hBTkRMRV90ICpoYW5kbGUpCj4gPiArewo+ID4gKyAgZ3J1Yl91aW50
NjRfdCBudW07Cj4gPiArICBjb25zdCBjaGFyICpzdHJfZW5kOwo+ID4gKwo+ID4gKyAgZ3J1Yl9l
cnJubyA9IEdSVUJfRVJSX05PTkU7Cj4gPiArICBudW0gPSBncnViX3N0cnRvdWwgKHZhbHVlLCAm
c3RyX2VuZCwgMCk7Cj4gPiArICBpZiAoKnZhbHVlID09ICdcMCcgfHwgKnN0cl9lbmQgIT0gJ1ww
JykKPiA+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9OVU1CRVIsICJUUE0g
aGFuZGxlIHZhbHVlICclcycgaXMgbm90IGEgbnVtYmVyIiwgdmFsdWUpOwo+ID4gKwo+ID4gKyAg
aWYgKG51bSA+IEdSVUJfVUlOVF9NQVgpCj4gPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVC
X0VSUl9PVVRfT0ZfUkFOR0UsICJWYWx1ZSAlbHUgaXMgdG9vIGxhcmdlIHRvIGJlIGEgVFBNIGhh
bmRsZSwgVFBNIGhhbmRsZXMgYXJlIHVuc2lnbmVkIDMyLWJpdCBpbnRlZ2VycyIsIG51bSk7Cj4g
Cj4gY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL2FyZ3MuYzogSW4gZnVuY3Rpb24KPiDigJhn
cnViX3RwbTJfcHJvdGVjdG9yX3BhcnNlX3RwbV9oYW5kbGXigJk6Cj4gY29tbWFuZHMvdHBtMl9r
ZXlfcHJvdGVjdG9yL2FyZ3MuYzoxMjQ6NTY6IGVycm9yOiBmb3JtYXQg4oCYJWx14oCZIGV4cGVj
dHMKPiBhcmd1bWVudCBvZiB0eXBlIOKAmGxvbmcgdW5zaWduZWQgaW504oCZLCBidXQgYXJndW1l
bnQgMyBoYXMgdHlwZQo+IOKAmGdydWJfdWludDY0X3TigJkge2FrYSDigJhsb25nIGxvbmcgdW5z
aWduZWQgaW504oCZfSBbLVdlcnJvcj1mb3JtYXQ9XQo+ICAgMTI0IHwgICAgIHJldHVybiBncnVi
X2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsICJWYWx1ZSAlbHUgaXMgdG9vCj4gbGFyZ2Ug
dG8gYmUgYSBUUE0gaGFuZGxlLCBUUE0gaGFuZGxlcyBhcmUgdW5zaWduZWQgMzItYml0IGludGVn
ZXJzIiwgbnVtKTsKPiAgICAgICB8ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgfn5eCj4gfn5+Cj4gICAgICAgfCAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfAo+IHwKPiAgICAgICB8ICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBsb25nIHVu
c2lnbmVkCj4gaW50IGdydWJfdWludDY0X3Qge2FrYSBsb25nIGxvbmcgdW5zaWduZWQgaW50fQo+
ICAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAlbGx1Cj4gY2MxOiBhbGwgd2FybmluZ3MgYmVpbmcgdHJlYXRlZCBhcyBlcnJvcnMKPiAK
PiAKPiBDaGFuZ2luZyB0aGlzIHRvICVsbHUgbGVhZHMgdG86Cj4gCj4gZ3J1Yi1jb3JlL2NvbW1h
bmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9hcmdzLmM6IEluIGZ1bmN0aW9uCj4g4oCYZ3J1Yl90cG0y
X3Byb3RlY3Rvcl9wYXJzZV90cG1faGFuZGxl4oCZOgo+IGdydWItY29yZS9jb21tYW5kcy90cG0y
X2tleV9wcm90ZWN0b3IvYXJncy5jOjEyNDo1NzogZXJyb3I6IGZvcm1hdCDigJglbGx14oCZCj4g
ZXhwZWN0cyBhcmd1bWVudCBvZiB0eXBlIOKAmGxvbmcgbG9uZyB1bnNpZ25lZCBpbnTigJksIGJ1
dCBhcmd1bWVudCAzIGhhcyB0eXBlCj4g4oCYZ3J1Yl91aW50NjRfdOKAmSB7YWthIOKAmGxvbmcg
dW5zaWduZWQgaW504oCZfSBbLVdlcnJvcj1mb3JtYXQ9XQo+ICAgMTI0IHwgICAgIHJldHVybiBn
cnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsICJWYWx1ZSAlbGx1IGlzIHRvbwo+IGxh
cmdlIHRvIGJlIGEgVFBNIGhhbmRsZSwgVFBNIGhhbmRsZXMgYXJlIHVuc2lnbmVkIDMyLWJpdCBp
bnRlZ2VycyIsIG51bSk7Cj4gICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIH5+fl4KPiB+fn4KPiAgICAgICB8ICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfAo+IHwKPiAgICAgICB8
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
bG9uZyBsb25nCj4gdW5zaWduZWQgaW50IGdydWJfdWludDY0X3Qge2FrYSBsb25nIHVuc2lnbmVk
IGludH0KPiAgICAgICB8ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgJWx1Cj4gY2MxOiBhbGwgd2FybmluZ3MgYmVpbmcgdHJlYXRlZCBhcyBlcnJv
cnMKPiAKPiAKPiBDYW4ndCB3aW4gLiBUaGlzIHdvcmtzOgo+IAo+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL2FyZ3MuYwo+IGIvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9hcmdzLmMKPiBpbmRleCBjNThjYmUzMDcuLjc0OWRi
ODFhNSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9y
L2FyZ3MuYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvYXJn
cy5jCj4gQEAgLTEyMSw3ICsxMjEsNyBAQCBncnViX3RwbTJfcHJvdGVjdG9yX3BhcnNlX3RwbV9o
YW5kbGUgKGNvbnN0IGNoYXIgKnZhbHVlLAo+IFRQTV9IQU5ETEVfdCAqaGFuZGxlKQo+ICAgICAg
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9OVU1CRVIsICJUUE0gaGFuZGxlIHZhbHVl
ICclcycgaXMgbm90IGEKPiBudW1iZXIiLCB2YWx1ZSk7Cj4gCj4gICAgaWYgKG51bSA+IEdSVUJf
VUlOVF9NQVgpCj4gLSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdF
LCAiVmFsdWUgJWx1IGlzIHRvbyBsYXJnZSB0byBiZQo+IGEgVFBNIGhhbmRsZSwgVFBNIGhhbmRs
ZXMgYXJlIHVuc2lnbmVkIDMyLWJpdCBpbnRlZ2VycyIsIG51bSk7Cj4gKyAgICByZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCAiVmFsdWUgJWx1IGlzIHRvbyBsYXJnZSB0
byBiZQo+IGEgVFBNIGhhbmRsZSwgVFBNIGhhbmRsZXMgYXJlIHVuc2lnbmVkIDMyLWJpdCBpbnRl
Z2VycyIsICh1bnNpZ25lZAo+IGxvbmcpbnVtKTsKPiAKPiAgICAqaGFuZGxlID0gKFRQTV9IQU5E
TEVfdCkgbnVtOwo+IApIb3cgYWJvdXQgdGhpcyBjaGFuZ2U/CgotIHJldHVybiBncnViX2Vycm9y
IChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsICJWYWx1ZSAlbHUgaXMgdG9vIGxhcmdlIHRvIGJlIGEg
VFBNIGhhbmRsZSwgVFBNIGhhbmRsZXMgYXJlIHVuc2lnbmVkIDMyLWJpdCBpbnRlZ2VycyIsIG51
bSk7CisgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgIlZhbHVlICIg
UFJJdUdSVUJfVUlOVDY0X1QgIiBpcyB0b28gbGFyZ2UgdG8gYmUgYSBUUE0gaGFuZGxlLCBUUE0g
aGFuZGxlcyBhcmUgdW5zaWduZWQgMzItYml0IGludGVnZXJzIiwgbnVtKTsKCkhlcmUgd2UgdXNl
IHRoZSB0eXBlIG1hY3JvIHRvIGNob29zZSB0aGUgY29ycmVjdCB0eXBlIHN0cmluZyBmb3IKJ2dy
dWJfdWludDY0X3QnIHRvIGF2b2lkIHRoZSBwb3RlbnRpYWwgY29tcGlsZXIgZXJyb3IuCgpHYXJ5
IExpbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
