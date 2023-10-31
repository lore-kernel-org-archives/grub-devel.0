Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 955D6C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 15:23:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxqaL-0001Oz-S6; Tue, 31 Oct 2023 11:23:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxqaK-0001OX-BJ
 for grub-devel@gnu.org; Tue, 31 Oct 2023 11:23:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxqaI-0000Dd-Eg
 for grub-devel@gnu.org; Tue, 31 Oct 2023 11:23:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50628 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2195207AbjJaPXN (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 31 Oct 2023 16:23:13 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 31 Oct 2023 16:23:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 8/8] debug: Display successful memory claims
Message-ID: <20231031152312.xvjpdtw2tcqhebmf@tomti.i.net-space.pl>
References: <20231027141411.822827-1-stefanb@linux.ibm.com>
 <20231027141411.822827-9-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231027141411.822827-9-stefanb@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBPY3QgMjcsIDIwMjMgYXQgMTA6MTQ6MTFBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYyB8IDEgKwo+
ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNv
cmUva2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVl
ZTEyNzUuYwo+IGluZGV4IGRiODcwZGI0Ny4uMWRhNTRkODkwIDEwMDY0NAo+IC0tLSBhL2dydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMKPiArKysgYi9ncnViLWNvcmUva2Vybi9pZWVl
MTI3NS9pZWVlMTI3NS5jCj4gQEAgLTU4Niw2ICs1ODYsNyBAQCBncnViX2llZWUxMjc1X2NsYWlt
IChncnViX2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplLCB1bnNpZ25lZCBpbnQgYWxpZ24s
Cj4KPiAgICBpZiAoSUVFRTEyNzVfQ0FMTF9FTlRSWV9GTiAoJmFyZ3MpID09IC0xKQo+ICAgICAg
cmV0dXJuIC0xOwo+ICsgIGdydWJfcHJpbnRmICgiQ0xBSU1FRDogMHgleCAoJWQgTUIpICBzaXpl
OiAlZCBNQlxuIiwgYXJncy5iYXNlLCBhcmdzLmJhc2U+PjIwLCBzaXplPj4yMCk7CgpXaHkgbm90
IGdydWJfZHByaW50ZigpPwoKLi4uIGFuZCBzL01CL01pQi8uLi4KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
