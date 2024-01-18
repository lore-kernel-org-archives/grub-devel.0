Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EEE56C47077
	for <grub-devel@archiver.kernel.org>; Thu, 18 Jan 2024 06:55:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rQMIT-0008Hr-IF; Thu, 18 Jan 2024 01:54:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rQMIQ-0008Ft-NG
 for grub-devel@gnu.org; Thu, 18 Jan 2024 01:54:38 -0500
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rQMIO-0007rB-V0
 for grub-devel@gnu.org; Thu, 18 Jan 2024 01:54:38 -0500
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2cd0f4797aaso126129281fa.0
 for <grub-devel@gnu.org>; Wed, 17 Jan 2024 22:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1705560874; x=1706165674; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=9BOJ16vW81oE7rIpzTwJwsJhWpFWTE3TGOmxhf0ubOY=;
 b=bCPFf9K0PqYoW5h8bKgL8rOiOXNAQy/2sm9jLQOx0MC1/ywNHlY2U9i+exHs+5AQg0
 ypDgcEUDhh3a6h7cpJbRX1pQB/gvVytDKMn9LGPvNosOXjTaWVDBO4OcR0H9Ub6S333V
 UmeCxm5kAXAuKmL0fKNyGQhq66af8prxIyvTqOLcfCOL3zv0YTi9sB5eS6kg7NoLLc8i
 cg2S8DpYjcY3nExXEg4lLa2RCnk4IvWckxmw8l5iAO7AFO2uqyrEBB2WQ47mab4IxMyV
 icR16SJuY3WqzR6rs8fHI1OUHm/un5zu/DlUQ13MTyII2uQKUkVSi+VjsamI/vk9PndA
 mT/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705560874; x=1706165674;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=9BOJ16vW81oE7rIpzTwJwsJhWpFWTE3TGOmxhf0ubOY=;
 b=dry6WWO6OjnpghUKADBW9QhcgvaZGYhbw3LF62LIfZHrsbJFk/9FZYLTn+y1He/OhD
 qpU9XO+iu1cstbczeNwJONrGgurvqNxLv41gmxUxdQTXOgQZm6wTCFS5rcWHqpiVY1E0
 sBLVVOh4icAykdFz0VrYNcGy5j5LMgDAH043tI7Rm6woDRTQeDKTvr32vNmVEmNbJl29
 35B3t9HSMqhoTM1JUu1eJOh+UoHIHfjz+FNnv8+tbUTaPBzjptXzvxnP8pAKJGaLtICi
 UFCrACyl7JfUNQNcsJXjyB1a528xeSooXUsy8VAsb0hdFugGC+iJQR1mDoUIoKpM4eVF
 QTPg==
X-Gm-Message-State: AOJu0Yzha+SdBlAph3sVDBhJcdRdKR4RD/50TqwGpidhRegbSYvZsm5l
 CNu+AAgc5JOVf7uK8tnjLT4yxL/O8UGq2ErdUVeEBgevklKkQxlbGj52Jxuutbk=
X-Google-Smtp-Source: AGHT+IFcQ81Z3N0JkNqNbgZXnHvkmzFZlcBn4S8+F5bA+aBuEe7yz2fvjoK05J2rHW/4xyNqqk2j0w==
X-Received: by 2002:a2e:9b4b:0:b0:2cd:279a:d3a9 with SMTP id
 o11-20020a2e9b4b000000b002cd279ad3a9mr205185ljj.51.1705560874074; 
 Wed, 17 Jan 2024 22:54:34 -0800 (PST)
Received: from GaryLaptop (111-240-149-174.dynamic-ip.hinet.net.
 [111.240.149.174]) by smtp.gmail.com with ESMTPSA id
 f11-20020a63f74b000000b005cd821a01d4sm785422pgk.28.2024.01.17.22.54.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 17 Jan 2024 22:54:33 -0800 (PST)
