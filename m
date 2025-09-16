Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57996CAC599
	for <grub-devel@archiver.kernel.org>; Tue, 16 Sep 2025 12:04:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyUPS-0006Vj-R9; Tue, 16 Sep 2025 08:03:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uyUPM-0006Ti-KI
 for grub-devel@gnu.org; Tue, 16 Sep 2025 08:03:40 -0400
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uyUP9-0005kc-Tm
 for grub-devel@gnu.org; Tue, 16 Sep 2025 08:03:39 -0400
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-b0428b537e5so735445766b.3
 for <grub-devel@gnu.org>; Tue, 16 Sep 2025 05:03:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1758024199; x=1758628999; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=EcuVxx/BW5L32btaPgnG/C4xTBnoPEwen9zbRW7tm/k=;
 b=eelIwKQ5Bp2PjPW0/L70wFo3WEAUiuFD4Yur5OO+c5D9F/z6ab24ragg+8IEoxKlGt
 vkkpEEq8dfYQh2pjXDbsH4vcTX8bLnvst71cjUEFfsAqgKPpP6e1oOJfUz398NHTOqkD
 KOLFJ3bkEsINhxYT/nWFgp2LwVZCVvWY1XwCqxWPemlFAUfg+Alhb7MVq8c9v8OTNuX8
 Ir88Hg9BIAvmDj/HaEnOyPbOfiMinPVXUfWJkK9p4giao1LtPw1Il1fm80Ro6Nj/0OBA
 B3huysUK+sINbNgYC2E/xcXdtP3jy3pHGZ6E6SiFbA6N04UsykZsyaOQeN0af+oqN+Bm
 iIgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758024199; x=1758628999;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=EcuVxx/BW5L32btaPgnG/C4xTBnoPEwen9zbRW7tm/k=;
 b=p6+sgtGd7gJz3zXv8ttHirXB6KuPalgQkzvcrpU/ihPxiWNVZC7U/Dghu9u995Ki3d
 FRCq76/Wi7faraEfHZHp8JVLvkPC6J2lKsZ/7Cfq36teQcLHS7NE1LfDbNQS9ToUb+Gk
 5HLrefa+ynB4GyXayXC8EYn4yaLwwWC0l5aRV2NG+/gtC4QTNWfeaN4QhjdMAd/HG6O3
 Fa+nCKa6meWZ+Rl32SI1QJS/QSDrI0Z9OSMcoYwkQdIWipev0UDajkWLND71XRLyjBHR
 1TElWvZiOSW0P3N39dXg3Sf29IJI87Wr62hHOaL5rJ8Vzd//xQirjXCrC9wFnff7H0Il
 raSQ==
X-Gm-Message-State: AOJu0YyUx/1FLbhStk9Pjzd0bW9syGya3Y1hlorDejkADceThSe4JxZH
 wkazq5U/3iMkubNBCs3ksx9rBHifin7hErOddNmJtdr/qzQWICEQfSk+Znju6HbRDnzb+21VSdd
 uP2lRMwNw86tdU0pTCJdl1S6WtYB60R0FMSJN
X-Gm-Gg: ASbGnctXVqOTETN9IxUVLXxVEfe35PE+h8bOaFiUsX2l4PoYkmTUH1nxuyUMCDf2m43
 Izsu19IswtznCv7Gao3KcOsBYRM0XJWwN2w7zTYe2UWjWO0wOyFilZnr2v193Tx8b8zOQOjybTP
 P9/+4Ulfxiv2RD1z3Ko4hpDmhyI7HCULTY/IIcVTf4kldjS13uVpnyb3SkIYGsUgfYCKtXaCkc8
 Tdfx15erIxBBW/6wHigjTA5mDsuqSTIbD71VO0=
X-Google-Smtp-Source: AGHT+IHa/Qzo0v9aMBnEr1L3ktnoGBBVAplXA+wkTDe8aOqkysnSu3m8Penn2vxi0RUz27mmhVFEhdNwbU5Hx3NNwf8=
X-Received: by 2002:a17:907:2d26:b0:b11:c9df:7a73 with SMTP id
 a640c23a62f3a-b11c9df7eacmr699875566b.57.1758024198387; Tue, 16 Sep 2025
 05:03:18 -0700 (PDT)
