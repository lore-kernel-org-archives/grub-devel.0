Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1D589C54E67
	for <grub-devel@archiver.kernel.org>; Thu, 14 Mar 2024 14:25:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkm0t-0006iA-GW; Thu, 14 Mar 2024 10:24:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkm0n-0006ge-Bx
 for grub-devel@gnu.org; Thu, 14 Mar 2024 10:24:50 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkm0k-0000PN-E5
 for grub-devel@gnu.org; Thu, 14 Mar 2024 10:24:49 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2d28387db09so12039081fa.0
 for <grub-devel@gnu.org>; Thu, 14 Mar 2024 07:24:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710426284; x=1711031084; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=eE9q4Q01UYQYqY5fwC6tqKiprWoMreG95et3p+5+Q9k=;
 b=lT/6kk49zPJdHoEyPQP2XtheTEn66dSuNPgCm/YKZCb8ct2wbF4ThskqLoiASaVr0s
 NOW2tqOiUpDCpDhrm/0L3ErLKqPNqbP/HeCj256SzWk/wNdsUWGHuucR+KcKd8yxGTS6
 f473CjpNdjgF9Ck534UQivuRWc2uYf6cyNCeU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710426284; x=1711031084;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=eE9q4Q01UYQYqY5fwC6tqKiprWoMreG95et3p+5+Q9k=;
 b=DoPRqit2+lsAuKkfXrABHQSFV5TCwTqgQyVwGf8O9IGQnP7wsOZkkVRlSqF/Ez0ELG
 izwf1cBki5d2ozos4AkzKhWjS+3zCsKotRNWDPp9xaN1t/64iHgxiojXxA0CGEvNjm30
 eNzLJ3EYgeHgvYZk6bUaI4DtXZFcpxYd+NVdlPwd4Y2LMpP/IT8HBfopz8GPyAwcEcZw
 +mMS6wKLTSe2p6EqkmsdZmt4Ymw10HXJl/F1H3SPb7gE6K8HQH1NyF5EfO6K09gapgCh
 CQkuue/uYQqJjdnNJ8keguZ4XdbAZDDAqb1dQibJsxdGy57QlUttO2Rh/MwhvnIRNLiK
 2Xng==
X-Forwarded-Encrypted: i=1;
 AJvYcCVF8qd1F9rgmTMiBEFigU64lujDaW5qL9kVrkZg7plPqP77UXZ0c4jVXCASSpfoeOgMa0dckWum5vPsXe56pBbCmQM=
X-Gm-Message-State: AOJu0YwO8egB2UWmaxz5p4CuU9Expsq+LJ/I86YWZ0hNwCv8rNaa5BeN
 /5tKgbpsbKSI7hApL0dBMgjX3OvIc3x0uw+ngDHlV9JJgm09N9FHKWBcwFmzghuiGwVANKgEXYU
 cNwsuzNRyqw6gVu99tGjOk0KXih0vnAFnw1ka
X-Google-Smtp-Source: AGHT+IGvh0qoWbbG2d+SvduVPKKMqsK/Z0ugqZHGsWLdzsNVC5nhhv1ttkMdHOFkyicUGvbNpEM9qot11RQYXjpDaOM=
X-Received: by 2002:a2e:9bc3:0:b0:2d4:4777:e2d8 with SMTP id
 w3-20020a2e9bc3000000b002d44777e2d8mr135371ljj.13.1710426284181; Thu, 14 Mar
 2024 07:24:44 -0700 (PDT)
MIME-Version: 1.0
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-2-ross.lagerwall@citrix.com>
 <c6e79962-0537-4ed8-b99f-f2614f5a7987@suse.com>
 <CAG7k0Ep6fDfjKXj-iwuGh=pF_BS-1EaT9kRm1xJTZ=bmt=3+rA@mail.gmail.com>
 <d2be3727-3a94-408f-a751-e91792c9d15c@suse.com>
