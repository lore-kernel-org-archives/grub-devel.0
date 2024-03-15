Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0298C54E58
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 03:50:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkyaP-0000ci-FB; Thu, 14 Mar 2024 23:50:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rkyaJ-0000cU-Gf
 for grub-devel@gnu.org; Thu, 14 Mar 2024 23:50:19 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rkyaG-0000iS-Pv
 for grub-devel@gnu.org; Thu, 14 Mar 2024 23:50:19 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2d46dd8b0b8so19547061fa.2
 for <grub-devel@gnu.org>; Thu, 14 Mar 2024 20:50:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1710474613; x=1711079413; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=LH65GpFfZfh9n5rXs2As6F9rQE3oOpUCSwLIKwpAmQc=;
 b=YbN54M6TzLJARd830V3bsFjY9QDi5i96UUFjuu7251cfOCE0h0m+Bl8j1tAzD47MzZ
 avvf9q8HV3AlEb4DCyz4003LV1EJOx0Xth8V3sjrsfF+lhu/e6QP4ojS6j291hDZyvix
 PXH2wgP06eRf3Pfxzf8szIORTx/uWPXA+shFyF6N6eg2e50wtqbnJ/0igKJr2YOeXNG2
 /se9omtHIc7xsXC1TjPUwmEyucglB9JwiYywlagwnTJHfIJEGmqZu2oWAmKgAx9zJTZr
 ZtinAO6Ng6nMidPeN68rKd+TybIzmHX9wv3c1MouRRC0nPO5DagoUZ0amfZA1RhaQPB8
 57eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710474613; x=1711079413;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=LH65GpFfZfh9n5rXs2As6F9rQE3oOpUCSwLIKwpAmQc=;
 b=IiBdoLQpUIv1+jkHWUBF/k/Gprm3RCi6xcexzTuRZvvefNUV1yGjEeynNYe6vrBgcp
 gChKqh8fp7UeB3wl69uIOW+Lm5lim0VMYGLWqhfo8uUxYbjm+RQkf3vAwhJSXSHjoBlD
 /LOhGpuTn9Wu+9mHskDjGiaI+pHtka28Fr8K04DfCZghjBXwpZSqy4Gau4MugnsykKnM
 HJvCusjJr+ygumWu4pmmS+Gk+2phFu3EYWKdYLlTRVBNWM9u/Qe6w0dmjs7XPrJ5SkP2
 K7v604wOTD/9GYlXndmDm6zJgkk7cpYtde4iLmphF7mhoz0B+qEnyFMk27IHjaot2YOm
 epfw==
X-Gm-Message-State: AOJu0YxFroqhIoegkepNp3yR0unHBXAw3kIe/g7Km3kkXAZcLUCr8J5a
 qdruqfQfbTln6W9YCE2+aN2cjT3MQNMNcYgt14V2wNF96TMAse2WuSDLhMwnaoIpfCKuG4nvb//
 +tXU=
X-Google-Smtp-Source: AGHT+IEq3tVOLhlUQiCv41fV74AdfW2juh5e4eOSkOah1RAieQfpEouDeuWmQPqYy21HZlqdLoMotg==
X-Received: by 2002:a05:651c:10c9:b0:2d2:2ce1:1196 with SMTP id
 l9-20020a05651c10c900b002d22ce11196mr2308729ljn.53.1710474613439; 
 Thu, 14 Mar 2024 20:50:13 -0700 (PDT)
Received: from localhost (118-168-133-24.dynamic-ip.hinet.net.
 [118.168.133.24]) by smtp.gmail.com with ESMTPSA id
 i13-20020a17090adc0d00b0029d7e7b7b41sm1790580pjv.33.2024.03.14.20.50.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 Mar 2024 20:50:12 -0700 (PDT)
Date: Fri, 15 Mar 2024 11:50:02 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 7/7] verifiers: Verify after decompression
Message-ID: <ujgt7gs7t37xqfffqet6yjnqz32xahkh75ed6h2zwqw5ukihsk@hkdpks6ipkcr>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-8-ross.lagerwall@citrix.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240313150748.791236-8-ross.lagerwall@citrix.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22b;
 envelope-from=mchang@suse.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Ross Lagerwall <ross.lagerwall@citrix.com>,
 xen-devel@lists.xenproject.org, Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBNYXIgMTMsIDIwMjQgYXQgMDM6MDc6NDhQTSArMDAwMCwgUm9zcyBMYWdlcndhbGwg
dmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gSXQgaXMgY29udmVuaWVudCBhbmQgY29tbW9uIHRvIGhh
dmUgYmluYXJpZXMgc3RvcmVkIGluIGd6aXAgYXJjaGl2ZXMKPiAoZS5nLiB4ZW4uZ3opLiBWZXJp
ZmljYXRpb24gc2hvdWxkIGJlIHJ1biBhZnRlciBkZWNvbXByZXNzaW9uIHJhdGhlcgo+IHRoYW4g
YmVmb3JlIHNvIHJlb3JkZXIgdGhlIGZpbGUgZmlsdGVyIGxpc3QgYXMgYXBwcm9wcmlhdGUuCgpU
aGUgcHJvcG9zZWQgY2hhbmdlIHdvdWxkIHJlc3VsdCBpbiB0aGUgZGlzcnVwdGlvbiBvZiB0aGUg
dHBtIGFuZCBwZ3AKY2xpZW50cyB3aXRoaW4gdGhlIHZlcmlmaWVyIGZyYW1ld29yay4gU3BlY2lm
aWNhbGx5LCB0aGUgdHBtIHBjcgpwcmVkaWN0aW9uIHNvZnR3YXJlIHJlbGllcyBvbiB0aGUgaW50
ZWdyaXR5IG9mIHJhdyBmaWxlcyByYXRoZXIgdGhhbgpkZWNvbXByZXNzZWQgb25lcy4gQWRkaXRp
b25hbGx5LCBwZ3AgZGV0YWNoZWQgc2lnbmF0dXJlcyBhcmUgZGVzaWduZWQgdG8KdGFyZ2V0IG9y
aWdpbmFsIGZpbGVzLCB0aHVzIG5lY2Vzc2l0YXRpbmcgdGhlIGN1cnJlbnQgc3RydWN0dXJlIHRv
Cm1haW50YWluIGZ1bmN0aW9uYWxpdHkuCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gU2lnbmVkLW9m
Zi1ieTogUm9zcyBMYWdlcndhbGwgPHJvc3MubGFnZXJ3YWxsQGNpdHJpeC5jb20+Cj4gLS0tCj4g
IGluY2x1ZGUvZ3J1Yi9maWxlLmggfCAyICstCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZmlsZS5o
IGIvaW5jbHVkZS9ncnViL2ZpbGUuaAo+IGluZGV4IGE1YmYzYTc5MmQ2Zi4uYTFlZjM1ODJiYzdi
IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9maWxlLmgKPiArKysgYi9pbmNsdWRlL2dydWIv
ZmlsZS5oCj4gQEAgLTE4MiwxMCArMTgyLDEwIEBAIGV4dGVybiBncnViX2Rpc2tfcmVhZF9ob29r
X3QgRVhQT1JUX1ZBUihncnViX2ZpbGVfcHJvZ3Jlc3NfaG9vayk7Cj4gIC8qIEZpbHRlcnMgd2l0
aCBsb3dlciBJRCBhcmUgZXhlY3V0ZWQgZmlyc3QuICAqLwo+ICB0eXBlZGVmIGVudW0gZ3J1Yl9m
aWxlX2ZpbHRlcl9pZAo+ICAgIHsKPiAtICAgIEdSVUJfRklMRV9GSUxURVJfVkVSSUZZLAo+ICAg
ICAgR1JVQl9GSUxFX0ZJTFRFUl9HWklPLAo+ICAgICAgR1JVQl9GSUxFX0ZJTFRFUl9YWklPLAo+
ICAgICAgR1JVQl9GSUxFX0ZJTFRFUl9MWk9QSU8sCj4gKyAgICBHUlVCX0ZJTEVfRklMVEVSX1ZF
UklGWSwKPiAgICAgIEdSVUJfRklMRV9GSUxURVJfTUFYLAo+ICAgICAgR1JVQl9GSUxFX0ZJTFRF
Ul9DT01QUkVTU0lPTl9GSVJTVCA9IEdSVUJfRklMRV9GSUxURVJfR1pJTywKPiAgICAgIEdSVUJf
RklMRV9GSUxURVJfQ09NUFJFU1NJT05fTEFTVCA9IEdSVUJfRklMRV9GSUxURVJfTFpPUElPLAo+
IC0tIAo+IDIuNDMuMAo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5v
cmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
