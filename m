Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45D41C87FCB
	for <grub-devel@archiver.kernel.org>; Fri,  1 Aug 2025 07:08:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhjs8-00064h-RV; Fri, 01 Aug 2025 03:08:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mtgrubdev@hamtam.de>)
 id 1uhjd9-0007EU-JQ
 for grub-devel@gnu.org; Fri, 01 Aug 2025 02:52:41 -0400
Received: from mail.hamtam.de ([95.216.28.102])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mtgrubdev@hamtam.de>)
 id 1uhjd6-0005Mm-Rr
 for grub-devel@gnu.org; Fri, 01 Aug 2025 02:52:39 -0400
Received: from mail.hamtamvm.de (localhost [127.0.0.1])
 by mail.hamtam.de (Postfix) with ESMTP id 4btc8K4QwszgYB3
 for <grub-devel@gnu.org>; Fri,  1 Aug 2025 08:52:33 +0200 (CEST)
Authentication-Results: mail.hamtamvm.de (amavis); dkim=pass
 reason="pass (just generated, assumed good)" header.d=hamtam.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hamtam.de; h=
 content-transfer-encoding:content-type:message-id:references
 :in-reply-to:subject:to:from:date:mime-version; s=dkim; t=
 1754031152; x=1756623153; bh=SH0wgXYBhbm5sDxMsJApUR0XbxNlWKLpdbw
 ifMMJnuE=; b=H0j/tF563u1nIpQGXDnnyV476VYOn/GcdKJuVts2tD/fv5h2fTS
 dgB62u29pz7EFMOBdiWRPBFCPUAwiKetVTfa5DTxGAfF7KEj2qCsXNUmQDcTu1Et
 +7/3kxtEtoSdBr0b+urg3dS2ZcS2+TdJuLd8saClqNkNvyu99eGpSx2tvMIFhfIR
 9e92IALaGHkKWUqxk2SJCf5Fo2/SnenoodZM+pge6axZsN+t777Ds50xngpoAZ/m
 rjtijXFQpHHkJD0SwipEM5g50VcaU57jGBjhgVmOTI+hZWcYLz8CmO0X1cZoBTgp
 8pcXPaFpFYMF8PHC3Y+w1KHdYrRO4Uz0x/w==
X-Virus-Scanned: Debian amavis at mail.hamtamvm.de
Received: from mail.hamtam.de ([127.0.0.1])
 by mail.hamtamvm.de (mail.hamtamvm.de [127.0.0.1]) (amavis, port 10026)
 with ESMTP id NIXAIxttB4_f for <grub-devel@gnu.org>;
 Fri,  1 Aug 2025 08:52:32 +0200 (CEST)
Received: from www.hamtam.de (mail.hamtam.de
 [IPv6:2a01:4f9:2a:1ca3:545:12a8:12d5:45f])
 by mail.hamtam.de (Postfix) with ESMTPSA id 4btc8J2TR7zgYB2
 for <grub-devel@gnu.org>; Fri,  1 Aug 2025 08:52:32 +0200 (CEST)
MIME-Version: 1.0
Date: Fri, 01 Aug 2025 08:52:31 +0200
From: Martin Thomas <mtgrubdev@hamtam.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Status of [RFC] Add xHCI support
In-Reply-To: <CAAfJHtpn7vy7hfqxChNVj--NuE6jjr6EJP=kz1sQ_zV6_AazgA@mail.gmail.com>
References: <b24eb5f19d0b36d2594d146117166bb5@hamtam.de>
 <CAAfJHtpn7vy7hfqxChNVj--NuE6jjr6EJP=kz1sQ_zV6_AazgA@mail.gmail.com>
Message-ID: <3f0435b64a57c00633fb73c362402394@hamtam.de>
X-Sender: mtgrubdev@hamtam.de
Received-SPF: pass client-ip=95.216.28.102; envelope-from=mtgrubdev@hamtam.de;
 helo=mail.hamtam.de
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgTWF0ZSwKCnllcyBpdCBpcyBiYXNlZCBvbiB0aGUgd29yayB3aGljaCA5ZWxlbWVudCBkaWQg
YXQgYWJvdXQgNSB5ZWFycyBhZ28uCldlIGV4dGVuZGVkIHRoZSBwYXRjaGVzIGFzIHRoZSBmaXJz
dCBhcHByb2FjaCBkaWQgbm90IHdvcmsgZS5nLiB3aXRoIApVU0ItSHVicyBldGMuCgpCZXN0IHJl
Z2FyZHMKCk1hcnRpbgoKCgpBbSAyMDI1LTA3LTMxIDE3OjIyLCBzY2hyaWViIE1hdGUgS3Vrcmk6
Cj4gSGksCj4gCj4gVGhlcmUgd2FzIGFuIGV4aXN0aW5nIFhIQ0kgcGF0Y2ggc2V0IHBvc3RlZCB0
byB0aGUgbWFpbGluZyBsaXN0IHNvbWUKPiB5ZWFycyBhZ28sIGlzIHRoaXMgYmFzZWQgb24gdGhh
dD8KPiAKPiBPbiBUaHUsIEp1bCAzMSwgMjAyNSBhdCAzOjMz4oCvUE0gTWFydGluIFRob21hcyA8
bXRncnViZGV2QGhhbXRhbS5kZT4gCj4gd3JvdGU6Cj4+IAo+PiBIZWxsbyBkZWFyIEdydWIgZGV2
ZWxvcGVycywKPj4gCj4+IE15IGNvbGxlYWd1ZSBXYWxkZW1hciBjcmVhdGVkIGFuIFJGQyB0byBn
ZXQgWEhDSSBzdXBwb3J0IGludG8gdGhlCj4+IHVwc3RyZWFtIEdydWI6Cj4+IGh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI1LTA1L21zZzAwMTAyLmh0bWwK
Pj4gCj4+IEl0IHdvdWxkIGJlIG5pY2UgaWYgd2UgY291bGQgZ2V0IGEgcmVzcG9uc2UgdG8gdGhp
cyBSRkMuCj4+IFdlIGFyZSBoYXBweSB0byBtYWtlIGFueSBuZWNlc3NhcnkgYWRqdXN0bWVudHMs
IHNvIHdlIGFyZSB2ZXJ5Cj4+IGludGVyZXN0ZWQgaW4gcmVjZWl2aW5nIGEgcmVzcG9uc2UuCj4+
IAo+PiBCZXN0IHJlZ2FyZHMKPj4gCj4+IE1hcnRpbgo+PiAKPj4gCj4+IF9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+IEdydWItZGV2ZWwgbWFpbGluZyBs
aXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxA
Z251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
