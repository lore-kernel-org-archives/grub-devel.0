Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17195C54E5D
	for <grub-devel@archiver.kernel.org>; Mon, 18 Mar 2024 06:22:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rm6NU-0005xU-V4; Mon, 18 Mar 2024 02:21:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rm6NT-0005x3-Nr
 for grub-devel@gnu.org; Mon, 18 Mar 2024 02:21:43 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rm6NS-0002gF-4i
 for grub-devel@gnu.org; Mon, 18 Mar 2024 02:21:43 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2d4a901e284so13092381fa.1
 for <grub-devel@gnu.org>; Sun, 17 Mar 2024 23:21:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1710742900; x=1711347700; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=qT/hQmHKGJCB7OjCbSErN7Ie9T6c36SgScz4mbsN+rE=;
 b=HOxjbaN3oOTuMz1ZKJDtCgDx4DiRntZ4rMKT2i77cZFT1Z4TKD8oLF9RZZgbB9ArhI
 iMGy4l/Bo+MeRDRJP4FkKN1fV7AcdSSqLGtE39fabhQ7UnCYDJ3AkZJ/3T5gt3ckfORM
 wcVTQPsSVFsN9tcf928fNRJEQwAX/WQuxyWiMru6EJJQVQR6uZpo16UQQIXA0d6Y2ZN6
 PDQyHlStkCk8bU48a2jqkZ+zzu4DEs1KrZ46h1A22V13CXowQC7VNg/swfowMtM5i0Ox
 /2mgEL0eUXfJzVcKY1mqQM9gwktjgo8i1EHUlUxz0jvoQu55g1UdBJgSmFZ7w6X/5X2K
 5NKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710742900; x=1711347700;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=qT/hQmHKGJCB7OjCbSErN7Ie9T6c36SgScz4mbsN+rE=;
 b=RqIZyLEOejpatZ5PcW9LFPXrfg93d4UfiBJdZd8PLtzEjs4OnWNx4Cp1nSJveg/I5M
 lBiJ7dy8YR9TvDZgOuaAoLnwPKdv9o97gb8NkivJqAbFCMmVKTw7oSS5Gfgxivl1fbvu
 vZbyp014KzE9uRHu9pTZYlafUbDMd/8rixo7TPGy05eRPuY2A/aQ8bEDfgwNtWlKSAJW
 +fYFeeJjq9CZjW0sXI2cYXH+doEtNKax1udpRAuoykMnDXhErISM9VpIFcIVOZaqFXMe
 LLciCuhyvpFWWHJC+UKi9yAfZ2gulEq+mKYwXUIuDHxaMqNA7h2xvinIjx6/fZl/oPaD
 w22g==
X-Gm-Message-State: AOJu0YyDQd3bev5QNQ3LH9Oeya5wyumGhumA6RhDFLbgsbvF3ky1z5tI
 zmj4I5TIO1jNFcznmo4Otesiw6A8MFIkWNhOgfSI/wjUz7M1ykGCHE4aZIzt0I/KVA5LOs4hXTP
 u
X-Google-Smtp-Source: AGHT+IGCH7SAx9Nx5naal/fqe22ZBadqRdsGh0pfZnLEQWQTudLdz/69L5cI0y9gCNePkqqLhDK2mQ==
X-Received: by 2002:a2e:84d7:0:b0:2d4:7373:2a5b with SMTP id
 q23-20020a2e84d7000000b002d473732a5bmr4091763ljh.47.1710742899545; 
 Sun, 17 Mar 2024 23:21:39 -0700 (PDT)
Received: from localhost (118-168-160-87.dynamic-ip.hinet.net.
 [118.168.160.87]) by smtp.gmail.com with ESMTPSA id
 c17-20020a170902d49100b001def0324a64sm6057173plg.135.2024.03.17.23.21.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 17 Mar 2024 23:21:38 -0700 (PDT)
Date: Mon, 18 Mar 2024 14:21:36 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: Re: [PATCH] disk: Prioritize OS disk devices over memdisk and
 procfs
