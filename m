Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5762CC87FCA
	for <grub-devel@archiver.kernel.org>; Thu, 31 Jul 2025 14:32:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhUK6-0007BR-DA; Thu, 31 Jul 2025 10:32:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mtgrubdev@hamtam.de>)
 id 1uhPyg-0002gK-OT
 for grub-devel@gnu.org; Thu, 31 Jul 2025 05:53:34 -0400
Received: from mail.hamtam.de ([2a01:4f9:2a:1ca3:545:12a8:12d5:45f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mtgrubdev@hamtam.de>)
 id 1uhPye-000105-Fo
 for grub-devel@gnu.org; Thu, 31 Jul 2025 05:53:34 -0400
Received: from mail.hamtamvm.de (localhost [127.0.0.1])
 by mail.hamtam.de (Postfix) with ESMTP id 4bt4CN4mw0zgYB3
 for <grub-devel@gnu.org>; Thu, 31 Jul 2025 11:53:20 +0200 (CEST)
Authentication-Results: mail.hamtamvm.de (amavis); dkim=pass
 reason="pass (just generated, assumed good)" header.d=hamtam.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hamtam.de; h=
 content-transfer-encoding:content-type:message-id:subject:to
 :from:date:mime-version; s=dkim; t=1753955600; x=1756547601; bh=
 +Rd0nbSq36sIJrWWDG6YrNGtOhjIVSKVZH7i3APWsvw=; b=aUNFdOFaRS1AoNIA
 pgjedzVlci0JX/hOcZCE2faolS9c5XxZS2B7KSacKHjqRQi0INIf3sWxZvWaAoLf
 FUgVcMMrco5v0LF80KdYEoo4wZ5JvdEFpgUDSKlL+xl62jvgapdovv3XHVlJsp60
 HQj9mAS1KFXUV1Jh/hm+8XmlymYkgHFLRC4R2UtCxkNpz4M3aCBOY50W2LhirVgp
 CDi3UDeLcbfMjKYIVqWuzUxQHkU1V6GJg7NwgmW+zoHyA04RSzFdQEG6Al+K28U0
 m6h9WmNDZu1EVbcKRd/C5pUHzQojmzN4mvdKSkKnp4FEeXYrUNg0jmkMG265JIuF
 hDmm0g==
X-Virus-Scanned: Debian amavis at mail.hamtamvm.de
Received: from mail.hamtam.de ([127.0.0.1])
 by mail.hamtamvm.de (mail.hamtamvm.de [127.0.0.1]) (amavis, port 10026)
 with ESMTP id 3iV_KG5OvadO for <grub-devel@gnu.org>;
 Thu, 31 Jul 2025 11:53:20 +0200 (CEST)
Received: from www.hamtam.de (mail.hamtam.de
 [IPv6:2a01:4f9:2a:1ca3:545:12a8:12d5:45f])
 by mail.hamtam.de (Postfix) with ESMTPSA id 4bt4CM66crzgYB2
 for <grub-devel@gnu.org>; Thu, 31 Jul 2025 11:53:19 +0200 (CEST)
MIME-Version: 1.0
Date: Thu, 31 Jul 2025 11:53:19 +0200
From: Martin Thomas <mtgrubdev@hamtam.de>
To: grub-devel@gnu.org
Subject: Status of [RFC] Add xHCI support
Message-ID: <b24eb5f19d0b36d2594d146117166bb5@hamtam.de>
X-Sender: mtgrubdev@hamtam.de
Received-SPF: pass client-ip=2a01:4f9:2a:1ca3:545:12a8:12d5:45f;
 envelope-from=mtgrubdev@hamtam.de; helo=mail.hamtam.de
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 31 Jul 2025 10:24:10 -0400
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

SGVsbG8gZGVhciBHcnViIGRldmVsb3BlcnMsCgpNeSBjb2xsZWFndWUgV2FsZGVtYXIgY3JlYXRl
ZCBhbiBSRkMgdG8gZ2V0IFhIQ0kgc3VwcG9ydCBpbnRvIHRoZSAKdXBzdHJlYW0gR3J1YjoKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDUvbXNnMDAx
MDIuaHRtbAoKSXQgd291bGQgYmUgbmljZSBpZiB3ZSBjb3VsZCBnZXQgYSByZXNwb25zZSB0byB0
aGlzIFJGQy4KV2UgYXJlIGhhcHB5IHRvIG1ha2UgYW55IG5lY2Vzc2FyeSBhZGp1c3RtZW50cywg
c28gd2UgYXJlIHZlcnkgCmludGVyZXN0ZWQgaW4gcmVjZWl2aW5nIGEgcmVzcG9uc2UuCgpCZXN0
IHJlZ2FyZHMKCk1hcnRpbgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
