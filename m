Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4C18DCAC5BB
	for <grub-devel@archiver.kernel.org>; Wed,  1 Oct 2025 23:08:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v45ub-00046H-LA; Wed, 01 Oct 2025 19:07:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1v45uX-000456-2W
 for grub-devel@gnu.org; Wed, 01 Oct 2025 19:07:01 -0400
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1v45uG-000473-VX
 for grub-devel@gnu.org; Wed, 01 Oct 2025 19:06:58 -0400
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-7b97ce4fc60so174712a34.0
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 16:06:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1759359985; x=1759964785; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0bksduqZmIQW2eCmEAwpQ457wcy8MwdzGrm+mahrQoA=;
 b=J2GvWT5wCuWfAW37pPs6UpGu1DeW+O/HNaId1mUzYAzwK9e/Ua0uibMoY6Xnj1B3Q3
 BsTv/siP9ayP+U0r3tRqyz6kg+voLO9Z87iYz3jGvPlgl8JERuf/ULrma/C0mAPMTScA
 kPxxX+XePs/B31n7k1jt32mGDm1+WgSnaa7CpdBlgAJlvpiaEl+VbQ9Zpso9js1m5Mbz
 UZr8dbA4rs02SdtOBbDNIZakV07pP8E2z2PY6X6y/x/Bra3DZpVmjX7NIn1TvbT+S5GO
 l5YAWWi3IWDur475nBJc0accZPhSVaNEFlZITBC5N93dnhKTpcfqA6Kjx81rSFUdUc/Q
 ZrYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759359985; x=1759964785;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0bksduqZmIQW2eCmEAwpQ457wcy8MwdzGrm+mahrQoA=;
 b=gv/stuh9JvV9E1xGTgb30JqVTQYlj0vc/LgZyR3EoECR/OvoSP+3uLcwn1eCnFgVP+
 Dly1FacXPxFOWtHyqlp2H2LX8nQAu/+CFpBxPAMr8To61Se8p8f5XAoUQHDoe31ZIYq9
 PJTQ+KZW8NeBQ9WBu+xWrusEy/zoq3FEgr58ID9dUgNeyi1c7brNV6m4JIxz+wATdunn
 GtFlADOiY5kpVAohztMPGue2jmo1WNk8LMUDq6UqKBdiLLWhTq/iy9Qx+QUXmRlrZ/o4
 ADpVC8e9rBTjw1w+K4F1kjTV05/K1sSasOAOz0ebwRr6cMqThjNJE47IDjtnPgRtPeVn
 QmJQ==
X-Gm-Message-State: AOJu0YxxrQaVpxn9Srxn+Hpc56ExnXklvhmRxRXJSqfQRg310JHA8EjY
 YwAX1hdgFy3XO/KaryyKQslmhPFSX3uGtnamqjuXf5fGoJhjzXoJ7JqJ5Qzsm5pEcWXruf/epiR
 pb6VN2EzhbnX4V4bKX4J8ALQXkwPEZnPWXw==
X-Gm-Gg: ASbGncthjhzQNRwS/z4BE1Wc4jvIG34tXBA8y7ZgmTWZJvyivlDkTlfxHGOL/d0KivF
 yaYg4hDwt9O8OU25aHwYsOst/r40GLf1UTOXYf3raUrDIX/nETD9s0phKM6ez6uLyhiE6VhoPoS
 qYAd1EVhtuYQMdEzOL8K/uPbSzlVV+LGWoPgEiVzy5oCJKL0l7DiZGEj/k7x8LXJKD+u3h9PHZv
 OfNr92CoXE0aTw/KenHUd8XIPVBLPD0wKhnQvQueVlqVTMauVxaRaFeZGhymt0=
X-Google-Smtp-Source: AGHT+IHmTTApJMlTluUxOquCn5IK/BJa+tYsb5+VTdQUlIOwJqBWWkH6s04iVpkXUVMEWZ6f2jyM2XTVMZlkOYWbR+s=
X-Received: by 2002:a05:6830:34a0:b0:73e:7f48:e6bc with SMTP id
 46e09a7af769-7bdda088613mr2597639a34.2.1759359985247; Wed, 01 Oct 2025
 16:06:25 -0700 (PDT)
