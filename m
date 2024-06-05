Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C86C9C25B76
	for <grub-devel@archiver.kernel.org>; Wed,  5 Jun 2024 14:51:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sErzG-0006nG-Sg; Wed, 05 Jun 2024 10:51:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sathyanarayanan.nkuppuswamy@gmail.com>)
 id 1sEqr3-0004p6-45
 for grub-devel@gnu.org; Wed, 05 Jun 2024 09:39:06 -0400
Received: from mail-lf1-f50.google.com ([209.85.167.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sathyanarayanan.nkuppuswamy@gmail.com>)
 id 1sEqr0-0004LR-Ce
 for grub-devel@gnu.org; Wed, 05 Jun 2024 09:39:04 -0400
Received: by mail-lf1-f50.google.com with SMTP id
 2adb3069b0e04-52b93370ad0so6212254e87.2
 for <grub-devel@gnu.org>; Wed, 05 Jun 2024 06:39:01 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717594739; x=1718199539;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=3doOeSVt2MW5Vpo/iCLk13awvl3aKKDjFKv/bbCiNKw=;
 b=b1VC3R4LZwIY53NcHOKGWG0LiryAyD9R6m9V8MbbfOj54PD5nfdXNTj25ReC1GRGdn
 yotQnxDi44FOWWlxjurqFpXM5tiT2+t0L2KDpFFV6F8TarsfXto0EGwtv6+0vI5366KK
 c5bVogdAtFpdSzoogmGoTr0GC6PMp416XuAkX+46xTiyuKHqhD3RrVmYPkw6mH381r6N
 yK/MJ2x8l0MxGUj3+BoADCmHM0sovM8baEDy5bSMMowrBgUj/K9Wl4YvqpC3/Ngmq/l8
 09CDLp2UElN1PWI7lryLNmKwQd8HxdJYSdLk9NZ4el7+UpgnJnGuogDLw5UiOphnDlxt
 HHiA==
X-Gm-Message-State: AOJu0YwuhDhbLrIaOz7f+poUQZD2gkIMhtUZPWU4DaNhsPTGF941Yyas
 Tj/NWwOyjZ+ml4kHYjRBHmIbSuoyTYaaM2beon5lENNN7T5/uD/rohBPig==
X-Google-Smtp-Source: AGHT+IHz4/WB6SockbckG/KwaIJw6G3JeCUv7XMAZqmECTH2qKJ3gPpm6j8R3crgiUCegLISQlHP6Q==
X-Received: by 2002:a05:6512:b9e:b0:529:b718:8d00 with SMTP id
 2adb3069b0e04-52bab4ca25fmr3152264e87.8.1717594738645; 
 Wed, 05 Jun 2024 06:38:58 -0700 (PDT)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com.
 [209.85.208.43]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a68e84b3ee2sm555905766b.68.2024.06.05.06.38.58
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 05 Jun 2024 06:38:58 -0700 (PDT)
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-57a9a3bc083so359467a12.1
 for <grub-devel@gnu.org>; Wed, 05 Jun 2024 06:38:58 -0700 (PDT)
X-Received: by 2002:a50:ab56:0:b0:57a:9159:df05 with SMTP id
 4fb4d7f45d1cf-57a9159df5fmr1853712a12.36.1717594738354; Wed, 05 Jun 2024
 06:38:58 -0700 (PDT)
MIME-Version: 1.0
References: <20240603213622.1281778-1-hector.cao@canonical.com>
 <20240603213622.1281778-2-hector.cao@canonical.com>
In-Reply-To: <20240603213622.1281778-2-hector.cao@canonical.com>
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Date: Wed, 5 Jun 2024 06:38:47 -0700
X-Gmail-Original-Message-ID: <CAC41dw-=xJwFf9dyRz_1fZgC=E_N7H+RgAsHGKBeRX9kBaR4ug@mail.gmail.com>
Message-ID: <CAC41dw-=xJwFf9dyRz_1fZgC=E_N7H+RgAsHGKBeRX9kBaR4ug@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] Fix missing measurements on confidential computing
 enabled platform
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hector Cao <hector.cao@canonical.com>
Received-SPF: pass client-ip=209.85.167.50;
 envelope-from=sathyanarayanan.nkuppuswamy@gmail.com;
 helo=mail-lf1-f50.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.248, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 05 Jun 2024 10:51:37 -0400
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

