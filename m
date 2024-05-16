Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 79329C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 04:22:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7Sct-0000Aq-2U; Thu, 16 May 2024 00:21:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1s7Scr-0000AX-KH
 for grub-devel@gnu.org; Thu, 16 May 2024 00:21:53 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1s7Scp-0006Ew-Ko
 for grub-devel@gnu.org; Thu, 16 May 2024 00:21:53 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2e43c481b53so3281171fa.2
 for <grub-devel@gnu.org>; Wed, 15 May 2024 21:21:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1715833308; x=1716438108; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=QSog3aq+vGQTMY61ADUSbv28Ki1nFDd7hUxLxeSdLMs=;
 b=B72ALbSviaNBYC6cv+1oPoFzx0lQRdBNKRyAOJu98X5NTSOkJ4laf3SEpuHxOgziKv
 7ZwfgLWyCoUCQLzXpxyE5tzQ5rqzM0eKiMpPFA2QbZqjiiTXU1cFiT6gd2pFvTKnCGev
 PwILao+nc9++mpCFqXEadZzhKyg3FbK9+cXzz3H8N/wJBo5iTvgzd90n5bj7qblssVdr
 /vBbNtGXaLDMho9SJ2dUOQymiBx+912oOIPPv9U6SXC4X2QprjzZuDVn6FPxaeBFnzVs
 zjPnaVHbh3xKqNKh/Mir0dTLkzcH+d7XOIjqgKNl2cDYAZ8G6fgtO03e7gNktHuRoU2l
 gsHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715833308; x=1716438108;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=QSog3aq+vGQTMY61ADUSbv28Ki1nFDd7hUxLxeSdLMs=;
 b=TzWS647YBLNlZ+2YfcH3SyoYKgdQXKhzT1b1gvLZZeAnKMY4NTHI5TIWbRN2ykdjZ/
 UUl2I6kAK1fsntQko4VGqUND1GSNI6n3uVJf6jRnwxubn2ga73O7ysnF4+sZkmG/sMY5
 wqdDNBHICaTYrMIkYCrnuWHDCwI9NCvEzAAGrB9PmjAx89Uq3ZP656EjkvI8uEA60waU
 6IjrVo4wXFtwG1yHmrh642rkmMcpJF0RnlcW4MmscVeuS4WfgmyVnv5Te+PDPJuMZZcm
 prLDXvJzG8Bm+W/f/qt+cM2iJk7ODrCFno5q4mwclzgZet9o+xz6eYa0TEYmj6W1vb6H
 C38w==
X-Gm-Message-State: AOJu0Yw6ShzAwT828b+7o2g/pDAP9TEwO27Ugdc5ddWqU44mwrhdYb9+
 P+WKhhp33o6+jwfZaB3u4rKoJ2wlssvNVqj4PSWzlT1/7gZnoYHuZDTMdziGdeDmX/aJXtbMHme
 V
X-Google-Smtp-Source: AGHT+IGznp7kELebInCAP1LUlUAKp25zRK+W7WghRVKLMNqaIO7CB/LPuKPbeCQ5LzXLOX2TKacFzA==
X-Received: by 2002:a05:6512:3e10:b0:51a:f16d:52a8 with SMTP id
 2adb3069b0e04-52210070178mr15576429e87.50.1715833308365; 
 Wed, 15 May 2024 21:21:48 -0700 (PDT)
Received: from localhost (118-168-152-56.dynamic-ip.hinet.net.
 [118.168.152.56]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-6f4d2af2b72sm12006440b3a.159.2024.05.15.21.21.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 May 2024 21:21:47 -0700 (PDT)
Date: Thu, 16 May 2024 12:21:45 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] lvm: Grub2 fails to detect LVM volumes due to an
 incorrect computation of mda_end
Message-ID: <couq2abm66wuyghala5tbppesillfgawpuooemuts2ayydqysk@utrsf6xb2cny>
References: <20240506201845.669759-1-development@efficientek.com>
 <Zjuev+Uwen4x1FAw@tomti.i.net-space.pl>
 <mpzqt6kvvrdulqaboc544eewmsyo5pnbde5h2ynf5ik5uzjivp@5b6yiuyg7vyg>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <mpzqt6kvvrdulqaboc544eewmsyo5pnbde5h2ynf5ik5uzjivp@5b6yiuyg7vyg>
Received-SPF: permerror client-ip=2a00:1450:4864:20::232;
 envelope-from=mchang@suse.com; helo=mail-lj1-x232.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Rogier <rogier777@gmail.com>, Horst Prote <prote@fmi.uni-stuttgart.de>,
 mlewando@redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXkgMTYsIDIwMjQgYXQgMTI6MDQ6MjFQTSBHTVQsIE1pY2hhZWwgQ2hhbmcgd3Jv
