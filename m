Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DFB93E6FE55
	for <grub-devel@archiver.kernel.org>; Sat,  7 Sep 2024 10:36:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smsn6-0007on-Lw; Sat, 07 Sep 2024 06:35:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1smsn2-0007oW-Tg
 for grub-devel@gnu.org; Sat, 07 Sep 2024 06:35:38 -0400
Received: from sender4-pp-o92.zoho.com ([136.143.188.92])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1smsn0-0002NO-UN
 for grub-devel@gnu.org; Sat, 07 Sep 2024 06:35:36 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1725705330; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=QwMvRbdDpZfRxqxrkBZ2el1PRxJWo57N19vDPjz83+grhJTkGCbb6UenP8fn7o5U0GOeDjm6Kf01UYFgG5uOzWfMw9Gs6mGMjpL5ZOmYbWdsUnLu0s0Nu6+wlebarDSAJmEp9MBjSpIqdhaRDDJZy9ixxZ2rofOFYqhM2ATN3iY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1725705330;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=mBevVdXRTUUbbFwRwKknPVe5zrv6x2m1q1G3ajqqP+M=; 
 b=bp2TDB1qANuvMhGLTKQE1Moa+rpPekbnzYCyNvRowMG4RHd6lvjmv3kj1fRcMbZ2oW2hB/DnuPjGZ2odoLRRzwMnMYMnXVcWiDx3omZK6q1SV9Da6S2+wVNebw7A61Y8a558byT90PxmYnzo5lOKcwiw4E5nFlzAS00tOSmm0QE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=zohomail.com;
 spf=pass  smtp.mailfrom=safinaskar@zohomail.com;
 dmarc=pass header.from=<safinaskar@zohomail.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1725705330; 
 s=zm2022; d=zohomail.com; i=safinaskar@zohomail.com;
 h=Date:Date:From:From:To:To:Cc:Cc:Message-ID:In-Reply-To:References:Subject:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID:Message-Id:Reply-To;
 bh=mBevVdXRTUUbbFwRwKknPVe5zrv6x2m1q1G3ajqqP+M=;
 b=D/+sjZoHE6Q078z8wY/Qk5uiaSzPsF1C9H5rwF1yLkqHX4Zd3N48BuwdjHERinRt
 CqndxZLXuVvk/8JApD8fvwpVrld5tZflYMmHyLF/kPuozQHPch2KuOw/O+f7v1Pt3dW
 GJ6GemZHtrzSISmUeQFx8Bs2laHwT33+vh/BV7+4=
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1725705328331233.38658237427933;
 Sat, 7 Sep 2024 03:35:28 -0700 (PDT)
Received: from  [212.73.77.104] by mail.zoho.com
 with HTTP;Sat, 7 Sep 2024 03:35:28 -0700 (PDT)
Date: Sat, 07 Sep 2024 14:35:28 +0400
To: "The development of GNU GRUB" <grub-devel@gnu.org>
Message-ID: <191cc0d96be.11049ed269190.8295834837935064682@zohomail.com>
In-Reply-To: <CAEaD8JOdJQOf3V1Xoa5FiP9CD=Y90HUwX2tRR4B7B4NLwsOGeA@mail.gmail.com>
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <CAEaD8JOdJQOf3V1Xoa5FiP9CD=Y90HUwX2tRR4B7B4NLwsOGeA@mail.gmail.com>
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
Feedback-ID: rr0801122758dc6e1e56dbd7c88696539000007b4a4b4a0e5de3d82e74ebd1c1c21506cf0c7b3eba628c06b2:zu080112272e15f74b5e9d8a2ed860852c0000c6a595f4f5c63082968dd5aae8149a9d96deb7672c91634795:rf0801122b3154f6f23524cd4974d9bdb200000726ba8eba545701d1c43b372e32d163d5fa2769e104e3679108889cc7:ZohoMail
Received-SPF: pass client-ip=136.143.188.92;
 envelope-from=safinaskar@zohomail.com; helo=sender4-pp-o92.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Askar Safin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, pete <pete@akeo.ie>,
 Thomas Schmitt <scdbackup@gmx.net>, adrian15sgd <adrian15sgd@gmail.com>,
 adriangibanel <adrian.gibanel@btactic.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

