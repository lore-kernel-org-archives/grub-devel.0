Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0FC73C28B28
	for <grub-devel@archiver.kernel.org>; Sat, 15 Mar 2025 07:55:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ttMLz-00054O-95; Sat, 15 Mar 2025 03:54:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fzielcke@z-51.de>) id 1ttMLx-000542-8w
 for grub-devel@gnu.org; Sat, 15 Mar 2025 03:54:41 -0400
Received: from daedalus.z-51.de ([2a01:4f9:c010:fcd::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fzielcke@z-51.de>) id 1ttMLv-00064w-8E
 for grub-devel@gnu.org; Sat, 15 Mar 2025 03:54:40 -0400
DKIM-Signature: v=1; a=ed25519-sha256; q=dns/txt; c=relaxed/relaxed; d=z-51.de
 ; s=20250308ed;
 h=MIME-Version:Content-Transfer-Encoding:Content-Type:Date:To
 :From:Subject:Message-ID:Subject:Reply-To:Date;
 bh=WTUNSJp8UJ3Ya74lhXyxCnZZYwaFydc3DHqjyPZ1wNY=; t=1742025275; x=1743234875; 
 b=FqJkiAgK39KrnvhLLO0xsRUEBF6U0Wg8sZGfEs0THsVDlSAwaNJrLpQVQmBJRCBzsrcu29WjG/a
 dI5JB+dMJBA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=z-51.de;
 s=20250308; h=MIME-Version:Content-Transfer-Encoding:Content-Type:Date:To:
 From:Subject:Message-ID:Subject:Reply-To:Date;
 bh=WTUNSJp8UJ3Ya74lhXyxCnZZYwaFydc3DHqjyPZ1wNY=; t=1742025275; x=1743234875; 
 b=LSVPggACpYgWlgQ6q50PjE4KQNoxvd8oXt0k9eWukDiCYaOMoDnWi2e0dHzOsXmTulgHT+RaBlU
 GOUNwBXmiZfavKZizFLV/b/BWZj302EWxvC6hLT1bhf3HXRp0ZNaMx08oGE2FWwP0gmu5F+fsqywo
 15brFHAqFzolGEfFe7ocYSLopsROHHmxKxJZoCmt0VvYevuBrkQ9V2T0trnY+VselIwHYcgzLhBD6
 Y4cMwpqyiO/9miY0ZTepgcwysq075lyBiQb7F2d3E0HFEFjqdjbC1mRsNCUOa8wziL4Llo28Ff156
 jboq65DbUntNmzBmF/I4EB3h5vCBhHh8lH2Q==;
Received: from p4ff089a3.dip0.t-ipconnect.de ([79.240.137.163]
 helo=fz.fritz.box) by daedalus.z-51.de with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98)
 (envelope-from <fzielcke@z-51.de>) id 1ttMLm-00000002BJw-3lIA;
 Sat, 15 Mar 2025 08:54:30 +0100
Message-ID: <247bdb6cb82a1f0de055985984a60f29f47af6d4.camel@z-51.de>
Subject: Segfault with NTFS CVE fixes
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Cc: eric.valette@gmail.com, 1100470@bugs.debian.org, 
 1100470-forwarded@bugs.debian.org
Date: Sat, 15 Mar 2025 08:54:29 +0100
User-Agent: Evolution 3.56.0-1 
MIME-Version: 1.0
Received-SPF: pass client-ip=2a01:4f9:c010:fcd::2;
 envelope-from=fzielcke@z-51.de; helo=daedalus.z-51.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SGksCgpvbiBEZWJpYW4gd2UgZ290IGEgYnVnIHJlcG9ydCB3aXRoIGEgc2VnZmF1bHQgaW4gZ3J1
Yi1tb3VudCB3aGVuIHdlCmFkZGVkIHRoZSBDVkUgZml4ZXMgdG8gaXQ6CgpodHRwczovL2J1Z3Mu
ZGViaWFuLm9yZy9jZ2ktYmluL2J1Z3JlcG9ydC5jZ2k/YnVnPTExMDA0NzAKCkl0IGNyYXNoZXMg
b24gYWxsIDMgV2luZG93cyBOVEZTIFBhcnRpdGlvbnMgd2l0aCB0aGlzOgoKUHJvZ3JhbSByZWNl
aXZlZCBzaWduYWwgU0lHU0VHViwgU2VnbWVudGF0aW9uIGZhdWx0LgpEb3dubG9hZCBmYWlsZWQ6
IEludmFsaWQgYXJndW1lbnQuICBDb250aW51aW5nIHdpdGhvdXQgc291cmNlIGZpbGUKLi9vYmov
Z3J1Yi1wYy8uLi8uLi9ncnViLWNvcmUvZnMvbnRmcy5jLgoweDAwMDA1NTU1NTU1N2RlMzQgaW4g
ZmluZF9hdHRyIChhdD1hdEBlbnRyeT0weDU1NTU1NTY5NGVhMCwKICAgICBhdHRyPWF0dHJAZW50
cnk9MTI4ICdcMjAwJykgYXQgLi4vLi4vZ3J1Yi1jb3JlL2ZzL250ZnMuYzozOTAKd2FybmluZzog
MzkwICAgIC4uLy4uL2dydWItY29yZS9mcy9udGZzLmM6IE5vIHN1Y2ggZmlsZSBvciBkaXJlY3Rv
cnkKCkxpbmUgMzkwIGlzIHRoZSBzYW1lIEFGQUlDUyBvbiB1cHN0cmVhbSBncnViLmdpdCBhbmQg
RGViaWFuIHBhY2thZ2luZzoKCndoaWxlIChhdC0+YXR0cl9jdXIgPCBtZnRfZW5kICYmICphdC0+
YXR0cl9jdXIgIT0gMHhGRikKCkkgZG9uJ3Qga25vdyB3aGF0IGlzIHNwZWNpYWwgb24gdGhlaXIg
TlRGUyBwYXJ0aXRpb25zLiBJIGNhbid0CnJlcHJvZHVjZSB0aGlzIHdpdGggbXkgb3duIGR1YWwt
Ym9vdCBzeXN0ZW0uCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