dGU6Cj4gT24gV2VkLCBNYXkgMDgsIDIwMjQgYXQgMDU6NDg6MTVQTSBHTVQsIERhbmllbCBLaXBl
ciB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+IEFkZGluZyBNYXJ0YS4uLgo+ID4gCj4gPiBPbiBN
b24sIE1heSAwNiwgMjAyNCBhdCAwMzoxODo0NVBNIC0wNTAwLCBHbGVubiBXYXNoYnVybiB3cm90
ZToKPiA+ID4gRnJvbTogUm9naWVyIDxyb2dpZXI3NzdAZ21haWwuY29tPgo+ID4gPgo+ID4gPiBX
aGVuIGhhbmRsaW5nIGEgcmVndWxhciBMVk0gdm9sdW1lLCBHcnViIGNhbiBmYWlsIHdpdGggdGhl
IG1lc3NhZ2U6Cj4gPiA+IGVycm9yOiBkaXNrIGBsdm1pZC8qKioqKiotKioqKi0qKioqLSoqKiot
KioqKi0qKioqLQo+ID4gPiAqKioqLyoqKioqKi0qKioqLSoqKiotKioqKi0qKioqLSoqKiotKioq
KioqJyBub3QgZm91bmQuCj4gPiA+Cj4gPiA+IElmIHRoZSBjb25kaXRpb24gd2hpY2ggdHJpZ2dl
cnMgdGhpcyBleGlzdHMsIGdydWItcHJvYmUgd2lsbCByZXBvcnQgdGhlCj4gPiA+IGVycm9yIG1l
bnRpb25lZCBhYm92ZS4gU2ltaWxhcmx5LCB0aGUgZ3J1YiBib290IGNvZGUgd2lsbCBmYWlsIHRv
IGRldGVjdAo+ID4gPiBMVk0gdm9sdW1lcywgcmVzdWx0aW5nIGluIGEgZmFpbHVyZSB0byBib290
IG9mZiBvZiBMVk0gZGlza3MvcGFydGl0aW9ucy4KPiA+ID4gVGhlIGNvbmRpdGlvbiBjYW4gYmUg
Y3JlYXRlZCBvbiBhbnkgTFZNIFZHIGJ5IGFuIExWTSBjb25maWd1cmF0aW9uIGNoYW5nZSwKPiA+
ID4gc28gYW55IHN5c3RlbSB3aXRoIC9ib290IG9uIExWTSBjYW4gYmVjb21lIHVuYm9vdGFibGUg
YXQgJ2FueScgdGltZSAoYWZ0ZXIKPiA+ID4gYW55IExWTSBjb25maWd1cmF0aW9uIGNoYW5nZSku
Cj4gPiA+Cj4gPiA+IFRoZSBwcm9ibGVtIGlzIGNhdXNlZCBieSBhbiBpbmNvcnJlY3QgY29tcHV0
YXRpb24gb2YgbWRhX2VuZCBpbiBsdm0uYywgd2hlbgo+ID4gPiB0aGUgbWV0YWRhdGEgYXJlYSB3
cmFwcyBhcm91bmQuIEFwcGFyZW50bHksIHRoaXMgY2FuIHN0YXJ0IGhhcHBlbmluZyBhdAo+ID4g
PiBhcm91bmQgMjIwIG1ldGFkYXRhIGNoYW5nZXMgdG8gdGhlIFZHLgo+IAo+IFRoZSBudW1iZXIg
b2YgdGltZXMgdG8gY29tbWl0IGEgd3JhcCBhY3R1YWxseSBkZXBlbmRzIG9uIHRoZSBzaXplIG9m
IHRoZQo+IG1ldGFkYXRhIGFyZWEsIGhvdyBtYW55IExWcyBhbmQgVkdzIGFyZSBjb25uZWN0ZWQg
dG8gdGhlIFBWIGFuZAo+IHdoaWNoZXZlciB3b3VsZCB0YWtlIHBhcnQgaW4gdGhlIHNpemUgb2Yg
YWN0aXZlIHJhdyBtZXRhZGF0YSBibG9jawo+IHdpdGhpbiB0aGUgYXJlYS4KPiAKPiBJIG1hbmFn
ZWQgdG8gdXNlIHRoZSBhdHRhY2hlZCBzaGVsbCBzY3JpcHQgdG8gcHJlcGFyZSBhIExWTSBkaXNr
IHdoZXJlCj4gdGhlIG1ldGFkYXRhIGFyZWEgaXMgaW4gd3JhcHBlZCBzdGF0ZS4gSXQgdG9vayBh
Ym91dCAxMDAgY3ljbGVzIGZvciBtZS4KCkhtLiBJbiBlYWNoIGN5Y2xlLCB0d28gY2hhbmdlcyAo
bHZjcmVhdGUvbHZyZW1vdmUpIGFyZSBjb21taXR0ZWQuIENvbWJpbmVkCndpdGggdGhlIGluaXRp
YWwgMzAgTFZzIGNvbW1pdCwgdGhlIHRvdGFsIGlzIHZlcnkgY2xvc2UgdG8geW91ciAyMjAKbWV0
YWRhdGEgY2hhbmdlcy4KClRoYW5rcywKTWljaGFlbAoKCj4gV2l0aCB0aGF0LCBJIGNvdWxkIHNl
ZSB0aGUgZXJyb3Igb2NjdXJyZWQsIGFuZCB3aXRoIHRoZSBwYXRjaCwgdGhlCj4gcHJvYmxlbSBp
cyBnb25lLgo+IAo+IFNvLCBGZWVsIGZyZWUgdG8gYWRkIG15OiAKPiAKPiBUZXN0ZWQtQnk6IE1p
Y2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiAKPiBUaGFua3MsCj4gTWljaGFlbAo+IAo+
ID4gPgo+ID4gPiBGaXhlczogODc5YzRhODM0IChsdm06IEZpeCB0d28gbW9yZSBwb3RlbnRpYWwg
ZGF0YS1kZXBlbmRlbnQgYWxsb2Mgb3ZlcmZsb3dzKQo+ID4gPiBGaXhlczogaHR0cHM6Ly9zYXZh
bm5haC5nbnUub3JnL2J1Z3MvPzYxNjIwCj4gPiA+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IFJvZ2ll
ciA8cm9naWVyNzc3QGdtYWlsLmNvbT4KPiA+ID4gU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1
cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KPiA+IAo+ID4gUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gPiAKPiA+IE1hcnRhLCBtYXkg
SSBhc2sgeW91IHRvIHRlc3QgdGhpcyBwYXRjaD8KPiA+IAo+ID4gPiAtLS0KPiA+ID4gSSBoYXZl
IGRvbmUgbm8gdGVzdGluZyBvZiB0aGlzIHBhdGNoLiBJJ3ZlIG9ubHkgY3JlYXRlZCBhIHN1aXRh
YmxlIHBhdGNoCj4gPiA+IGZvciByZXZpZXcuIFRoaXMgc2VlbXMgbGlrZSBhIGZhaXJseSBzZXJp
b3VzIGlzc3VlIHRoYXQgbWlnaHQgb25lIGRheSBiaXRlCj4gPiA+IG1lLCBzbyBJIHRoaW5rIGl0
IGRlc2VydmVzIGEgcmV2aWV3Lgo+ID4gPgo+ID4gPiBHbGVubgo+ID4gPiAtLS0KPiA+ID4gIGdy
dWItY29yZS9kaXNrL2x2bS5jIHwgMiArLQo+ID4gPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0
aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gPiA+Cj4gPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
ZGlzay9sdm0uYyBiL2dydWItY29yZS9kaXNrL2x2bS5jCj4gPiA+IGluZGV4IDc5NDI0ODU0MGNk
My4uODUzNWQ1YTU4NjNhIDEwMDY0NAo+ID4gPiAtLS0gYS9ncnViLWNvcmUvZGlzay9sdm0uYwo+
ID4gPiArKysgYi9ncnViLWNvcmUvZGlzay9sdm0uYwo+ID4gPiBAQCAtMjkwLDcgKzI5MCw3IEBA
IGdydWJfbHZtX2RldGVjdCAoZ3J1Yl9kaXNrX3QgZGlzaywKPiA+ID4KPiA+ID4gICAgcCA9IHEg
PSAoY2hhciAqKXB0cjsKPiA+ID4KPiA+ID4gLSAgaWYgKGdydWJfYWRkICgoZ3J1Yl9zaXplX3Qp
bWV0YWRhdGFidWYsIChncnViX3NpemVfdCltZGFfc2l6ZSwgJnB0cikpCj4gPiA+ICsgIGlmIChn
cnViX2FkZCAocHRyLCAoZ3J1Yl9zaXplX3QpZ3J1Yl9sZV90b19jcHU2NCAocmxvY24tPnNpemUp
LCAmcHRyKSkKPiA+ID4gICAgICBnb3RvIGVycm9yX3BhcnNpbmdfbWV0YWRhdGE7Cj4gPiA+Cj4g
PiA+ICAgIG1kYV9lbmQgPSAoY2hhciAqKXB0cjsKPiA+IAo+ID4gRGFuaWVsCj4gPiAKPiA+IF9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gPiBHcnViLWRl
dmVsIG1haWxpbmcgbGlzdAo+ID4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gPiBodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