MIME-Version: 1.0
References: <20250916114900.266846-1-tzimmermann@suse.de>
In-Reply-To: <20250916114900.266846-1-tzimmermann@suse.de>
From: Neal Gompa <ngompa13@gmail.com>
Date: Wed, 1 Oct 2025 19:05:48 -0400
X-Gm-Features: AS18NWDIRsVn7bDLf4sMlY0NtuZ56uQJNP7mpcMOMBZIcOG6fqBbT5xxNn9ngq4
Message-ID: <CAEg-Je8xDxCxLBSHNYCb4HyM-dzK8r9jHFreABSr=_H1WOFbZg@mail.gmail.com>
Subject: Re: [PATCH] loader/i386/linux: Transfer EDID information to kernel
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Received-SPF: pass client-ip=2607:f8b0:4864:20::32f;
 envelope-from=ngompa13@gmail.com; helo=mail-ot1-x32f.google.com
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

T24gVHVlLCBTZXAgMTYsIDIwMjUgYXQgOTo1MOKAr0FNIFRob21hcyBaaW1tZXJtYW5uIDx0emlt
bWVybWFubkBzdXNlLmRlPiB3cm90ZToKPgo+IFRoZSBMaW51eCBrZXJuZWwncyBzdHJ1Y3QgYm9v
dHBhcmFtcyBwcm92aWRlcyBhIGZpZWxkIGF0IG9mZnNldCAweDE0MAo+IGZvciBzdG9yaW5nIGFu
IEVESUQgaGVhZGVyLiBDb3B5IHRoZSB2aWRlbyBhZGFwdGVyJ3MgZGF0YSB0byB0aGUgZmllbGQu
Cj4KPiBUaGUgZWRpZF9pbmZvIGZpZWxkIHdhcyBhZGRlZCBpbiAyMDAzIChzZWUgIltGQkRFVl0g
RURJRCBzdXBwb3J0IGZyb20KPiBPcGVuRmlybXdhcmUgb24gUFBDIHBsYXRvZm9ybXMgYW5kIGZy
b20gdGhlIEJJT1Mgb24gaW50ZWwgcGxhdGZvcm1zLiIpLAo+IGJ1dCBvbmx5IGdvdCB1c2VhYmxl
IGluIDIwMDQgKHNlZSAiW1BBVENIXSBGaXggRURJRF9JTkZPIGluIHplcm8tcGFnZSIpLgo+IFRo
ZSBib290IHByb3RvY29sIHdhcyBhdCB2ZXJzaW9uIDIuMDMgYXQgdGhhdCB0aW1lLgo+Cj4gVGhl
IGZpZWxkIHdhcyBuZXZlciB1c2VkIG11Y2gsIGJ1dCB3aXRoIHRoZSByZWNlbnQgYWRkaXRpb24g
b2YgdGhlIGVmaWRybQo+IGFuZCB2ZXNhZHJtIGRyaXZlcnMgdG8gdGhlIGtlcm5lbCwgaXQgYmVj
b21lcyBtdWNoIG1vcmUgdXNlZnVsLiBBcyB3aXRoCj4gdGhlIGluaXRpYWwgc2NyZWVuIHNldHVw
LCB0aGVzZSBkcml2ZXJzIGNhbiBtYWtlIHVzZSBvZiB0aGUgcHJvdmlkZWQKPiBFRElEIGluZm9y
bWF0aW9uIGZvciBiYXNpYyBkaXNwbGF5IG91dHB1dC4KPgo+IFNpZ25lZC1vZmYtYnk6IFRob21h
cyBaaW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPgo+IC0tLQo+ICBncnViLWNvcmUvbG9h
ZGVyL2kzODYvbGludXguYyB8IDE2ICsrKysrKysrKysrKysrKysKPiAgZ3J1Yi1jb3JlL3ZpZGVv
L3ZpZGVvLmMgICAgICAgfCAyMSArKysrKysrKysrKysrKysrKysrKysKPiAgaW5jbHVkZS9ncnVi
L3ZpZGVvLmggICAgICAgICAgfCAgMiArKwo+ICAzIGZpbGVzIGNoYW5nZWQsIDM5IGluc2VydGlv
bnMoKykKPgoKVGhpcyBwYXRjaCBzZWVtcyByZWFzb25hYmxlIHRvIG1lLgoKUmV2aWV3ZWQtYnk6
IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KCgoKLS0gCuecn+Wun+OBr+OBhOOBpOOC
guS4gOOBpO+8gS8gQWx3YXlzLCB0aGVyZSdzIG9ubHkgb25lIHRydXRoIQoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