MIME-Version: 1.0
References: <20250916063805.181388-1-mchang@suse.com>
In-Reply-To: <20250916063805.181388-1-mchang@suse.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Tue, 16 Sep 2025 08:02:41 -0400
X-Gm-Features: AS18NWCBwYxmoAr1hu1LBuDrlJXdmGd6dCvmk8IIQo9MlWiLyeh-7_JKWZSvPZY
Message-ID: <CAEg-Je8y8=kr5Ajs3uB3UOV+u-yOZzzEfzJgSTgEHrmTrO1wLQ@mail.gmail.com>
Subject: Re: [PATCH] getroot: Skip mount points in grub_find_device
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x629.google.com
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

T24gVHVlLCBTZXAgMTYsIDIwMjUgYXQgMjozOeKAr0FNIE1pY2hhZWwgQ2hhbmcgdmlhIEdydWIt
ZGV2ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4KPiBUaGUgZ3J1Yl9maW5kX2Rldmlj
ZSBmdW5jdGlvbiBzY2FucyBhIHN0YXJ0aW5nIGRpcmVjdG9yeSwgdHlwaWNhbGx5Cj4gL2Rldiwg
Zm9yIGRldmljZSBmaWxlcyB3aXRoIG1hdGNoaW5nIG1ham9yIGFuZCBtaW5vciBudW1iZXJzLiBE
dXJpbmcKPiB0aGlzIHByb2Nlc3MsIGl0IHJlY3Vyc2l2ZWx5IGRlc2NlbmRzIGludG8gc3ViZGly
ZWN0b3JpZXMuCj4KPiBIb3dldmVyLCB0aGlzIGNhbiBzaWduaWZpY2FudGx5IHNsb3cgZG93biB0
aGUgc2NhbiBpZiBhIHN1YmRpcmVjdG9yeSBpcwo+IGEgbW91bnQgcG9pbnQgbm90IHJlbGF0ZWQg
dG8gZGV2dG1wZnMsIGVzcGVjaWFsbHkgaWYgaXQgY29udGFpbnMgYSBsYXJnZQo+IG51bWJlciBv
ZiBmaWxlcy4KPgo+IFRoaXMgcGF0Y2ggbW9kaWZpZXMgZ3J1Yl9maW5kX2RldmljZSgpIHRvIHNr
aXAgc3ViZGlyZWN0b3JpZXMgdGhhdCBhcmUKPiBtb3VudCBwb2ludHMuIEEgbW91bnQgcG9pbnQg
aXMgZGV0ZWN0ZWQgYnkgY29tcGFyaW5nIHRoZSBzdF9kZXYgb2YgdGhlCj4gc3ViZGlyZWN0b3J5
IGFnYWluc3QgdGhhdCBvZiB0aGUgcGFyZW50IG9yIHN0YXJ0aW5nIGRpcmVjdG9yeS4gV2hpbGUK
PiB0aGlzIG1ldGhvZCBkb2VzIG5vdCBjYXRjaCBhbGwgdHlwZXMgb2YgbW91bnRzLCBmb3IgZWcg
YmluZCBtb3VudHMsIGl0Cj4gaXMgYSBwcmFjdGljYWwgc29sdXRpb24gdGhhdCBhdm9pZHMgdGhl
IG5lZWQgdG8gcGFyc2UgL3Byb2Mvc2VsZi9tb3VudHMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNo
YWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9vc2RlcC91bml4
L2dldHJvb3QuYyB8IDE0ICsrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAxNCBpbnNl
cnRpb25zKCspCj4KClRoaXMgbG9va3MgcmVhc29uYWJsZSB0byBtZS4KClJldmlld2VkLWJ5OiBO
ZWFsIEdvbXBhIDxuZ29tcGExM0BnbWFpbC5jb20+CgoKCi0tIArnnJ/lrp/jga/jgYTjgaTjgoLk
uIDjgaTvvIEvIEFsd2F5cywgdGhlcmUncyBvbmx5IG9uZSB0cnV0aCEKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
