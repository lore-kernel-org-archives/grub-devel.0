Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2B2DEC3DA41
	for <grub-devel@archiver.kernel.org>; Thu, 11 Jul 2024 13:35:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sRtxD-0007PX-JB; Thu, 11 Jul 2024 09:35:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1sRtxB-00076V-4U
 for grub-devel@gnu.org; Thu, 11 Jul 2024 09:35:21 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1sRtx8-0003bw-C3
 for grub-devel@gnu.org; Thu, 11 Jul 2024 09:35:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1720704915;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=utb/n6c8P8zu02ugxNoEfddUItBP9+eWo+DKwDFFqEw=;
 b=JpuZ9vgsQyUyAaZjXY3nrRsxKC0rslTWS/LXOS6qzetyrWNsIYKwnZxxz9UC3oQ0ZNWbE6
 zYkU4MKolEpi+BrDQrsj4WfnJNbgvuekYHh6rz9vVDPW9ecgt6w6ohIpv9ZTOmGkNdrCMO
 AH7+69S5+r9QuYaw6YWQVPGxtMTlUUU=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-461-2-HclPtwNkOeHsS8pT9xVA-1; Thu, 11 Jul 2024 09:34:07 -0400
X-MC-Unique: 2-HclPtwNkOeHsS8pT9xVA-1
Received: by mail-lf1-f71.google.com with SMTP id
 2adb3069b0e04-52e9b943e6dso829167e87.2
 for <grub-devel@gnu.org>; Thu, 11 Jul 2024 06:34:06 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1720704845; x=1721309645;
 h=to:subject:message-id:date:user-agent:from:references:in-reply-to
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=utb/n6c8P8zu02ugxNoEfddUItBP9+eWo+DKwDFFqEw=;
 b=Q5UqECKEzzRb/+QIFe8jq8Ido4EAOB59oAi5QNsqw8N04uxejqUMDSJxyulP8J1bG6
 j7faRHmobtgFDnyYxasP31YwTgUgAPz+tNalicvY2lpHhaVMHYAruWj0bZ4hzVmsswu2
 NkponvXXb6dIBH4lb3exKQ1P5RTe3eMeFla9uOnne0v4pj4C0ylYQJ+zs7lKUjrKu/S5
 +H+F2l+FnEwetMTR1d4+gdEvWdA7PFdR5UFmw7k2m+Ne0JnOCq0JDFvj613cm4NvDilF
 +LhEe5cUD+y+FErekGe7GYrJlOyu0FZe1fIL2QEPSBojpBwsSrVwlW75+s5zKaSxjIx/
 5eEQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCX9X61ot6+6ZgVnG8/2E06agmDWfO5WePXKFdxxQ4US8F4TMs+aTRlu7phcF9SEHZZOAwhu3kiqYhbak5bM+pdazTs=
X-Gm-Message-State: AOJu0Yzv9DJw5/LENKxtljsz+a6pkXPcGZJY8nhSaqZ7RVDeJksK6ait
 /xfI67sNgqQth7vQhaUZ7oyl6lmRoqital+pdGP1frLuSbBXKkvFN1hpjIn/dPGEny/zqhGdERX
 VHycmqjKf9EIc4hnIT2/QZo6jwgfcCPlQyTE+dukc40nhtFL4EvzyBdJLRo4Rn41Q8Ze7L5AD/8
 bY5Y6fWpdOvVVjo0QwpWdv+Cvuj6lySEg=
X-Received: by 2002:a05:6512:3f18:b0:52e:a60e:3a0e with SMTP id
 2adb3069b0e04-52eb965b214mr7075919e87.0.1720704845060; 
 Thu, 11 Jul 2024 06:34:05 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEOY59qehINf1vz7I7Vg9UquIdU9TYJkNgZrziTWOGglWEjHBwG4FWbRml5PWfBYASm8LoqbrrjvSziZV9tX3U=