LS0tLSBPbiBTYXQsIDA3IFNlcCAyMDI0IDExOjUzOjE1ICswNDAwIFZsYWRpbWlyICdwaGNvZGVy
JyBTZXJiaW5lbmtvICB3cm90ZSAtLS0KID4gPiBBbmQgbWFpbiBhcmd1bWVudDogSSdtIGF3YXJl
IG9mIG9uZSBleGFtcGxlIHdoZW4gIkVGSSIgaXMgaGFyZC1jb2RlZCBpbiBzaWduZWQgc2VjdXJl
IGJvb3QgR1JVQiBiaW5hcnkuIERlYmlhbiBoYXMgNCBzaWduZWQgR1JVQiBiaW5hcmllcy4gQWxs
IHRoZXkgYXJlIGdlbmVyYXRlZCBoZXJlOmh0dHBzOi8vc291cmNlcy5kZWJpYW4ub3JnL3NyYy9n
cnViMi8yLjEyLTUvZGViaWFuL2J1aWxkLWVmaS1pbWFnZXMvIC4gT25lIG9mIHRoZW0sIGdydWJ4
NjQuZWZpIGlzIGNyZWF0ZWQgdXNpbmcgImdydWItbWtpbWFnZSAuLi4gLXAgL0VGSS9kZWJpYW4i
LgogPiBXaHkgZG8gdGhleSB1c2UgL0VGSSBpZiBpdCBkb2Vzbid0IGV2ZW4gd29yaz8KCkkgd2ls
bCByZXBlYXQ6IEkgdHJpZWQgdG8gY3JlYXRlIEdSVUIgLmlzbyBmb3IgbXkgb3duIHVzZXMuIEFu
ZCBJIG5vdGljZWQgdGhhdCBncnViLW1rcmVzY3VlIGlzIGluY29tcGF0aWJsZSB3aXRoIEdSVUIg
RUZJIGJpbmFyaWVzIHNpZ25lZCBieSBEZWJpYW4gZm9yIHJlYXNvbnMgZXhwbGFpbmVkIGluIG15
IHByZXZpb3VzIGxldHRlci4gQnV0IG9mZmljaWFsIERlYmlhbiAuaXNvIGltYWdlcyBzZWVtIHRv
IGJlIGNyZWF0ZWQgd2l0aG91dCBncnViLW1rcmVzY3VlLCBhbmQgZm9yIHRoaXMgcmVhc29uIGNy
ZWF0b3JzIG9mIG9mZmljaWFsIGltYWdlcyBkaWRuJ3QgZ2V0IHRoZXNlIHByb2JsZW1zLiBTbywg
L0VGSSAqZG9lcyogd29yayBmb3IgcGVvcGxlIHdobyBjcmVhdGUgb2ZmaWNpYWwgSVNPcywgdGhl
eSBqdXN0IGRvbid0IHVzZSBncnViLW1rcmVzY3VlLgoKID4gVGhlIHF1ZXN0aW9uIGlzIHdobyBu
ZWVkcyB0byBjaGFuZ2UgdGhpcwoKWW91IG1lYW4gc2hvdWxkIERlYmlhbiBjaGFuZ2UgIkVGSSIg
dG8gImVmaSIgb3IgR1JVQiBjaGFuZ2UgImVmaSIgdG8gIkVGSSI/CgpPZiBjb3Vyc2UsIEkgd2Fu
dCB3aG9sZSBMaW51eCBlY29zeXN0ZW0gdG8gY29udmVyZ2UgdG8gc29tZSBzaW5nbGUgbmFtZSwg
ImVmaSIgb3IgIkVGSSIuIFdoYXQgc2hvdWxkIHdlIGNob29zZT8gQXMgSSBzYWlkIGluIGZpcnN0
IGxldHRlciwgbWFqb3IgZGlzdHJvcyAoRGViaWFuLCBVYnVudHUgYW5kIEZlZG9yYSkgYWxyZWFk
eSB1c2UgIkVGSSIgaW4gdGhlaXIgSVNPcy4gQW5kIGF0IGxlYXN0IG9uZSBvZiB0aGVtIChEZWJp
YW4pIGhhcmRjb2RlICJFRkkiIHRvIHNpZ25lZCBiaW5hcnkuIFNvLCBvZiBjb3Vyc2UsIEdSVUIg
c2hvdWxkIGJlIGNoYW5nZWQsIG5vdCBkaXN0cm9zLiBCZWNhdXNlIGl0IGlzIGVhc2llci4KCi0t
CkFza2FyIFNhZmluCmh0dHBzOi8vdHlwZXMucGwvQHNhZmluYXNrYXIKCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
