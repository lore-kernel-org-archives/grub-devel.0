Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B98E5EE20B6
	for <grub-devel@archiver.kernel.org>; Sat,  7 Feb 2026 09:24:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1voeXr-0001Oe-2h; Sat, 07 Feb 2026 04:24:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1voeXp-0001OW-0J
 for grub-devel@gnu.org; Sat, 07 Feb 2026 04:24:01 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1voeXm-0007eR-IT
 for grub-devel@gnu.org; Sat, 07 Feb 2026 04:24:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
 Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
 References; bh=pF5S/WBqaWsto3IndG8isR0syXjoB3xkK9gh/QfYx9o=; t=1770456238;
 x=1771061038; b=Z3CZlp1MsmFQ/b2H2NIQK55asMWk/uHBZAlzFyLiHzMJVfJ/sGMID7FUcU+gj
 jEJBPHjgRXTLhGD3TaXM0LS0aQ4+sWwRIQrq/jb0lG9Q/ZRcbsvE+W0ttDzfPo1ASkCwJYGbiofpU
 IXwDG8V1zcQnRGtF6QrOliada9LiRbE7E5d/YUtFMZVxOUiZa7wekFTHKH5dRouWK3/V4eBTgJNee
 Hw75Wwy9SGuykmrK7xMZWUyYV5ga9MSodxMpf/807nlNm1O48317K3wuDO7Dj+yQXZBDaRx4rlThF
 TthYwpHIvNpUp1Il8KgVogYR3PmXvLdxpnFq0op0Eu9xVc8O5g==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.99) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1voeXj-000000018Ai-3JWZ; Sat, 07 Feb 2026 10:23:55 +0100
Received: from p5dc55f29.dip0.t-ipconnect.de ([93.197.95.41]
 helo=[192.168.178.61]) by inpost2.zedat.fu-berlin.de (Exim 4.99)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1voeXj-000000033La-2Sbs; Sat, 07 Feb 2026 10:23:55 +0100
Message-ID: <a18d06ae25e5fad51b6627e2c29f5babb6a7e736.camel@physik.fu-berlin.de>
Subject: Re: GRUB fails to build on 32-bit PowerPC with linker errors
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: debian-powerpc <debian-powerpc@lists.debian.org>
Date: Sat, 07 Feb 2026 10:23:55 +0100
In-Reply-To: <6c62a0d68bb1428a5aa27bdca762bf2b45c12aae.camel@physik.fu-berlin.de>
References: <6c62a0d68bb1428a5aa27bdca762bf2b45c12aae.camel@physik.fu-berlin.de>
User-Agent: Evolution 3.58.2 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 93.197.95.41
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_MED=-2.3,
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

SGksCgpPbiBTYXQsIDIwMjYtMDItMDcgYXQgMTA6MDAgKzAxMDAsIEpvaG4gUGF1bCBBZHJpYW4g
R2xhdWJpdHogd3JvdGU6Cj4gdGhpcyBpcyBwcm9iYWJseSBhIHJlc3VsdCBvZiB0aGUgY2hhbmdl
cyB3aXRoIHJlZ2FyZHMgdG8gY3J5cHRvIHN1cHBvcnQgb24gUG93ZXJQQyBbMV06Cj4gCj4gL3Vz
ci9iaW4vcG93ZXJwYy1saW51eC1nbnUtbGQuYmZkOiBhcHBlbmRlZHNpZy5tb2R1bGU6IGluIGZ1
bmN0aW9uIGBncnViX21vZF9pbml0JzoKPiAvYnVpbGQvcmVwcm9kdWNpYmxlLXBhdGgvZ3J1YjIt
Mi4xNC9vYmovZ3J1Yi1lbXUvZ3J1Yi1jb3JlLy4uLy4uLy4uL2dydWItY29yZS9jb21tYW5kcy9h
cHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jOjE2MTU6KC50ZXh0KzB4MmFkYyk6IHVuZGVmaW5lZCBy
ZWZlcmVuY2UgdG8gYGdydWJfcGtzX2dldF9rZXlzdG9yZScKPiAvdXNyL2Jpbi9wb3dlcnBjLWxp
bnV4LWdudS1sZC5iZmQ6IGFwcGVuZGVkc2lnLm1vZHVsZTogaW4gZnVuY3Rpb24gYGNyZWF0ZV9k
YnNfZnJvbV9wa3MnOgo+IC9idWlsZC9yZXByb2R1Y2libGUtcGF0aC9ncnViMi0yLjE0L29iai9n
cnViLWVtdS9ncnViLWNvcmUvLi4vLi4vLi4vZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2ln
L2FwcGVuZGVkc2lnLmM6MTQwMDooLnRleHQrMHgyYzY0KTogdW5kZWZpbmVkIHJlZmVyZW5jZSB0
byBgZ3J1Yl9wa3NfZnJlZV9kYXRhJwo+IGNvbGxlY3QyOiBlcnJvcjogbGQgcmV0dXJuZWQgMSBl
eGl0IHN0YXR1cwo+IAo+IE15IGd1ZXNzIGlzIHRoYXQgdGhlcmUgbmVlZHMgdG8gYmUgYW4gYWRk
aXRpb25hbCBndWFyZCBmb3IgMzItYml0IHRhcmdldHMgb24gUG93ZXJQQy4KPiAKPiBJJ2xsIGxv
b2sgaW50byBiaXNlY3RpbmcgdGhpcy4KCk9LLCB0aGlzIHNlZW1zIHRvIGJlIGEgcHJvYmxlbSBz
cGVjaWZpYyB0byB0aGUgRGViaWFuIHBhY2thZ2UuIEJ1aWxkaW5nIEdSVUIgZnJvbSBnaXQKd29y
a3MgZmluZS4KCkFkcmlhbgoKLS0gCiAuJydgLiAgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0ego6
IDonIDogIERlYmlhbiBEZXZlbG9wZXIKYC4gYCcgICBQaHlzaWNpc3QKICBgLSAgICBHUEc6IDYy
RkYgOEE3NSA4NEUwIDI5NTYgOTU0NiAgMDAwNiA3NDI2IDNCMzcgRjVCNSBGOTEzCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
