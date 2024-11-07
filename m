Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75A96D5AE66
	for <grub-devel@archiver.kernel.org>; Thu,  7 Nov 2024 06:24:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t8vvl-0004a6-5C; Thu, 07 Nov 2024 01:23:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t8vvj-0004Zw-Ag
 for grub-devel@gnu.org; Thu, 07 Nov 2024 01:23:43 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t8vvh-0006VC-CY
 for grub-devel@gnu.org; Thu, 07 Nov 2024 01:23:43 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-37d4ac91d97so494219f8f.2
 for <grub-devel@gnu.org>; Wed, 06 Nov 2024 22:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730960619; x=1731565419; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=XRJ7Z9JVa8C4oCMYA2FrD3j6wXey0AEM5D2UglpRaCk=;
 b=OW9zPVCnZK+cqw08mENauUYbZtRw7OztJAD3VNnHITA2K8tV5ssqXl054klAvyiC/U
 ViFkmoMiyxMQxzzRn6Ybqbem2wmCxBmMedR0JxpRkaUvi4yuU1re/Y2g2eJcliT4ulqD
 7IR6MGD728x/Bm/J9AhKPo67xqXsN3mfjx8d7T7q1JAvCpTfV2GCUvsDDluJyrUfLlBm
 4hpnSSJFZRv06PZZIJrl4XO8dGt65JRrmUIYP/0bT3w10q4yM1FskY/BTrO6o1gczFeK
 lcijWCypELlLUc0aogGEdnq73hs6cVSxFAyzQfapWoW0uOqz2W784TD1XPlYpoNULRX6
 7icw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730960619; x=1731565419;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=XRJ7Z9JVa8C4oCMYA2FrD3j6wXey0AEM5D2UglpRaCk=;
 b=EUuxRZD7nJAbsYjkRDkxkxUg92Kx6/QZJs5yTedP9LCE8+AKxBKF/H2oYZfpEIu4KQ
 OZbuFMl7aKpPgMXTqF7R3qRS75DdAbeFz8QEkneh8C9ryHeEW4nTkt+Tk2F5Dg8NR1si
 XT7IdaX3hp6F2rp82VTGFAH1TWLi91MdSaDLOWhtrum0OsZM2Ki4XDyaypH82Bcqi16o
 WW05UVcqGvAnqeSTv/fvA+dZoMkIFlnMksNRwk2S+YcKC1EGFB0WhO2RlupjSI2a9oR0
 dAghs16YcOW7rxwhGunzPgWHoe4QKBPtujZiuEuSEgWggOeAuMddgaGc7hCdj39GNO3R
 Vo6A==
X-Gm-Message-State: AOJu0YwdMmMH/ZiqNEXkPeUs4fpl1vKZdjJr7xpiF0CE0kCkBgOZ4rqK
 ZwF61jc9u9qwxnBjBsaCsaKVH/aNBKT+Ws1S+sC7V1BhsOGwday0JYlwlx9Hh5U=
X-Google-Smtp-Source: AGHT+IHlBXkdFlw9PHUGDERz9sFZV9B3Tugcw6mYV5wK094IjJoPGtCbCNUCrnZ0LhVUMLZrOpaJMg==
X-Received: by 2002:a5d:5847:0:b0:37d:4619:f975 with SMTP id
 ffacd0b85a97d-381c7a5d351mr26135687f8f.19.1730960618736; 
 Wed, 06 Nov 2024 22:23:38 -0800 (PST)
