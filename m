Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4966C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 14:28:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7bNq-0003Hd-Dp; Thu, 16 May 2024 09:42:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1s7bNp-0003HQ-D9
 for grub-devel@gnu.org; Thu, 16 May 2024 09:42:57 -0400
Received: from sin.source.kernel.org ([2604:1380:40e1:4800::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1s7bNj-0001ja-LY
 for grub-devel@gnu.org; Thu, 16 May 2024 09:42:57 -0400
Received: from smtp.kernel.org (transwarp.subspace.kernel.org [100.75.92.58])
 by sin.source.kernel.org (Postfix) with ESMTP id DC6EBCE1884
 for <grub-devel@gnu.org>; Thu, 16 May 2024 13:42:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12CA3C2BD11
 for <grub-devel@gnu.org>; Thu, 16 May 2024 13:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1715866961;
 bh=xRhwU9fbn8SWUM0N4ySsF+t/u0/LYzokMP/owPOQBrY=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=GcYlPO6Gktk9DZgWuh+pN+K50ojWAmDzVwHFdSRHE6GZ5tbnFx0NDisdYOv85usdd
 92V3P87z2gGaFKpsJQDGG97OSUdmI90lhIzNz318+rhofNI+wQPQ7AHx3KDfyTeDbq
 H4Ga5tLYHWKtuNP1vDkHo2je/kPHQype7xGmL/7x0OADf8UDIra0ckBbbGLaZyscXj
 IwppdxzrGTxZ0SXoQYQn+N4PLhueSUay+9XalhuYw6HiAu3hGrV49zUs6okh5JP3wi
 yf5FJb2MpTp310ZJKiVg4yAbhVYSPIm6n3YPCtr2/HLfFdUzNeMPUiveaMwklMpDKe
 yD6sZzglmOw0g==
Received: by mail-lf1-f42.google.com with SMTP id
 2adb3069b0e04-51f2ebbd8a7so987584e87.2
 for <grub-devel@gnu.org>; Thu, 16 May 2024 06:42:40 -0700 (PDT)
X-Gm-Message-State: AOJu0YxQNgrxJ0WHPc+xI3zkPd4HQxXKSfmDKDRKXAEXUNvjx78PmjXU
 cDIZFUrqd7KlhS0nOqkeG2nZv5XaAmPSgE6oayy9QMS7wzHRmAWGrYu4eimijBpy6ehg1u1I1D/
 LMBYL+rw7eBYnWg5d1VzTBYDoM58=
X-Google-Smtp-Source: AGHT+IHPlaTnjrEJJ0S/2t5oC3Z5I4RFuLyCvoGje+HnuT/LCjrK959jBlwg3dtS0OgvfaB13l1G8yhU/uQUm2rrMmE=
X-Received: by 2002:a05:6512:32ae:b0:523:8a14:9149 with SMTP id
 2adb3069b0e04-5238a1491b0mr3857427e87.21.1715866959348; Thu, 16 May 2024
 06:42:39 -0700 (PDT)
MIME-Version: 1.0
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-6-ardb@kernel.org>
 <1f418572-0028-423f-a9fc-bc788d091e2a@sairon.cz>
In-Reply-To: <1f418572-0028-423f-a9fc-bc788d091e2a@sairon.cz>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 16 May 2024 15:42:27 +0200
X-Gmail-Original-Message-ID: <CAMj1kXGkoWf-Q-wQWvY+s7bhr3j47VSY0U_KdxopHdmLCWYbzQ@mail.gmail.com>
Message-ID: <CAMj1kXGkoWf-Q-wQWvY+s7bhr3j47VSY0U_KdxopHdmLCWYbzQ@mail.gmail.com>
Subject: Re: [REGRESSION] Re: [PATCH v4 5/5] efi: Use generic EFI loader for
 x86_64 and i386
To: =?UTF-8?B?SmFuIMSMZXJtw6Fr?= <sairon@sairon.cz>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>, Stefan Agner <stefan@agner.ch>
Received-SPF: pass client-ip=2604:1380:40e1:4800::1;
 envelope-from=ardb@kernel.org; helo=sin.source.kernel.org
X-Spam_score_int: -53
X-Spam_score: -5.4
X-Spam_bar: -----
X-Spam_report: (-5.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.022,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCAxNiBNYXkgMjAyNCBhdCAxNDoyNCwgSmFuIMSMZXJtw6FrIDxzYWlyb25Ac2Fpcm9u
LmN6PiB3cm90ZToKPgo+IEhpIEFyZCwgZXZlcnlvbmUsCj4KPiBPbiAyMy4gMDUuIDIzIDE3OjMx
LCBBcmQgQmllc2hldXZlbCB3cm90ZToKPiAgPiBTd2l0Y2ggdGhlIHg4NiBiYXNlZCBFRkkgcGxh
dGZvcm0gYnVpbGRzIHRvIHRoZSBnZW5lcmljIEVGSSBsb2FkZXIsCj4gID4gLi4uCj4KPiBXZSB1
c2UgR1JVQiBhcyB0aGUgbG9hZGVyIGZvciB0aGUgSG9tZSBBc3Npc3RhbnQgT3BlcmF0aW5nIFN5
c3RlbSAoYmFzZWQKPiBvbiBCdWlsZHJvb3QsIHVzaW5nIG1vc3RseSB1bnBhdGNoZWQgR1JVQiAy
IGJ1aWxkIFsxXSkgYW5kIGFmdGVyCj4gdXBkYXRpbmcgdG8gdGhlIGxhdGVzdCAyLjEyIHJlbGVh
c2UsIHRoaXMgcGF0Y2ggKGNvbW1pdAo+IGNmYmZhZTFhZWYwNjk0YjQxNmFhMTk5MjkxY2ZlZjc1
OTZjZGZjMjApIGhhcyBiZWVuIGlkZW50aWZpZWQgdG8gYnJlYWsKPiBib290IG9uIEludGVsIEF0
b20gTk0xMCwgYXQgbGVhc3Qgd2l0aCB1cHN0cmVhbSBrZXJuZWwgNi42IHdpdGgKPiBDT05GSUdf
RUZJX1NUVUIgZW5hYmxlZC4gSSByZXByb2R1Y2VkIGl0IG9uIEludGVsIEQ1MjVNVyBib2FyZCwg
YW5kCj4gdGhlcmUgYXJlIHNvbWUgbW9yZSByZXBvcnRzIGZyb20gSEFPUyB1c2VycyBvbiBHaXRo
dWIgWzJdLgo+Cj4gSW5pdGlhbGx5LCB3ZSBkZWNpZGVkIHRvIHJldmVydCB0aGUgcGF0Y2ggWzNd
IGZvciB0aGUgdGltZSBiZWluZywKPiBob3dldmVyLCB3aGlsZSBpdCBmaXhlZCBpc3N1ZSBmb3Ig
dXNlcnMgcnVubmluZyBvbiB0aG9zZSByYXRoZXIgb2xkCj4gYm9hcmRzLCBpdCBicm9rZSBib290
IFs0XSBvbiB0aGUgY29tcGFyYXRpdmVseSBuZXdlciBGdWppdHN1IEVzcHJpbW8KPiBROTIwLiBG
cm9tIHRoZSB1c2VyIHJlcG9ydHMsIHRoZXJlIGlzIG5vIEJJT1MgdXBkYXRlIGF2YWlsYWJsZSB0
aGF0IHdpbGwKPiBtYWtlIGFueSBkaWZmZXJlbmNlIGJ1dCByZXZlcnRpbmcgdG8gYSAidmFuaWxs
YSIgMi4xMiBmaXhlcyB0aGF0Lgo+Cj4gRG8geW91IGhhdmUgYSBjbHVlIHdoYXQgY291bGQgaGF2
ZSBnb25lIHdyb25nLCBlaXRoZXIgd2l0aCB0aGUgb3JpZ2luYWwKPiBwYXRjaCwgb3Igd2h5IHRo
ZSByZXZlcnQgYnJlYWtzIHRoZSBvdGhlciBwbGF0Zm9ybT8gSSdsbCBiZSBoYXBweSB0byBnZXQK
PiBhbnkgZGV0YWlscyBhbmQgcGVyZm9ybSB0ZXN0cyBvbiB0aGUgTk0xMCBib2FyZCBJIGhhdmUg
aGVyZS4KPiBBbHRlcm5hdGl2ZWx5LCBJIGNhbiBhbHNvIGFzayB1c2VycyB3aXRoIHRoZSBROTIw
IGZvciBtb3JlIGRldGFpbHMgb3IgZG8KPiBzb21lIHRlc3RzLgo+CgpVcHN0cmVhbSBHUlVCIDIu
MDYgZG9lcyBub3QgYm9vdCBMaW51eCB2aWEgdGhlIEVGSSBzdHViLCBpdCB1c2VzIHRoZQpsZWdh
Y3kgRUZJIGJvb3QgbWV0aG9kIHdoZXJlIHRoZSBMaW51eCBrZXJuZWwgaXMgb25seSBlbnRlcmVk
IGFmdGVyCnRoZSBFRkkgZmlybXdhcmUgaGFzIGJlZW4gc2h1dCBkb3duLgoKR1JVQiAyLjEyIGNo
YW5nZWQgdGhpcywgYW5kIHdpbGwga25vdyBhbHdheXMgdXNlIHRoZSBwdXJlIEVGSSBib290CnNl
cXVlbmNlLCByZWx5aW5nIG9uIHRoZSBFRkkgc3R1YiBpbiB0aGUgTGludXgga2VybmVsIHRvIHNo
dXQgZG93biB0aGUKZmlybXdhcmUgc2VydmljZXMuCgpEb2VzIHlvdXIgS2NvbmZpZyBoYXZlIEVG
SV9ESVNBQkxFX1BDSV9ETUEgZW5hYmxlZCBieSBhbnkgY2hhbmNlPyBUaGF0CmNvdWxkIGRlZmlu
aXRlbHkgcHJvZHVjZSB0aGUgaXNzdWVzIHlvdSBhcmUgb2JzZXJ2aW5nLgoKSW4gYW55IGNhc2Us
IGdpdmVuIHRoYXQgeW91IG5ldmVyIHJlbGllZCBvbiB0aGUgRUZJIHN0dWIgaW4gdGhlIHBhc3QK
b24geDg2XzY0IChhcyBHUlVCIDIuMDYgZG9lcyBub3QgcmVseSBvbiBpdCksIHlvdSBjb3VsZCBq
dXN0IGRpc2FibGUKdGhhdCBpbiB5b3VyIEtjb25maWcuCgpUaGF0IG9mIGNvdXJzZSBkb2VzIG5v
dCBzb2x2ZSB0aGUgRnVqaXRzdSBpc3N1ZSwgd2hpY2ggYXBwYXJlbnRseQpyZXF1aXJlcyBib290
IHZpYSB0aGUgRUZJIHN0dWIsIGJ1dCBJIGRvbid0IGhhdmUgYSBzb2x1dGlvbiBmb3IgdGhhdCAt
Ckkgc3VwcG9zZSB0aGF0IHNpbXBseSBuZXZlciB3b3JrZWQgd2l0aCB0aGUgb2xkICd3b3JraW5n
JyB2ZXJzaW9uIG9mCnRoZSBPUz8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
