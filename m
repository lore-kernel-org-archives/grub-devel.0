Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BB04FC77B7C
	for <grub-devel@archiver.kernel.org>; Tue, 24 Jun 2025 17:28:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uU7RG-0002zU-Hl; Tue, 24 Jun 2025 13:28:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1uU7RD-0002zH-I6
 for grub-devel@gnu.org; Tue, 24 Jun 2025 13:28:03 -0400
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1uU7RB-0007m9-9T
 for grub-devel@gnu.org; Tue, 24 Jun 2025 13:28:03 -0400
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com
 [209.85.218.46])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id EF21D340FFC
 for <grub-devel@gnu.org>; Tue, 24 Jun 2025 17:27:49 +0000 (UTC)
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-ae0bc7aa21bso40931866b.2
 for <grub-devel@gnu.org>; Tue, 24 Jun 2025 10:27:49 -0700 (PDT)
X-Gm-Message-State: AOJu0YxpRqOhGOgysaJ1ZiLJLKUheIzzc5UbBOBAPVo1YUJ7iLKU+sDs
 TgVqoM+5XdIunBb6qtDl+wjwc53HpH3761Qj4siATO4ksX/EvIZpbRnrqX/RcTEllfLaM0qgyya
 06JuIeLqCDb1HnnrK2G4ks8PT541Z0x0=
X-Google-Smtp-Source: AGHT+IHsWgTKAwV++kNDZURnvAG4U2HoU77OKnI3Z5cY9Mg4I3QDC0lBoGYJhdapjfdoRIp30eQlig0EtcpCGY31gXw=
X-Received: by 2002:a17:906:9fc8:b0:ae0:3f20:68f8 with SMTP id
 a640c23a62f3a-ae0bed8f348mr10622166b.39.1750786067211; Tue, 24 Jun 2025
 10:27:47 -0700 (PDT)
MIME-Version: 1.0
References: <20250611031546.450792-1-adhamilt@gmail.com>
In-Reply-To: <20250611031546.450792-1-adhamilt@gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Tue, 24 Jun 2025 13:27:35 -0400
X-Gmail-Original-Message-ID: <CAJ0EP41QPy19E8K1b1_y5m7Mwt9C7fZQ9w-jDmMYBAq4kRwrcQ@mail.gmail.com>
X-Gm-Features: Ac12FXxw5ioFMqPqtWfe0MVBxKTpZ9Ohu0rLebvOashFaOpkMy2WpgJ_sIwokCw
Message-ID: <CAJ0EP41QPy19E8K1b1_y5m7Mwt9C7fZQ9w-jDmMYBAq4kRwrcQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] build: Fixes to Building from dist Archive
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, floppym@gentoo.org
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMTE6MTXigK9QTSBBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBGaXggc2V2ZXJhbCBpc3N1ZXMgd2l0aCBhdHRlbXB0
aW5nIHRvIGNyZWF0ZSBhbmQgYnVpbGQgZnJvbSB0aGUKPiBHUlVCICdkaXN0JyBhcmNoaXZlLgo+
Cj4gMS4gZXh0cmFfZGVwcy5sc3QgaXMgbm93IGF1dG9tYXRpY2FsbHkgZ2VuZXJhdGVkIHNvIHJl
bW92ZSB0aGlzCj4gZnJvbSB0aGUgYXJjaGl2ZSB0byBhdm9pZCBhIGRlcGVuZGVuY3kgb24gcnVu
bmluZyBtYWtlIGZpcnN0Lgo+Cj4gMi4gQWRkIGFkZGl0aW9uYWwgaGVhZGVyIGZpbGVzIHRvIHRo
ZSBkaXN0IGFyY2hpdmUuCj4KPiBUaGUgZmlyc3QgcGF0Y2ggaXMgYSByZXNlbmQgb2YgTWlrZSBH
aWxiZXJ0J3MgZnJvbToKPiBodHRwczovL21haWwuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1k
ZXZlbC8yMDI1LTAzL21zZzAwMjIzLmh0bWwKClRoYW5rcyBmb3IgZ2V0dGluZyB0aGlzIG1lcmdl
ZDsgSSBhbSBhdCBhIGxvc3MgYXMgdG8gd2h5IG15IHBhdGNoIHdhcwppZ25vcmVkIGZvciBtb250
aHMuCgpJbiB0aGUgZnV0dXJlLCBwbGVhc2UgbWFpbnRhaW4gdGhlIEF1dGhvciB3aGVuIHJlc2Vu
ZGluZyBwYXRjaGVzIGZyb20Kb3RoZXIgcGVvcGxlLgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
