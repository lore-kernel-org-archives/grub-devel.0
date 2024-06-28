Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E80EC2BD09
	for <grub-devel@archiver.kernel.org>; Fri, 28 Jun 2024 17:29:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sNFPB-0005XN-Rz; Fri, 28 Jun 2024 13:29:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1sNFP9-0005XB-38
 for grub-devel@gnu.org; Fri, 28 Jun 2024 13:29:00 -0400
Received: from sin.source.kernel.org ([145.40.73.55])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1sNFP6-00028c-Tw
 for grub-devel@gnu.org; Fri, 28 Jun 2024 13:28:58 -0400
Received: from smtp.kernel.org (transwarp.subspace.kernel.org [100.75.92.58])
 by sin.source.kernel.org (Postfix) with ESMTP id 68C13CE41C6
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 17:28:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDE1AC2BD10
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 17:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1719595729;
 bh=lmYgDd+mdwBv4hwTjGZi/pOZpvMAVSJvFEzI5yhWFJg=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=I8G47A/lLw8EcuRUGA5tOhOKeeewv9hp8V3pMTxoXJ8Muw6pF+YcWxyeAQUWpLS90
 HFYSO8jnwYMuHL6Q/nyuavFOHVbsmvoFz3ppsJyeRxBiRMjcircgxaR5Qm4xpB8naq
 +1jyhf7rnsjeedJTjdL/MNNvFzWzaJEnGnGqQhbyOYPHzjP3fYGfC4yl0PxxV5zxLr
 +DZ54V2jymfS5ga+7Gih+/MT52U1zqPEcoxK2oAZ1IHDIQtwAU198C69kKoQ7NxeRM
 Edk3c0tc0vTusNMyNlpVlhl3SFi3SRyagYS6NjFw5ovgN32V+GzKnmyEE2HmmItLGt
 J/V5uBBdcSs1Q==
Received: by mail-lj1-f175.google.com with SMTP id
 38308e7fff4ca-2ee4ab5958dso17560741fa.1
 for <grub-devel@gnu.org>; Fri, 28 Jun 2024 10:28:49 -0700 (PDT)
X-Gm-Message-State: AOJu0Yysa4n52atRXV5XYRHpzmJag0PfD/t8Isyrxpe/MtBoU5VszaIo
 dyXaAYG6QwlHOFlnXPQ0I/SuT3zwxbJeIFNgtavAuh/4UURAAJx6K/a6LvmLQ2T4X2GWM0OKzAR
 Fv7co2QFM0PpbM6PmioAS2X8gKSU=
X-Google-Smtp-Source: AGHT+IFYDFvk1CyoLTjBRAiXorO+gF24ch9B0zPSSdvNronIuNwIfryUy3OfkGVdC6HY9Ksl/ZDp3WeW0ckADQm45P0=
X-Received: by 2002:a2e:9c50:0:b0:2ec:35a3:20bd with SMTP id
 38308e7fff4ca-2ee53c89a66mr8102401fa.22.1719595728142; Fri, 28 Jun 2024
 10:28:48 -0700 (PDT)
MIME-Version: 1.0
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-6-ardb@kernel.org>
 <1f418572-0028-423f-a9fc-bc788d091e2a@sairon.cz>
 <CAMj1kXGkoWf-Q-wQWvY+s7bhr3j47VSY0U_KdxopHdmLCWYbzQ@mail.gmail.com>
 <53670c23-fcfd-430f-9b1b-079049801a5d@sairon.cz>
In-Reply-To: <53670c23-fcfd-430f-9b1b-079049801a5d@sairon.cz>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 28 Jun 2024 19:28:37 +0200
X-Gmail-Original-Message-ID: <CAMj1kXEOn_xdquYTBXof0JAjfBVrSZJ+C3kXpHHspw8AzApuTA@mail.gmail.com>
Message-ID: <CAMj1kXEOn_xdquYTBXof0JAjfBVrSZJ+C3kXpHHspw8AzApuTA@mail.gmail.com>
Subject: Re: [REGRESSION] Re: [PATCH v4 5/5] efi: Use generic EFI loader for
 x86_64 and i386
To: =?UTF-8?B?SmFuIMSMZXJtw6Fr?= <sairon@sairon.cz>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>, Stefan Agner <stefan@agner.ch>
Received-SPF: pass client-ip=145.40.73.55; envelope-from=ardb@kernel.org;
 helo=sin.source.kernel.org
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.206,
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

