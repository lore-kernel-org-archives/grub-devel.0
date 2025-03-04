Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B685EC282C6
	for <grub-devel@archiver.kernel.org>; Tue,  4 Mar 2025 01:47:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tpHMz-00063R-3z; Mon, 03 Mar 2025 20:46:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tpHMu-00063F-Cv
 for grub-devel@gnu.org; Mon, 03 Mar 2025 20:46:49 -0500
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tpHMp-00032V-Vz
 for grub-devel@gnu.org; Mon, 03 Mar 2025 20:46:45 -0500
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-5e0573a84fcso7032179a12.2
 for <grub-devel@gnu.org>; Mon, 03 Mar 2025 17:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1741052800; x=1741657600; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=yWLH35s/vLRM/kTeLpQEF5F+1XxyhOyfLwI6ver1fHk=;
 b=WV7Ao6O//gx/HLY44fd1hNF+LoZcpJqa5kD+BAmamqqmVwc7gFXqBLi42doPTYsMu0
 gzGhCpvxKVOWHL1RxuuR2Q3eLqE6gLmVUctCnmxa8SxKRPaxczi7GBD+ievhb7uV7BE6
 OxdZ+83uCrUca35/t2B/MKHDHeRbeRbBQnQDgKeoSLmDVWrY/YcWuQWPTG0icZyrY0jX
 RmnjgQ+TiBnvvmh5Nud0jlmRSG+OXQCqqJCLEYuHfOBGsSJMyUuHzB2OuCXjFl2gqeO5
 XvCdRwA6EzcIRXe2BnpApwAeDX8JLCu3OFVP+aPAxKn0jP9byIN529+2D8Dmn1z3H/Iq
 BmfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741052800; x=1741657600;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=yWLH35s/vLRM/kTeLpQEF5F+1XxyhOyfLwI6ver1fHk=;
 b=Z+od+DOvq6shAL29OwcpRbRJCcsGfKxB7Ek+bxUf6bE5qT+6D2h8P0qczOfk+mS+Ns
 t83gD01iGXYoEEXZi0X1aIIRB62r6lKpnSZCk2JZTnjYdePIdSAwfXf0frYA8yS1zheN
 rvSJjo8Hs0+IjiRvMwcS0YAkdvWCGsr5CKAvuDw3CFDZYQixRXF4/scHV/BX15HHBMqJ
 ElSVGuHzqSSO52zRSi6m2qai7NJOxsgyAYUTT3YjDZmKgtHBTppUJPnNbNjrfCCYz0Pj
 9o1uC+meW2gYVVAGuIlDKI0nHU1AcIR0IAYix10lLltZElserwLCstwA4J+UIoOzcqy4
 YQEQ==
X-Gm-Message-State: AOJu0YwcsOSvWCK4QTWPr7aDWlTIyzp9XZvIyxQ8BHMJKN2z+6vNLTAg
 gYBQ5t9VAmo478CkLKDzs6PMZuYX3TGClQusAE/rQIC7bHy8pEsAW+onPemUYAY=
X-Gm-Gg: ASbGncspsADa1QD1bf/fax5+XZlsHyGG/2UqWS0M7k/pnB6osHZ3n7XaANsyfv7ld4M
 n+LcYlgWO9grg+TsEbuREi5G7d/xkfG9xr3YjvsKDvR+aEpVANDmnZggKLZsn1ZS0oG4SVrfspE
 JYG70aVFcbO3FAxwltOJJJwUr8eurdUfGKTRqsDaCMtpNUpJcy7zOCsf3qCfNWle7WUEgJ5DMhb
 PIUbgkZX1wAU2kOX0q7Ngh9RE+nKbj1JzRkU0HuOJGXl9U5orelOkBneVD1rdKnD2w99rdA+udm
 x8FHsBeE2xYKb7givm6W+SnP+R+bXUg6QblsnE83hs60ObhM2SP99a9cFra+IKfQj7d5K5hMJw=
 =
