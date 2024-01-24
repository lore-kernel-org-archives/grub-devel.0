Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04A8CC46CD2
	for <grub-devel@archiver.kernel.org>; Wed, 24 Jan 2024 05:47:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSW6B-0007ht-W8; Wed, 24 Jan 2024 00:46:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rSW66-0007hU-TD
 for grub-devel@gnu.org; Wed, 24 Jan 2024 00:46:50 -0500
Received: from mail-yb1-xb2b.google.com ([2607:f8b0:4864:20::b2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rSW65-0000mE-8c
 for grub-devel@gnu.org; Wed, 24 Jan 2024 00:46:50 -0500
Received: by mail-yb1-xb2b.google.com with SMTP id
 3f1490d57ef6-dc227feab99so4962802276.2
 for <grub-devel@gnu.org>; Tue, 23 Jan 2024 21:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706075208; x=1706680008; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tvAqLlVisBCsfkFuBu3KsuSpv3Rt+GJfLDGCneb6N/c=;
 b=HaHPGyZ0jpakBiZuPpN4XqV25WkFIJDHZB2gZzq/hKYuSSp6+lFvvMP0Q+waELM44R
 dSVrm0N9qixL+kEh9f3HIj6kfgRSaZzX4l2qC1UYBq0f2mwVdhEDJcOL8IfrxNXsnWUd
 NJ6iciDSmFuzcnoBTIs8mLjSJwPrF9ePRm2wadYFNC74FEVbX5nY42IWYLTrteg6Y5EH
 i2L7v08bIUDKPAJjK1S9SbAbtAEwoLTJuWE8yEKko0HQjLM+MAggQ3d8+c2maXF488MX
 RvrkZDBIjtwGre5vSMG05DR8WC0MV0WqKf/ByTPx1HrSmr0mEm6CNo3C+ytJ5EYtbqOA
 jp2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706075208; x=1706680008;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tvAqLlVisBCsfkFuBu3KsuSpv3Rt+GJfLDGCneb6N/c=;
 b=YJiI1dBdjW0I/D0MUZUoOkersVw3RtsPFvkt9qc+ca2bE6FcSrkqd6M3tlzHZqvFqQ
 ALRq3HGn6oF/mnp5vRAi9UJqpVcPHedXv3iSG+oSugYTg2+FtfjctjaA1F6t3VaJHP06
 TCk/OsIHqTiz6JXFVtAKcrW5/rde2qRNPh8KjUNnSlCloepGDjX8b7q+JOqqoJSKrUzH
 RwgZFwv2WpXYrWpY7/+hYOpBIEyx6+j/+TyxdSngFUGV6GQXCIqSrgfTKdc5HKiAZd0T
 Up+YnyKXM7IFw5U2pn3ZG/iSm2IrJF6dudpd5zXyHP9JxJOxefkB2hjuRw3wCajdVw2+
 P/uQ==
X-Gm-Message-State: AOJu0YycFGiFPM2lyO6uZMfB8WaNjgRc8WpG/RjV2/nO816+YaULz2VW
 UyOLfiZ93CwUA3W6OkGsFCBAIKc08pGrOZWIdCqG2UzJOyFrZ6E3VNxcnRnn13LVYvwhYWFPbcG
 NEcbqdproD0GTVozaINW3nevewNA=
X-Google-Smtp-Source: AGHT+IHHVQSsetlrRZLTmvFRb3gmUlTwgYQxUChbqp2DCirquDf6PzI397tEf/gekyv5tluAmlgMU/Hf4KkjsTspoAA=
X-Received: by 2002:a25:2f91:0:b0:dc6:b4e:d4d7 with SMTP id
 v139-20020a252f91000000b00dc60b4ed4d7mr91138ybv.113.1706075207876; Tue, 23
 Jan 2024 21:46:47 -0800 (PST)
MIME-Version: 1.0
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
 <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
 <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
 <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
In-Reply-To: <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
From: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Date: Wed, 24 Jan 2024 00:46:36 -0500
Message-ID: <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
Subject: Re: State of Argon2 support
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Patrick Steinhardt <ps@pks.im>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2b;
 envelope-from=nchatz314@gmail.com; helo=mail-yb1-xb2b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKYW4gMjQsIDIwMjQgYXQgMTI6MDXigK9BTSBOaWtvbGFvcyBDaGF0emlrb25zdGFu
dGlub3UKPG5jaGF0ejMxNEBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gT24gVHVlLCBKYW4gMjMsIDIw
MjQgYXQgMTE6NTjigK9BTSBEYW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3Rl
Ogo+ID4KPiA+IE9uIFRodSwgSmFuIDA0LCAyMDI0IGF0IDEwOjQ5OjA2QU0gLTA1MDAsIE5pa29s
YW9zIENoYXR6aWtvbnN0YW50aW5vdSB3cm90ZToKPiA+ID4gT24gTW9uLCBKYW4gMSwgMjAyNCBh
dCAyOjQ44oCvUE0gUGF0cmljayBTdGVpbmhhcmR0IDxwc0Bwa3MuaW0+IHdyb3RlOgo+ID4gPiA+
Cj4gPiA+ID4gSW5kZWVkLiBUaGVyZSBhcmUgdHdvIGRpZmZlcmVudCB3YXlzIHRvIGltcGxlbWVu
dCBBcmdvbjIgc3VwcG9ydCBpbgo+ID4gPiA+IEdSVUI6Cj4gPiA+ID4KPiA+ID4gPiAgIC0gVXNl
IHRoZSByZWZlcmVuY2UgaW1wbGVtZW50YXRpb24gb2YgQXJnb24yLgo+ID4gPiA+Cj4gPiA+ID4g
ICAtIFVwZGF0ZSBsaWJnY3J5cHQgdG8gYSBuZXdlciB2ZXJzaW9uLgo+ID4gPiA+Cj4gPiA+ID4g
UHJvYmxlbSBpcyB0aGF0IHVwZ3JhZGluZyB0aGUgYnVuZGxlZCBsaWJnY3J5cHQgbGlicmFyeSBp
cyBub3QgdHJpdmlhbAo+ID4gPiA+IGF0IGFsbC4gSSd2ZSB0cmllZCBtdWx0aXBsZSB0aW1lcywg
YW5kIGV2ZXJ5IHNpbmdsZSB0aW1lIEkgcXVpY2tseSBnYXZlCj4gPiA+ID4gdXAuIFRoZXJlJ3Mg
c2ltcGx5IHRvbyBtYW55IHRoaW5ncyB0aGF0IGhhdmUgY2hhbmdlZCwgYW5kIEdSVUIgZG9lcyBo
YXZlCj4gPiA+ID4gcXVpdGUgYSBsb3Qgb2YgcGF0Y2hlcyBvbiB0b3Agb2YgdGhlIGN1cnJlbnQg
YnVuZGxlZCB2ZXJzaW9uIG9mIHRoZQo+ID4gPiA+IGxpYnJhcnkuIFJlZ2FyZGxlc3Mgb2YgdGhh
dCBpdCB3b3VsZCBiZSB0aGUgcmlnaHQgdGhpbmcgdG8gZG8sIGJlY2F1c2UKPiA+ID4gPiBpbiB0
aGUgbG9uZyBydW4gd2UgZG8gd2FudCBhbiB1cC10by1kYXRlIHZlcnNpb24gb2YgbGliZ3JjeXB0
IHJlZ2FyZGxlc3MKPiA+ID4gPiBvZiBBcmdvbjIgc3VwcG9ydCBhbnl3YXkuCj4gPiA+Cj4gPiA+
IFRoYXQgaXMgaW50ZXJlc3RpbmchIE1heWJlIEkgY2FuIGdpdmUgaXQgYSB0cnkuCj4gPiA+Cj4g
PiA+IEl0IHNlZW1zIHRvIG1lIHRoYXQgbXkgZ2FtZSBwbGFuIGlzIHRvIGZpbmQgdGhlIHR3byB2
ZXJzaW9ucyBvZgo+ID4gPiBsaWJnY3J5cHQgKG9sZCBhbmQgbmV3KSBhbmQgcmVhZCB0aGUgTkVX
UyBmaWxlIGNhcmVmdWxseSBmb3IgaG93IHRvCj4gPiA+IG1pZ3JhdGUuCj4gPgo+ID4gSWYgeW91
IG1hbmFnZSB0byBkbyB0aGF0IGl0IHdvdWxkIGJlIHBlcmZlY3QuLi4KPiA+Cj4gPiBJZiB5b3Ug
aGF2ZSBhbnkgcXVlc3Rpb25zIG9yIG5lZWQgaGVscCBkcm9wIG1lIGEgbGluZS4KPgo+Cj4gRGVh
ciBEYW5pZWwsCj4KPiBUaGFuayB5b3UgZm9yIG9mZmVyaW5nIHlvdXIgaGVscCwgeW91IG1vdGl2
YXRlZCBtZSB0byBsb29rIGludG8gdGhpcy4KPiBJIHdvdWxkIGxpa2UgdG8gYXNrLCB3aGVyZSBp
cyB0aGUgbGliZ2NyeXB0IHNvdXJjZSBjb2RlIGJ1bmRsZWQgd2l0aAo+IGdydWIgZnJvbT8gSSBj
aGVja2VkIHRoYXQgdGhlIGZpbGVzIGFyZSBub3QgZnJvbSB0aGUgbGliZ2NyeXB0Cj4gcmVwb3Np
dG9yeSBpbiA8Z2l0Oi8vZ2l0LmdudXBnLm9yZy9saWJnY3J5cHQuZ2l0Pi4KCk9mIGNvdXJzZSBJ
IG1pc3VzZWQgbXkgb3duIHRvb2wgYnkgdXNpbmcgaXQgdW5kZXIgdGhlIHdyb25nIENXRC4gVGhp
cyB3b3JrczoKCiAgICBjZCBncnViLWNvcmUvbGliL2xpYmdjcnlwdCAmJiBmaW5kIC4gcHJpbnQw
IHwgZ2l0c2VhcmNoZGlnZXN0IC1DCi9wYXRoL3RvL2xpYmdjcnlwdF9yZXBvCgpXaXRoIHNvbWUg
ZmlkZGxpbmcgdmlhIGBnaXQgbG9nICRjb21taXQgLS1wcmV0dHk9InRmb3JtYXQ6JUggJWN0IiAt
MWAKYW5kIHNvcnRpbmcgb24gdGhlIHVuaXggdGltZXN0YW1wIEkgZ290IHRoZSBsaWJnY3J5cHQg
Y29tbWl0IDg5N2NjZDIKZnJvbSBNYXJjaCBvZiAyMDE2IC4gSSBoYXZlIGEgZGVjZW50IHN0YXJ0
aW5nIHBvaW50IG5vdy4KClJlZ2FyZHMsCk5pa29sYW9zIENoYXR6aWtvbnN0YW50aW5vdQoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