In-Reply-To: <d2be3727-3a94-408f-a751-e91792c9d15c@suse.com>
Date: Thu, 14 Mar 2024 14:24:31 +0000
Message-ID: <CAG7k0EoHs7WZrgL4ixZWvfc1VUv40pQe=qt8WTLMdQhBv54ngA@mail.gmail.com>
Subject: Re: [PATCH 1/7] multiboot2: Add load type header and support for the
 PE binary type
To: Jan Beulich <jbeulich@suse.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-lj1-x230.google.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.987,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.248, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, xen-devel@lists.xenproject.org,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMTQsIDIwMjQgYXQgMTozN+KAr1BNIEphbiBCZXVsaWNoIDxqYmV1bGljaEBz
dXNlLmNvbT4gd3JvdGU6Cj4KPiBPbiAxNC4wMy4yMDI0IDEwOjMwLCBSb3NzIExhZ2Vyd2FsbCB3
cm90ZToKPiA+IE9uIFRodSwgTWFyIDE0LCAyMDI0IGF0IDc6MjTigK9BTSBKYW4gQmV1bGljaCA8
amJldWxpY2hAc3VzZS5jb20+IHdyb3RlOgo+ID4+Cj4gPj4gT24gMTMuMDMuMjAyNCAxNjowNywg
Um9zcyBMYWdlcndhbGwgd3JvdGU6Cj4gPj4+IEluIGFkZGl0aW9uIHRvIHRoZSBleGlzdGluZyBh
ZGRyZXNzIGFuZCBFTEYgbG9hZCB0eXBlcywgc3BlY2lmeSBhIG5ldwo+ID4+PiBvcHRpb25hbCBQ
RSBiaW5hcnkgbG9hZCB0eXBlLiBUaGlzIG5ldyB0eXBlIGlzIGEgdXNlZnVsIGFkZGl0aW9uIHNp
bmNlCj4gPj4+IFBFIGJpbmFyaWVzIGNhbiBiZSBzaWduZWQgYW5kIHZlcmlmaWVkIChpLmUuIHVz
ZWQgd2l0aCBTZWN1cmUgQm9vdCkuCj4gPj4KPiA+PiBBbmQgdGhlIGNvbnNpZGVyYXRpb24gdG8g
aGF2ZSBFTEYgc2lnbmFibGUgKGJ5IHdoYXRldmVyIGV4dGVuc2lvbiB0bwo+ID4+IHRoZSBFTEYg
c3BlYykgd2VudCBub3doZXJlPwo+ID4+Cj4gPgo+ID4gSSdtIG5vdCBzdXJlIGlmIHlvdSdyZSBy
ZWZlcnJpbmcgdG8gc29tZSBvbmdvaW5nIHdvcmsgdG8gY3JlYXRlIHNpZ25hYmxlCj4gPiBFTEZz
IHRoYXQgSSdtIG5vdCBhd2FyZSBvZi4KPgo+IFNvbWV0aGluZyBtdXN0IGhhdmUgYmVlbiBpbnZl
bnRlZCBhbHJlYWR5IHRvIG1ha2UgTGludXggbW9kdWxlcyBzaWduYWJsZS4KCkxpbnV4IG1vZHVs
ZSBzaWduYXR1cmVzIG9wZXJhdGUgb3V0c2lkZSBvZiB0aGUgRUxGIGNvbnRhaW5lci4gSW4gZmFj
dCwKQUZBSUsgdGhlIGFjdHVhbCBzaWduZWQgY29udGVudCBjb3VsZCBiZSBhbnl0aGluZy4gVGhl
IGZpbGUgZm9ybWF0IGlzOgoKKiBDb250ZW50IChpLmUuIEVMRiBiaW5hcnkpCiogU2lnbmF0dXJl
IG9mIGNvbnRlbnQgaW4gUEtDUzcgZm9ybWF0CiogU2lnbmF0dXJlIGluZm8sIGluY2x1ZGluZyBz
aWduYXR1cmUgbGVuZ3RoCiogTWFnaWMgbWFya2VyOiAifk1vZHVsZSBzaWduYXR1cmUgYXBwZW5k
ZWR+XG4iCgpUaGlzIGtpbmQgb2YgYXJyYW5nZW1lbnQgZG9lcyBpbmRlZWQgd29yayBidXQgaXQg
aXMgZnJhZ2lsZS4gU2luY2UgdGhlCnNpZ25hdHVyZSBpcyBvbiB0aGUgZW50aXJlIGNvbnRlbnRz
IGFuZCB0b29scyB0aGF0IHVuZGVyc3RhbmQgRUxGIGRvbid0CnBhcnNlIHRoZSBzaWduYXR1cmUs
IGFueSB0cmFuc2Zvcm1hdGlvbiBvZiB0aGUgYmluYXJ5IChlLmcuIHRvCnN0cmlwIG91dCBkZWJ1
Z2luZm8pIHdpbGwgY2F1c2UgdGhlIHNpZ25hdHVyZSB0byBiZSBsb3N0IC8gaW52YWxpZGF0ZWQu
CgpOZXZlcnRoZWxlc3MsIHRoaXMgY291bGQgc3RpbGwgYmUgYW4gb3B0aW9uIGZvciBYZW4gaWYg
dGhpcyBpcwpkZWVtZWQgdG8gYmUgYSBwcmVmZXJyZWQgc29sdXRpb24gYnkgb3RoZXJzLiBJdCB3
b3VsZCBiZSBnb29kIHRvIGhlYXIKc29tZSBvcGluaW9ucyBvbiB0aGlzLgoKPgo+ID4gSSBkaWRu
J3QgY2hvb3NlIHRoYXQgcm91dGUgYmVjYXVzZToKPiA+Cj4gPiAqIFNpZ25lZCBQRSBiaW5hcmll
cyBhcmUgdGhlIGN1cnJlbnQgc3RhbmRhcmQgZm9yIFNlY3VyZSBCb290Lgo+ID4KPiA+ICogSGF2
aW5nIHNpZ25lZCBFTEYgYmluYXJpZXMgd291bGQgbWVhbiB0aGF0IGNvZGUgdG8gaGFuZGxlIHRo
ZW0gbmVlZHMKPiA+IHRvIGJlIGFkZGVkIHRvIFNoaW0gd2hpY2ggY29udHJhdmVuZXMgaXRzIGdv
YWxzIG9mIGJlaW5nIHNtYWxsIGFuZAo+ID4gc2ltcGxlIHRvIHZlcmlmeS4KPgo+IEJvdGggdHJ1
ZSwgYnV0IG5laXRoZXIgZ29lcyBlbnRpcmVseSB3aXRob3V0IHNheWluZywgSSBzdXBwb3NlLgo+
Cj4gPiAqIEkgY291bGQgYmUgd3Jvbmcgb24gdGhpcyBidXQgdG8gbXkga25vd2xlZGdlLCB0aGUg
RUxGIGZvcm1hdCBpcyBub3QKPiA+IGJlaW5nIGFjdGl2ZWx5IHVwZGF0ZWQgbm9yIGlzIHRoZSBz
dGFuZGFyZCBvd25lZC9tYWludGFpbmVkIGJ5IGEKPiA+IHNwZWNpZmljIGdyb3VwIHdoaWNoIG1h
a2VzIHVwZGF0aW5nIGl0IGRpZmZpY3VsdC4KPgo+IEFuZCBQRS9DT0ZGIGlzbid0IHVuZGVyIGNv
bnRyb2wgb2YgYSBwdWJsaWMgZW50aXR5IC8gZ3JvdXAgYWZhaWssIHdoaWNoCj4gbWF5IGJlIHZp
ZXdlZCBhcyBubyBiZXR0ZXIsIGlmIG5vdCB3b3JzZS4KCkFncmVlZCwgSSBndWVzcyBteSBwb2lu
dCB3YXMgdGhhdCBQRS9DT0ZGIGRvZXNuJ3QgbmVlZCB0byBiZSB1cGRhdGVkIHRvCnN1cHBvcnQg
c2lnbmluZyBiZWNhdXNlIGl0IGFscmVhZHkgc3VwcG9ydHMgaXQuCgpUaGFua3MsClJvc3MKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
