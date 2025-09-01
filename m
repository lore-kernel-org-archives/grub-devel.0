Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6362DCA1000
	for <grub-devel@archiver.kernel.org>; Mon,  1 Sep 2025 04:37:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uswHV-0003ZS-90; Mon, 01 Sep 2025 00:36:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <sl.lmysyibyhaytinrrgmzdelbage4teobtgmzf2.hdc4vy72cbq7i@slmail.me>)
 id 1usujo-00028D-AG
 for grub-devel@gnu.org; Sun, 31 Aug 2025 22:57:45 -0400
Received: from mail-200165.simplelogin.co ([176.119.200.165])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <sl.lmysyibyhaytinrrgmzdelbage4teobtgmzf2.hdc4vy72cbq7i@slmail.me>)
 id 1usujm-0008Mk-70
 for grub-devel@gnu.org; Sun, 31 Aug 2025 22:57:44 -0400
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1756695144;
 cv=none;
 b=f4ce57CfRZXbDvQwsasJz1uMYYp1xI95sk4VT7v/9rGTLHLwRhSzW9mrcUMtfO551kUBh11S1u2tVZ/PaA+zU+mY4DZSrlv+ARfyEe7to/MF9bzT9jXl2DGmU85qz4JK3Z6uT7DtdJMjvr2+LM5c6ZOaMTNGI2xZ5sqW9BCIhigen4XvOGYMOJANDOdMSFB1i62k7dwkbVD/E1x7yGUYakgojcHiuM8iZvOMjdhTxQMXLsqsZ8LsA8+IRmovrwa/8vR34iCLYR6blUIRVSNTtLj1y5ov4QIOm/WUl/+RypZqW1RM0Sg2dYoMECvxVxyLUPHKFS2ZOT/e370bLM46Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
 t=1756695144; c=relaxed/simple;
 bh=RTnKQtxfyieQGl05IXk9lnbx/hUAbCpF94AjU9VZZ6s=;
 h=Date:In-Reply-To:Subject:From:To:Cc:References;
 b=LQVE3mE0/gRn3AJqyffQ3CxEVzWca2xmpnm4I6FxI46yFokY9knNr+hZicKsNqQf6KRNCOJy1EY8HiDBlQMb5zjRdkXp6A1lNq8IJwBOjQG2PQ1ypX+IXK9TpFvpblnkvik0NpPCzJ3KX9jHFOc33Nz0jOimfVBJ0dA4X1a+KDn6G+ASOLFkG5JZ7meGlowYLwvYBQNA44OIUIyIbV5C+YflDgVkWbkwLuknbtu5zPQ0aLgJp/+5rzU1jMhcgGFnWOXCXryvUHYCYL0LjMebAw5KSB28OxM3Nh3S7ZpoiMYViOU87OjH37Ulq7EBPGpkui0akzMBMQO7aEVqrTxz5g==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=slmail.me; s=dkim;
 t=1756695144;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RTnKQtxfyieQGl05IXk9lnbx/hUAbCpF94AjU9VZZ6s=;
 b=SeTagtWofcwTQxWs3rLZAzQFE1wmZKaeh1/jwWKcX8UGIsgZMXiV9xoM9w6emxi29HvZ4g
 I7xpt475Qbfcsa8NAIFh/QYby2WsXpKDaX8D80vUoNOma8WQE2/P1a/sVeV75myJwoIJt6
 hc6tMiUKUsls9x8MDNOx5OoObldgNHU=
Date: Mon, 1 Sep 2025 04:52:22 +0200 (CEST)
In-Reply-To: <foucnxlmxuapl3qqsta7sgw4fwkaks5s3eneexgzi372ye6pr7@664h2wvehgcz>
Subject: Re: [RFC PATCH 0/6] Enable libgcrypt HW Acceleration
MIME-Version: 1.0
To: Gary Lin <glin@suse.com>
Message-ID: <175669514408.6.1309842707561985995.881461322@slmail.me>
References: <175669094081.6.5837292314537779548.881415305@slmail.me>
 <foucnxlmxuapl3qqsta7sgw4fwkaks5s3eneexgzi372ye6pr7@664h2wvehgcz>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 881461322
