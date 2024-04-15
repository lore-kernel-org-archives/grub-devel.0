Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0604EC4345F
	for <grub-devel@archiver.kernel.org>; Mon, 15 Apr 2024 06:43:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rwG3R-0007NG-Rt; Mon, 15 Apr 2024 02:43:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rwG3Q-0007N1-RV
 for grub-devel@gnu.org; Mon, 15 Apr 2024 02:43:00 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rwG3O-0002mg-TH
 for grub-devel@gnu.org; Mon, 15 Apr 2024 02:43:00 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2da0b3f7ad2so34350681fa.2
 for <grub-devel@gnu.org>; Sun, 14 Apr 2024 23:42:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1713163375; x=1713768175; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=dGxO9DXKgDDrvgFRYZlQlNT7aMl+eZmGEUZ8n6/Dgmo=;
 b=BOKn+El5BWOD99IbH80A+YIVy4pK8VNux3f3XAIeaDPmPZwLAz97I1u0v277SEAjUk
 bLm5Zsl3NQjuWf5kuwnKJJuJ8vTLDDLM93Y4mVLZkT7yLO2BamexfRuXU3v1ZZGcc9dy
 YnC86z1YYEJU5CV98gVeyUk0GCG/rj30VqY6ESCPJOVFRpVvzkzlFMhkD24ck9mCQbSh
 4FjeFnr1yzq9LPy88+wWubWdn7wxFfoo4RDts1hRiDqq7TXgHCHeitlR1OuYBw9r819G
 inkjrKoSEJFT/I+qrUVebrE5qEwqZ7c7PmGd9PH/Z4zmzbtvq8U72qBoU+AqwFiF7uU9
 eUjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713163375; x=1713768175;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dGxO9DXKgDDrvgFRYZlQlNT7aMl+eZmGEUZ8n6/Dgmo=;
 b=Gv8QcC4PpfXYJSKM4/Mi8YwKxYpAicPqlXl/5FPt9CEao4L9tqjou5WO841KlIYQcS
 aPHVsoeFLH7YT/68AP6hqn0PUAmGRaXxTJWe+hxeeC6abVgxvTHpuyOsbOB8v8ILF3mG
 76JM3HZFPeghK73kCagvYVvbJkT7BRZdSyuYvDhxda+LbjSvQnOKWirv3aFz6QI62k4F
 v0SESyzDlL7TnEYcJm+0FwajpU5ojQE+o9vORw2e32S9xyC7iVTQgBYg9k59G5gwzPf9
 eaum9JziDfxnsjf0wl35taJePRelDXCLnWa75orsB73LKy52NKv/a2x9ap6WUbGcWZ0s
 6RuA==
X-Gm-Message-State: AOJu0YwurAVIkjD11N4pEnKwN4zjO7xlKEwQIYwcRLvISGpgNy8dmYXc
 0TLP+yN1QmOvBqU2J6eMbNmdRMdxAU/jCkqeDjr5x4KTRTwVlVmjz4dneBeC2Bk=
X-Google-Smtp-Source: AGHT+IF86wsVXCVxhp3IxxnfYT0TPYk21UBJ7J77yGcdS4Kdtddn0ccOxj7Q02YKUEPlpqEFPb9+9w==
X-Received: by 2002:a2e:844d:0:b0:2d6:ff04:200f with SMTP id
 u13-20020a2e844d000000b002d6ff04200fmr4747871ljh.33.1713163375563; 
 Sun, 14 Apr 2024 23:42:55 -0700 (PDT)
Received: from GaryLaptop (111-240-141-175.dynamic-ip.hinet.net.
 [111.240.141.175]) by smtp.gmail.com with ESMTPSA id
 p7-20020a17090a348700b002a21b9805f8sm7221922pjb.17.2024.04.14.23.42.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 14 Apr 2024 23:42:55 -0700 (PDT)
