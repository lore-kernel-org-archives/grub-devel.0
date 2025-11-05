Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 31DC9CCFA0D
	for <grub-devel@archiver.kernel.org>; Wed,  5 Nov 2025 19:28:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGjBX-0002Jt-Ir; Wed, 05 Nov 2025 14:28:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGjBW-0002Jh-U6
 for grub-devel@gnu.org; Wed, 05 Nov 2025 14:28:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vGjBV-0002Ji-Bd
 for grub-devel@gnu.org; Wed, 05 Nov 2025 14:28:46 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39698 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78670AblKET2o (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 5 Nov 2025 20:28:44 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 5 Nov 2025 20:28:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Hamilton <adhamilt@gmail.com>,
	Leo Sandoval <lsandova@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: make check: error on erofs_test
Message-ID: <20251105192843.ovv7y7sqjuotzxl3@tomti.i.net-space.pl>
References: <CACF7NTjPq90Uh=rH2HruU2-Q9yrT6fukPPLa6yH=Jj_qnXPBEw@mail.gmail.com>
 <CA+04=DaXfiySbRYbfXA5BOLdP+e07=+ERt+MHuJ8bmzS+JA2=A@mail.gmail.com>
 <CACF7NThbpsUMeL9rMzqWg4WhuC2GSaQSY=NVUnxM2QB=qL4Vaw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CACF7NThbpsUMeL9rMzqWg4WhuC2GSaQSY=NVUnxM2QB=qL4Vaw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gRnJpLCBTZXAgMTksIDIwMjUgYXQgMTI6MTI6NTVQTSAtMDYwMCwgTGVvIFNhbmRvdmFsIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+IFRoYW5rcyBBbmRyZXcuIExldCBtZSByZWJhc2UgbXkgYnJh
bmNoIG9uIHRvcCBvZiB5b3VycyBhbmQgcmUtdGVzdC4gSSBkbyBoYXZlCj4gb3RoZXIgZml4ZXMv
aW1wcm92ZW1lbnRzIHRoYXQgSSBhbSBwbGFubmluZyB0byBzZW5kLgoKTGVvLCBBbmRyZXcsIGFu
eSBjaGFuY2UgdG8gZ2V0IHRoaXMgZml4ZWQgYmVmb3JlIHRoZSByZWxlYXNlPwoKRGFuaWVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
