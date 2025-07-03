Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49D88C77B7C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Jul 2025 06:33:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXDVE-0000ta-6b; Thu, 03 Jul 2025 02:33:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1uXDV7-0000tL-2d
 for grub-devel@gnu.org; Thu, 03 Jul 2025 02:32:54 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1uXDV2-00076d-Sa
 for grub-devel@gnu.org; Thu, 03 Jul 2025 02:32:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
 :Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+in5lDOUuM+Vft8Y5ujYutWnwe08xtlV80tYnS/GE3o=; t=1751524368; x=1752129168; 
 b=egiXJSa6/It44GWPD/vL7PCe2ue0a0bfOy+WLU2wwrq3j8RmTJlt12Krecgs2PEtpE8kBa4uV9X
 jb3m9MidQ0W6VhnubhT0ocsJ5iiY4B4pvMnkjs/5Y/tz0mii40tRnfrY0rObQqksyp4tPOj0Uog7r
 qJRSTXq4GNuB39skvV0PdTfY01LJkTlaFKFnBPWRypNfJ4dDTUKDeWEzdoFTSwpFDkrBBnutzWOJT
 uRWoUDiLD/AOFOaGto9YXk1CFZBB59u1/9GybnH8fJC14YZokgkfHcHIX9avUQd+GvSJ+3fABFxJ5
 ROnMuXm8MPH8wwRKhyGIl3gMQE6gTZzop7SQ==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.98) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1uXDUv-00000000mQw-1ZJq; Thu, 03 Jul 2025 08:32:41 +0200
Received: from p57bd96d0.dip0.t-ipconnect.de ([87.189.150.208]
 helo=[192.168.178.61]) by inpost2.zedat.fu-berlin.de (Exim 4.98)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1uXDUv-00000000iRJ-0eyI; Thu, 03 Jul 2025 08:32:41 +0200
Message-ID: <841434c8abd6b45226a822a871722e37b83b6320.camel@physik.fu-berlin.de>
Subject: Re: Suggestion
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Brian Goodwin <bgoodwin423@yahoo.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Date: Thu, 03 Jul 2025 08:32:40 +0200
In-Reply-To: <1357026734.2146730.1751514908956@mail.yahoo.com>
References: <1357026734.2146730.1751514908956.ref@mail.yahoo.com>
 <1357026734.2146730.1751514908956@mail.yahoo.com>
User-Agent: Evolution 3.56.2 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.150.208
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.237, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

SGVsbG8gQnJpYW4sCgpPbiBUaHUsIDIwMjUtMDctMDMgYXQgMDM6NTUgKzAwMDAsIEJyaWFuIEdv
b2R3aW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gTXkgbmFtZSBpcyBCcmlhbiBHb29kd2luLiBJ
J3ZlIGJlZW4gdXNpbmcgdGhlIEdSVUIgYm9vdGxvYWRlciBmb3IgYQo+IGxvbmcgdGltZSBhbmQg
d291bGQgbGlrZSB0byBtYWtlIGEgc3VnZ2VzdGlvbi4KPiAKPiBCb290bG9hZGVycyBmb3IgYSBs
b3Qgb2Ygb3RoZXIgc3lzdGVtcyBoYXZlIHRoZSBhYmlsaXR5IHRvIHNodXQgZG93bi9yZWJvb3QK
PiB0aGUgZGV2aWNlIGJ5IHNpbXBseSBzZWxlY3RpbmcgYW4gb3B0aW9uIHdpdGhpbiB0aGUgbWVu
dS4gRm9yIGV4YW1wbGUsIHRoZQo+ICJUdXJuIG9mZiB0aGlzIFBDIiBidXR0b24gY2FuIGJlIHVz
ZWQgdG8gc2h1dCBkb3duIHRoZSBkZXZpY2UgaW4gdGhlIG1vZGVybgo+IGJvb3QgbWVudSBmb3Ig
V2luZG93cy4KCkdSVUIgaXMgc3VwcG9ydGVkIG9uIGEgbGFyZ2UgdmFyaWV0eSBvZiBwbGF0Zm9y
bXMgYW5kIGltcGxlbWVudGluZyBzdWNoIGZlYXR1cmUKd291bGQgb25seSBtYWtlIHNlbnNlIGlm
IGl0IGNvdWxkIGJlIG1hZGUgYXZhaWxhYmxlIG9uIGFsbCBvZiB0aGVzZSBwbGF0Zm9ybXMgYW5k
Cm5vdCBqdXN0IHg4Nl82NC4KCkknbSBub3Qgc3VyZSB0aGF0IHRoaXMgaXMgZmVhc2libGUuCgpB
ZHJpYW4KCi0tIAogLicnYC4gIEpvaG4gUGF1bCBBZHJpYW4gR2xhdWJpdHoKOiA6JyA6ICBEZWJp
YW4gRGV2ZWxvcGVyCmAuIGAnICAgUGh5c2ljaXN0CiAgYC0gICAgR1BHOiA2MkZGIDhBNzUgODRF
MCAyOTU2IDk1NDYgIDAwMDYgNzQyNiAzQjM3IEY1QjUgRjkxMwoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