X-SimpleLogin-Want-Signing: yes
Received-SPF: pass client-ip=176.119.200.165;
 envelope-from=sl.lmysyibyhaytinrrgmzdelbage4teobtgmzf2.hdc4vy72cbq7i@slmail.me;
 helo=mail-200165.simplelogin.co
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 01 Sep 2025 00:36:35 -0400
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
From: upcountry_ahead800--- via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: upcountry_ahead800@slmail.me, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2VwIDEsIDIwMjUsIDAyOjI4IGJ5IGdsaW5Ac3VzZS5jb206Cgo+IE9uIE1vbiwgU2VwIDAxLCAy
MDI1IGF0IDAzOjQyOjE5QU0gKzAyMDAsIHVwY291bnRyeV9haGVhZDgwMEBzbG1haWwubWUgd3Jv
dGU6Cj4KPj4KPj4gSGksCj4+Cj4+ID4gR2l0IHJlcG86Cj4+ID4gaHR0cHM6Ly9naXRodWIuY29t
L2xjcC9ncnViMi90cmVlL2xpYmdjcnlwdC0xLjExLjAtYXJnb24yLWh3LWFjY2VsLXVwc3RyZWFt
Cj4+ID7CoAo+PiA+IFRoaXMgcGF0Y2hzZXQgaXMgYmFzZWQgb24gVmxhZGltaXIncyBsaWJnY3J5
cHQgMS4xMS4wIHBhdGNoZXMuCj4+ID7CoAo+PiA+IFdpdGggdGhlIG5ld2VyIGxpYmdjcnlwdCBj
b2RlLCBpdCdzIHBvc3NpYmxlIHRvIGRyb3AgdGhlIGhhcmR3YXJlCj4+ID4gYWNjZWxlcmF0aW9u
IGNvZGUgaW50byBsaWJnY3J5cHQtZ3J1Yi4gSSBtYW5hZ2VkIHRvIGJ1aWxkIHRoZSBzaGEyNTYg
YW5kCj4+ID4gYmxha2UyIG1vZHVsZXMgd2l0aCB0aGUgYXZhaWxhYmxlIG9wdGltaXphdGlvbiBj
b2RlIGZvciBncnViLWVtdSwgYW5kCj4+ID4gdGhlIHJlc3VsdCBsb29rcyBwcm9taXNpbmcuIEZv
ciBhIDIwTUIgTFVLUzIgYmxvY2sgd2l0aCBwYmtkZjIgKHNoYTI1NiksCj4+ID4gdGhlIG9yaWdp
bmFsIGRlY3J5cHRpb24gdGltZSBpcyAxMH4xMSBzZWNvbmRzLiBXaXRoIGludGVsIHNoYWV4dCwg
aXQKPj4gPiBiZWNvbWVzIDN+NCBzZWNvbmRzLgo+PiA+wqAKPj4gPiBJIGFsc28gaGF2ZSBhIHRl
bnRhdGl2ZSBpbXBsZW1lbnRhdGlvbiBmb3IgQXJnb24yLiBXaXRoIEFWWDIgc3VwcG9ydCwKPj4g
PiB0aGUgZGVjcnlwdGlvbiB0aW1lIGlzIGRvd24gZnJvbSAyNiBzZWNvbmRzIHRvIDIwIHNlY29u
ZHMuCj4+Cj4+IFRoaXMgaXMgcmVhbGx5IHVzZWZ1bCEgSSB3YXMgYWJsZSB0byBnZXQgdGhlIGRl
Y3J5cHRpb24gdGltZSBmcm9tIDE3IHMgdG8gOSBzIGZvciBteSBjYXNlIGFmdGVyIGNoZXJyeS1w
aWNraW5nIHRoaXMgcGF0Y2ggc2VyaWVzIG9udG/CoGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNo
aXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI1LTA4L21zZzAwMjI2Lmh0bWwuCj4+Cj4gVGhhbmtzIGZv
ciB0ZXN0aW5nIHRoZSBwYXRjaC4gU2luY2UgeW91IG1lbnRpb25lZCBTSEE1MTIgYmVsb3csIHlv
dQo+IGFyZSBsaWtlbHkgdXNpbmcgUEJLREYyLiBUaGUgQXJnb24yIHBhdGNoZXMgYXJlIG5vdCBu
ZWNlc3NhcnkgaW4geW91ciB1c2UKPiBjYXNlLgo+IFsuLi5dPiBPbiB0aGUgb3RoZXIgaGFuZCwg
eW91IGNvdWxkIGFsc28gdHJ5IG15IFBCS0RGMiBvcHRpbWl6YXRpb24gcGF0Y2hlczoKPiBodHRw
czovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNS0wOC9tc2cwMDA4
MC5odG1sCj4KCkFoLCBJIHNob3VsZCBjbGFyaWZ5IHRoYXQgbXkgcGFydGl0aW9uIGlzIGFjdHVh
bGx5IEFyZ29uMiwgYnV0IEkgZXhwbGljaXRseSBzZXQgdGhlIGhhc2ggdG8gU0hBNTEyIGluc3Rl
YWQgb2YgdGhlIGRlZmF1bHQgb2YgU0hBMjU2IHNpbmNlIFNIQTUxMiBpcyBfYWxsZWdlZGx5XyBm
YXN0ZXIgdG8gY29tcHV0ZSAoaHR0cHM6Ly9jcnlwdG8uc3RhY2tleGNoYW5nZS5jb20vcXVlc3Rp
b25zLzI2MzM2L3NoYS01MTItZmFzdGVyLXRoYW4tc2hhLTI1NikgYW5kIEkganVzdCBsaWtlIFNI
QTUxMi7CoApJJ20gbW9yZSB0aGFuIGhhcHB5IHRvIGFkZCBhIG5ldyBQQktERjIga2V5c2xvdCB0
byBteSBwYXJ0aXRpb24gYW5kIGJlbmNobWFyayB0aGF0IHBhdGNoc2V0IHRob3VnaCB3aGVuIEkn
bSBub3QgdG9vIGJ1c3kgdGhvdWdoLCBidXQgc2luY2UgaXQgd29uJ3QgYmUgdGhlIGZpcnN0IGtl
eXNsb3QsIHRoZSBtZWFzdXJlbWVudHMgd2lsbCBoYXZlIGEgc2lnbmlmaWNhbnQgY29uc3RhbnQg
b2Zmc2V0IHRob3VnaC4gV2lsbCBmb2xsb3cgdXAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
