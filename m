Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A23DC369B2
	for <grub-devel@archiver.kernel.org>; Thu, 17 Apr 2025 11:38:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5NZ7-0004tW-M2; Thu, 17 Apr 2025 07:37:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1u5NZ5-0004oi-4H
 for grub-devel@gnu.org; Thu, 17 Apr 2025 07:37:55 -0400
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1u5NZ3-00039U-8r
 for grub-devel@gnu.org; Thu, 17 Apr 2025 07:37:54 -0400
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-5efe8d9ebdfso1320012a12.3
 for <grub-devel@gnu.org>; Thu, 17 Apr 2025 04:37:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744889870; x=1745494670; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=NrbKBz1ibhF7dH9O/Mn+dEr/fYURnY4ae600FeM3PSg=;
 b=Uw+VB2QfmJT5EDudLCbn91iz8StGlPMv2L9Gf5cNbaZ4qzPtKDV29pIurKvrXifwcS
 9Gc2kAC3npkS1Q5+eyFVbm3CVhsx7/50iUSbagG/OLdB2pF4gjeeHEgkDQFgJS7Kqe1h
 TvTqxAHBAF0iwqoZ5fNipWVDktliRXwOxEsxwjteZUHCNTCSawQNp2OISBzQ5pVGKFAn
 826JAWdd7sD5nRpVi5SckvvBsqzoNBRCOWwtu6flpgG7GzO85vSARZEwTSL52znCu0wn
 agcK9G+wsWDFI7lybj5+ehWK4dZ+eLKMtPTnTIfGLzNA+sNDjTnM/xPtAtTk/UN2yNpy
 3t0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744889870; x=1745494670;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=NrbKBz1ibhF7dH9O/Mn+dEr/fYURnY4ae600FeM3PSg=;
 b=mb+9HAK1ao3dl8JgirZ0Lb58R8bbvd6fMI50Bj5JWbXn7mvLGpzQzm53U/691dA9lt
 1tpFn05uHZZtQVpU4uR0h1AJ0zv4XKV7Iysra4QddGnJKEOQ/OeVfU1vb/Csxof90vAR
 +bQNFWJ5r9jL31W+VP6+pP78ntfeJbEpV1/64eh12iWhHrbgbPfnByYpELHGbWaoUdUc
 /i664ZrlQYfvbC5QrXqlSGbMjqT+nn9VwgDTDcK4h/ii4qK40nhbfzcShNH3Jlj78BV8
 bKmPOmQFcggicyuNuxHToqSrRhGOS+gXp2gShL5xZnMf5eVKZY+Nb1XnR1jcZMeEmOR+
 AOIA==
X-Gm-Message-State: AOJu0YzqiSFeAfWQYY/DpNrPCqkwAxe5YOaQcdn+txCLvyk2l4+rMru6
 +/UMxKAKraUiIJNcHTAlXzK75zSJ+XwwcHYtDQnXlonw3kNYpZn7t8Yaoh8vj0mV7QJ/MzCTX6B
 5ARZxRe7FVZbQ2B8O1XYvKz5zILjc1yvYjMU=
X-Gm-Gg: ASbGncuf8GEGR5VyeoSOn0hrRtoYK6hkI0+WEoZi25z2BYJN4EFpJHXtqAszE1wElyS
 mRXc7kERECimqIdC41UKyq5on9H7A7hWa5chPhkMIN+QyusF8iZq25U9HDtBkxEVb82KWJCpLgj
 HcMn/XWFpbMCRclVu3qtuG9w==
X-Google-Smtp-Source: AGHT+IFADXzRo/rqX6Bq1gZzwTQ5Jjz+KsSAQFdHwhwprvhN8rJX8t9IOcDW12lLcaZm0RhNVId4i8esvbbmL9GBj8k=
X-Received: by 2002:a17:906:d542:b0:ac2:49b1:166f with SMTP id
 a640c23a62f3a-acb42c73957mr481518766b.52.1744889870296; Thu, 17 Apr 2025
 04:37:50 -0700 (PDT)
MIME-Version: 1.0
References: <20250412035311.3067657-1-alec.r.brown@oracle.com>
In-Reply-To: <20250412035311.3067657-1-alec.r.brown@oracle.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Thu, 17 Apr 2025 07:37:13 -0400
X-Gm-Features: ATxdqUHNtq4flhadfh_GmAZDMN20i8DSFjT4YNozQypznHi3J4zgsdE2ROk07jo
Message-ID: <CAEg-Je_g_mN-g=a5rWN5uNcPZRmne-o_HMC95ey4rAhdfKBhRg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Add commands to load BLS and UKI files
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, christopher.obbard@linaro.org, 
 daniel.kiper@oracle.com, jan.setjeeilers@oracle.com, mate.kukri@canonical.com, 
 pjones@redhat.com, ross.philipson@oracle.com, 93sam@debian.org, 
 phcoder@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=ngompa13@gmail.com; helo=mail-ed1-x52a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBcHIgMTEsIDIwMjUgYXQgMTE6NTXigK9QTSBBbGVjIEJyb3duIHZpYSBHcnViLWRl
dmVsCjxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+Cj4gdjM6Cj4gIC0gQWRkZWQgLS1lbmFi
bGUtZmFsbGJhY2sgb3B0aW9uIHRvIGNoZWNrIHRoZSBkZWZhdWx0IGRpcmVjdG9yeSBpZiB0aGUg
LS1wYXRoCj4gICAgb3B0aW9uIGlzbid0IGFibGUgdG8gZmluZCBlbnRyaWVzLgo+ICAtIEFkZGVk
IHRoZSBmdW5jdGlvbiBibHN1a2lfc2V0X2ZpbmRfZW50cnlfaW5mbygpIHRvIGhlbHAgc2V0IHRo
ZSBwYXRoIGFuZAo+ICAgIGRldmljZSBvZiBCTFMgYW5kIFVLSSBlbnRyaWVzLgo+ICAtIFJlbW92
ZWQgZ3J1Yl9zdHJjaHIgdXNlcyBpbiB1a2lfcmVhZF9vc3JlbCgpLgo+ICAtIENvbnZlcnRlZCB0
aGUgc3RhdGljIHZhcmlhYmxlICJjbWRfdHlwZSIgaW50byBhIHBhcmFtZXRlciBhbmQgYWRkZWQg
ZW51bXMuCj4gIC0gRml4ZWQgaW1wcm9wZXIgaGFuZGxpbmcgb2YgdGhlIG91dHB1dCBvZgo+ICAg
IGdydWJfbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2ZV90b19pdHNfcm9vdCgpLgo+Cj4gVGhpcyBw
YXRjaCBzZXQgaXMgaW50cm9kdWNpbmcgQm9vdExvYWRlclNwZWMgc3VwcG9ydCB0byB1cHN0cmVh
bSBHUlVCIGZyb20KPiBGZWRvcmEgR1JVQi4gSSd2ZSBhbHNvIGFkZGVkIGEgdWtpIGNvbW1hbmQg
dG8gbG9hZCBVbmlmaWVkIEtlcm5lbCBJbWFnZXMgc2luY2UKPiBpdCBzaGFyZXMgc2ltaWxhciBj
b2RlIHRvIGxvYWRpbmcgQkxTIGNvbmZpZyBmaWxlcy4KPgo+IEFsZWMgQnJvd24KPgo+IEFsZWMg
QnJvd24gKDEpOgo+ICAgICAgIGJsc3VraTogQWRkIHVraSBjb21tYW5kIHRvIGxvYWQgVW5pZmll
ZCBLZXJuZWwgSW1hZ2UgZW50cmllcwo+Cj4gUGV0ZXIgSm9uZXMgKDEpOgo+ICAgICAgIGJsc3Vr
aTogQWRkIGJsc2NmZyBjb21tYW5kIHRvIHBhcnNlIEJvb3QgTG9hZGVyIFNwZWNpZmljYXRpb24g
c25pcHBldHMKPgo+IFJvYmJpZSBIYXJ3b29kICgxKToKPiAgICAgICBibHN1a2k6IENoZWNrIGZv
ciBtb3VudGVkIC9ib290IGluIGVtdQo+CgpJIG5vdGljZWQgaW4geW91ciBwYXRjaCBzZXQgdGhh
dCB5b3UgaGF2ZW4ndCBkb25lIHRoZSByZXF1aXJlZCAiRnJvbToiCm92ZXJyaWRlcyB0byBtYWlu
dGFpbiBhdXRob3JzaGlwIHdoZW4gdGhlc2UgYXJlIGFwcGxpZWQgdG8gZ2l0LiBDb3VsZAp5b3Ug
Zml4IHRoYXQgdXA/IEFsc28gd2l0aCBwYXRjaGVzIHdpdGggbXVsdGlwbGUgc2Vjb25kYXJ5IGF1
dGhvcnMgb3IKaWYgeW91J3ZlIGRvbmUgc3Vic3RhbnRpYWwgY2xlYW51cCwgY291bGQgeW91IHBs
ZWFzZSBhZGQgdGhlCmFwcHJvcHJpYXRlICJDby1hdXRob3JlZC1ieToiIHN0YW56YXM/CgoKCi0t
IArnnJ/lrp/jga/jgYTjgaTjgoLkuIDjgaTvvIEvIEFsd2F5cywgdGhlcmUncyBvbmx5IG9uZSB0
cnV0aCEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