X-Received: by 2002:a05:6512:3f18:b0:52e:a60e:3a0e with SMTP id
 2adb3069b0e04-52eb965b214mr7075900e87.0.1720704844695; Thu, 11 Jul 2024
 06:34:04 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 11 Jul 2024 06:34:03 -0700
MIME-Version: 1.0
In-Reply-To: <CA+04=DZs3sMVm+0HOBT8GXzi6J=mvX+rkFXi6xRQhejZ4AkgVw@mail.gmail.com>
References: <CA+04=DZs3sMVm+0HOBT8GXzi6J=mvX+rkFXi6xRQhejZ4AkgVw@mail.gmail.com>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.10
Date: Thu, 11 Jul 2024 06:34:03 -0700
Message-ID: <CA+bRGFqkw-bN9YzaRht9=3e5aWc0tRvasEwoZ5mkxXBH4zbZgQ@mail.gmail.com>
Subject: Re: Idea / Feedback Request: GRUB Manual - Modules Documentation
 Improvements
To: Andrew Hamilton <adhamilt@gmail.com>, grub-devel@gnu.org
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

UXVvdGluZyBBbmRyZXcgSGFtaWx0b24gKDIwMjQtMDYtMjcgMTg6MzE6NTkpCj4gSGVsbG8sCj4K
PiBJJ20gaW50ZXJlc3RlZCBpbiBoZWxwaW5nIGV4cGFuZCB0aGUgZG9jdW1lbnRhdGlvbiBpbiB0
aGUgR1JVQiBNYW51YWwgKHNlY3Rpb24KPiAxNikgcmVnYXJkaW5nIGF2YWlsYWJsZSBtb2R1bGVz
IGFuZCBhIGRlc2NyaXB0aW9uIG9mIGVhY2guIEN1cnJlbnRseSB0aGlzCj4gc2VjdGlvbiBpcyBu
b3RlZCBhcyAiY3VycmVudGx5IGluY29tcGxldGUiIC0gSSdkIGxpa2UgdG8gZXhwYW5kIHVwb24g
dGhpcyBhbmQKPiByZW1vdmUgdGhpcyBub3RlLgoKSSBsaWtlIGl0ISBXb3VsZCBiZSBuaWNlIHRv
IGhhdmUgYXQgbGVhc3Qgc29tZSBiYXNpYyBkZXNjcmlwdGlvbiBvZiB0aGUKbW9kdWxlcy4KCj4K
PiBIVE1MIHZlcnNpb24gKGZvciAyLjEyKTogaHR0cHM6Ly93d3cuZ251Lm9yZy9zb2Z0d2FyZS9n
cnViL21hbnVhbC9ncnViLwo+IGdydWIuaHRtbCNNb2R1bGVzCj4KPiBNeSB1bmRlcnN0YW5kaW5n
IGlzIHRoaXMgY29tZXMgZnJvbSAiZ3J1Yi50ZXhpIiBpbiBHSVQgdW5kZXIgdGhlICJkb2NzIgo+
IGRpcmVjdG9yeS4KPgo+Cj4gTXkgcGxhbiB3b3VsZCBiZSB0byBkb2N1bWVudCBhbGwgdGhlIG1v
ZHVsZXMgYXZhaWxhYmxlIGluIHRoZSBHSVQgc291cmNlIGZvcgo+IEdSVUIgYW5kIGFkZCBkZXNj
cmlwdGlvbnMgc2ltaWxhciB0byB0aGUgZXhpc3RpbmcgQkxJIG1vZHVsZS4KPgo+Cj4gQW55IGZl
ZWRiYWNrIG9uIHdoZXRoZXIgdGhpcyB3b3VsZCBiZSBhIHVzZWZ1bCBhZGRpdGlvbiB0byB0aGUg
R1JVQgo+IGRvY3VtZW50YXRpb24gd291bGQgYmUgd2VsY29tZS4KPgo+IFNpbmNlcmVseSwKPiBB
bmRyZXcgSGFtaWx0b24KCi0gT2xpdmVyCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
