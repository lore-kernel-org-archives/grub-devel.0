Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D4AEC4345F
	for <grub-devel@archiver.kernel.org>; Mon, 15 Apr 2024 06:58:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rwGHv-0004rV-22; Mon, 15 Apr 2024 02:57:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rwGHt-0004nD-9r
 for grub-devel@gnu.org; Mon, 15 Apr 2024 02:57:57 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rwGHr-0005RV-1X
 for grub-devel@gnu.org; Mon, 15 Apr 2024 02:57:57 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2d8a24f8a3cso29878611fa.1
 for <grub-devel@gnu.org>; Sun, 14 Apr 2024 23:57:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1713164273; x=1713769073; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=6Vysf9weVrcgaYg7ODbifhNwpNgGPyD/MdhVM4R8cag=;
 b=Ju459HoeZdDE07kZ3/8/GIj0eeCYjXGAWJNLKiCZ2cWAUlwf1sxJKgmwJVakG6pak/
 2IdSlXk6sPT52ZYVVC/dxyax9+nWaW9iQyx+2ant/0wRYSwbYdu5tFsb/qZYBrRGUxmQ
 u7vMuldK9G2hHSW3YNdeeNVTUHwOeykj0H79UFKJHHhiXWZrlIzPj9+WuE//6liFklxO
 UO2BoyehDLhzF57EOlkbGpfmzFdPQWZGRBEuB9A1jm9BISKoWrYA1/uKVKCebJLeRHDm
 GJWa9LvLFkKAjV7tF+tokGtICiyhYVeSVYqapXqmofNpAtpL61fDgyijbmaDOcLuLknS
 b+Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713164273; x=1713769073;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6Vysf9weVrcgaYg7ODbifhNwpNgGPyD/MdhVM4R8cag=;
 b=RSucgxnhJqFAj3Q10SYpXEeH7KBmVKQxK9pxKWJhH7Q2Jif5ObS9lv7cDJmGnyeDGx
 36DOd/Hp2dn1nuazXo3yHvD/4sZvLJLX+LnEvOnaguKa9C1o9ZmhSdo1khL3pAayaRQN
 1ShM3FsTzwqolufE6HanO2FaxDCwf6+XE3JcNLkXzTAVVkD4DyR2YTUyto03HNJIfK/J
 p5Tje8rBAQBIWcpUrmpfpQUl7jrTsO9W2Op4qIZUuDGuroDCxq63196RYIla1/7Qx2DD
 QgvvXX5cYwHCkgFKKp7AbUQTHELD1XC9JiC/4zvqvMk1uE4ENSKIjrEOhunV9aqgzulB
 zeFg==
X-Gm-Message-State: AOJu0Yyj/0Pl2PJeW7w3l+v10dypiJtJaDlZ0uNAElg9bwPrLhqUI/qo
 9dg6gZGp/fI8/FwU7QO8Aqumb/zdz7r0sZxY50cfI12JQIthobS09PFZEy8FOtU=
X-Google-Smtp-Source: AGHT+IEEm6Yc7ichZmVBQB93tC5KblFa+K5HOSvYQpsAZpYX0jKTxbGCN0biW3BYhNDMQ7o7tw2FHg==
X-Received: by 2002:a05:651c:205:b0:2da:78fc:6418 with SMTP id
 y5-20020a05651c020500b002da78fc6418mr1037319ljn.19.1713164272690; 
 Sun, 14 Apr 2024 23:57:52 -0700 (PDT)
Received: from GaryLaptop (111-240-141-175.dynamic-ip.hinet.net.
 [111.240.141.175]) by smtp.gmail.com with ESMTPSA id
 o16-20020a170902d4d000b001e00285b727sm7173071plg.294.2024.04.14.23.57.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 14 Apr 2024 23:57:52 -0700 (PDT)
Date: Mon, 15 Apr 2024 14:57:47 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v11 10/20] tpm2: Add TPM Software Stack (TSS)
Message-ID: <20240415065747.77fu6oy3l6z67vrv@GaryLaptop>
References: <20240412084000.4864-1-glin@suse.com>
 <20240412084000.4864-11-glin@suse.com>
 <9d48148b-101a-4e0b-9910-a1378eb10350@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <9d48148b-101a-4e0b-9910-a1378eb10350@linux.ibm.com>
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

