Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34FD8C54E66
	for <grub-devel@archiver.kernel.org>; Tue, 12 Mar 2024 07:29:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rjwZ2-0003JP-18; Tue, 12 Mar 2024 03:28:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rjwYs-0003H1-1g
 for grub-devel@gnu.org; Tue, 12 Mar 2024 03:28:34 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rjwYp-0007l7-Ua
 for grub-devel@gnu.org; Tue, 12 Mar 2024 03:28:33 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2d094bc2244so79126611fa.1
 for <grub-devel@gnu.org>; Tue, 12 Mar 2024 00:28:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1710228509; x=1710833309; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=dTqbzHmbAuZT02C1laODm8+aY/I1mUNzobikpGkCFB0=;
 b=CrOOoumRQQmaS66GLgcpxmRY0c7SRTzEdlbmrcJ75QF4Xeckx/7ZP/KTYgjDIeYWsI
 U4JwHgEzuG/NXl7MvM1Eiqdk5dFfr/8EWhg3HC+EiPQJIQM+F2efzYGVTnFu2NY9Q3KT
 Mh87fYObAXHrM5ho8VFh1uU0OCKGbFqWTUMg3tDI0jwmxU/qLbEmy23FiOLVD5aF1RQo
 XQ7xfGyfzjKthmhFoYvOnhGKeYxiidOS3XFGIMiSiiKsjy/XAw94ru4JkNcPE4vWzjK9
 XWJwv6RDxWsvkyG0TLGDwufg/c06qPMqE7kuSPTXRICBiRzAmwIE9kq/CwAlr0gC7uCx
 aA2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710228509; x=1710833309;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dTqbzHmbAuZT02C1laODm8+aY/I1mUNzobikpGkCFB0=;
 b=mosirL9R6xtCuN9w0dOeiQv2v+1ZzIBIvlQ260mt7EPWoS5IebSdHg0PzPWy5ZthUY
 Ml9eowFLzrrUAr7FGMviJFVxb7TKELBnVHgRO69ks9Ocl4Zm+cNvWq3BzHO6WTMFWB/6
 p69Vx2P4a+Kd6gmbCKYD5lfbzgKe0hwkkPeBDk81zPLJFFt+QXLKJKFz3FoZIsX3zIhz
 fmaAxBetkzfsDW0TRldNYAjmUYXqYf9zB/hBrVDPfUFiEciXel6DUncoY6JzZjSpuND5
 +YhxaHUkrGdRYv9wcv4TUA3zJU6ctXPoy3GX+5g2qYLzqOgaaaDwL8bps24uFrCRMMPo
 Uskw==
X-Gm-Message-State: AOJu0Yzj2qNVKeU4Gh0oBJqIZY00GunTB31cePsegnJ29k2YpR9PGisi
 H7d2y95LGtv1RdNyDFS8fhtvujjHJ1jQPiP6BsULEZIA3nxuLxyLSrnS2+3yqHTLqSNhMvIpHBv
 K
X-Google-Smtp-Source: AGHT+IHU/VCy02fT+rfYZ+koxbbGC8G8HFIDOmwY19vQk8KbQ0kmF091VJ8z6lKfCiqYSYfJmJJ1iQ==
X-Received: by 2002:a2e:8798:0:b0:2d4:2af0:82da with SMTP id
 n24-20020a2e8798000000b002d42af082damr781596lji.6.1710228509039; 
 Tue, 12 Mar 2024 00:28:29 -0700 (PDT)
Received: from GaryLaptop (111-240-136-38.dynamic-ip.hinet.net.
 [111.240.136.38]) by smtp.gmail.com with ESMTPSA id
 s12-20020a170902ea0c00b001da34166cd2sm3207636plg.180.2024.03.12.00.28.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Mar 2024 00:28:28 -0700 (PDT)
Date: Tue, 12 Mar 2024 15:28:25 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH RFC 0/2] use confidential computing provisioned secrets
 for disk decryption
Message-ID: <20240312072825.qpzbxyxxssh4vvxc@GaryLaptop>
References: <cover.1710208174.git.yong.huang@smartx.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1710208174.git.yong.huang@smartx.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22e;
 envelope-from=glin@suse.com; helo=mail-lj1-x22e.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, James Bottomley <jejb@linux.ibm.com>,
 yong.huang@smartx.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBNYXIgMTIsIDIwMjQgYXQgMTE6MDM6MTdBTSArMDgwMCwgSHltYW4gSHVhbmcgd3Jv
