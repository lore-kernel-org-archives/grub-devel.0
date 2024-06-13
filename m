Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3FADEC27C4F
	for <grub-devel@archiver.kernel.org>; Thu, 13 Jun 2024 08:29:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHfq3-0002m5-Qz; Thu, 13 Jun 2024 04:29:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sHfq2-0002lj-AG
 for grub-devel@gnu.org; Thu, 13 Jun 2024 04:29:42 -0400
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sHfq0-0003m3-5t
 for grub-devel@gnu.org; Thu, 13 Jun 2024 04:29:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718267370; x=1718872170; i=scdbackup@gmx.net;
 bh=Ad4MW1pZ7zQqMYeTBBw8tnXIQ5PxIX2IX8RKmm5Ghno=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:Cc:
 References:In-Reply-To:Message-Id:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=ciT1fSyYTLKOvi8sSHx99nGwKvIxbwappgCnPYlb+7HfzyILZznrSjvE0rz9Goph
 pGv+wcTiL9HPLADzzbLtwCWtR4xLVQEdOwbyxUQrOF0MHKrHRjFRdn5ofE2iQi2CF
 0FoOYxlsYuOa0EuQ6raZCJHMPQF8GTPe8XhMfjUfwBkZaK4mf2ACMaSw4mTS0quwi
 Tv51dKs7vPzvI0pPbbvxGxTQeH6owKVaPnUq+VC0XCWxGfu9qHC8GIHcIiSEG1XrD
 53f09d6mvLbknBnxKZDRUr4WR5ZUI+zKnLBcoeAqbB0xtYhCzA7zwvl/JgPf+/wrp
 517DsUMXrT/ewn0agg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.232.55]) by mail.gmx.net
 (mrgmx104 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MWzjt-1rtn9f36Yz-00VYJa; Thu, 13 Jun 2024 10:29:30 +0200
Date: Thu, 13 Jun 2024 10:30:01 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH] util/grub-mkrescue: use capitalised paths for removable
 EFI images
References: <58ab6ea0482798fe0dab79ed28685764@aosc.io>
In-Reply-To: <58ab6ea0482798fe0dab79ed28685764@aosc.io>
Message-Id: <28642315589941591668@scdbackup.webframe.org>
X-Provags-ID: V03:K1:vv5ijs1rqIVsoPoj9xrGt9TLkhiEJ+rsV39xBs4FVJhYtT4So1b
 YWG/+j9omh7mwO5b/fB67CnnsdQifepWrI+85Q+Z/bCwrEM7xSw5NXEmHPV/15PqJOYgKGC
 BLeOTrTge+oOIgRtPSRJDCLp6GxyHxce5NluCtjPpOnGUyg1voPqvbDl+tmMvSMWyVjCoDi
 34DR71eZ7OVvRAG5Gycqg==