T24gRnJpLCBBcHIgMTIsIDIwMjQgYXQgMTE6MjY6NDhBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA0LzEyLzI0IDA0OjM5LCBHYXJ5IExpbiB3cm90ZToKPiA+IEZyb206
IEhlcm5hbiBHYXR0YSA8aGVnYXR0YUBsaW51eC5taWNyb3NvZnQuY29tPgo+ID4gCj4gPiBBIFRy
dXN0ZWQgUGxhdGZvcm0gTW9kdWxlIChUUE0pIFNvZnR3YXJlIFN0YWNrIChUU1MpIHByb3ZpZGVz
IGxvZ2ljIHRvCj4gPiBjb21wb3NlLCBzdWJtaXQsIGFuZCBwYXJzZSBUUE0gY29tbWFuZHMgYW5k
IHJlc3BvbnNlcy4KPiAKPiBjb21wb3NlIGFuZCBzdWJtaXQgVFBNIGNvbW1hbmRzIGFuZCBwYXJz
ZSByZXBvbnNlcy4KPiA+IAo+ID4gQSBsaW1pdGVkIG51bWJlciBvZiBUUE0gY29tbWFuZHMgbWF5
IGJlIGFjY2Vzc2VkIHZpYSB0aGUgRUZJIFRDRzIKPiA+IHByb3RvY29sLiBUaGlzIHByb3RvY29s
IGV4cG9zZXMgZnVuY3Rpb25hbGl0eSB0aGF0IGlzIHByaW1hcmlseSBnZWFyZWQKPiA+IHRvd2Fy
ZCBUUE0gdXNhZ2Ugd2l0aGluIHRoZSBjb250ZXh0IG9mIFNlY3VyZSBCb290LiBGb3IgYWxsIG90
aGVyIFRQTQo+ID4gY29tbWFuZHMsIGhvd2V2ZXIsIHN1Y2ggYXMgc2VhbGluZyBhbmQgdW5zZWFs
aW5nLCB0aGlzIHByb3RvY29sIGRvZXMgbm90Cj4gPiBwcm92aWRlIGFueSBoZWxwLCB3aXRoIHRo
ZSBleGNlcHRpb24gb2YgcGFzc3Rocm91Z2ggY29tbWFuZCBzdWJtaXNzaW9uLgo+IAo+IE90aGVy
IHBsYXRmb3JtcyBkb24ndCBoYXZlIEVGSSBhdCBhbGwuLi4KPiAKVGhlIGN1cnJlbnQgdGFyZ2V0
IGlzIHRoZSBzeXN0ZW1zIHdpdGggRUZJIHN1cHBvcnQuIFNpbmNlIHRoZSBFRkkKcHJvdG9jb2wg
aXMgb25seSB1c2VkIHRvIHN1Ym1pdCB0aGUgY29tbWFuZHMsIG90aGVyIHBsYXRmb3JtcyB3aXRo
IGEKcHJvcGVyIGdydWJfdGNnMl9zdWJtaXRfY29tbWFuZCgpIHN0aWxsIGNhbiB1c2UgdGhlIHN0
YWNrLiBGb3IgZXhhbXBsZSwKdGNnMi1lbXUuYyBpbXBsZW1lbnRzIHRoYXQgZnVuY3Rpb24gZm9y
IGdydWItZW11LCBzbyB0aGF0IHRoZSB0ZXN0CnNjcmlwdCBjYW4gdGVzdCBrZXkgdW5zZWFsaW5n
LgoKPiA+IAo+ID4gVGhlIFN1Ym1pdENvbW1hbmQgbWV0aG9kIGFsbG93cyBhIGNhbGxlciB0byBz
ZW5kIHJhdyBjb21tYW5kcyB0byB0aGUKPiA+IHN5c3RlbSdzIFRQTSBhbmQgdG8gcmVjZWl2ZSB0
aGUgY29ycmVzcG9uZGluZyByZXNwb25zZS4gVGhlc2UKPiA+IGNvbW1hbmQvcmVzcG9uc2UgcGFp
cnMgYXJlIGZvcm1hdHRlZCB1c2luZyB0aGUgVFBNIHdpcmUgcHJvdG9jb2wuIFRvCj4gPiBjb25z
dHJ1Y3QgY29tbWFuZHMgaW4gdGhpcyB3YXksIGFuZCB0byBwYXJzZSB0aGUgVFBNJ3MgcmVzcG9u
c2UsIGl0IGlzCj4gPiBuZWNlc3NhcnkgdG8sIGZpcnN0LCBwb3NzZXNzIGtub3dsZWRnZSBvZiB0
aGUgdmFyaW91cyBUUE0gc3RydWN0dXJlcywgYW5kLAo+ID4gc2Vjb25kLCBvZiB0aGUgVFBNIHdp
cmUgcHJvdG9jb2wgaXRzZWxmLgo+ID4gCj4gPiBBcyBzdWNoLCB0aGlzIHBhdGNoIGluY2x1ZGVz
IGEgc2V0IG9mIGhlYWRlciBmaWxlcyB0aGF0IGRlZmluZSB0aGUKPiA+IG5lY2Vzc2FyeSBUUE0g
c3RydWN0dXJlcyBhbmQgVFNTIGZ1bmN0aW9ucywgaW1wbGVtZW50YXRpb25zIG9mIHZhcmlvdXMK
PiA+IFRQTTJfKiBmdW5jdGlvbnMgKGludmVudG9yaWVkIGJlbG93KSwgYW5kIGxvZ2ljIHRvIHdy
aXRlIGFuZCByZWFkIGNvbW1hbmQKPiA+IGFuZCByZXNwb25zZSBidWZmZXJzLCByZXNwZWN0aXZl
bHksIHVzaW5nIHRoZSBUUE0gd2lyZSBwcm90b2NvbC4KPiA+IAo+ID4gRnVuY3Rpb25zOiBUUE0y
X0NyZWF0ZSwgVFBNMl9DcmVhdGVQcmltYXJ5LCBUUE0yX0V2aWN0Q29udHJvbCwKPiA+IFRQTTJf
Rmx1c2hDb250ZXh0LCBUUE0yX0xvYWQsIFRQTTJfUENSX1JlYWQsIFRQTTJfUG9saWN5R2V0RGln
ZXN0LAo+ID4gVFBNMl9Qb2xpY3lQQ1IsIFRQTTJfUmVhZFB1YmxpYywgVFBNMl9TdGFydEF1dGhT
ZXNzaW9uLCBUUE0yX1Vuc2VhbCwKPiA+IFRQTTJfTG9hZEV4dGVybmFsLCBUUE0yX0hhc2hTZXF1
ZW5jZVN0YXJ0LCBUUE0yX1NlcXVlbmNlVXBkYXRlLAo+ID4gVFBNMl9TZXF1ZW5jZUNvbXBsZXRl
LCBUUE0yX0hhc2gsIFRQTTJfVmVyaWZ5U2lnbmF0dXJlLAo+IAo+IEhhc2hTZXF1ZW5jZVN0YXJ0
LCBTZXF1ZW5jZVVwZGF0ZSBhbmQgU2VxdWVuY2VDb21wbGV0ZSBkb24ndCBoYXZlIGNhbGxlcnMK
PiBhbmQgY291bGQgYmUgcmVtb3ZlZC4KPiAKT2ssIHdlIHdvbid0IHVzZSB0aGVtIGluIHRoZSBm
b3JzZWVhYmxlIGZ1dHVyZSwgc28gSSdtIGZpbmUgdG8gcmVtb3ZlCnRoZW0uIEknbGwgYWxzbyBy
ZW1vdmUgdGhlIHJlbGF0ZWQgc3RydWN0cyBhbmQgbWFyc2hhbC91bm1hcnNoYWwKZnVuY3Rpb25z
LgoKVGhhbmtzLAoKR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
