Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA2D8D2F7DA
	for <grub-devel@archiver.kernel.org>; Thu, 17 Oct 2024 02:56:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1Ggi-0000oX-8G; Wed, 16 Oct 2024 22:56:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t1Gga-0000ni-Np
 for grub-devel@gnu.org; Wed, 16 Oct 2024 22:56:25 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t1GgZ-0002ic-16
 for grub-devel@gnu.org; Wed, 16 Oct 2024 22:56:24 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-37d4821e6b4so240096f8f.3
 for <grub-devel@gnu.org>; Wed, 16 Oct 2024 19:56:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729133781; x=1729738581; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=u3W8ddHGfToioiB7kdbmqoxJtvKyJBkLhF1NF728eu4=;
 b=Sd8dljxxSxXUbWvAX4u9BkvQNTgaZ/HMZH+xVcGq6qXWoix/k9FSnzAke9iOdFcxpa
 8EbX+rNKwG1JRuDyEDzeMKDNoAZQGYfax5a6dGaNIQIXqpzZ6Kiz6odx4r899DcgmbWD
 +lhw0hqseNgH9O8HkV6k0EgBcuBH+8pTZnrqM7Bhqc5iDqIZ5Mw6LBAegoPPOAEO3N0C
 LfGKHk/MPN0D9gTb9FEB3bvb0kRo3S7KSy9cRlX69Xa+SEExscP3qw8LzQ5PHizLzwof
 Kh3xf2rmHfFuoIjsroRTxOIe+rBeZhTWlW8iE1H2NqdiXXq/sOfhENKTG81P18m8X5Kl
 CSZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729133781; x=1729738581;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=u3W8ddHGfToioiB7kdbmqoxJtvKyJBkLhF1NF728eu4=;
 b=NZHJQcqj4mBdUADK3lLzEzS5Um0IXukk1b6gOUt8ZhSz1QahrBHDc/VFlhTHyIr2ZV
 kdagTAxC1uzJ6hax/heF6Rx840v6kxb2qbJfMb01A6oEQgNcXA19FWt8NBJ3Hq0IXQHo
 B5L6AUNxCAwHb0KkmloYMlzcyookdToUeKim6x8KiOA2w/2fi3JprSpSHTavxp+ZyZIK
 wbyI4vAjZsMkZ/iyjoy4eaB58mxKAwu5yA8sVB7WTAm8d5lgCuy/OSLKuoTDfVklfdCC
 mle3rrmOUHUCwAhB4XfHI3NEqGYbdqqhHpVbv73ZiTd5p3dkZoRJOOXIezap2WemTx9y
 kIQA==
X-Gm-Message-State: AOJu0YzX2AfbmNL+FchhBMzvQCgfQ6st4ZyCEKAetff/jXoLbLQJvAuh
 hzMbzCWdHa5Nv7UKfPiu/dmwtxG7PP5XElLSEirMejDfEYZafM6qMvflWcin8H8=
X-Google-Smtp-Source: AGHT+IGU45ZwewtXhGeeMxGtbtThsTGS1bjSpa5BIh8Cwju6YyrQ+/pPFgMMUhLngWcfI3ZX5yjU9g==
X-Received: by 2002:a5d:4dcb:0:b0:37d:54de:1609 with SMTP id
 ffacd0b85a97d-37d86ba501fmr4374684f8f.10.1729133781509; 
 Wed, 16 Oct 2024 19:56:21 -0700 (PDT)
Received: from GaryLaptop (111-240-137-26.dynamic-ip.hinet.net.
 [111.240.137.26]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7ea9c705ed2sm4023854a12.59.2024.10.16.19.56.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Oct 2024 19:56:21 -0700 (PDT)
Date: Thu, 17 Oct 2024 10:56:14 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v19 29/33] diskfilter: look up cryptodisk devices first
Message-ID: <tln3nh3eispaa2dvrnehukdhcac6b4hdnmzvxxsonvjmktmbkl@h2lklaqg54z5>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-30-glin@suse.com>
 <20241016161933.gq35j72pzxiqvvtq@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241016161933.gq35j72pzxiqvvtq@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=glin@suse.com; helo=mail-wr1-x429.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBPY3QgMTYsIDIwMjQgYXQgMDY6MTk6MzNQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgU2VwIDA2LCAyMDI0IGF0IDA1OjExOjIxUE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gV2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5n