T24gVGh1LCAyNyBKdW4gMjAyNCBhdCAxMjoyNywgSmFuIMSMZXJtw6FrIDxzYWlyb25Ac2Fpcm9u
LmN6PiB3cm90ZToKPgo+IEhpIEFyZCwKPgo+IHNvcnJ5LCBJIGZlZWwgYSBsaXR0bGUgYXNoYW1l
ZCBmb3IgcmVwbHlpbmcgYWZ0ZXIgc3VjaCBhIGxvbmcgdGltZSBidXQgSQo+IHdhbnRlZCB0byBk
byBzb21lIGR1ZSBkaWxpZ2VuY2UgZmlyc3QgYW5kIGRpZG4ndCBoYXZlIHRpbWUgKG9yIHRoZSBB
dG9tCj4gYm9hcmQgYXJvdW5kKSB1bnRpbCBub3cuCj4KPiA+IERvZXMgeW91ciBLY29uZmlnIGhh
dmUgRUZJX0RJU0FCTEVfUENJX0RNQSBlbmFibGVkIGJ5IGFueSBjaGFuY2U/IFRoYXQKPiA+IGNv
dWxkIGRlZmluaXRlbHkgcHJvZHVjZSB0aGUgaXNzdWVzIHlvdSBhcmUgb2JzZXJ2aW5nLgo+Cj4g
Tm8sIHRoaXMgb3B0aW9uIGlzIG5vdCBzZXQgaW4gb3VyIGtlcm5lbC4KPgo+ID4gSW4gYW55IGNh
c2UsIGdpdmVuIHRoYXQgeW91IG5ldmVyIHJlbGllZCBvbiB0aGUgRUZJIHN0dWIgaW4gdGhlIHBh
c3QKPiA+IG9uIHg4Nl82NCAoYXMgR1JVQiAyLjA2IGRvZXMgbm90IHJlbHkgb24gaXQpLCB5b3Ug
Y291bGQganVzdCBkaXNhYmxlCj4gPiB0aGF0IGluIHlvdXIgS2NvbmZpZy4KPiA+Cj4gPiBUaGF0
IG9mIGNvdXJzZSBkb2VzIG5vdCBzb2x2ZSB0aGUgRnVqaXRzdSBpc3N1ZSwgd2hpY2ggYXBwYXJl
bnRseQo+ID4gcmVxdWlyZXMgYm9vdCB2aWEgdGhlIEVGSSBzdHViLCBidXQgSSBkb24ndCBoYXZl
IGEgc29sdXRpb24gZm9yIHRoYXQgLQo+ID4gSSBzdXBwb3NlIHRoYXQgc2ltcGx5IG5ldmVyIHdv
cmtlZCB3aXRoIHRoZSBvbGQgJ3dvcmtpbmcnIHZlcnNpb24gb2YKPiA+IHRoZSBPUz8KPgo+IFRo
ZSBnb2FsIGlzIHRvIGhhdmUgYSBzaW5nbGUgY29uZmlndXJhdGlvbiB0aGF0IHdvcmtzIGZvciBi
b3RoIChvcgo+IGlkZWFsbHkgLSBhbGwgYW1kNjQpIHRhcmdldHMgc28gZGlzYWJsaW5nIEVGSSBz
dHViIGlzIG5vdCBhbiBvcHRpb24uCj4gV2l0aCBubyBjaGFuZ2VzIGluIHRoZSBrZXJuZWwgaW4g
dGhlIG1lYW50aW1lLCBqdXN0IEdSVUIgMi4wNiBsb2FkZWQKPiBrZXJuZWwgd2l0aG91dCBpc3N1
ZXMgb24gYm90aCBkZXZpY2VzLgo+Cj4gQW55d2F5LCB3aGF0IGhlbGQgbWUgdXAgYSBiaXQgaXMg
dGhhdCBJIHdhbnRlZCB0byB0cnkgYW55IG9mIHRoZSBtYWpvcgo+IGRpc3RyaWJ1dGlvbnMgdGhh
dCBhbHJlYWR5IGFkb3B0ZXIgR1JVQiAyLjEyLiBJIHRlc3RlZCBVYnVudHUgMjQuMDQgYW5kCj4g
QXJjaCdzIGJ1aWxkIG9mIEdSVUIuIFdoaWxlIEFyY2gncyBHUlVCIGJlaGF2ZXMgZXhhY3RseSB0
aGUgc2FtZSB3YXkKPiAoZXJyb3IgbG9hZGluZyBpbWFnZSkgSSB3YXMgYSBiaXQgcHV6emxlZCB0
aGF0IGl0J3Mgbm90IHRoZSBjYXNlIG9mCj4gVWJ1bnR1LiBJdCB0b29rIG1lIGEgd2hpbGUgdG8g
ZmlndXJlIG91dCB3aHkgYmVjYXVzZSB0aGVyZSBhcmUgcXVpdGUKPiBtYW55IHBhdGNoZXMgYXBw
bGllZCBidXQgaW4gdGhlIGVuZCBpdCBib2lsZWQgdXAgdG8gdGhlIGZvbGxvd2luZyB0d28KPiBm
cm9tIHRoZSBncnViIHBhY2thZ2UgcmVwbyBbMV06Cj4KPiAtIGxvYWRlci1mcmFtZXdvcmsucGF0
Y2gKPiAtIGVmaS11c2UtcGVpbWFnZS1zaGltLnBhdGNoCj4KPiBWYW5pbGxhIEdSVUIgd2l0aCB0
aGVzZSB0d28gcGF0Y2hlcyBBTkQgd2l0aCB0aGUgaW50cm9kdWNlZCBgcGVpbWFnZWAKPiBtb2R1
bGUgYWRkZWQgdG8gdGhlIEdSVUIgYmluYXJ5IGJvb3RzIG91ciBrZXJuZWwgY29ycmVjdGx5Lgo+
Cj4gQXQgdGhpcyBwb2ludCBJIGRvbid0IGhhdmUgdGhlIGtub3dsZWRnZSB0byBmaWd1cmUgb3V0
IGlmIGl0J3MganVzdCBzaWRlCj4gZWZmZWN0IG9mIHRoYXQgY2hhbmdlcyBvciBpZiB0aGV5IGlu
ZGVlZCBtYWtlIGFueSBkaWZmZXJlbmNlLiBBbmQgSSdtCj4gbm90IHN1cmUgd2hhdCBlZmZlY3Qg
aXQgaGFzIG9uIHRoZSBGdWppdHN1IGJvYXJkIGJ1dCBJIGNhbid0IGZpbmQgYW55Cj4gbWVudGlv
bnMgb2YgaXQgaW4gVWJ1bnR1J3MgaXNzdWUgdHJhY2tlciBvciBhbnl3aGVyZSBvbiB0aGUgaW50
ZXJuZXQgc28KPiBJICpndWVzcyogaXQncyBmaW5lLgo+Cj4gSSBkb24ndCBrbm93IHdoYXQgZWxz
ZSB0byB0cnkgYXQgdGhpcyBwb2ludC4gSWYgeW91J2QgbGlrZSB0byBsb29rIGludG8KPiB0aGUg
aXNzdWUgeW91cnNlbGYsIEkgY2FuIGdpdmUgeW91IHRoZSBib2FyZCBJIGhhdmUsIGluIHRoZSBl
bmQgaXQgaGFzCj4gbm8gb3RoZXIgdXNlIGZvciBtZSB0aGFuIG1ha2luZyBzdXJlIHRoYXQgb3Vy
IE9TIGJvb3RzIGNvcnJlY3RseSB0aGVyZSwKPiBhbmQgaWYgdGhlIGlzc3VlIGdldHMgcmVzb2x2
ZWQsIGl0IHdpbGwgYmUganVzdCBnYXRoZXJpbmcgZHVzdC4gTGV0IG1lCj4ga25vdyBpZiB5b3Un
cmUgaW50ZXJlc3RlZCAtIGlmIHlvdSBnaXZlIG1lIGFuIEVVIGFkZHJlc3MgdG8gc2hpcCB0bywg
SQo+IGNhbiBhcnJhbmdlIHRoYXQuIE91dHNpZGUgdGhlIEVVIEknbSBhZnJhaWQgdGhlIHNoaXBw
aW5nIGNvc3RzIGFuZAo+IGR1dGllcyB3b3VsZCBiZSBoaWdoZXIgdGhhbiB0aGUgY29zdCBvZiB0
aGUgaGFyZHdhcmUgaXRzZWxmIDopCj4KCkhlbGxvIEphbiwKCkkgYXBwcmVjaWF0ZSB0aGUgZ2Vz
dHVyZSBidXQgcGxlYXNlIGRvbid0IHNlbmQgbWUgc3R1ZmYuCgpHaXZlbiB0aGF0IHlvdSBjYXJy
eSB5b3VyIG93biBHUlVCIGJ1aWxkLCBJIHdvdWxkIHJlY29tbWVuZCByZXZlcnRpbmcKdG8gbm9u
LUVGSSBzdHViIGJvb3QgZm9yIGFmZmVjdGVkIEF0b20gc3lzdGVtcywgaWRlbnRpZmllZCBieSBE
TUkKZGF0YSwgd2hpY2ggc2hvdWxkIGJlIGVhc3kgdG8gYWNjZXNzIG9uIHN1Y2ggc3lzdGVtcy4K
Ckxvb2sgZm9yICdnb3RvIGZhbGxiYWNrJyBpbiB0aGUgZXhpc3RpbmcgbG9hZGVyIGxvZ2ljIGlu
CmdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgLSB5b3UnZCBuZWVkIHRvIGp1bXAgdG8gdGhl
IHNhbWUgcG9pbnQgdG8KdXNlIHRoZSBHUlVCIDIuMDYgbG9naWMgZm9yIHN5c3RlbXMgdGhhdCBm
YWlsIHRoYXQgY2Fubm90IGxvYWQgdGhlIEVGSQpzdHViIGtlcm5lbCBpbWFnZS4KCk91dCBvZiBj
dXJpb3NpdHkgLSB0aGVzZSBhcmUgYWxsIHg4Nl82NCBBdG9tcyByaWdodD8gSG93IG9sZCBhcmUg
dGhleT8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
