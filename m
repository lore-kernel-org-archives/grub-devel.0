Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 277F3C00A94
	for <grub-devel@archiver.kernel.org>; Mon, 15 Apr 2024 12:32:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rwLUo-0007HV-E3; Mon, 15 Apr 2024 08:31:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rwLUb-0007GH-Bc
 for grub-devel@gnu.org; Mon, 15 Apr 2024 08:31:32 -0400
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rwLUW-00071R-VP
 for grub-devel@gnu.org; Mon, 15 Apr 2024 08:31:24 -0400
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2d87450361fso42310501fa.2
 for <grub-devel@gnu.org>; Mon, 15 Apr 2024 05:31:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1713184277; x=1713789077; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=T2P2qmk5qkeQbLPoBju6wecm97FIDG0TNwCeoBnxaeI=;
 b=Ei+0gg8JUvfWuEGm6tr6FG5kI143WHklo9wUNL/MS/WtwOX83CfRkedy8oXMEF+2Tg
 8G30+TASrVtjzY94cOX5GUesAlGyqsNLPtQQUXuJYPZ2nosFq0Qcu/XvbhQIpv2jJGkw
 plFSAjuqfp+no8NfD6t+MDeayFcVCS0oJc8ELjSmL/qvfvnq/ETS9zi0fiCwyB5jUnUK
 PqmhqVFoveHUY09UHn+ExBhvSPhNFvgHDSxMs6MpmAeBt80CGYO76DiwMUUwcJX+PtrW
 5zYfAJrnR54fAhJL4MJrtbe7phRZB+807dUHsf0ImEBM4hdAAPWx+ogBrmC7Riudk68P
 gmIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713184277; x=1713789077;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=T2P2qmk5qkeQbLPoBju6wecm97FIDG0TNwCeoBnxaeI=;
 b=k/NBgCEzssExzKGFCAmHlVVZy/Dc4zoza9c+R2etlt1VtE2tp9FZIGC5t1oP3XoaRS
 zYJlwbG4C+4Go3PD6iYr/Ks9e78kq6+QmXeffVnMQmW/ophjEZM6+GcsEQhXBjOOqDn8
 54HCgLEsoiniPFtrxR05cW3um4vdVeAK1RCAPa53qSkl+iD6Mp/VCxNIh7PpklV7/8kJ
 ffbyQAjcMhC8SMzUTjQS+4sCTZVqdKLgUQZGx91TbVUJH6L/mdDoBrKiYji/ybbsm55Z
 qNREBZ4fPv3hg3uyCGFek+FJKv+Oygtb8bkw6Qd0dGkW72Z2bCYn9ZKvEPNH+5vvbkz6
 39PA==
X-Gm-Message-State: AOJu0YxgkH7gbUSXUg9IAmgjLtO4jEDdHZ5ExVKYj9xNO+ONTNizfYQ0
 EOfWWCxrNB1JWBIpmhACbVHiPvHDh58a8QULj5BXkOPlD4ly+XlRZklESQXxYUU=
X-Google-Smtp-Source: AGHT+IFLOtmUDHNnmyV5D8cL5gmPo3kMvJXvh+H/rqeR1DyL/k1Dy/hU8Lx4QPaykHCAkZIhsOapeg==
X-Received: by 2002:a2e:731a:0:b0:2d9:fb60:9b0f with SMTP id
 o26-20020a2e731a000000b002d9fb609b0fmr5460418ljc.31.1713184277592; 
 Mon, 15 Apr 2024 05:31:17 -0700 (PDT)
Received: from GaryLaptop (111-240-141-175.dynamic-ip.hinet.net.
 [111.240.141.175]) by smtp.gmail.com with ESMTPSA id
 c17-20020a056a000ad100b006eac2a25631sm7063206pfl.129.2024.04.15.05.31.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 15 Apr 2024 05:31:17 -0700 (PDT)
