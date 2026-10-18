Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1CCF8CCF2C4
	for <grub-devel@archiver.kernel.org>; Sun, 18 Oct 2026 15:45:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xIT4Z-0000SS-4o; Sun, 18 Oct 2026 11:45:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=U7TD=II=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1xISqU-0007U5-3j; Sun, 18 Oct 2026 11:30:46 -0400
Received: from domu-toccata.ens-lyon.fr ([140.77.166.138]
 helo=sonata.ens-lyon.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=U7TD=II=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1xISqS-0002Jb-6q; Sun, 18 Oct 2026 11:30:45 -0400
Received: from localhost (localhost [127.0.0.1])
 by sonata.ens-lyon.org (Postfix) with ESMTP id 0393AA0550;
 Sun, 18 Oct 2026 17:30:40 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ens-lyon.org; s=dkim;
 t=1792337440; bh=/o1eNQZWU65LUsmMS7jNLIxpbb/j0mL4YLDgHbcKNS0=;
 h=Date:From:To:Cc:Subject:From;
 b=VCQn/5G+C8nZ2A7/2KGNun2w/tnRu0vzTSWQNz3xs9F1DHEXKkwRHGyzJDfG9d03M
 6kqoK1ifKAF0x3+ZojmAHtDHGKreFlcNRUuUmKTdsXECu67Bk2PCANSG4wKJAdgWV6
 r6xK2CthgLk+GDReDx9gT2IETzZ+6xp6Qr16eTTCjg8uxk4dpOMN/5quol88gEQ5pn
 mKTexacySW4XLdORwl4Z6Pwg31KzRFqd1zKCAlcZn2+Ei/cSIwj0RL0+OvuAYR2Njy
 n703wNYdAMgh1+oMTdXFkdeB6iSXLWM4l8iTK7qjgpN4g6TtAlKQfdobM2FYRncd0S
 KD4J5UtxY7fBA==
Received: from sonata.ens-lyon.org ([127.0.0.1])
 by localhost (sonata.ens-lyon.org [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id wgD_SVw1P2MA; Sun, 18 Oct 2026 17:30:39 +0200 (CEST)
Received: from end (lfbn-bor-1-980-210.w90-120.abo.wanadoo.fr [90.120.173.210])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by sonata.ens-lyon.org (Postfix) with ESMTPSA id CD933A008A;
 Sun, 18 Oct 2026 17:30:39 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ens-lyon.org; s=dkim;
 t=1792337439; bh=/o1eNQZWU65LUsmMS7jNLIxpbb/j0mL4YLDgHbcKNS0=;
 h=Date:From:To:Cc:Subject:From;
 b=eXztAPCeU8m84jl1C9wUGyUVS1pYvaGvI/cehy8256EM5rKkElS9FIu+Cut6lOm01
 CRQBlHa+K4vJOCbPOJV90+gcf4KBSSmqcZxl2mFBJQwzO8wPhRi8sI3bQxRo2Zdebz
 KSv+bXDAGiryibqI7sLkUoFVBFkHK1yih/UbBhyuFce0vIW6IcsxYpMBYAPIVzuZPF
 zC7i/6lB6ZbWTWRN55HrSSrVOzHy27rEwscV3UZa3p8cT/Fj1Cb66ebp+CwCt3p0gI
 hvitp4OaWqiPgpU8OWcZIDuXSPpho81t1QBd6z7iqocAcELMakEcJCFjGpzVBWJtan
 xNhVVw96OoDNA==
Received: from samy by end with local (Exim 4.100.1)
 (envelope-from <samuel.thibault@ens-lyon.org>)
 id 1xISqN-00000001u8b-1ozK; Sun, 18 Oct 2026 17:30:39 +0200
Date: Sun, 18 Oct 2026 17:30:39 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: grub-devel@gnu.org
Cc: bug-hurd@gnu.org
Subject: [PATCH] Fix getroot.c build on GNU/Hurd
Message-ID: <atTmH9-F9k0DnvLc@end>
Mail-Followup-To: grub-devel@gnu.org, bug-hurd@gnu.org
MIME-Version: 1.0
Content-Disposition: inline
Organization: I am not organized
Received-SPF: pass client-ip=140.77.166.138;
 envelope-from=SRS0=U7TD=II=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org;
 helo=sonata.ens-lyon.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 18 Oct 2026 11:45:17 -0400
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

b3NfZGV2IGlzIGEgY29uc3QgY2hhciAqLCBhbmQgd2l0aCByZWNlbnQgZ2xpYmMgdGhlIHF1YWxp
ZmllciBnZXRzCnByb3BhZ2F0ZWQgdGhyb3VnaCBzdHJyY2hyIGJlbG93LCBzbyBwIG5lZWRzIHRv
IGJlIHF1YWxpZmllZCBjb25zdCBhcwp3ZWxsLgoKU2lnbmVkLW9mZi1ieTogU2FtdWVsIFRoaWJh
dWx0IDxzYW11ZWwudGhpYmF1bHRAZW5zLWx5b24ub3JnPgoKZGlmZiAtLWdpdCBhL3V0aWwvZ2V0
cm9vdC5jIGIvdXRpbC9nZXRyb290LmMKaW5kZXggNzVhN2Q1ZjIxLi4wNWEyNDE0ZmUgMTAwNjQ0
Ci0tLSBhL3V0aWwvZ2V0cm9vdC5jCisrKyBiL3V0aWwvZ2V0cm9vdC5jCkBAIC0zNTEsNyArMzUx
LDcgQEAgZ3J1Yl91dGlsX2Jpb3NkaXNrX2dldF9ncnViX2RldiAoY29uc3QgY2hhciAqb3NfZGV2
KQogICAgICAqLwogICAgIGlmIChjdHguc3RhcnQgPT0gKGdydWJfZGlza19hZGRyX3QpIC0xKQog
ICAgICAgewotCWNoYXIgKnA7CisJY29uc3QgY2hhciAqcDsKIAljaGFyICpkcmk7CiAKIAlkcmkg
PSBtYWtlX2RldmljZV9uYW1lIChkcml2ZSk7CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