Received: from GaryLaptop (111-240-133-9.dynamic-ip.hinet.net. [111.240.133.9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-381ed9ea7c3sm772700f8f.80.2024.11.06.22.23.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 06 Nov 2024 22:23:38 -0800 (PST)
Date: Thu, 7 Nov 2024 14:23:27 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v21 33/33] docs: Document TPM2 key protector
Message-ID: <2nohz67tnjtfm57s5jrls65bgdikopacpzsf4w6rkyzza42s4q@ftvggnrwluxd>
References: <20241104073208.8692-1-glin@suse.com>
 <20241104073208.8692-34-glin@suse.com>
 <7453827a-e6d0-4a5c-a03c-4324511cfdb5@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7453827a-e6d0-4a5c-a03c-4324511cfdb5@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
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

T24gV2VkLCBOb3YgMDYsIDIwMjQgYXQgMDY6NDg6NDZQTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiAxMS80LzI0IDI6MzIgQU0sIEdhcnkgTGluIHZpYSBHcnViLWRldmVs
IHdyb3RlOgo+ID4gVXBkYXRlIHRoZSB1c2VyIG1hbnVhbCB0byBhZGRyZXNzIFRQTTIga2V5IHBy
b3RlY3RvciBpbmNsdWRpbmcgdGhlIHR3bwo+ID4gcmVsYXRlZCBjb21tYW5kcywgdHBtMl9rZXlf
cHJvdGVjdG9yX2luaXQgYW5kIHRwbTJfa2V5X3Byb3RlY3Rvcl9jbGVhciwKPiA+IGFuZCB0aGUg
dXNlci1zcGFjZSB1dGlsaXR5OiBncnViLXByb3RlY3QuCj4gPiAKPiA+IFNpZ25lZC1vZmYtYnk6
IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+ID4gLS0tCj4gCj4gPiArQGV4YW1wbGUKPiA+ICsj
IEBrYmR7ZGQgaWY9L2Rldi91cmFuZG9tIG9mPWx1a3Mua2V5IGJzPTEgY291bnQ9MTI4fQo+ID4g
KyMgQGtiZHtjcnlwdHNldHVwIGx1a3NBZGRLZXkgL2Rldi9zZGEyIGx1a3Mua2V5IC0tcGJrZGY9
cGJrZGYyIC0taGFzaD1zaGE1MTJ9Cj4gPiArQGVuZCBleGFtcGxlCj4gPiArCj4gPiArQHN1YnNl
Y3Rpb24gU1JLIG1vZGUKPiA+ICsKPiA+ICtUbyB1bmxvY2sgdGhlIHBhcnRpdGlvbiB3aXRoIFNS
SyBtb2RlLCBhc3N1bWUgdGhhdCB0aGUgc2VhbGVkIGtleSBpcyBpbgo+ID4gK0BmaWxleyhoZDAs
Z3B0MSkvZWZpL2dydWIvc2VhbGVkLnRwbX0sIHRoZSBmb2xsb3dpbmcgR1JVQiBjb21tYW5kcwo+
ID4gK3Vuc2VhbCB0aGUgZGlzayBrZXkgd2l0aCBTUksgbW9kZSBhbmQgc3VwcGx5IGl0IHRvIEBj
b21tYW5ke2NyeXB0b21vdW50fS4KPiA+ICsKPiA+ICtAZXhhbXBsZQo+ID4gK2dydWI+IEBrYmR7
dHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgLS1rZXlmaWxlPShoZDAsZ3B0MSkvZWZpL2dydWIvc2Vh
bGVkLnRwbX0KPiA+ICtncnViPiBAa2Jke2NyeXB0b21vdW50IC11IDxVVUlEPiAtUCB0cG0yfQo+
ID4gK0BlbmQgZXhhbXBsZQo+IAo+IFlvdSBtYXkgYWxzbyB3YW50IHRvIGdpdmUgYW4gZXhhbXBs
ZSB3aXRoIC0tdHBtMmtleT0gYmVjYXVzZSBpdCB3aWxsIGdvCj4gYWxvbmcgd2l0aCB0aGUgZ3J1
Yi1wcm90ZWN0IC0tdHBtMmtleSBvcHRpb24gdGhhdCB5b3Ugc2hvdy4gQW5kIHlvdSBtYXkgd2Fu
dAo+IHRvIHBvaW50IHRoYXQgb3V0IHRvIHRoZSB1c2VyIG9uZSB3aGVuIHNob3dpbmcgZ3J1Yi1w
cm90ZWN0IHdpdGggLS10cG0ya2V5LAo+IGJlY2F1c2Ugb3RoZXJ3aXNlIHRoZSBrZXkgY3JlYXRl
ZCBieSBncnViLXByb3RlY3QgLS10cG0ya2V5IGNhbm5vdCBiZSByZWFkCj4gc2luY2UgdGhlIGtl
eSBmb3JtYXRzICh0aGVyZSBhcmUgMiBrZXkgZm9ybWF0cykgZG8gbm90IG1hdGNoIGFuZCB5b3Un
ZCBuZWVkCj4gc29tZSBzb3J0IG9mIHRyb3VibGUgc2hvb3Rpbmcgc2VjdGlvbi4uLgo+IApVcmdo
Li4gSSBtaXN0YWtlbmx5IHVzZWQgJy0ta2V5ZmlsZT0nIGluIHRoZSBncnViIGNvbW1hbmQgZXhh
bXBsZXMuClRoZSByYXcgZm9ybWF0IGlzIG1haW5seSBmb3IgdGhlIGJhY2t3YXJkIGNvbXBhdGli
aWxpdHkgZm9yIHRoZSBleGlzdGluZwpzeXN0ZW1zLiBUaGUgVFBNIDIuMCBLZXkgRmlsZSBmb3Jt
YXQgaXMgcHJlZmVycmVkLCBhbmQgSSBpbnRlbmQgdG8gb25seQp1c2UgJy0tdHBtMmtleScgYXMg
dGhlIGV4YW1wbGVzLgoKSSdsbCBjb3JyZWN0IGFsbCB0aG9zZSBncnViIGNvbW1hbmQgZXhhbXBs
ZXMuCgo+IEZvciBteSB0ZXN0cyBvbiBwcGM2NCBJIGhhdmUgYmVlbiB1c2luZyB0aGlzIGhlcmUg
b24gTGludXg6Cj4gCj4gc3VkbyBncnViLXByb3RlY3QgXAo+IAktLWFjdGlvbj1hZGQgXAo+IAkt
LXByb3RlY3Rvcj10cG0yIFwKPiAJLS10cG0yLXBjcnM9MSwyLDMgXAo+IAktLXRwbTJrZXkgXAo+
IAktLXRwbTIta2V5ZmlsZT1sdWtzLmtleSBcCj4gCS0tdHBtMi1vdXRmaWxlPS9ib290L2dydWIv
c2VhbGVkLnRwbSBcCj4gCS0tdHBtMi1hc3ltbWV0cmljPVJTQTIwNDgKPiAKPiBhbmQgdGhpcyBo
ZXJlIGluIGdydWIuY2ZnOgo+IAo+ICAgICAgICAgaW5zbW9kIGtleV9wcm90ZWN0b3IKPiAgICAg
ICAgIGluc21vZCBsdWtzMgo+IAo+ICAgICAgICAgdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQKPiAt
LXRwbTJrZXk9KGllZWUxMjc1L2Rpc2ssZ3B0MikvZ3J1Yi9zZWFsZWQudHBtCj4gICAgICAgICBj
cnlwdG9tb3VudCAtdSAzZmU1MzNlZS1kMWNjLTQ2NGQtODFkYy0yODE4ZTc5MzlmYzkgLVAgdHBt
Mgo+IAo+IAo+IHRoaXMgaGVyZSBvbiBSSEVMIG9uIHBTZXJpZXMgcGFydGl0aW9uOgo+IAo+IAl0
cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLXRwbTJrZXk9KGllZWUxMjc1Ly92ZGV2aWNlL3Ytc2Nz
aUAzMDAwMDA2Yi9kaXNrQDgxMDAwMDAwMDAwMDAwMDAsbXNkb3MyKS9ncnViMi9zZWFsZWQudHBt
Cj4gCkl0J3MgcmVhbGx5IG5pY2UgdG8gc2VlIHRoYXQgdHBtMiBrZXkgcHJvdGVjdG9yIHdvcmtz
IG9uIHBwYzY0IDopCgpUaGFua3MsCgpHYXJ5IExpbgoKPiA+ICsKPiA+ICtUaGVyZSBhcmUgdHdv
IHByb2dyYW1zIHRvIGNyZWF0ZSB0aGUgc2VhbGVkIGtleSBmb3IgU1JLIG1vZGU6IEBjb21tYW5k
e2dydWItcHJvdGVjdH0KPiA+ICthbmQgQGNvbW1hbmR7cGNyLW9yYWNsZX0gKEB1cmx7aHR0cHM6
Ly9naXRodWIuY29tL29raXJjaC9wY3Itb3JhY2xlfSkuCj4gPiArCj4gPiArVGhlIGZvbGxvd2lu
ZyBzYW1wbGUgY29tbWFuZCB1c2VzIEBjb21tYW5ke2dydWItcHJvdGVjdH0gdG8gc2VhbCB0aGUg
cmFuZG9tCj4gPiAra2V5LCBAZmlsZXtsdWtzLmtleX0sIHdpdGggUENSIDAsIDIsIDQgYW5kIDcg
aW4gVFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQuCj4gPiArCj4gPiArQGV4YW1wbGUKPiA+ICtAZ3Jv
dXAKPiA+ICsjIEBrYmR7Z3J1Yi1wcm90ZWN0IC0tYWN0aW9uPWFkZCBcCj4gPiArICAgICAgICAg
ICAgICAgLS1wcm90ZWN0b3I9dHBtMiBcCj4gPiArICAgICAgICAgICAgICAgLS10cG0yLXBjcnM9
MCwyLDQsNyBcCj4gPiArICAgICAgICAgICAgICAgLS10cG0ya2V5IFwKPiA+ICsgICAgICAgICAg
ICAgICAtLXRwbTIta2V5ZmlsZT1sdWtzLmtleSBcCj4gPiArICAgICAgICAgICAgICAgLS10cG0y
LW91dGZpbGU9L2Jvb3QvZWZpL2VmaS9ncnViL3NlYWxlZC50cG19Cj4gPiArQGVuZCBncm91cAo+
ID4gK0BlbmQgZXhhbXBsZQo+ID4gKwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
