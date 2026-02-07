Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8EFF0ECD98B
	for <grub-devel@archiver.kernel.org>; Sat,  7 Feb 2026 09:00:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1voeAw-0005Nz-Gk; Sat, 07 Feb 2026 04:00:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1voeAn-0005NN-6i
 for grub-devel@gnu.org; Sat, 07 Feb 2026 04:00:13 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1voeAj-0003ZD-R4
 for grub-devel@gnu.org; Sat, 07 Feb 2026 04:00:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:Date:Cc:To:From:Subject:Message-ID:From:Reply-To:Subject:Date:
 Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:In-Reply-To:References;
 bh=e7W1TuRxiTmehkd+DJ6N5zlU69dqiRLpjeNa1a1R8Yg=; t=1770454809; x=1771059609; 
 b=g88+T2iIJb068KkK5WFbGgle1WkPaELjKj5KyvCSA1KMsYerpstjwOi6rZ3WZmXmVb4zvylnL4U
 RkuIDBr+wnHtLg4W6C+HYFuaqr9TfFH31OIwzKl85DEQ59hrMH79IdNzW60fiuaYYlkLvtl2zEuXY
 naN/X71hCFJnpa+xfbmha+vFh5P8j3szsB7OBelBm6TR4gHrkSBfKeZmzLcoa00MP8bfkmH+WBXep
 kU8wbDY05uBnPq7Bd3fUzb/qzdPAM33bOAYD7WZ0WKxGGUgQ4v4y/+286dLiupsI6h2z1PDhD9Pbt
 xaBrDRsiQPQCxYs9p14h/1AhSz4I/FsD7Xpg==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.99) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1voeAe-000000010f1-0xrR; Sat, 07 Feb 2026 10:00:04 +0100
Received: from p5dc55f29.dip0.t-ipconnect.de ([93.197.95.41]
 helo=[192.168.178.61]) by inpost2.zedat.fu-berlin.de (Exim 4.99)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1voeAe-000000030YX-05Xt; Sat, 07 Feb 2026 10:00:04 +0100
Message-ID: <6c62a0d68bb1428a5aa27bdca762bf2b45c12aae.camel@physik.fu-berlin.de>
Subject: GRUB fails to build on 32-bit PowerPC with linker errors
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: debian-powerpc <debian-powerpc@lists.debian.org>
Date: Sat, 07 Feb 2026 10:00:03 +0100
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

SGksCgp0aGlzIGlzIHByb2JhYmx5IGEgcmVzdWx0IG9mIHRoZSBjaGFuZ2VzIHdpdGggcmVnYXJk
cyB0byBjcnlwdG8gc3VwcG9ydCBvbiBQb3dlclBDIFsxXToKCi91c3IvYmluL3Bvd2VycGMtbGlu
dXgtZ251LWxkLmJmZDogYXBwZW5kZWRzaWcubW9kdWxlOiBpbiBmdW5jdGlvbiBgZ3J1Yl9tb2Rf
aW5pdCc6Ci9idWlsZC9yZXByb2R1Y2libGUtcGF0aC9ncnViMi0yLjE0L29iai9ncnViLWVtdS9n
cnViLWNvcmUvLi4vLi4vLi4vZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVk
c2lnLmM6MTYxNTooLnRleHQrMHgyYWRjKTogdW5kZWZpbmVkIHJlZmVyZW5jZSB0byBgZ3J1Yl9w
a3NfZ2V0X2tleXN0b3JlJwovdXNyL2Jpbi9wb3dlcnBjLWxpbnV4LWdudS1sZC5iZmQ6IGFwcGVu
ZGVkc2lnLm1vZHVsZTogaW4gZnVuY3Rpb24gYGNyZWF0ZV9kYnNfZnJvbV9wa3MnOgovYnVpbGQv
cmVwcm9kdWNpYmxlLXBhdGgvZ3J1YjItMi4xNC9vYmovZ3J1Yi1lbXUvZ3J1Yi1jb3JlLy4uLy4u
Ly4uL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jOjE0MDA6KC50
ZXh0KzB4MmM2NCk6IHVuZGVmaW5lZCByZWZlcmVuY2UgdG8gYGdydWJfcGtzX2ZyZWVfZGF0YScK
Y29sbGVjdDI6IGVycm9yOiBsZCByZXR1cm5lZCAxIGV4aXQgc3RhdHVzCgpNeSBndWVzcyBpcyB0
aGF0IHRoZXJlIG5lZWRzIHRvIGJlIGFuIGFkZGl0aW9uYWwgZ3VhcmQgZm9yIDMyLWJpdCB0YXJn
ZXRzIG9uIFBvd2VyUEMuCgpJJ2xsIGxvb2sgaW50byBiaXNlY3RpbmcgdGhpcy4KCkFkcmlhbgoK
PiBbMV0gaHR0cHM6Ly9idWlsZGQuZGViaWFuLm9yZy9zdGF0dXMvZmV0Y2gucGhwP3BrZz1ncnVi
MiZhcmNoPXBvd2VycGMmdmVyPTIuMTQtMSZzdGFtcD0xNzcwNDU0NTIxJnJhdz0wCgotLSAKIC4n
J2AuICBKb2huIFBhdWwgQWRyaWFuIEdsYXViaXR6CjogOicgOiAgRGViaWFuIERldmVsb3Blcgpg
LiBgJyAgIFBoeXNpY2lzdAogIGAtICAgIEdQRzogNjJGRiA4QTc1IDg0RTAgMjk1NiA5NTQ2ICAw
MDA2IDc0MjYgM0IzNyBGNUI1IEY5MTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