Date: Thu, 18 Jan 2024 14:54:28 +0800
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v8 04/22] libtasn1: changes for grub compatibility
Message-ID: <20240118065428.scblvr3cpzvvsqzv@GaryLaptop>
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-5-glin@suse.com>
 <CAEaD8JMxqUomR-YhVRO3jLft5KuWYx29wp3hrOF=TYemBdDsAA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JMxqUomR-YhVRO3jLft5KuWYx29wp3hrOF=TYemBdDsAA@mail.gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::234;
 envelope-from=glin@suse.com; helo=mail-lj1-x234.google.com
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
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKYW4gMTcsIDIwMjQgYXQgMDU6NTE6NThBTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gT24gVHVlLCBKYW4gMTYsIDIwMjQgYXQgMTI6MjPigK9Q
TSBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbAo+IDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+
ID4KPiA+IEZyb206IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+ID4KPiA+IERvIGEg
ZmV3IHRoaW5ncyB0byBtYWtlIGxpYnRhc24xIGNvbXBpbGUgYXMgcGFydCBvZiBncnViOgo+ID4K
PiA+ICAtIHJlZGVmaW5lIF9hc24xX3N0cmNhdC4gZ3J1YiByZW1vdmVkIHN0cmNhdCBzbyByZXBs
YWNlIGl0IHdpdGggdGhlCj4gPiAgICBhcHByb3ByaWF0ZSBjYWxscyB0byBtZW1jcHkgYW5kIHN0
cmxlbi4gVXNlIHRoaXMgaW50ZXJuYWxseSB3aGVyZQo+ID4gICAgc3RyY2F0IHdhcyB1c2VkLgo+
ID4KPiBzdHJjYXQgaXMgZXNwZWNpYWxseSBkYW5nZXJvdXMuIElmIHlvdSBjYW4ndCBlYXNpbHkg
cmVwbGFjZSBpdCB3aXRoCj4gc3RybmNhdC9zdHJsY2F0LCB5b3UgcHJvYmFibHkgaGF2ZSBhIGJ1
ZmZlciBvdmVyZmxvdyBvciBwb3RlbnRpYWwgdG8KPiBoYXZlIG9uZSBhZnRlciBzb21lIGNvZGUg
cmVmYWN0b3Jpbmcuc3RyY3B5IGlzbid0IGdyZWF0IGVpdGhlciBidXQgYQo+IGJpdCBiZXR0ZXIu
IG1lbWNweStzdHJsZW4gaXNuJ3QgYSBnb29kIHJlcGxhY2VtZW50LiBNYXliZSB3ZSBjYW4KPiB1
cHN0cmVhbSB1c2Ugb2Ygc3RybmNhdCwgbm90IGJhc2VkIG9uIEdSVUIgbmVlZHMgYnV0IGJhc2Vk
IG9uIGRhbmdlcnMKPiBvZiBzdHJjYXQuCkkgZGlkIGEgcXVpY2sgY2hlY2sgb2YgdGhlIHVzZSBv
ZiBzdHJjYXQgaW4gbGlidGFzbjEsIGFuZCByZXBsYWNpbmcKc3RyY2F0IHdpdGggc3RybmNhdCBs
b29rcyBkb2FibGUgc2luY2UgdGhlIGxlbmd0aCBvZiB0aGUgZGVzdGluYXRpb24gc3RyaW5nCmFy
ZSBnaXZlbiBvciBjYW4gYmUgY2FsY3VsYXRlZCBlYXNpbHkuCgo+ID4gIC0gcmVwbGFjZSBjX2lz
ZGlnaXQgd2l0aCBncnViX2lzZGlnaXQgKGFuZCBkb24ndCBpbXBvcnQgYy1jdHlwZSBmcm9tCj4g
PiAgICBnbnVsaWIpIGdydWJfaXNkaWdpdCBwcm92aWRlcyB0aGUgc2FtZSBmdW5jdGlvbmFsaXR5
IGFzIGNfaXNkaWdpdDogaXQKPiA+ICAgIGRldGVybWluZXMgaWYgdGhlIGlucHV0IGlzIGFuIEFT
Q0lJIGRpZ2l0IHdpdGhvdXQgcmVnYXJkIGZvciBsb2NhbGUuCj4gQ2FuIHdlIGFkZCBjLWN0eXBl
LmggaW50byBwb3NpeCBjb21wYXQ/Cj4gPgpTdXJlLgoKPiA+ICAtIHJlcGxhY2UgR0xfQVRUUklC
VVRFX1BVUkUgd2l0aCBfX2F0dHJpYnV0ZV9fKChwdXJlKSkgd2hpY2ggYmVlbgo+ID4gICAgc3Vw
cG9ydGVkIHNpbmNlIGdjYy0yLjk2LiBUaGlzIGF2b2lkcyBtZXNzaW5nIGFyb3VuZCB3aXRoIGdu
dWxpYi4KPiA+Cj4gV2h5IG5vdCBhZGQgLURHTF9BVFRSSUJVVEVfUFVSRT0uLi4gaW50byBjcHBm
bGFncz8gT3IgZXZlbiB0byBwb3NpeAo+IHdyYXAgYXMgbG9uZyBhcyB3ZSdyZSBub3QgaW4gZ251
bGliPyAoZS5nLiAjaWZuZGVmIEdOVUxJQiAuLi4gI2VuZGlmKQpBZGRpbmcgdGhlIGNwcGZsYWcg
bG9va3MgYW4gZWFzeSBmaXguIFRoYW5rcyBmb3IgdGhlIHN1Z2dlc3Rpb24uCgo+ID4gIC0gYWRq
dXN0IGxpYnRhc24xLmg6IGRyb3AgdGhlIEFTTjFfQVBJIGxvZ2ljLCBpdCdzIG5vdCBuZWVkZWQg
Zm9yIG91cgo+ID4gICAgbW9kdWxlcy4gVW5jb25kaXRpb25hbGx5IHN1cHBvcnQgY29uc3QgYW5k
IHB1cmUgYXR0cmlidXRlcyBhbmQgYWRqdXN0Cj4gPiAgICBoZWFkZXIgcGF0aHMuCj4gV2h5IG5v
dCAtREFTTjFfQVBJPSBpbiBjcHBmbGFncz8KPiBjb25zdC9wdXJlIGxvZ2ljIHNlZW1zIG9rIGFz
IGl0IHdhcy4gRGlkIHlvdSBlbmNvdW50ZXIgYW55IHByb2JsZW1zPwpJJ20gbm90IHN1cmUgYWJv
dXQgdGhpcyBwYXJ0LiBNYXliZSBEYW5pZWwgaGFkIHNvbWUgcHJvYmxlbSB3aXRoCkFTTjFfQVBJ
LgoKPiA+ICAgICAgIGlmIChkZXN0X3RvdF9zaXplID4gZGVzdF9zaXplKQo+ID4gICAgICAgICB7
Cj4gPiAtICAgICAgICAgc3RybmNhdCAoZGVzdCwgc3JjLCAoZGVzdF90b3Rfc2l6ZSAtIGRlc3Rf
c2l6ZSkgLSAxKTsKPiA+ICsgICAgICAgICBtZW1jcHkgKGRlc3QgKyBkZXN0X3NpemUsIHNyYywg
KGRlc3RfdG90X3NpemUgLSBkZXN0X3NpemUpIC0gMSk7Cj4gCj4gUGxlYXNlIGFkZCBzdHJuY2F0
IGludG8gcG9zaXggd3JhcCBpbnN0ZWFkLiBUaGlzIGlzIGEgYmFkIGNoYW5nZS4KPiAKT2ssIHdp
bGwgcG9ydCBzdHJuY2F0IGludG8gcG9zaXggd3JhcC4KClRoYW5rcywKCkdhcnkgTGluCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
