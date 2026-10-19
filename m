Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE42606AAC0
	for <grub-devel@archiver.kernel.org>; Mon, 19 Oct 2026 15:54:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xIpgI-0007UK-CW; Mon, 19 Oct 2026 11:53:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1xIpgG-0007U1-8y
 for grub-devel@gnu.org; Mon, 19 Oct 2026 11:53:44 -0400
Received: from dev.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1xIpgD-0006NA-6e
 for grub-devel@gnu.org; Mon, 19 Oct 2026 11:53:44 -0400
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com
 [209.85.218.47])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 14142342205
 for <grub-devel@gnu.org>; Mon, 19 Oct 2026 15:53:28 +0000 (UTC)
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c4301e334ceso88383066b.1
 for <grub-devel@gnu.org>; Mon, 19 Oct 2026 08:53:28 -0700 (PDT)
X-Gm-Message-State: AFq9FYI7DlvX7hiNaGUsyILV/fPH4yYvit+roTir2L/6JLKSkFcJS2uZ
 l7/G6ZynQXv1U2Yg89dnZkfMCT/vtM3nRBwwLLuz9U6FbTtkMk02L+M1mIlNGengrrvmBvXCnZy
 K8arwxlrW1ws8V9b8H2CdWey37+bV4r4=
X-Received: by 2002:a17:906:dc92:b0:c44:14d:d95d with SMTP id
 a640c23a62f3a-c44014ddaeemr290042066b.23.1792425205164; Mon, 19 Oct 2026
 08:53:25 -0700 (PDT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <atTmH9-F9k0DnvLc@end>
In-Reply-To: <atTmH9-F9k0DnvLc@end>
From: Mike Gilbert <floppym@gentoo.org>
Date: Mon, 19 Oct 2026 11:53:13 -0400
X-Gmail-Original-Message-ID: <CAJ0EP41+ptaCxdExs9tq290627jn0zWxL+WkXjs0P1hxedYz2A@mail.gmail.com>
X-Gm-Features: AclHuK_aIOxImPBRLfmygcVmk7JtZ_rU5IeloLIZ4r77hjIEc32sfaT6O5uSP6k
Message-ID: <CAJ0EP41+ptaCxdExs9tq290627jn0zWxL+WkXjs0P1hxedYz2A@mail.gmail.com>
Subject: Re: [PATCH] Fix getroot.c build on GNU/Hurd
To: The development of GNU GRUB <grub-devel@gnu.org>,
 samuel.thibault@ens-lyon.org
Cc: bug-hurd@gnu.org
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_IN_DNSWL_BLOCKED,RCVD_IN_ZEN_BLOCKED_OPENDNS,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBPY3QgMTgsIDIwMjYgYXQgMTE6MzDigK9BTSBTYW11ZWwgVGhpYmF1bHQKPHNhbXVl
bC50aGliYXVsdEBlbnMtbHlvbi5vcmc+IHdyb3RlOgo+Cj4gb3NfZGV2IGlzIGEgY29uc3QgY2hh
ciAqLCBhbmQgd2l0aCByZWNlbnQgZ2xpYmMgdGhlIHF1YWxpZmllciBnZXRzCj4gcHJvcGFnYXRl
ZCB0aHJvdWdoIHN0cnJjaHIgYmVsb3csIHNvIHAgbmVlZHMgdG8gYmUgcXVhbGlmaWVkIGNvbnN0
IGFzCj4gd2VsbC4KPgo+IFNpZ25lZC1vZmYtYnk6IFNhbXVlbCBUaGliYXVsdCA8c2FtdWVsLnRo
aWJhdWx0QGVucy1seW9uLm9yZz4KPgo+IGRpZmYgLS1naXQgYS91dGlsL2dldHJvb3QuYyBiL3V0
aWwvZ2V0cm9vdC5jCj4gaW5kZXggNzVhN2Q1ZjIxLi4wNWEyNDE0ZmUgMTAwNjQ0Cj4gLS0tIGEv
dXRpbC9nZXRyb290LmMKPiArKysgYi91dGlsL2dldHJvb3QuYwo+IEBAIC0zNTEsNyArMzUxLDcg
QEAgZ3J1Yl91dGlsX2Jpb3NkaXNrX2dldF9ncnViX2RldiAoY29uc3QgY2hhciAqb3NfZGV2KQo+
ICAgICAgICovCj4gICAgICBpZiAoY3R4LnN0YXJ0ID09IChncnViX2Rpc2tfYWRkcl90KSAtMSkK
PiAgICAgICAgewo+IC0gICAgICAgY2hhciAqcDsKPiArICAgICAgIGNvbnN0IGNoYXIgKnA7Cj4g
ICAgICAgICBjaGFyICpkcmk7Cj4KPiAgICAgICAgIGRyaSA9IG1ha2VfZGV2aWNlX25hbWUgKGRy
aXZlKTsKPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Cj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpHUlVCIGRldmVsb3Bt
ZW50IGhhcyBtb3ZlZCB0byBmcmVlZGVza3RvcC5vcmcuIFBsZWFzZSBzdWJtaXQgcGF0Y2hlcyB0
aGVyZS4KCmh0dHBzOi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9nbnUtZ3J1Yi9ncnViLwoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