T24gTW9uLCBKdW4gMywgMjAyNCBhdCAyOjM34oCvUE0gSGVjdG9yIENhbyA8aGVjdG9yLmNhb0Bj
YW5vbmljYWwuY29tPiB3cm90ZToKPgo+IFRoZSBtZWFzdXJlbWVudHMgZm9yIGNvbmZpZGVudGlh
bCBjb21wdXRpbmcgaGFzIGJlZW4gaW50cm9kdWNlZCBpbiB0aGUgY29tbWl0Cj4gNGM3NjU2NWI2
IChlZmkvdHBtOiBBZGQgRUZJX0NDX01FQVNVUkVNRU5UX1BST1RPQ09MIHN1cHBvcnQpLiBSZWNl
bnRseQo+IHRoaXMgcGF0Y2ggMzA3MDhkZmUzICh0cG06IERpc2FibGUgdGhlIHRwbSB2ZXJpZmll
ciBpZiB0aGUgVFBNIGRldmljZQo+IGlzIG5vdCBwcmVzZW50KSBoYXMgYmVlbiBpbnRyb2R1Y2Vk
IHRvIG9wdGltaXplIHRoZSBtZW1vcnkgdXNhZ2Ugd2hlbgo+IFRQTSBkZXZpY2UgaXMgbm90IGF2
YWlsYWJsZSBvbiB0aGUgcGxhdGZvcm0uIFRoaXMgcGF0Y2ggd2lsbCBwcmV2ZW50IHRoZQo+IHRw
bSBtb2R1bGUgdG8gYmUgbG9hZGVkIG9uIGNvbmZpZGVudGlhbCBjb21wdXRpbmcgcGxhdGZvcm0g
KGZvciBleGFtcGxlCj4gSW50ZWwgVERYKSB3aGVyZSBubyBUUE0gZGV2aWNlIGlzIGF2YWlsYWJs
ZS4KPgo+IEluIHRoaXMgcGF0Y2gsIHdlIHByb3Bvc2UgdG8gbG9hZCB0aGUgdHBtIG1vZHVsZSBm
b3IgdGhpcyB1c2UgY2FzZQo+IGJ5IGdlbmVyYWxpemluZyB0aGUgdHBtIGZlYXR1cmUgZGV0ZWN0
aW9uIGluIG9yZGVyIHRvIGNvdmVyIENDIHBsYXRmb3Jtcy4KPiBCYXNpY2FsbHksIGRvIHdlIGl0
IGJ5IGRldGVjdGluZyB0aGUgYXZhaWxhYmlsaXR5IG9mIHRoZSBFRkkgcHJvdG9jb2wKPiBFRklf
Q0NfTUVBU1VSRU1FTlRfUFJPVE9DT0wuCj4KPiBGaXhlcyBidWcgOiBodHRwczovL3NhdmFubmFo
LmdudS5vcmcvYnVncy8/NjU4MjEKPgo+IFNpZ25lZC1vZmYtYnk6IEhlY3RvciBDYW8gPGhlY3Rv
ci5jYW9AY2Fub25pY2FsLmNvbT4KPiAtLS0KCkxvb2tzIGdvb2QgdG8gbWUKClJldmlld2VkLWJ5
OiBLdXBwdXN3YW15IFNhdGh5YW5hcmF5YW5hbgo8c2F0aHlhbmFyYXlhbmFuLmt1cHB1c3dhbXlA
bGludXguaW50ZWwuY29tPgoKPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYyB8IDcgKysr
KysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYyBiL2dydWItY29yZS9jb21tYW5kcy9lZmkvdHBt
LmMKPiBpbmRleCBmMjUwYzMwZGIuLjQwODQ1YWY3YSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUv
Y29tbWFuZHMvZWZpL3RwbS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS90cG0uYwo+
IEBAIC0yOTIsNiArMjkyLDEzIEBAIGdydWJfdHBtX3ByZXNlbnQgKHZvaWQpCj4gIHsKPiAgICBn
cnViX2VmaV9oYW5kbGVfdCB0cG1faGFuZGxlOwo+ICAgIGdydWJfZWZpX3VpbnQ4X3QgcHJvdG9j
b2xfdmVyc2lvbjsKPiArICBncnViX2VmaV9jY19wcm90b2NvbF90ICpjYzsKPiArCj4gKyAgLyog
aWYgY29uZmlkZW50aWFsIGNvbXB1dGluZyBtZWFzdXJlbWVudCBwcm90b2NvbCBpcyBlbmFibGVk
Cj4gKyAgICAgd2UgY29uc2lkZXIgVFBNIGlzIHByZXNlbnQgKi8KPiArICBjYyA9IGdydWJfZWZp
X2xvY2F0ZV9wcm90b2NvbCAoJmNjX21lYXN1cmVtZW50X2d1aWQsIE5VTEwpOwo+ICsgIGlmIChj
YyAhPSBOVUxMKQo+ICsgICAgcmV0dXJuIDE7Cj4KPiAgICBpZiAoIWdydWJfdHBtX2hhbmRsZV9m
aW5kICgmdHBtX2hhbmRsZSwgJnByb3RvY29sX3ZlcnNpb24pKQo+ICAgICAgcmV0dXJuIDA7Cj4g
LS0KPiAyLjM5LjIKPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+
IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
