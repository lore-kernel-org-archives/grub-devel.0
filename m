Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA509CFA745
	for <grub-devel@archiver.kernel.org>; Fri,  4 Oct 2024 06:12:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swbYE-0004hr-9S; Fri, 04 Oct 2024 02:12:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1swbYC-0004gX-5D
 for grub-devel@gnu.org; Fri, 04 Oct 2024 02:12:28 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1swbYA-000637-2o
 for grub-devel@gnu.org; Fri, 04 Oct 2024 02:12:27 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-37ccd81de57so1045223f8f.0
 for <grub-devel@gnu.org>; Thu, 03 Oct 2024 23:12:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1728022344; x=1728627144; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=sreln8t6wE9YaMwRc1hNYoI3V2RcPFAl5LWg/eQswe4=;
 b=KQ2P2yeyUep5YlnWmtFB02RAZ5zrJyZGbuu5PY5TefmXPpFma7Dv8EybChhv8OG96n
 fto9Dbkx2tcbA85PZymCHjLPz/WV8cq0V8DWWb5NPCTdBRzFwcXnV57RXDmXMyVL+ZDj
 pMJ1+Ge8Um6KBqCEoliw+M3fu+AKL1lrkKhmV5/npIeAIV0QBj7nUNJHlYxNb5w4qoqc
 reczRW8hfvRIivrI9MJhefDLeuPBTiBEFHmIHLvH2YfLwgQRsubeTOgyGhI7d7JfLPkl
 46pxgoqZueIbpIIThxmSYR2k09tMA+yj4sxQ6Ej6PbE6LW6IW5mtF3UasVfAgx6yHdNq
 i+Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728022344; x=1728627144;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sreln8t6wE9YaMwRc1hNYoI3V2RcPFAl5LWg/eQswe4=;
 b=A/MGMBhOsxaXVyDot00QKT5f2mMtnUJYDSzYvK0Lzae/2AJe9VvEqLFxKf4GZD8NhR
 fFAqqMbgviaeApkszORDk9RlNRezFQM7KQ+2TsCsnIJRg5lcBAL1ljWF17lVjmsuR2m3
 AR390k7biLJG83+shoy6+JRBt0OKuUHteUItLInnmSMZ4QVOZuFSHY9wZ70cvCahAPFY
 YY1kiV9BZrkhdNt8Ixj6QHmxN0lTMalgJsUYeWIqk8Z3h44ZBKbqDc4IEBx5F+bcjKHz
 6BJAeoJDtlmZuLUmTVM6Vwdf5Luz2R36ObQl8lakS1dwsiuLsC/r0wyYLnqzasDp2qas
 8q5Q==
X-Gm-Message-State: AOJu0YxpHDGklWUdaU8/C6us+MZTidbTfRAb7l7mnl9Z/fYyGp0qDz6I
 yoQsOerOQdm5a10KcE6VzLQ6XqpebihSZnTXuOGgGlHmfE5mkr0U3wsvQDr1UkI=
X-Google-Smtp-Source: AGHT+IExGQoJFF06mrKonK6A1eqLmdX+5enfWHWQc2M131x6feHxW/Di6YhJnC1XDW7DbXEmLdn+Gw==
X-Received: by 2002:adf:f185:0:b0:374:c64e:3ff1 with SMTP id
 ffacd0b85a97d-37d049f8707mr3336387f8f.17.1728022343546; 
 Thu, 03 Oct 2024 23:12:23 -0700 (PDT)
Received: from GaryLaptop (111-240-144-4.dynamic-ip.hinet.net. [111.240.144.4])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-20beefafd95sm17589075ad.203.2024.10.03.23.12.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Oct 2024 23:12:22 -0700 (PDT)
Date: Fri, 4 Oct 2024 14:12:16 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v19 33/33] docs: Document TPM2 key protector
Message-ID: <2kwkdm6absciuzo3sbzajw4nwhh33twwengkcpxgg7vdkwensw@btt7cv764iml>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-34-glin@suse.com>
 <87bb3e17-4470-4a15-b5bf-de6d3e4d49b3@linux.ibm.com>
 <20240920081644.7lupx54lytth4zf3@GaryLaptop>
 <0161daac-09d0-4d42-bee5-b0c974996996@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <0161daac-09d0-4d42-bee5-b0c974996996@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=glin@suse.com; helo=mail-wr1-x432.google.com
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

