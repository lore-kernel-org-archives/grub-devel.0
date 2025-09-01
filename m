Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 606F2CA0FFD
	for <grub-devel@archiver.kernel.org>; Mon,  1 Sep 2025 04:37:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uswHV-0003ZR-CY; Mon, 01 Sep 2025 00:36:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <sl.lmysyibyhaytimjvgmytmlbage4teobsgyzf2.4opt4qzzdfnvi@slmail.me>)
 id 1ustg5-0003Ov-5d
 for grub-devel@gnu.org; Sun, 31 Aug 2025 21:49:49 -0400
Received: from mail-107162.simplelogin.co ([79.135.107.162])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <sl.lmysyibyhaytimjvgmytmlbage4teobsgyzf2.4opt4qzzdfnvi@slmail.me>)
 id 1ustfy-0000sN-7M
 for grub-devel@gnu.org; Sun, 31 Aug 2025 21:49:48 -0400
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1756690942;
 cv=none;
 b=w6MQcUB1UBnFaTVJTMf8OpyhKFowtnl3VB7rGGbYQpz84mIrwkR/jmgrIQXSCRvj8zTZF06s4Zp42Pdk0XtwZhDjyeWCV6po/aeduQ4GoCwIJEXFeBiY5TrK9x+36dn7wc3BhH0FCFF90aiJ0ceNye/7m2g2Tlf+LIkX4mHi4DDiCdxKkhL6jSR/wyaEuCA701f+zbYwEYbXrGRqQVtpcU8Xl7VhPSrJvTe4KcmCT6evNnJhJZuNY+BmY/Aj4UrcfQDosSPm1Lj1h0p0LLjmz9r7by4koKysmWmZEfaR3OhP3IeX976V9XSntERLFnLcQlOaO531GZduQObalTvT5g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
 t=1756690942; c=relaxed/simple;
 bh=t9ftga1gADDscb9j13PUR9+270X7MH2B2h+XxNUw4YI=;
 h=Date:Subject:From:To:Cc;
 b=uR2awJGeiuhf2ugcOMm95b0QA8u5W8WJImGZ4IvxrG4GET33kuvXd6lO8ZatQuAcQsPfUWlc3ERCe8F2TNIM/GDaregNuNaO4Pfop+3hc1gFBeFNGILqJ4PWsV6ePDtBPHFj5+DhctOPJMbAcKVfbxecUhkXXzOmK42gfvo4Ye6ihyTt6fFIFMfnC2+9I6kRKsBxnNYWXICkFRg+F34ymnpnIbZule+1gM1O5FvE7UxHuGBL7p7IsEWqvNQXy/aAVTInc6vMbDdbCJDwCh3c523G/ixkG3dNmA/FTZOqcVN0fGBmyOtJ4zt14QgkCaY3Aitb9q1M/vCwLXYRr18CTQ==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=slmail.me; s=dkim;
 t=1756690942;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=t9ftga1gADDscb9j13PUR9+270X7MH2B2h+XxNUw4YI=;
 b=dKnZjT8JGR9cPw6Y5aM8Phj6RjN+QGP1e+y+Fwq3mM1FWYpXUBtocjvBRudeHi9SCmf8Ho
 aIW2/fPrGOXGgDitcDEV9XIphHFKCVN/r0BvnqqOAGNjIL9q20bbsKNRXx2occ+GINU7/+
 Es3vyEUQwiakB0xkyBTwmufLC427oFA=
Date: Mon, 1 Sep 2025 03:42:19 +0200 (CEST)
Subject: Re: [RFC PATCH 0/6] Enable libgcrypt HW Acceleration
MIME-Version: 1.0
To: glin@suse.com
Message-ID: <175669094081.6.5837292314537779548.881415305@slmail.me>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 881415316
X-SimpleLogin-Want-Signing: yes
Received-SPF: pass client-ip=79.135.107.162;
 envelope-from=sl.lmysyibyhaytimjvgmytmlbage4teobsgyzf2.4opt4qzzdfnvi@slmail.me;
 helo=mail-107162.simplelogin.co
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