Date: Mon, 15 Apr 2024 20:31:12 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v11 13/20] util/grub-protect: Add new tool
Message-ID: <20240415123112.ncnjz2mcdgvm5y72@GaryLaptop>
References: <20240412084000.4864-1-glin@suse.com>
 <20240412084000.4864-14-glin@suse.com>
 <65584090-f45b-4162-a96d-2eb65551d529@linux.ibm.com>
 <20240415094053.dwsku562zrkdcv73@GaryLaptop>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240415094053.dwsku562zrkdcv73@GaryLaptop>
Received-SPF: permerror client-ip=2a00:1450:4864:20::230;
 envelope-from=glin@suse.com; helo=mail-lj1-x230.google.com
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

T24gTW9uLCBBcHIgMTUsIDIwMjQgYXQgMDU6NDA6NTNQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gRnJpLCBBcHIgMTIsIDIwMjQgYXQgMDQ6NTI6MDJQTSAtMDQwMCwgU3RlZmFuIEJlcmdl
ciB3cm90ZToKPiA+IAo+ID4gCj4gPiBPbiA0LzEyLzI0IDA0OjM5LCBHYXJ5IExpbiB2aWEgR3J1
Yi1kZXZlbCB3cm90ZToKPiA+ID4gRnJvbTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1p
Y3Jvc29mdC5jb20+Cj4gPiA+IAo+ID4gPiBUbyB1dGlsaXplIHRoZSBrZXkgcHJvdGVjdG9ycyBm
cmFtZXdvcmssIHRoZXJlIG11c3QgYmUgYSB3YXkgdG8gcHJvdGVjdAo+ID4gPiBmdWxsLWRpc2sg
ZW5jcnlwdGlvbiBrZXlzIGluIHRoZSBmaXJzdCBwbGFjZS4gVGhlIGdydWItcHJvdGVjdCB0b29s
Cj4gPiA+IGluY2x1ZGVzIHN1cHBvcnQgZm9yIHRoZSBUUE0yIGtleSBwcm90ZWN0b3IgYnV0IG90
aGVyIHByb3RlY3RvcnMgdGhhdAo+ID4gPiByZXF1aXJlIHNldHVwIGFoZWFkIG9mIHRpbWUgY2Fu
IGJlIHN1cHBvcnRlZCBpbiB0aGUgZnV0dXJlLgo+ID4gPiAKPiA+ID4gRm9yIHRoZSBUUE0yIGtl
eSBwcm90ZWN0b3IsIHRoZSBpbnRlbmRlZCBmbG93IGlzIGZvciBhIHVzZXIgdG8gaGF2ZSBhCj4g
PiA+IExVS1MgMSBvciBMVUtTIDItcHJvdGVjdGVkIGZ1bGx5LWVuY3J5cHRlZCBkaXNrLiBUaGUg
dXNlciB0aGVuIGNyZWF0ZXMgYQo+ID4gPiBuZXcgTFVLUyBrZXkgZmlsZSwgc2F5IGJ5IHJlYWRp
bmcgL2Rldi91cmFuZG9tIGludG8gYSBmaWxlLCBhbmQgY3JlYXRlcwo+ID4gPiBhIG5ldyBMVUtT
IGtleSBzbG90IGZvciB0aGlzIGtleS4gVGhlbiwgdGhlIHVzZXIgaW52b2tlcyB0aGUgZ3J1Yi1w
cm90ZWN0Cj4gPiA+IHRvb2wgdG8gc2VhbCB0aGlzIGtleSBmaWxlIHRvIGEgc2V0IG9mIFBDUnMg
dXNpbmcgdGhlIHN5c3RlbSdzIFRQTSAyLjAuCj4gPiA+IFRoZSByZXN1bHRpbmcgc2VhbGVkIGtl
eSBmaWxlIGlzIHN0b3JlZCBpbiBhbiB1bmVuY3J5cHRlZCBwYXJ0aXRpb24gc3VjaAo+ID4gPiBh
cyB0aGUgRUZJIFN5c3RlbSBQYXJ0aXRpb24gKEVTUCkgc28gdGhhdCBHUlVCIG1heSByZWFkIGl0
LiBUaGUgdXNlciBhbHNvCj4gPiA+IGhhcyB0byBlbnN1cmUgdGhlIGNyeXB0b21vdW50IGNvbW1h
bmQgaXMgaW5jbHVkZWQgaW4gR1JVQidzIGJvb3Qgc2NyaXB0Cj4gPiA+IGFuZCB0aGF0IGl0IGNh
cnJpZXMgdGhlIHJlcXVpc2l0ZSBrZXkgcHJvdGVjdG9yICgtUCkgcGFyYW1ldGVyLgo+ID4gPiAK
PiA+ID4gU2FtcGxlIHVzYWdlOgo+ID4gPiAKPiA+ID4gJCBkZCBpZj0vZGV2L3VyYW5kb20gb2Y9
bHVrcy1rZXkgYnM9MSBjb3VudD0zMgo+ID4gPiAkIHN1ZG8gY3J5cHRzZXR1cCBsdWtzQWRkS2V5
IC9kZXYvc2RiMSBsdWtzLWtleSAtLXBia2RmPXBia2RmMiAtLWhhc2g9c2hhNTEyCj4gPiA+IAo+
ID4gPiBUbyBzZWFsIHRoZSBrZXkgd2l0aCBUUE0gMi4wIEtleSBGaWxlIChyZWNvbW1lbmRlZCk6
Cj4gPiA+IAo+ID4gPiAkIHN1ZG8gZ3J1Yi1wcm90ZWN0IC0tYWN0aW9uPWFkZCBcCj4gPiA+ICAg
ICAgICAgICAgICAgICAgICAgIC0tcHJvdGVjdG9yPXRwbTIgXAo+ID4gPiAJCSAgICAtLXRwbTIt
cGNycz0wLDIsNCw3LDkgXAo+ID4gPiAgICAgICAgICAgICAgICAgICAgICAtLXRwbTJrZXkgXAo+
ID4gPiAgICAgICAgICAgICAgICAgICAgICAtLXRwbTIta2V5ZmlsZT1sdWtzLWtleSBcCj4gPiA+
ICAgICAgICAgICAgICAgICAgICAgIC0tdHBtMi1vdXRmaWxlPS9ib290L2VmaS9ib290L2dydWIy
L3NlYWxlZC50cG0KPiA+ID4gCj4gPiA+IE9yLCB0byBzZWFsIHRoZSBrZXkgd2l0aCB0aGUgcmF3
IHNlYWxlZCBrZXk6Cj4gPiA+IAo+ID4gPiAkIHN1ZG8gZ3J1Yi1wcm90ZWN0IC0tYWN0aW9uPWFk
ZCBcCj4gPiA+ICAgICAgICAgICAgICAgICAgICAgIC0tcHJvdGVjdG9yPXRwbTIgXAo+ID4gPiAJ
CSAgICAtLXRwbTItcGNycz0wLDIsNCw3LDkgXAo+ID4gPiAgICAgICAgICAgICAgICAgICAgICAt
LXRwbTIta2V5ZmlsZT1sdWtzLWtleSBcCj4gPiA+ICAgICAgICAgICAgICAgICAgICAgIC0tdHBt
Mi1vdXRmaWxlPS9ib290L2VmaS9ib290L2dydWIyL3NlYWxlZC5rZXkKPiA+ID4gCj4gPiA+IFRo
ZW4sIGluIHRoZSBib290IHNjcmlwdCwgZm9yIFRQTSAyLjAgS2V5IEZpbGU6Cj4gPiA+IAo+ID4g
PiB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLXRwbTJrZXk9KGhkMCxncHQxKS9ib290L2dydWIy
L3NlYWxlZC50cG0KPiA+ID4gY3J5cHRvbW91bnQgLXUgPFNEQjFfVVVJRD4gLVAgdHBtMgo+ID4g
PiAKPiA+ID4gT3IsIGZvciB0aGUgcmF3IHNlYWxlZCBrZXk6Cj4gPiA+IAo+ID4gPiB0cG0yX2tl
eV9wcm90ZWN0b3JfaW5pdCAtLWtleWZpbGU9KGhkMCxncHQxKS9ib290L2dydWIyL3NlYWxlZC5r
ZXkgLS1wY3JzPTAsMiw0LDcsOQo+ID4gPiBjcnlwdG9tb3VudCAtdSA8U0RCMV9VVUlEPiAtUCB0
cG0yCj4gPiA+IAo+ID4gPiBUaGUgYmVuZWZpdCBvZiB1c2luZyBUUE0gMi4wIEtleSBGaWxlIGlz
IHRoYXQgdGhlIFBDUiBzZXQgaXMgYWxyZWFkeQo+ID4gPiB3cml0dGVuIGluIHRoZSBrZXkgZmls
ZSwgc28gdGhlcmUgaXMgbm8gbmVlZCB0byBzcGVjaWZ5IFBDUnMgd2hlbgo+ID4gPiBpbnZva2lu
ZyB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdC4KPiA+ID4gCj4gPiA+IFNpZ25lZC1vZmYtYnk6IEhl
cm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51eC5taWNyb3NvZnQuY29tPgo+ID4gPiBTaWduZWQtb2Zm
LWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiA+ID4gLS0tCj4gPiA+ICAgLmdpdGlnbm9y
ZSAgICAgICAgICB8ICAgIDIgKwo+ID4gPiAgIE1ha2VmaWxlLnV0aWwuZGVmICAgfCAgIDIyICsK
PiA+ID4gICBjb25maWd1cmUuYWMgICAgICAgIHwgICAzMCArCj4gPiA+ICAgdXRpbC9ncnViLXBy
b3RlY3QuYyB8IDEzOTYgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
Kwo+ID4gPiAgIDQgZmlsZXMgY2hhbmdlZCwgMTQ1MCBpbnNlcnRpb25zKCspCj4gPiA+ICAgY3Jl
YXRlIG1vZGUgMTAwNjQ0IHV0aWwvZ3J1Yi1wcm90ZWN0LmMKPiA+ID4gClsuLi5dCj4gPiA+ICsg
IC8qIENyZWF0ZSBTUksgKi8KPiA+ID4gKyAgYXV0aENvbW1hbmQuc2Vzc2lvbkhhbmRsZSA9IFRQ
TV9SU19QVzsKPiA+ID4gKyAgaW5QdWJsaWMucHVibGljQXJlYS50eXBlID0gYXJncy0+c3JrX3R5
cGUudHlwZTsKPiA+ID4gKyAgaW5QdWJsaWMucHVibGljQXJlYS5uYW1lQWxnICA9IFRQTV9BTEdf
U0hBMjU2Owo+ID4gPiArICBpblB1YmxpYy5wdWJsaWNBcmVhLm9iamVjdEF0dHJpYnV0ZXMucmVz
dHJpY3RlZCA9IDE7Cj4gPiA+ICsgIGluUHVibGljLnB1YmxpY0FyZWEub2JqZWN0QXR0cmlidXRl
cy51c2VyV2l0aEF1dGggPSAxOwo+ID4gPiArICBpblB1YmxpYy5wdWJsaWNBcmVhLm9iamVjdEF0
dHJpYnV0ZXMuZGVjcnlwdCA9IDE7Cj4gPiA+ICsgIGluUHVibGljLnB1YmxpY0FyZWEub2JqZWN0
QXR0cmlidXRlcy5maXhlZFRQTSA9IDE7Cj4gPiA+ICsgIGluUHVibGljLnB1YmxpY0FyZWEub2Jq
ZWN0QXR0cmlidXRlcy5maXhlZFBhcmVudCA9IDE7Cj4gPiA+ICsgIGluUHVibGljLnB1YmxpY0Fy
ZWEub2JqZWN0QXR0cmlidXRlcy5zZW5zaXRpdmVEYXRhT3JpZ2luID0gMTsKPiA+ID4gKyAgaW5Q
dWJsaWMucHVibGljQXJlYS5vYmplY3RBdHRyaWJ1dGVzLm5vREEgPSAxOwo+ID4gPiArCj4gPiA+
ICsgIHN3aXRjaCAoYXJncy0+c3JrX3R5cGUudHlwZSkKPiA+ID4gKyAgICB7Cj4gPiA+ICsgICAg
Y2FzZSBUUE1fQUxHX1JTQToKPiA+ID4gKyAgICAgIGluUHVibGljLnB1YmxpY0FyZWEucGFyYW1l
dGVycy5yc2FEZXRhaWwuc3ltbWV0cmljLmFsZ29yaXRobSA9IFRQTV9BTEdfQUVTOwo+ID4gPiAr
ICAgICAgaW5QdWJsaWMucHVibGljQXJlYS5wYXJhbWV0ZXJzLnJzYURldGFpbC5zeW1tZXRyaWMu
a2V5Qml0cy5hZXMgPSAxMjg7Cj4gPiA+ICsgICAgICBpblB1YmxpYy5wdWJsaWNBcmVhLnBhcmFt
ZXRlcnMucnNhRGV0YWlsLnN5bW1ldHJpYy5tb2RlLmFlcyA9IFRQTV9BTEdfQ0ZCOwo+ID4gPiAr
ICAgICAgaW5QdWJsaWMucHVibGljQXJlYS5wYXJhbWV0ZXJzLnJzYURldGFpbC5zY2hlbWUuc2No
ZW1lID0gVFBNX0FMR19OVUxMOwo+ID4gPiArICAgICAgaW5QdWJsaWMucHVibGljQXJlYS5wYXJh
bWV0ZXJzLnJzYURldGFpbC5rZXlCaXRzID0gYXJncy0+c3JrX3R5cGUuZGV0YWlsLnJzYV9iaXRz
Owo+ID4gCj4gPiBTYW1lIGNvbW1lbnQgaGVyZSBhYm91dCBwYWlyaW5nIFJTQTMwNzIgd2l0aCBB
RVMtMjU2IGFuZCBTSEEtNTEyIG1heWJlCj4gPiAoc2luY2UgU0hBIDM4NCBpc24ndCBzdXBwb3J0
ZWQgaGVyZSkuCj4gPiAKPiBJdCdzIHNhZCB0aGF0IHdlIGRvbid0IGhhdmUgbmF0aXZlIFNIQTM4
NCBzdXBwb3J0IGR1ZSB0byB0aGUgb3V0ZGF0ZWQKPiBsaWJnY3J5cHQgOigKPiAKSSByZXZpc2Vk
IHRoZSBjb2RlIGFuZCBmb3VuZCBXZSBhY3R1YWxseSBkb24ndCBuZWVkIGxpYmdjcnlwdCBoZXJl
LiBXaGVuCndyaXRpbmcgdGhlIHBhdGNoZXMgdG8gc3VwcG9ydCBhdXRob3JpemVkIHBvbGljeSwg
VFBNMl9IYXNoKCkgd2FzIGludHJvZHVjZWQsCmFuZCB3ZSBjYW4gcmVwbGFjZSBncnViX2NyeXB0
b19oYXNoKCkgd2l0aCBUUE0yX0hhc2goKSB0byBlbmFibGUgU0hBLTM4NApkaWdlc3QgY2FsY3Vs
YXRpb24uCgpHYXJ5IExpbgoKPiA+IFJlc3QgTEdUTS4KPiA+IAo+IFRoYW5rcyBmb3IgcmV2aWV3
aW5nIHRoZSBwYXRjaCEKPiAKPiBHYXJ5IExpbgo+IAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