Date: Mon, 15 Apr 2024 14:42:49 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v10 20/20] tests: Add tpm2_test
Message-ID: <20240415064249.xsjdnzcl7ripxpno@GaryLaptop>
References: <20240409083052.27390-1-glin@suse.com>
 <20240409083052.27390-21-glin@suse.com>
 <c505d720-8399-4cff-a70f-edf531de2fd1@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <c505d720-8399-4cff-a70f-edf531de2fd1@linux.ibm.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::234;
 envelope-from=glin@suse.com; helo=mail-lj1-x234.google.com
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
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com, patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBcHIgMTIsIDIwMjQgYXQgMTI6MDk6MzZQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA0LzkvMjQgMDQ6MzAsIEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdy
b3RlOgo+ID4gRm9yIHRoZSB0cG0yIG1vZHVsZSwgdGhlIFRDRzIgY29tbWFuZCBzdWJtaXNzaW9u
IGZ1bmN0aW9uIGlzIHRoZSBvbmx5Cj4gPiBkaWZmZXJlbmNlIGJldHdlZW4gdGhlIGEgUUVNVSBp
bnN0YW5jZSBhbmQgZ3J1Yi1lbXUuIFRvIHRlc3QgVFBNIGtleQo+ID4gdW5zZWFsaW5nIHdpdGgg
YSBRRU1VIGluc3RhbmNlLCBpdCByZXF1aXJlcyBhbiBleHRyYSBPUyBpbWFnZSB0byBpbnZva2UK
PiA+IGdydWItcHJvdGVjdCB0byBzZWFsIHRoZSBMVUtTIGtleSwgcmF0aGVyIHRoYW4gYSBzaW1w
bGUgZ3J1Yi1zaGVsbCByZXNjdWUKPiA+IENEIGltYWdlLiBPbiB0aGUgb3RoZXIgaGFuZCwgZ3J1
Yi1lbXUgY2FuIHNoYXJlIHRoZSBlbXVsYXRlZCBUUE0gZGV2aWNlCj4gPiB3aXRoIHRoZSBob3N0
LCBzbyB0aGF0IHdlIGNhbiBzZWFsIHRoZSBMVUtTIGtleSBvbiBob3N0IGFuZCB0ZXN0IGtleQo+
ID4gdW5zZWFsaW5nIHdpdGggZ3J1Yi1lbXUuCj4gPiAKPiA+IFRoaXMgdGVzdCBzY3JpcHQgZmly
c3RseSBjcmVhdGVzIGEgc2ltcGxlIExVS1MgaW1hZ2UgdG8gYmUgbG9hZGVkIGFzIGEKPiA+IGxv
b3BiYWNrIGRldmljZSBpbiBncnViLWVtdS4gVGhlbiBhbiBlbXVsYXRlZCBUUE0gZGV2aWNlIGlz
IGNyZWF0ZWQgYnkKPiA+IHN3dHBtX2N1c2UgYW5kIFBDUiAwIGFuZCAxIGFyZSBleHRlbmRlZC4K
PiAKPiBNeSBjb25jZXJuIGhlcmUgd291bGQgYmUgdGhhdCBkaXN0cm9zIGZvciBleGFtcGxlIGRv
bid0IGJ1aWxkIHN3dHBtIHdpdGggdGhlCj4gQ1VTRSBpbnRlcmZhY2UgYnV0IGJ1aWxkIGl0IHdp
dGggdGhlIHNvY2tldCBhbmQgY2hhcmRldiBpbnRlcmZhY2VzLiBJZiB5b3UKPiBkb24ndCB3YW50
IHVzZXJzIHRvIGhhdmUgdG8gYnVpbGQgdGhlaXIgb3duIHZlcnNpb24gb2Ygc3d0cG0gdGhlbiBJ
IHdvdWxkCj4gc3VnZ2VzdCB0byB1c2UgZWl0aGVyICdzd3RwbSBjaGFyZGV2JyB3aXRoIHRoZSB2
dHBtX3Byb3h5IG1vZHVsZSAoaXQgaXMKPiBxdWl0ZSBjb21tb25seSBhdmFpbGFibGUgb24gcmVj
ZW50IGRpc3Ryb3MpIG9yICdzd3RwbSBzb2NrZXQnLgo+IAo+IFRoZSBjaGFyZGV2IHVzYWdlIGlz
IGZvciBleGFtcGxlIGRlc2NyaWJlZCBoZXJlIGFuZCBzaG91bGQgYmUgbGVhc3QgaW52b2x2ZWQK
PiB0byBjb252ZXJ0IHRvOgo+IAo+IGh0dHBzOi8vZ2l0aHViLmNvbS9zdGVmYW5iZXJnZXIvc3d0
cG0vd2lraS9Vc2luZy10aGUtSW50ZWwtVFNTLXdpdGgtc3d0cG0jY2hhcmFjdGVyLWRldmljZS11
c2luZy10cG1fdnRwbV9wcm94eQo+IAo+IFlvdSBjb3VsZCBzdGFydCBpdCBsaWtlIHRoaXMgd2l0
aCBVbml4SU8gY29udHJvbCBwb3J0IChuZWVkcyBhZGp1c3RtZW50IHRvCj4gc3d0cG1faW9jdGwg
aW4geW91ciBjb2RlKS4KPiAKPiBzd3RwbSBjaGFyZGV2IC0tdnRwbS1wcm94eSAtLXRwbXN0YXRl
IGRpcj0vdG1wL215dnRwbSAtLXRwbTIgLS1jdHJsCj4gdHlwZT11bml4aW8scGF0aD0vdG1wL215
dnRwbS9jdHJsIC0tZmxhZ3Mgc3RhcnR1cC1jbGVhciAtLWRhZW1vbiA+IGxvZ2ZpbGUKPiAKPiBO
byBuZWVkIHRvIHJ1biAnc3d0cG1faW9jdGwgLWknIGFuZCB0cG0yX3N0YXJ0dXAgd2l0aCB0aGUg
c3RhcnR1cC1jbGVhcgo+IHBhc3NlZC4KPiAKPiBPbmUgb2YgbXkgdGVzdCBjYXNlcyBkZXRlcm1p
bmVzIHRoZSBjcmVhdGVkIGRldmljZSAoL2Rldi90cG1YWVopIGxpa2UgdGhpczoKPiAKPiBmb3Ig
KChpID0gMDsgaSA8IDIwMDsgaSArKykpOyBkbwo+ICAgICAgICAgaWYgWyAteiAiJHtUUE1fREVW
SUNFfSIgXTsgdGhlbgo+ICAgICAgICAgICAgICAgICBUUE1fREVWSUNFPSQoc2VkIC1uICdzLC4q
XCgvZGV2L3RwbVswLTldXCtcKS4qLFwxLHAnCj4gImxvZ2ZpbGUiKQo+ICAgICAgICAgICAgICAg
ICBpZiBbIC1uICIke1RQTV9ERVZJQ0V9IiBdOyB0aGVuCj4gICAgICAgICAgICAgICAgICAgICAg
ICAgZWNobyAiVXNpbmcgJHtUUE1fREVWSUNFfS4iCj4gICAgICAgICAgICAgICAgIGZpCj4gICAg
ICAgICBmaQo+ICAgICAgICAgaWYgWyAtbiAiJHtUUE1fREVWSUNFfSIgXTsgdGhlbgo+ICAgICAg
ICAgICAgICAgICBbIC1jICIke1RQTV9ERVZJQ0V9IiBdICYmIGJyZWFrCj4gICAgICAgICBmaQo+
ICAgICAgICAgc2xlZXAgMC4xCj4gZG9uZQo+IAo+IHNodXRkb3duOiBzdWRvIHN3dHBtX2lvY3Rs
IC1zIC0tdW5peCAvdG1wL215dnRwbS9jdHJsCj4gCj4gCj4gT3RoZXJ3aXNlIHlvdSBjb3VsZCB1
c2UgdGhlIHNvY2tldCB2ZXJzaW9uIGRlc2NyaWJlZCBoZXJlOgo+IAo+IGh0dHBzOi8vZ2l0aHVi
LmNvbS9zdGVmYW5iZXJnZXIvc3d0cG0vd2lraS9Vc2luZy10aGUtSW50ZWwtVFNTLXdpdGgtc3d0
cG0jc29ja2V0LWludGVyZmFjZQo+IAo+IEl0IG5lZWRzIHRoZSBzd3RwbSB0Y3RpIGFzIGEgZGVw
ZW5kZW5jeSwgdGhvdWdoLgo+IApUaGFua3MgZm9yIHRoZSBzdWdnZXN0aW9uLiBVc2luZyAnc3d0
cG0gc29ja2V0JyByZXF1aXJlcyBhZGRpdGlvbmFsIGNoYW5nZXMKdG8gZ3J1Yi1lbXUgYW5kIGdy
dWItcHJvdGVjdC4gVG8gbWluaW1pemUgdGhlIGltcGFjdCwgSSdkIGNvbnZlcnQgdGhlIHRlc3QK
c2NyaXB0IHRvIHVzZSAnc3d0cG0gY2hhcmRldicuCgpHYXJ5IExpbgoKPiAgICBTdGVmYW4KPiAK
PiA+IAo+ID4gVGhlcmUgYXJlIHNldmVyYWwgdGVzdCBjYXNlcyBpbiB0aGUgc2NyaXB0IHRvIHRl
c3QgdmFyaW91cyBzZXR0aW5ncy4gRWFjaAo+ID4gdGVzdCBjYXNlIHVzZXMgZ3J1Yi1wcm90ZWN0
IHRvIHNlYWwgdGhlIExVS1MgcGFzc3dvcmQgYWdhaW5zdCBQQ1IgMCBhbmQKPiA+IFBDUiAxLiBU
aGVuIGdydWItZW11IGlzIGxhdW5jaGVkIHRvIGxvYWQgdGhlIExVS1MgaW1hZ2UsIHRyeSB0byBt
b3VudAo+ID4gdGhlIGltYWdlIHdpdGggdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgYW5kIGNyeXB0
b21vdW50LCBhbmQgdmVyaWZ5IHRoZQo+ID4gcmVzdWx0Lgo+ID4gCj4gPiBCYXNlZCBvbiB0aGUg
aWRlYSBmcm9tIE1pY2hhZWwgQ2hhbmcuCj4gPiAKPiA+IENjOiBNaWNoYWVsIENoYW5nIDxtY2hh
bmdAc3VzZS5jb20+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