CkhpLAoKPiBHaXQgcmVwbzoKPiBodHRwczovL2dpdGh1Yi5jb20vbGNwL2dydWIyL3RyZWUvbGli
Z2NyeXB0LTEuMTEuMC1hcmdvbjItaHctYWNjZWwtdXBzdHJlYW0KPsKgCj4gVGhpcyBwYXRjaHNl
dCBpcyBiYXNlZCBvbiBWbGFkaW1pcidzIGxpYmdjcnlwdCAxLjExLjAgcGF0Y2hlcy4KPsKgCj4g
V2l0aCB0aGUgbmV3ZXIgbGliZ2NyeXB0IGNvZGUsIGl0J3MgcG9zc2libGUgdG8gZHJvcCB0aGUg
aGFyZHdhcmUKPiBhY2NlbGVyYXRpb24gY29kZSBpbnRvIGxpYmdjcnlwdC1ncnViLiBJIG1hbmFn
ZWQgdG8gYnVpbGQgdGhlIHNoYTI1NiBhbmQKPiBibGFrZTIgbW9kdWxlcyB3aXRoIHRoZSBhdmFp
bGFibGUgb3B0aW1pemF0aW9uIGNvZGUgZm9yIGdydWItZW11LCBhbmQKPiB0aGUgcmVzdWx0IGxv
b2tzIHByb21pc2luZy4gRm9yIGEgMjBNQiBMVUtTMiBibG9jayB3aXRoIHBia2RmMiAoc2hhMjU2
KSwKPiB0aGUgb3JpZ2luYWwgZGVjcnlwdGlvbiB0aW1lIGlzIDEwfjExIHNlY29uZHMuIFdpdGgg
aW50ZWwgc2hhZXh0LCBpdAo+IGJlY29tZXMgM340IHNlY29uZHMuCj7CoAo+IEkgYWxzbyBoYXZl
IGEgdGVudGF0aXZlIGltcGxlbWVudGF0aW9uIGZvciBBcmdvbjIuIFdpdGggQVZYMiBzdXBwb3J0
LAo+IHRoZSBkZWNyeXB0aW9uIHRpbWUgaXMgZG93biBmcm9tIDI2IHNlY29uZHMgdG8gMjAgc2Vj
b25kcy4KClRoaXMgaXMgcmVhbGx5IHVzZWZ1bCEgSSB3YXMgYWJsZSB0byBnZXQgdGhlIGRlY3J5
cHRpb24gdGltZSBmcm9tIDE3IHMgdG8gOSBzIGZvciBteSBjYXNlIGFmdGVyIGNoZXJyeS1waWNr
aW5nIHRoaXMgcGF0Y2ggc2VyaWVzIG9udG/CoGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZl
L2h0bWwvZ3J1Yi1kZXZlbC8yMDI1LTA4L21zZzAwMjI2Lmh0bWwuCgpJIGFsc28gaGFkIHRvIG1h
a2Ugc29tZSBzbWFsbCBjaGFuZ2VzIHRvIGZpeCBzb21lIGJ1aWxkIGVycm9ycyAoc2luY2UgeW91
ciBwYXRjaCBzZXJpZXMgc2VlbXMgdG8gYmUgZm9yIGVtdSwgYnV0IEkgYW0gYnVpbGRpbmcgZm9y
IGVmaSA2NC9teSBuYXRpdmUgbWFjaGluZSkgYW5kIHRvIGluY2x1ZGUgU0hBNTEyIG9wdGltaXph
dGlvbnMgc2luY2UgdGhhdCdzIHdoYXQgbXkgcGFydGl0aW9uIHVzZXMuIFRoZXkncmUgYXTCoGh0
dHBzOi8vY29kZWJlcmcub3JnL2xqY2hpdS9ncnViL3NyYy9icmFuY2gvbGliZ2NyeXB0LTEuMTEu
MC1hcmdvbjItaHctYWNjZWwtdXBzdHJlYW07IG15IGNoYW5nZXMgYXJlIHF1aXRlIGhhY2t5LCBi
dXQgSSB3YXMgYWJsZSB0byBnZXQgdGhlbSB0byB3b3JrLS1ob3BlZnVsbHkgdGhpcyBpcyB1c2Vm
dWwgdG8gYW55b25lIGVsc2Ugd2hvIHdhbnRzIHRvIGhhc3RlbiB0aGVpciBkZWNyeXB0aW9uIHRp
bWVzIGNvbnNpZGVyYWJseSEgSSB3YXMgYWxzbyBjb25zaWRlcmluZyBwb3J0aW5nIHRoZSBSaWpu
ZGFlbCBvcHRpbWl6YXRpb25zIHRvbywgYnV0IGl0IHNlZW1zIHF1aXRlIG5vbnRyaXZpYWw7IG5l
dmVydGhlbGVzcyBJJ20gc2F0aXNmaWVkIHdpdGggd2hhdCBJIGhhdmUsIHRoYW5rIHlvdSEKCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
