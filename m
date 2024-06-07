Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2FEEEC27C5E
	for <grub-devel@archiver.kernel.org>; Fri,  7 Jun 2024 03:08:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFPxA-0005tr-Nz; Thu, 06 Jun 2024 23:07:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sFPx8-0005tK-P9
 for grub-devel@gnu.org; Thu, 06 Jun 2024 23:07:42 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sFPx6-0007Fv-Ji
 for grub-devel@gnu.org; Thu, 06 Jun 2024 23:07:42 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2eabd22d441so25116351fa.2
 for <grub-devel@gnu.org>; Thu, 06 Jun 2024 20:07:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1717729657; x=1718334457; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=h2pbKQorDnuTRkutHM5qMlogXnEp2GH4uiAFhO32i2s=;
 b=CK4P/Ydmjnzw0vjdPbZbEol36wyMb3JuzXr1KoaWU23a8BJt325wZHtoJJxv6CeNQw
 qIkXj2nJAuGaeisJ2CcgWwykWCq5lnZx47TXqNuFHoXEdL1MAj7z1LGPKQHczx3jfm7Y
 ZWfeBfJafhZUzzCMFGMKmDziGDlCvuxR88c2N/T/xC9CbbDz3PuLgTJ818TH7Z2s+Cov
 L18HlyBGTsXkAUchMCGHy5q/cBZ814m6ywWedIR7NivYYXuzbbWRq925wRCNVaOVP0Qc
 FzgCwPW3ic1eU0NtMtesvM8ZFfIBZzCySbUteRxxYrkGWSuIjo1e93F6vHWVEIgwxx8C
 gupA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717729657; x=1718334457;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=h2pbKQorDnuTRkutHM5qMlogXnEp2GH4uiAFhO32i2s=;
 b=H9/5G8lQ4HMLuCFuDsQkaXBA+qxtrXS7Gd2jdCArKilQLiWU8M3mBh3fqAej9uULZ+
 83fdd7MYRt8NSGLLJLYbGbcq1vzxDP+nPkl2ReerP3R9uyTv6i4FDO8S6Lses8Gcx/5A
 KEgkxUzjgDiTAReYjRp+k9F2jJUa4Hgg6hpsJhtIQh/zd10zsHHsWHTVJSWBo5O6rRVf
 R5yzB0ua+u7+dU8M5H1hsGHbGpBGkfe6efBqIASIYdkJAGieNIDo3RdYq5Qf19xqzVnt
 1cpfgbcW1MMu94LNNY83SbKMG1fYeho/e2mW2ep3bZG+2NMvnANbXeoeoqDmzSojOcVe
 MkjA==
X-Gm-Message-State: AOJu0YwJ7WQzzMkyGiViDLN4mhLZ92e68FWjRJLfBLasPh4wyF2guUi/
 YEdhSKsj1uzh2ELwJoRvWzxL3R6BpBJffOIDciGIuQOsdGN3vZ182W9FRg12Tpg=
X-Google-Smtp-Source: AGHT+IHP0A9Qpj4fDYCB6B8IwZM6NXGBwk7qMfad8Krg0iYd8ToR71puC36znUkZ/UgUr5GdZVCQyg==
X-Received: by 2002:a2e:b0ef:0:b0:2ea:7dc3:bdc with SMTP id
 38308e7fff4ca-2eadce85f35mr9205271fa.40.1717729657340; 
 Thu, 06 Jun 2024 20:07:37 -0700 (PDT)
Received: from GaryLaptop (111-240-148-248.dynamic-ip.hinet.net.
 [111.240.148.248]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2c2c3fb2a1dsm128662a91.3.2024.06.06.20.07.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 06 Jun 2024 20:07:36 -0700 (PDT)
Date: Fri, 7 Jun 2024 11:07:31 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v16 03/20] libtasn1: disable code not needed in grub
Message-ID: <20240607030731.6uhmo37emosamrro@GaryLaptop>
References: <20240515050712.21495-1-glin@suse.com>
 <20240515050712.21495-4-glin@suse.com>
 <ZmCByGqqnTX5rocX@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZmCByGqqnTX5rocX@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::229;
 envelope-from=glin@suse.com; helo=mail-lj1-x229.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdW4gMDUsIDIwMjQgYXQgMDU6MTg6MzJQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFdlZCwgTWF5IDE1LCAyMDI0IGF0IDAxOjA2OjU1UE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gPgo+ID4g
V2UgZG9uJ3QgZXhwZWN0IHRvIGJlIGFibGUgdG8gd3JpdGUgQVNOLjEsIG9ubHkgcmVhZCBpdCwK
PiA+IHNvIHdlIGNhbiBkaXNhYmxlIHNvbWUgY29kZS4KPiA+Cj4gPiBEbyB0aGF0IHdpdGggI2lm
IDAvI2VuZGlmLCByYXRoZXIgdGhhbiBkZWxldGlvbi4gVGhpcyBtZWFucwo+ID4gdGhhdCB0aGUg
ZGlmZmVyZW5jZSBiZXR3ZWVuIHVwc3RyZWFtIGFuZCBncnViIGlzIHNtYWxsZXIsCj4gPiB3aGlj
aCBzaG91bGQgbWFrZSB1cGRhdGluZyBsaWJ0YXNuMSBlYXNpZXIgaW4gdGhlIGZ1dHVyZS4KPiA+
Cj4gPiBXaXRoIHRoZXNlIGV4Y2x1c2lvbnMgd2UgYWxzbyBhdm9pZCB0aGUgbmVlZCBmb3IgbWlu
bWF4LmgsCj4gPiB3aGljaCBpcyBjb252ZW5pZW50IGJlY2F1c2UgaXQgbWVhbnMgd2UgZG9uJ3Qg
aGF2ZSB0bwo+ID4gaW1wb3J0IGl0IGZyb20gZ251bGliLgo+IAo+IFRoaXMgYW5kIHR3byBmb2xs
b3dpbmcgcGF0Y2hlcyBzaG91bGQgYmUgcHV0IGluIHNlcGFyYXRlIGZpbGVzIGluIHRoZQo+IGdy
dWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcyBkaXJlY3RvcnkuIFRoZSBnbnVsaWIgaXMgZ29v
ZCBleGFtcGxlCj4gaG93IGl0IHNob3VsZCBiZSBkb25lLgo+IApUaG9zZSBwYXRjaGVzIGFyZSBh
ZGRlZCB0byBsaWJ0YXNuMS1wYXRjaGVzIGluIGFub3RoZXIgcGF0Y2ggd2l0aCB0aGUKdGl0bGUg
ImxpYnRhc24xOiBBZGQgdGhlIGRvY3VtZW50YXRpb24iIHdoaWNoIG1lbnRpb25zIGhvdyBsaWJ0
YXNuMSBpcwp1cGRhdGVkLgoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
