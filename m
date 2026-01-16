Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97035C982F3
	for <grub-devel@archiver.kernel.org>; Fri, 16 Jan 2026 19:36:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vgpbr-0004Ey-ED; Fri, 16 Jan 2026 14:35:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1vgpbq-0004Eo-I3
 for grub-devel@gnu.org; Fri, 16 Jan 2026 14:35:50 -0500
Received: from dev.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1vgpbo-0007zp-KD
 for grub-devel@gnu.org; Fri, 16 Jan 2026 14:35:50 -0500
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 9EFB3340E30
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 19:35:44 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-b870cbd1e52so350013166b.3
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 11:35:44 -0800 (PST)
X-Gm-Message-State: AOJu0YzakmqOLTD4Bel2hj3YYa/AYZyaPPSrcay5qlovIMQDKFbw1Is9
 OVsVW8Ipm+JuiyGXf+VhnWYveAcdzNvZgAxDPaqUipQJPdxGp8WgO8ND/yyfMkdGSPxv2Ccja+z
 qQye12WYy3DJjsU2fvpWfs67jm13OfKM=
X-Received: by 2002:a17:907:7201:b0:b80:4030:1eca with SMTP id
 a640c23a62f3a-b8792d681f3mr356663266b.2.1768592141920; Fri, 16 Jan 2026
 11:35:41 -0800 (PST)
MIME-Version: 1.0
References: <aWf/kBwduwWenN+7@tomti.i.net-space.pl>
In-Reply-To: <aWf/kBwduwWenN+7@tomti.i.net-space.pl>
From: Mike Gilbert <floppym@gentoo.org>
Date: Fri, 16 Jan 2026 14:35:30 -0500
X-Gmail-Original-Message-ID: <CAJ0EP43kEQzcPu_0HRg=Hq2aMdJWZ+QAUDvwavMaViYP0L42kQ@mail.gmail.com>
X-Gm-Features: AZwV_QgmwZSPS05-xJlpDttZzaAIZXxXDfnRiJ-5N9boU3Fy73ouZk9yM_OJTNs
Message-ID: <CAJ0EP43kEQzcPu_0HRg=Hq2aMdJWZ+QAUDvwavMaViYP0L42kQ@mail.gmail.com>
Subject: Re: GRUB 2.14 released
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alexander.burmashev@oracle.com, 
 phcoder@gmail.com
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gV2VkLCBKYW4gMTQsIDIwMjYgYXQgMzo0MeKAr1BNIERhbmllbCBLaXBlciB2aWEgR3J1Yi1k
ZXZlbAo8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPgo+IEhpIGFsbCwKPgo+IEdSVUIgbWFp
bnRhaW5lcnMgYXJlIHByb3VkIHRvIGFubm91bmNlIEdSVUIgMi4xNCB0aGF0IGhhcyBiZWVuIGp1
c3QgcmVsZWFzZWQuCj4gWW91IGNhbiBmaW5kIGxpc3Qgb2YgbmV3IGZlYXR1cmVzIGFuZCBtYWpv
ciBmaXhlcyBzaW5jZSByZWxlYXNlIDIuMTIgaW4gdGhlCj4gTkVXUyBmaWxlLgo+Cj4gV2Ugd291
bGQgbGlrZSB0byB0aGFuayBhbGwgdGhlIHBlb3BsZSB3aG8gaGF2ZSBjb250cmlidXRlZCB0byB0
aGUgcHJvamVjdC4KPgo+IFRoZSB0YXJiYWxsIGlzIGF2YWlsYWJsZSBhdCBodHRwczovL2Z0cC5n
bnUub3JnL2dudS9ncnViL2dydWItMi4xNC50YXIueHoKPiBhbmQgaXRzIHNpZ25hdHVyZSBhdCBo
dHRwczovL2Z0cC5nbnUub3JnL2dudS9ncnViL2dydWItMi4xNC50YXIueHouc2lnCj4KPiBSZWxl
YXNlIGlzIHNpZ25lZCB3aXRoIHRoZSBmb2xsb3dpbmcgZmluZ2VycHJpbnQ6Cj4gICBCRTVDIDIz
MjAgOUFDRCBEQUNFIEIyMEQgIEIwQTIgOEM4MSA4OUYxIDk4OEMgMjE2Ngo+Cj4gSXQncyBhbHNv
IGF2YWlsYWJsZSBhcyBhIHNpZ25lZCBncnViLTIuMTQgdGFnIGluIG9mZmljaWFsIGdpdCByZXBv
c2l0b3J5Lgo+Cj4gSWYgeW91IGRvIG5vdCBoYXZlIHh6IHN1cHBvcnQgYWx0ZXJuYXRpdmVseSB5
b3UgbWF5IGNvbnNpZGVyIGZpbGUKPiBodHRwczovL2Z0cC5nbnUub3JnL2dudS9ncnViL2dydWIt
Mi4xNC50YXIuZ3ogYW5kIGl0cyBzaWduYXR1cmUgYXQKPiBodHRwczovL2Z0cC5nbnUub3JnL2du
dS9ncnViL2dydWItMi4xNC50YXIuZ3ouc2lnCj4KPiBJZiB5b3Ugd2FudCBhIGJpbmFyeSB2ZXJz
aW9uIGZvciBXaW5kb3dzIChpMzg2LXBjLCBpMzg2LWVmaSBhbmQgeDg2XzY0LWVmaQo+IGZsYXZv
cnMpIGl0IGlzIGF2YWlsYWJsZSB1bmRlciBodHRwczovL2Z0cC5nbnUub3JnL2dudS9ncnViL2dy
dWItMi4xNC1mb3Itd2luZG93cy56aXAKPiBhbmQgaXRzIHNpZ25hdHVyZSBhdCBodHRwczovL2Z0
cC5nbnUub3JnL2dudS9ncnViL2dydWItMi4xNC1mb3Itd2luZG93cy56aXAuc2lnCj4KPiBUaGUg
R1JVQiBkb2N1bWVudGF0aW9uIGhhcyBiZWVuIGFsc28gdXBkYXRlZCBhbmQgaXMgYXZhaWxhYmxl
IGF0Cj4gaHR0cHM6Ly93d3cuZ251Lm9yZy9zb2Z0d2FyZS9ncnViL2dydWItZG9jdW1lbnRhdGlv
bi5odG1sCgpVbmZvcnR1bmF0ZWx5LCBncnViLWluc3RhbGwgZmFpbHMgZm9yIGkzODYtcGMgd2l0
aCB0aGlzIHZlcnNpb24uIFRoaXMKaXNzdWUgd2FzIHJlcG9ydGVkIGluIGFuIGVhcmxpZXIgdGhy
ZWFkIG9uIHRoaXMgbGlzdC4KCnN1ZG8gZ3J1Yi1pbnN0YWxsIC0tYm9vdC1kaXJlY3Rvcnk9L21u
dC9nZW50b28gL2Rldi9sb29wMApJbnN0YWxsaW5nIGZvciBpMzg2LXBjIHBsYXRmb3JtLgpncnVi
LWluc3RhbGw6IGVycm9yOiBgL3Vzci9saWIvZ3J1Yi9pMzg2LXBjL2tlcm5lbC5pbWcnIGlzCm1p
c2NvbXBpbGVkOiBpdHMgc3RhcnQgYWRkcmVzcyBpcyAweDkwNzQgaW5zdGVhZCBvZiAweDkwMDA6
IGxkLmdvbGQKYnVnPy4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