UI-OutboundReport: notjunk:1;M01:P0:HPVq817qs3w=;kf1fndgxn8+fifc1Bcg7OX92pxx
 +2FbEdDAsHgpL+T45EepTrrz2Z0IY3/S0bpvY4sJbDO/yyNha6L6+xUbCu9SSLVHs/318wTma
 XyVxWI6cHHhfUCG2YFuW8rvSFfEQAlly6nWFwgQhfJfA0sQrsozqE2yoqRJBX6nbRSItnyqUU
 JNcFdKv33Wd/uFraNFCIdPSAyIMc3JI4oPmcph8BgggoKxj/NFoPNWtbQXGH0Sl3SGVF9zr+Z
 txYFbjxvEpe10PM1eRnLx7LtuJU2K6NXBkf01a1/PBFLO1fZdN5C7gEPykJK5xfPUZd281Phy
 WtJkbrzvVVaexZyMtwvkTPg/Ks1O14ZqZ3AtVeSVHp6Ec5Fglq/S1qQbL6g6KDW3vCTPEt1M+
 BI2rncNc3KPpFY1C3+JKbb0k3aRPLiCQ6Lr6t0Gv7i8NomYwEqmVKvYMKsCIHBlqbhrrUmOd0
 8QodattSS2L26B5AzZoGok74sxilQvvsIfHx5RHCjCf7Ht7DEcVS8+wjAOy3EtQFV3HhZ4cgY
 6sZiOnyj51LmpXEG1zyt7MH8rCB2nzw9siBuL31Z4fxU7RvUHYKMvax1h5n90kCZmmgFxXwPS
 gjxLzCvXWTOoSqSC8Px8OzMhVg2quuUBp3kSHMzHhgMT98aDmcITBmKgY489NDLm6gDOvBmPz
 syFCDIzwWLznmRU/7uANlyTBwwppTnLBkr0BHh4jRTEdcj3ww1IHASsymNEwDmavMy9nLvWaq
 pNn/1a0jLus1tTnpwo7ouxikv71JJml0gcfK6PvKSaZROlX2GpGuHF3hlRxjtvW7C+WTB1Srh
 wcLn6v/j+CoPsnMyjGt6ho81Wz89rS7QuLa22wGN6smzIDbe9seIk71vgdI/ZixWX6tM0wH6p
 1RvaW3Ge49K12gLlAGuq6zPwsqwKjZ03Jk/8=
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, jeffbai@aosc.io
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpNaW5nY29uZyBCYWkgd3JvdGU6Cj4gVGhhbmtzIGZvciB5b3VyIHJldmlldy4gSSB3aWxs
IG5vdyBzdWJtaXQgdjIuCgpXZWxsLCBpdCdzIG5vdCBhY3R1YWxseSBhIHJldmlldyBidXQgcmF0
aGVyIHBvaW50aW5nIG91dCBhIHByb2JsZW0gd2hpY2gKd291bGQgcHJvYmFibHkgY2F1c2UgYSBm
YWlsdXJlIG9mIHRoZSB4b3JyaXNvIHJ1biwgd2hlbiB0aGUgb3B0aW9uCiAgLWhmcy1ibGVzcy1i
eSBpIC9TeXN0ZW0vTGlicmFyeS9Db3JlU2VydmljZXMvYm9vdC5lZmkKZG9lcyBub3QgZmluZCAi
Ym9vdC5lZmkiIGJlY2F1c2UgaXQgd291bGQgbm93IGJlIG5hbWVkICJCT09ULkVGSSIuCkknZCBl
eHBlY3QgdGhpcyBtZXNzYWdlIGFuZCBubyByZXN1bHRpbmcgSVNPIGltYWdlOgogIHhvcnJpc28g
OiBGQUlMVVJFIDogQ2Fubm90IGZpbmQgcGF0aCAnL1N5c3RlbS9MaWJyYXJ5L0NvcmVTZXJ2aWNl
cy9ib290LmVmaScgaW4gbG9hZGVkIElTTyBpbWFnZQoKSSdtIG9ubHkgcXVhbGlmaWVkIGZvciBq
dWRnaW5nIHRoZSB4b3JyaXNvIGFzcGVjdCBvZiBncnViLW1rcmVzY3VlLgpUaGUgRUZJIGFzcGVj
dCBpcyBtb3N0bHkgb3V0IG9mIG15IHNjb3BlLiBTbyBpIGNhbid0IGFkZCBhICJSZXZpZXdlZC1i
eToiLgoKVHdvIG1vcmUgdGhvdWdodHMgd2hpY2ggY2FtZSB0byBtZSBzaW5jZSBtb25kYXk6Cgot
IFdoaWNoIG9mIHRoZSBwbGF0Zm9ybXMgZGlkIHlvdSBhY3R1YWxseSB0ZXN0ID8KICAoSSB3b3Vs
ZCBiZSBhc3RvbmlzaGVkIGlmIEdSVUJfSU5TVEFMTF9QTEFURk9STV9JMzg2X0VGSSBhbmQKICBH
UlVCX0lOU1RBTExfUExBVEZPUk1fWDg2XzY0X0VGSSB3ZXJlIGFtb25nIHRoZW0sIGJlY2F1c2Ug
ZWxzZSB4b3JyaXNvCiAgc2hvdWxkIGhhdmUgdGhyb3duIGFib3ZlIGVycm9yLikKCi0gVGhlIG5l
dyBuYW1lICJCT09UeDY0LkVGSSIgaXNuJ3QgYWN0dWFsbHkgYWxsIHVwcGVyY2FzZS4KICBJIGFt
IGF3YXJlIHRoYXQgdGhlIHNwZWNzIGluZGVlZCBtZW50aW9uIHRoZSBuYW1lIHRoYXQgd2F5IGlu
IFVFRkkgMi44CiAgdGFibGUgMTUuIEJ1dCB0aGF0IHRhYmxlIGlzIG9idmlvdXNseSBidWdneSBi
eSBjYWxsaW5nIGluIGNvbHVtbiAxCiAgYWxsIHRocmVlIFJJU0MtViBhcmNoaXRlY3R1cmVzICIz
Mi1iaXQiLgogIFNvIHRoZSBsb3dlcmNhc2UgIngiIGluICJCT09UeDY0LkVGSSIgbWlnaHQgYmUg
YW4gb2xkIHR5cG8gaW4gdGhlIHNwZWNzLgogIChJdCdzIGFscmVhZHkgcHJlc2VudCBpbiBVRUZJ
IDIuNCB0YWJsZSAxMi4pCgoKSGF2ZSBhIG5pY2UgZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
