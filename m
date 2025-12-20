Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0C5E4E668B4
	for <grub-devel@archiver.kernel.org>; Sat, 20 Dec 2025 13:48:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWxJE-0007vc-AX; Sat, 20 Dec 2025 08:47:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWxJ9-0007sK-5G
 for grub-devel@gnu.org; Sat, 20 Dec 2025 08:47:43 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWxJ7-0005Df-QF
 for grub-devel@gnu.org; Sat, 20 Dec 2025 08:47:42 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47740 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998000AblLTNrj (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Dec 2025 14:47:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Dec 2025 14:47:38 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, sridharm@linux.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH] appendedsig: Fix grub-mkimage with an unaligned appended
 signature size
Message-ID: <20251220134738.hs4bzvjtri7byio7@tomti.i.net-space.pl>
References: <20251203143036.30898-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251203143036.30898-1-sudhakar@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gV2VkLCBEZWMgMDMsIDIwMjUgYXQgMDg6MDA6MzZQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoZSBncnViLW1raW1hZ2UgZG9lcyBub3QgYWRkIHplcm8gcGFkZGluZyB3
aGVuIGNyZWF0aW5nIGNvcmUuZWxmIHdpdGggYW4KPiBhcHBlbmRlZCBzaWduYXR1cmUgc2l6ZSB0
aGF0IGlzIG5vdCBhbGlnbmVkIHRvIGEgbXVsdGlwbGUgb2YgNCBieXRlcy4KPiBGaXJtd2FyZSBp
cyB1bmFibGUgdG8gcmVhZCB0aGUgbWFnaWMgc3RyaW5nICJ+TW9kdWxlIHNpZ25hdHVyZSBhcHBl
bmRlZH4iCj4gZnJvbSBjb3JlLmVsZi4KPgo+IFRvIGZpeCB0aGlzLCByb3VuZCBhbiBhcHBlbmRl
ZCBzaWduYXR1cmUgc2l6ZSArIGFwcGVuZGVkIHNpZ25hdHVyZSBFTEYgbm90ZQo+IHNpemUgdXAg
dG8gdGhlIG5lYXJlc3QgbXVsdGlwbGUgb2YgYSA0LWJ5dGUgYWxpZ25tZW50IGFuZCB0cnVuY2F0
ZSBpdCB0byB0aGUKPiBhcHBlbmRlZCBzaWduYXR1cmUgc2l6ZS4KPgo+IEV4YW1wbGU6Cj4gZ3J1
Yi1ta2ltYWdlIC1PIHBvd2VycGMtaWVlZTEyNzUgLW8gY29yZS5lbGYgLWQgZ3J1Yi1jb3JlIC1w
IC9ncnViMiAteCBcCj4gICBrZXJuZWwuZGVyIC0tYXBwZW5kZWQtc2lnbmF0dXJlLXNpemUgNDkw
IC4uLgo+Cj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51
eC5pYm0uY29tPgo+IC0tLQo+ICB1dGlsL2dydWItbWtpbWFnZXh4LmMgfCA4ICsrKysrKystCj4g
IDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPgo+IGRpZmYg
LS1naXQgYS91dGlsL2dydWItbWtpbWFnZXh4LmMgYi91dGlsL2dydWItbWtpbWFnZXh4LmMKPiBp
bmRleCA3ZmUyZTM1ZTYuLjA3YTgwYTM2ZCAxMDA2NDQKPiAtLS0gYS91dGlsL2dydWItbWtpbWFn
ZXh4LmMKPiArKysgYi91dGlsL2dydWItbWtpbWFnZXh4LmMKPiBAQCAtMjQ4LDcgKzI0OCwxMyBA
QCBTVUZGSVggKGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGYpIChjb25zdCBzdHJ1Y3QgZ3J1Yl9p
bnN0YWxsX2ltYWdlX3RhcmdldF9kZXNjCj4gICAgaWYgKGFwcHNpZ19zaXplKQo+ICAgICAgewo+
ICAgICAgICBwaG51bSsrOwo+IC0gICAgICBmb290ZXJfc2l6ZSArPSBBTElHTl9VUCAoc2l6ZW9m
IChzdHJ1Y3QgZ3J1Yl9hcHBlbmRlZF9zaWduYXR1cmVfbm90ZSksIDQpOwo+ICsgICAgICAvKgo+
ICsgICAgICAgKiBSb3VuZHMgYSBhcHBlbmRlZCBzaWduYXR1cmUgc2l6ZSArIGFwcGVuZGVkIHNp
Z25hdHVyZSBub3RlIHNpemUgdXAgdG8KPiArICAgICAgICogdGhlIG5lYXJlc3QgbXVsdGlwbGUg
b2YgYSA0LWJ5dGUgYWxpZ25tZW50Lgo+ICsgICAgICAgKi8KPiArICAgICAgZm9vdGVyX3NpemUg
Kz0gQUxJR05fVVAgKHNpemVvZiAoc3RydWN0IGdydWJfYXBwZW5kZWRfc2lnbmF0dXJlX25vdGUp
ICsgYXBwc2lnX3NpemUsIDQpOwo+ICsgICAgICAvKiBUcnVuY2F0aW5nIHRvIGFwcGVuZGVkIHNp
Z25hdHVyZSBzaXplLiAqLwo+ICsgICAgICBmb290ZXJfc2l6ZSAtPSBhcHBzaWdfc2l6ZTsKClNo
b3VsZCBub3QgdGhpcyBiZQoKICBmb290ZXJfc2l6ZSArPSBBTElHTl9VUCAoc2l6ZW9mIChzdHJ1
Y3QgZ3J1Yl9hcHBlbmRlZF9zaWduYXR1cmVfbm90ZSksIDQpOwogIGFwcHNpZ19zaXplICs9IEFM
SUdOX1VQIChhcHBzaWdfc2l6ZSwgNCk7Cgo/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