T24gRnJpLCBTZXAgMjAsIDIwMjQgYXQgMDk6NDI6MDFBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKU29ycnkgZm9yIG15IGxhdGUgcmVwbHkuIEp1c3QgYmFjayBmcm9tIHZhY2F0aW9u
LgoKPiAKPiBPbiA5LzIwLzI0IDQ6MTYgQU0sIEdhcnkgTGluIHdyb3RlOgo+ID4gT24gRnJpLCBT
ZXAgMTMsIDIwMjQgYXQgMTA6MjU6MTRBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiA+
ID4gCj4gPiA+IAo+IAo+ID4gPiA+ICtTSEExLCBTSEEyNTYsIFNIQTM4NCwgYW5kIFNIQTUxMiwg
YW5kIHRoZSBkZWZhdWx0IGlzIFNIQTI1Ni4KPiA+ID4gPiArCj4gPiA+ID4gK1RoZXJlIGFyZSBz
b21lIG9wdGlvbnMgb25seSBhdmFpbGFibGUgZm9yIHRoZSBzcGVjaWZpYyBtb2RlLiBUaGUgU1JL
LXNwZWNpZmljCj4gPiA+ID4gK29wdGlvbnMgYXJlIEBvcHRpb257LVR9LCBAb3B0aW9uey1rfSwg
QG9wdGlvbnstYX0sIGFuZCBAb3B0aW9uey1zfS4gT24gdGhlCj4gPiA+ID4gK290aGVyIGhhbmQs
IHRoZSBOViBpbmRleC1zcGVjaWZpYyBvcHRpb24gaXMgQG9wdGlvbnstbn0uCj4gPiA+ID4gKwo+
ID4gPiA+ICtUaGUga2V5IGZpbGUgZm9yIFNSSyBtb2RlIGNhbiBiZSBzdXBwbGllZCB3aXRoIGVp
dGhlciBAb3B0aW9uey1UfSBvcgo+ID4gPiA+ICtAb3B0aW9uey1rfS4gVGhlIEBvcHRpb257LVR9
IG9wdGlvbiBpcyBmb3IgdGhlIHBhdGggdG8gdGhlIGtleSBmaWxlIGluCj4gPiA+ID4gK3RoZSBU
UE0gMi4wIEtleSBGaWxlIGZvcm1hdC4gU2luY2UgdGhlIHBhcmFtZXRlcnMgZm9yIHRoZSBUUE0g
Y29tbWFuZHMgYXJlCj4gPiA+ID4gK3dyaXR0ZW4gaW4gdGhlIHBvbGljeSBzZXF1ZW5jZXMsIHRo
ZXJlIGlzIG5vIG5lZWQgdG8gc2V0IHRoZSBQQ1IKPiA+ID4gCj4gPiA+IFdoYXQgaXMgJ3RoZSBw
b2xpY3kgc2VxdWVuY2VzJyA/Cj4gPiA+IAo+ID4gSXQncyB0aGUgVFBNUG9saWN5IHNlcXVlbmNl
IHdoaWNoIGNvbnRhaW5zIHRoZSBjb21tYW5kIGNvZGUgYW5kIHRoZQo+ID4gcGFyYW1ldGVycy4K
PiAKPiBTbyBzZXF1ZW5jZSBpcyBhbiBBU04uMSBzZXF1ZW5jZT8gMHgzMCBpaXJjLiBJIHRoaW5r
IHBlb3BsZSB3aWxsIGhhdmUgYSBoYXJkCj4gdGltZSB1bmRlcnN0YW5kaW5nIHRoaXMuIFlvdSBo
YXZlIHRvIGRlc2NyaWJlIHRoaXMgaW4gc29tZSBvdGhlciB3YXkgd2l0aG91dAo+IHRoZSB3b3Jk
ICdwb2xpY3kgc2VxdWVuY2UnLgo+IApJJ20gY29uc2lkZXJpbmcgdG8gcmVwbGFjZSAncG9saWN5
IHNlcXVlbmNlJyB3aXRoICdmaWxlJy4KCj4gPiAKPiA+IGh0dHBzOi8vd3d3LmhhbnNlbnBhcnRu
ZXJzaGlwLmNvbS9kcmFmdC1ib3R0b21sZXktdHBtMi1rZXlzLmh0bWwjbmFtZS10cG1wb2xpY3kt
c3ludGF4Cj4gCj4gCj4gPiA+IFdoZW4gSSBsb29rZWQgdGhyb3VnaCB0aGUgcGF0Y2hlcyBJIGRp
ZCBub3Qgc2VlIGFueXRoaW5nIHBhcnRpY3VsYXJseQo+ID4gPiByZWxhdGVkIHRvIEVGSS4gSXMg
aXQgb25seSBhdmFpbGFibGUgb24gRUZJIGFuZCBFTVUgcGxhdGZvcm1zIGJlY2F1c2UgeW91Cj4g
PiA+IGRpZCBub3QgdGVzdCBpdCB3aXRoIGEgKFNlYSlCSU9TIGZvciBleGFtcGxlID8gSSB3YXMg
YWN0dWFsbHkgZ29pbmcgdG8gdHJ5Cj4gPiA+IGl0IG9uIFBQQzY0IG9uIEtWTSB0aGF0IGhhcyBT
TE9GIGZpcm13YXJlLgo+ID4gPiAKPiA+IEl0J3MgcmVsYXRlZCB0byB0aGUgdGNnMiBmdW5jdGlv
bnMgZGVmaW5lZCBpbiBncnViLWNvcmUvbGliL3RzczIvdGNnMi5oLgo+ID4gQ3VycmVudGx5LCB0
aGVyZSBpcyBvbmx5IHR3byBpbXBsZW1lbnRhdGlvbnM6Cj4gPiAKPiA+IEVGSTogZ3J1Yi1jb3Jl
L2xpYi9lZmkvdGNnMi5jCj4gPiBFTVU6IGdydWItY29yZS9saWIvdHNzMi90Y2cyX2VtdS5jCj4g
Cj4gUmlnaHQuIEkgaGF2ZSBhIHZlcnNpb24gb2YgaWVlZTEyNzUgcG93ZXJwYyBub3cuCj4gCj4g
PiAKPiA+ID4gPiArcmVhZHMgdGhlIFRQTSBldmVudGxvZyBhbmQgcHJlZGljdHMgdGhlIFBDUiB2
YWx1ZXMuIEJlc2lkZXMsCj4gPiA+ID4gK0Bjb21tYW5ke3Bjci1vcmFjbGV9IGFsc28gc3VwcG9y
dHMgYGBhdXRob3JpemVkIHBvbGljeScnIHdoaWNoIGFsbG93cyB0aGUKPiA+ID4gPiArUENSIHBv
bGljeSB0byBiZSB1cGRhdGVkIHdpdGggYSB2YWxpZCBzaWduYXR1cmUsIHNvIHRoYXQgdGhlIHVz
ZXIgb25seQo+ID4gPiA+ICtuZWVkcyB0byBzZWFsIHRoZSByYW5kb20gZGlzayBrZXkgb25jZSBh
bmQgdGhlbiB1cGRhdGVzIHRoZSBzaWduYXR1cmUKPiA+ID4gPiArb2YgUENSIHBvbGljeSBmb3Ig
dGhlIGxhdGVyIGNoYW5nZXMuCj4gPiA+IAo+ID4gPiAuLi4gYW5kIHRoZW4gdGhlIHVzZXIgbmVl
ZHMgdG8gdXBkYXRlIHRoZSBzaWduYXR1cmUgb2YgdGhlIFBDUiBwb2xpY3kgZm9yCj4gPiA+IHRo
ZSBsYXRlciBjaGFuZ2VzLiAoPykKPiA+ID4gCj4gPiA+IEkgYW0gbm90IHN1cmUgd2hhdCB0aGlz
IG1lYW5zIHRob3VnaCBpbiBwcmFjdGljZS4KPiA+ID4gCj4gPiBUaGUgcmFuZG9tIGRpc2sga2V5
IGlzIGZpcnN0IHNlYWxlZCB3aXRoIHRoZSB1c2VyJ3MgcHVibGljIGtleSwgYW5kIHRoZW4KPiA+
IHRoZSB1c2VyIHNpZ25zIHRoZSAncG9saWN5JywgaS5lLiB0aGUgaGFzaCBvZiB0aGUgUENSIGhh
c2hlcywgYW5kCj4gPiBhcHBlbmRzIHRoZSBzaWduYXR1cmUgaW50byB0aGUga2V5IGZpbGUgYXMg
dGhlIHBhcmFtZXRlciBmb3IKPiA+IFRQTTJfUG9saWN5QXV0aG9yaXplLiBGb3IgdGhlIGxhdGVy
IFBDUiBjaGFuZ2VzLCB0aGUgdXNlciBvbmx5Cj4gPiBuZWVkcyB0byBzaWduIHRoZSBuZXcgcG9s
aWN5IGFuZCB1cGRhdGUgdGhlIHNpZ25hdHVyZS4KPiA+IAo+ID4gaHR0cHM6Ly93d3cuaGFuc2Vu
cGFydG5lcnNoaXAuY29tL2RyYWZ0LWJvdHRvbWxleS10cG0yLWtleXMuaHRtbCNuYW1lLXRwbTJf
cG9saWN5YXV0aG9yaXplCj4gPiAKPiA+IEhvdyBhYm91dCByZXdyaXRpbmcgdGhlIHBhcmFncmFn
aCBsaWtlIHRoaXM6Cj4gPiAKPiA+IEBjb21tYW5ke3Bjci1vcmFjbGV9IGFsc28gc3VwcG9ydHMg
YGBhdXRob3JpemVkIHBvbGljeScnIHdoaWNoIGFsbG93cyB0aGUKPiA+IFBDUiBwb2xpY3kgdG8g
YmUgdXBkYXRlZCB3aXRoIGEgdmFsaWQgc2lnbmF0dXJlLCBzbyB0aGF0IHRoZSB1c2VyIG9ubHkg
c2VhbHMKPiA+IHRoZSByYW5kb20gZGlzayBrZXkgb25jZS4gRm9yIHRoZSBsYXRlciBjaGFuZ2Vz
LCB0aGUgdXNlciBqdXN0IG5lZWRzIHRvCj4gPiB1cGRhdGUgdGhlIHNpZ25hdHVyZSBvZiBQQ1Ig
cG9saWN5Lgo+IAo+IFlvdSBoYXZlIHRvIGRlc2NyaWJlIHdoYXQgeW91IG1lYW4gd2l0aCAndGhl
IGxhdGVyIGNoYW5nZXMnLiBTb21ldGhpbmcgbGlrZQo+IHRoaXMgbWF5YmU6Cj4gCj4gSWYgYXQg
c29tZSBsYXRlciB0aW1lIHRoZSBQQ1IgdmFsdWVzIGNoYW5nZSBkdWUgdG8gYW4gdXBkYXRlZCBv
ZiB0aGUKPiBzeXN0ZW0ncyBmaXJtd2FyZSwgdGhlIHVzZXIganVzdCBuZWVkIHRvIC4uLiAgID8/
CgpJdCBpbmNsdWRlcyB3aGF0ZXZlciBjaGFuZ2VzIHRvIFBDUnMgc3VjaCBhcyBmaXJtd2FyZSB1
cGRhdGUsIGJvb3Rsb2FkZXIKdXBkYXRlLCBvciBjb25maWcgZmlsZSB1cGRhdGUsIHNvIEknZCBl
eHRlbmQgdGhlIHN0YXRlbWVudCBhIGJpdDoKCiBJZiBhdCBzb21lIGxhdGVyIHRpbWUgdGhlIFBD
UiB2YWx1ZXMgY2hhbmdlIGR1ZSB0byBhbiB1cGRhdGUgb2YgdGhlCiBzeXN0ZW0gZmlybXdhcmUs
IGJvb3Rsb2FkZXIsIG9yIGNvbmZpZyBmaWxlLCB0aGUgdXNlciBqdXN0IG5lZWRzIHRvIC4uLgoK
R2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