Message-ID: <n3mzse4jklickkeampobeys5zjcbdj4f3bhskl7n2c4hopkbpu@fdbhemywabpl>
References: <20240315090028.32516-1-mchang@suse.com>
 <20240315150902.4i3oo5mlumzjmwse@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240315150902.4i3oo5mlumzjmwse@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22f;
 envelope-from=mchang@suse.com; helo=mail-lj1-x22f.google.com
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
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXIgMTUsIDIwMjQgYXQgMDQ6MDk6MDJQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgTWFyIDE1LCAyMDI0IGF0IDA1OjAwOjI4UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBSZWZpbmUgaXRlcmF0aW9uIHRvIHByaW9y
aXRpemUgcmV0dXJuaW5nIHN5c3RlbSBkaXNrIGRldmljZXMgb3Zlcgo+ID4gbWVtZGlzayBhbmQg
cHJvY2ZzLiBUaGlzIGFkanVzdG1lbnQgYnJpbmdzIGFib3V0IGEgbW9kZXN0IGltcHJvdmVtZW50
IGluCj4gPiBzZWFyY2ggZWZmaWNpZW5jeSwgcGFydGljdWxhcmx5IGR1cmluZyBmaWxlIG9yIFVV
SUQtYmFzZWQKPiA+IHNlYXJjaGVzIGZvciBhIHJvb3QgZmlsZSBzeXN0ZW0uIEFkZGl0aW9uYWxs
eSwgaXQgaGVscHMgbWl0aWdhdGUKPiA+IHBvdGVudGlhbCBjb2xsaXNpb25zIGluIGZpbGUtYmFz
ZWQgc2VhcmNoZXMgd2hlcmUgbWVtZGlzayBtYXkgbWlzdGFrZW5seQo+ID4gdGFrZSBwcmVjZWRl
bmNlIG92ZXIgc3lzdGVtIGRpc2tzLgo+IAo+IEl0IHNlZW1zIHRvIG1lIHlvdSBjb3VsZCBkbyB0
aGlzIHdpdGhvdXQgYWRkaW5nIGFkZGl0aW9uYWwgbG9vcHMuIElmIGl0Cj4gaXMgbm90IHBvc3Np
YmxlIHRoZSBjaGFuZ2UgYmVncyBmb3IgY29tbWVudC4KClRoYW5rcyBmb3IgcmV2aWV3LiBUaGUg
YWRkZWQgbG9vcCBmb3IgcHJvYyBhbmQgbWVtZGlzayBpbiB0aGUgZmluYWwKb3V0cHV0IGlzIHJl
cXVpcmVkIGZvciB0aGUgYGxzJyB0byBvdXRwdXQgbGlzdCBvZiBhbGwgZGV2aWNlcy4gSSdsbCBh
ZGQKdGhpcyB0byB0aGUgY29tbWVudCBhbmQgc2VuZCB2MiBwYXRjaC4KClRoYW5rcywKTWljaGFl
bAoKPiAKPiBEYW5pZWwKPiAKPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFu
Z0BzdXNlLmNvbT4KPiA+IC0tLQo+ID4gIGluY2x1ZGUvZ3J1Yi9kaXNrLmggfCA3ICsrKysrKy0K
PiA+ICAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4gPgo+
ID4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9kaXNrLmggYi9pbmNsdWRlL2dydWIvZGlzay5o
Cj4gPiBpbmRleCBmYmYyM2RmN2YuLmIzZTRmMWM4YiAxMDA2NDQKPiA+IC0tLSBhL2luY2x1ZGUv
Z3J1Yi9kaXNrLmgKPiA+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9kaXNrLmgKPiA+IEBAIC0yNDIsNyAr
MjQyLDEyIEBAIGdydWJfZGlza19kZXZfaXRlcmF0ZSAoZ3J1Yl9kaXNrX2Rldl9pdGVyYXRlX2hv
b2tfdCBob29rLCB2b2lkICpob29rX2RhdGEpCj4gPgo+ID4gICAgZm9yIChwdWxsID0gMDsgcHVs
bCA8IEdSVUJfRElTS19QVUxMX01BWDsgcHVsbCsrKQo+ID4gICAgICBmb3IgKHAgPSBncnViX2Rp
c2tfZGV2X2xpc3Q7IHA7IHAgPSBwLT5uZXh0KQo+ID4gLSAgICAgIGlmIChwLT5kaXNrX2l0ZXJh
dGUgJiYgKHAtPmRpc2tfaXRlcmF0ZSkgKGhvb2ssIGhvb2tfZGF0YSwgcHVsbCkpCj4gPiArICAg
ICAgaWYgKChwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX01FTURJU0tfSUQgJiYgcC0+aWQgIT0g
R1JVQl9ESVNLX0RFVklDRV9QUk9DRlNfSUQpICYmIHAtPmRpc2tfaXRlcmF0ZSAmJiAocC0+ZGlz
a19pdGVyYXRlKSAoaG9vaywgaG9va19kYXRhLCBwdWxsKSkKPiA+ICsJcmV0dXJuIDE7Cj4gPiAr
Cj4gPiArICBmb3IgKHB1bGwgPSAwOyBwdWxsIDwgR1JVQl9ESVNLX1BVTExfTUFYOyBwdWxsKysp
Cj4gPiArICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsgcDsgcCA9IHAtPm5leHQpCj4g
PiArICAgICAgaWYgKChwLT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX01FTURJU0tfSUQgfHwgcC0+
aWQgPT0gR1JVQl9ESVNLX0RFVklDRV9QUk9DRlNfSUQpICYmIHAtPmRpc2tfaXRlcmF0ZSAmJiAo
cC0+ZGlza19pdGVyYXRlKSAoaG9vaywgaG9va19kYXRhLCBwdWxsKSkKPiA+ICAJcmV0dXJuIDE7
Cj4gPgo+ID4gICAgcmV0dXJuIDA7CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