IHdpdGggVFBNIDIuMCwgdGhlIHR5cGljYWwgZ3J1Yi5jZmcgbWF5Cj4gPiBsb29rIGxpa2UgdGhp
czoKPiA+Cj4gPiAgIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tdHBtMmtleT0oaGQwLGdwdDEp
L2Jvb3QvZ3J1YjIvc2VhbGVkLnRwbQo+IAo+IHMvZ3J1YjIvZ3J1Yi8KPiAKPiA+ICAgY3J5cHRv
bW91bnQgLXUgPFBBUlQtVVVJRD4gLVAgdHBtMgo+ID4gICBzZWFyY2ggLS1mcy11dWlkIC0tc2V0
PXJvb3QgPEZTLVVVSUQ+Cj4gPgo+ID4gU2luY2UgdGhlIGRpc2sgc2VhcmNoIG9yZGVyIGlzIGJh
c2VkIG9uIHRoZSBvcmRlciBvZiBtb2R1bGUgbG9hZGluZywgdGhlCj4gPiBhdHRhY2tlciBjb3Vs
ZCBpbnNlcnQgYSBtYWxpY2lvdXMgZGlzayB3aXRoIHRoZSBzYW1lIEZTLVVVSUQgcm9vdCB0bwo+
ID4gdHJpY2sgZ3J1YjIgdG8gYm9vdCBpbnRvIHRoZSBtYWxpY2lvdXMgcm9vdCBhbmQgZnVydGhl
ciBkdW1wIG1lbW9yeSB0bwo+IAo+IHMvZ3J1YjIvR1JVQi8gYW5kIGJlbG93IHBsZWFzZS4uLgoK
V2lsbCBmaXggdGhlbSBpbiB0aGUgbmV4dCB2ZXJzaW9uLgoKR2FyeSBMaW4KPiAKPiA+IHN0ZWFs
IHRoZSB1bnNlYWxlZCBrZXkuCj4gPgo+ID4gRG8gZGVmZW5kIGFnYWluc3Qgc3VjaCBhbiBhdHRh
Y2ssIHdlIGNhbiBzcGVjaWZ5IHRoZSBoaW50IHByb3ZpZGVkIGJ5Cj4gPiAnZ3J1Yi1wcm9iZScg
dG8gc2VhcmNoIHRoZSBlbmNyeXB0ZWQgcGFydGl0aW9uIGZpcnN0Ogo+ID4KPiA+IHNlYXJjaCAt
LWZzLXV1aWQgLS1zZXQ9cm9vdCAtLWhpbnQ9J2NyeXB0b3V1aWQvPFBBUlQtVVVJRD4nIDxGUy1V
VUlEPgo+ID4KPiA+IEhvd2V2ZXIsIGZvciBMVk0gb24gYW4gZW5jcnlwdGVkIHBhcnRpdGlvbiwg
dGhlIHNlYXJjaCBoaW50IHByb3ZpZGVkIGJ5Cj4gPiAnZ3J1Yi1wcm9iZScgaXM6Cj4gPgo+ID4g
ICAtLWhpbnQ9J2x2bWlkLzxWRy1VVUlEPi88TFYtVVVJRD4nCj4gPgo+ID4gSXQgZG9lc24ndCBn
dWFyYW50ZWUgdG8gbG9vayB1cCB0aGUgbG9naWNhbCB2b2x1bWUgZnJvbSB0aGUgZW5jcnlwdGVk
Cj4gPiBwYXJ0aXRpb24sIHNvIHRoZSBhdHRhY2tlciBtYXkgaGF2ZSB0aGUgY2hhbmNlIHRvIGZv
b2wgZ3J1YjIgdG8gYm9vdAo+ID4gaW50byB0aGUgbWFsaWNpb3VzIGRpc2suCj4gPgo+ID4gVG8g
bWluaW1pemUgdGhlIGF0dGFjayBzdXJmYWNlLCB0aGlzIGNvbW1pdCB0d2Vha3MgdGhlIGRpc2sg
ZGV2aWNlIHNlYXJjaAo+ID4gaW4gZGlza2ZpbHRlciB0byBsb29rIHVwIGNyeXB0b2Rpc2sgZGV2
aWNlcyBmaXJzdCBhbmQgdGhlbiBvdGhlcnMsIHNvCj4gPiB0aGF0IHRoZSBhdXRvLXVubG9ja2Vk
IGRpc2sgd2lsbCBiZSBmb3VuZCBmaXJzdCwgbm90IHRoZSBhdHRhY2tlcidzIGRpc2suCj4gPgo+
ID4gQ2M6IEZhYmlhbiBWb2d0IDxmdm9ndEBzdXNlLmNvbT4KPiA+IFNpZ25lZC1vZmYtYnk6IEdh
cnkgTGluIDxnbGluQHN1c2UuY29tPgo+ID4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0
ZWZhbmJAbGludXguaWJtLmNvbT4KPiAKPiBPdGhlcndpc2UgUmV2aWV3ZWQtYnk6IERhbmllbCBL
aXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCj4gCj4gRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