X-Google-Smtp-Source: AGHT+IFYN8PXILOoL6x0sLseMDyFHAA8Bcxg+ZnpHWCq/XtywOH7fYpZ7hWEMjEgwslS/ZrHKtBwhw==
X-Received: by 2002:a05:6402:35cd:b0:5db:f5bc:f696 with SMTP id
 4fb4d7f45d1cf-5e4d6ad3e14mr15410434a12.5.1741052799995; 
 Mon, 03 Mar 2025 17:46:39 -0800 (PST)
Received: from GaryLaptop (111-240-142-66.dynamic-ip.hinet.net.
 [111.240.142.66]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-734a00400absm9559241b3a.151.2025.03.03.17.46.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Mar 2025 17:46:39 -0800 (PST)
Date: Tue, 4 Mar 2025 09:46:35 +0800
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 1/1] lib: Fix clang Build - Remove Duplicate Typedef in TSS
Message-ID: <st2kgtrd5y2hgameu4jclys72sggvvaleqnhxr5mgbn3maifwz@zqmwknizbz6g>
References: <20250302165404.93711-1-adhamilt@gmail.com>
 <20250302165404.93711-2-adhamilt@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250302165404.93711-2-adhamilt@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=glin@suse.com; helo=mail-ed1-x52d.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org, daniel.kiper@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBNYXIgMDIsIDIwMjUgYXQgMTA6NTQ6MDRBTSAtMDYwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IHRzczJfc3RydWN0cy5oIGNvbnRhaW5zIGEgZHVwbGljYXRlIHR5cGVkZWYgYXMg
Zm9sbG93czoKPiB0eXBlZGVmIFRQTVNfU0NIRU1FX0hBU0hfdCBUUE1TX1NDSEVNRV9LREYyX3Q7
Cj4gCj4gVGhpcyBjYXVzZXMgYSBidWlsZCBmYWlsdXJlIHdoZW4gY29tcGlsaW5nIHdpdGggY2xh
bmcuCj4gUmVtb3ZlIHRoZSBkdXBsaWNhdGUgdHlwZWRlZiB3aGljaCBhbGxvd3Mgc3VjY2Vzc2Z1
bGx5Cj4gYnVpbGRpbmcgR1JVQiB3aXRoIGNsYW5nLgo+IApPb3BzLiBUaGFua3MgZm9yIGZpeGlu
ZyB0aGF0LgoKPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWls
LmNvbT4KClJldmlld2VkLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KCj4gLS0tCj4gIGdy
dWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVjdHMuaCB8IDEgLQo+ICAxIGZpbGUgY2hhbmdlZCwg
MSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9z
dHJ1Y3RzLmggYi9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1Y3RzLmgKPiBpbmRleCBlNTM5
MGFiNTYuLjJlZWZiYTg3YyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9z
dHJ1Y3RzLmgKPiArKysgYi9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1Y3RzLmgKPiBAQCAt
Mjc1LDcgKzI3NSw2IEBAIHR5cGVkZWYgVFBNU19TQ0hFTUVfSEFTSF90IFRQTVNfRU5DX1NDSEVN
RV9PQUVQX3Q7Cj4gIHR5cGVkZWYgVFBNU19TQ0hFTUVfSEFTSF90IFRQTVNfU0NIRU1FX0tERjJf
dDsKPiAgdHlwZWRlZiBUUE1TX1NDSEVNRV9IQVNIX3QgVFBNU19TQ0hFTUVfTUdGMV90Owo+ICB0
eXBlZGVmIFRQTVNfU0NIRU1FX0hBU0hfdCBUUE1TX1NDSEVNRV9LREYxX1NQODAwXzU2QV90Owo+
IC10eXBlZGVmIFRQTVNfU0NIRU1FX0hBU0hfdCBUUE1TX1NDSEVNRV9LREYyX3Q7Cj4gIHR5cGVk
ZWYgVFBNU19TQ0hFTUVfSEFTSF90IFRQTVNfU0NIRU1FX0tERjFfU1A4MDBfMTA4X3Q7Cj4gIAo+
ICAvKiBUUE1TX1NDSEVNRV9ITUFDIFR5cGUgKi8KPiAtLSAKPiAyLjM5LjUKPiAKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