dGU6CkhpIEh5bWFuLAoKPiBUaGlzIHBhdGNoc2V0IGFpbXMgdG8gc3VwcGxlbWVudCBKYW1lcydz
IHByZXZpb3VzIHdvcmssIHBsZWFzZSByZWZlciB0bwo+IHRoZSBmb2xsb3dpbmcgbGluayBmb3Ig
ZGV0YWlsczoKPiBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwv
MjAyMC0xMi9tc2cwMDI1Ny5odG1sCj4gCj4gVGhlIGFsdGVyYXRpb25zIGxpc3RlZCBiZWxvdyB3
ZXJlIG1hZGUgaW4gbGlnaHQgb2YgZWFybGllciByZXNlYXJjaDoKPiAxLiBBcyBHbGVubiBhZHZp
c2VkLCByZW1vdmUgdGhlIGZpcnN0IGNvbW1pdCAoW1BBVENIIHYzIDEvM10gY3J5cHRvZGlzazoK
PiAgICBtYWtlIHRoZSBwYXNzd29yZCBnZXR0ZXIgYW5kIGFkZGl0aW9uYWwgYXJndW1lbnQgdG8g
cmVjb3Zlcl9rZXkpIHdoaWxlCj4gICAgbWFpbnRhaW5pbmcgdGhlIG9yaWdpbmFsIHJlY292ZXIg
a2V5IGZ1bmN0aW9uIGRlY2xhcmF0aW9uLgo+IAo+IDIuIFRvIGRlY3J5cHQgdGhlIGRpc2ssIHVz
ZSB0aGUgcGFzc3dvcmQgdGhhdCB3YXMgcmV0cmlldmVkIGZyb20gdGhlIEVGSQo+ICAgIHNlY3Jl
dCBhcmVhIGFuZCBzdG9yZSBpdCBpbiB0aGUga2V5X2RhdGEgZmllbGQgb2YgdGhlCj4gICAgZ3J1
Yl9jcnlwdG9tb3VudF9hcmdzX3QuIFRoZW4sIHBhc3MgdGhlIHBhc3N3b3JkIHRvIHRoZQo+ICAg
IGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZSBmdW5jdGlvbi4KPiAKPiAzLiBNb2RpZnkgdGhl
IHB1dCBtZXRob2QncyBmdW5jdGlvbiBkZWZpbml0aW9uIGluIHN0cnVjdAo+ICAgIGdydWJfc2Vj
cmV0X2VudHJ5LCBhbmQgdXNlIGdydWJfZXJybm8gdG8gbG9nIG1ldGhvZCBlcnJvcnMuCj4gCj4g
V2UgdXBsb2FkZWQgdGhpcyBzZXJpZXMgd2l0aCB0aGUgaW50ZW50aW9uIG9mIHJlY2VpdmluZyBm
ZWVkYmFjaywgYXMKPiB0aGUgdGl0bGUgc3VnZ2VzdHMuIEFueSBzdWdnZXN0aW9ucyBhbmQgZmVl
ZGJhY2sgcmVnYXJkaW5nIHRoaXMgcGF0Y2hzZXQKPiBhcmUgd2VsY29tLiAKPiAKSSdtIHdvcmtp
bmcgb24gZGlzayB1bmxvY2tpbmcgd2l0aCBUUE0yIGFuZCBpdCdzIGEgYml0IHNpbWlsYXIgdG8g
eW91cgp3b3JrLiBIZXJlIGlzIG15IHY5IHBhdGNoc2V0OgpodHRwczovL2xpc3RzLmdudS5vcmcv
YXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNC0wMi9tc2cwMDAwNy5odG1sCgpUaGUgb3JpZ2lu
YWwgcGF0Y2ggYXV0aG9yLCBIZXJtYW4sIGludHJvZHVjZWQgdGhlIGtleSBwcm90ZWN0b3JzCmZy
YW1ld29yaywgYW5kIGl0IG1heSBiZSB1c2VmdWwgaW4geW91ciBjYXNlOgoKLSBrZXkgcHJvdGVj
dG9ycyBmcmFtZXdvcmsKICBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWIt
ZGV2ZWwvMjAyNC0wMi9tc2cwMDAxNC5odG1sCi0gY3J5cHRvZGlzayBjaGFuZ2UKICBodHRwczov
L2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNC0wMi9tc2cwMDAxNi5o
dG1sCi0gVFBNMiBrZXkgcHJvdGVjdG9yCiAgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUv
aHRtbC9ncnViLWRldmVsLzIwMjQtMDIvbXNnMDAwMTcuaHRtbAoKSW4gc2hvcnQsIGl0IHVubG9j
a3MgdGhlIGRpc2sgd2l0aCB0aGUgY29tbWFuZHMgbGlrZSB0aGlzOgoKICB0cG0yX2tleV9wcm90
ZWN0b3JfaW5pdCAtLXRwbTJrZXk9KGhkMCxncHQxKS9lZmkvZ3J1YjIvc2VhbGVkLTEudHBtCiAg
Y3J5cHRvbW91bnQgLXUgPFBBUlQxX1VVSUQ+IC1QIHRwbTIKCk1heWJlIHdlIGNhbiB3b3JrIHRv
Z2V0aGVyIHRvIHN1cHBvcnQgdmFyaW91cyBkaXNrIHVubG9ja2luZyBtZWNoYW5pc21zLgoKQ2hl
ZXJzLAoKR2FyeSBMaW4KCj4gVGhhbmtzLAo+IAo+IFlvbmcKPiAKPiBIeW1hbiBIdWFuZyAoMik6
Cj4gICBjcnlwdG9kaXNrOiBhZGQgT1MgcHJvdmlkZWQgc2VjcmV0IHN1cHBvcnQKPiAgIGVmaTog
QWRkIEFQSSBmb3IgcmV0cmlldmluZyB0aGUgRUZJIHNlY3JldCBmb3IgY3J5cHRvZGlzawo+IAo+
ICBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAgfCAgIDggKysrCj4gIGdydWItY29yZS9k
aXNrL2NyeXB0b2Rpc2suYyAgICB8ICA0OSArKysrKysrKysrKystCj4gIGdydWItY29yZS9kaXNr
L2VmaS9lZmlzZWNyZXQuYyB8IDEyMyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysK
PiAgaW5jbHVkZS9ncnViL2NyeXB0b2Rpc2suaCAgICAgIHwgIDE0ICsrKysKPiAgaW5jbHVkZS9n
cnViL2VmaS9hcGkuaCAgICAgICAgIHwgIDE1ICsrKysKPiAgNSBmaWxlcyBjaGFuZ2VkLCAyMDYg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWIt
Y29yZS9kaXNrL2VmaS9lZmlzZWNyZXQuYwo+IAo+IC0tIAo+IDIuMzkuMwo+IAo+IAo+IF9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
