Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 10DF1C4332F
	for <grub-devel@archiver.kernel.org>; Tue,  7 Nov 2023 18:46:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0R51-00038D-0d; Tue, 07 Nov 2023 13:45:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0R4s-00031d-Vj
 for grub-devel@gnu.org; Tue, 07 Nov 2023 13:45:30 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0R4q-0001Pd-7I
 for grub-devel@gnu.org; Tue, 07 Nov 2023 13:45:29 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39232 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2195207AbjKGSpZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 7 Nov 2023 19:45:25 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 7 Nov 2023 19:45:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sebastian Andrzej Siewior <sebastian@breakpoint.cc>
Cc: grub-devel@gnu.org, ailiop@suse.com,
 Andrey Albershteyn <aalbersh@redhat.com>, mlewando@redhat.com
Subject: Re: [PATCH] fs/xfs: add large extent counters incompat feature support
Message-ID: <20231107184524.45osyao6ayau436a@tomti.i.net-space.pl>
References: <20231026095339.31802-1-ailiop@suse.com>
 <20231026155552.3907026-1-aalbersh@redhat.com>
 <20231030184843.wa7rbswuljse7lmk@tomti.i.net-space.pl>
 <20231106181717.yhkhdygwdimfr7yc@tomti.i.net-space.pl>
 <20231106215300.OC12cUMb@breakpoint.cc>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231106215300.OC12cUMb@breakpoint.cc>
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

T24gTW9uLCBOb3YgMDYsIDIwMjMgYXQgMTA6NTM6MDBQTSArMDEwMCwgU2ViYXN0aWFuIEFuZHJ6
ZWogU2lld2lvciB3cm90ZToKPiBPbiAyMDIzLTExLTA2IDE5OjE3OjE3IFsrMDEwMF0sIERhbmll
bCBLaXBlciB3cm90ZToKPiA+IFNlYmFzdGlhbiwgZGlkIHlvdSBoYXZlIGEgY2hhbmNlIHRvIHRl
c3QgdGhpcyBwYXRjaD8KPgo+IEp1c3QgZGlkIHNvLgo+Cj4gVGVzdGVkLWJ5OiBTZWJhc3RpYW4g
QW5kcnplaiBTaWV3aW9yIDxzZWJhc3RpYW5AYnJlYWtwb2ludC5jYz4KCkNvb2whIFRoYW5rcyBh
IGxvdCEKCj4gSSBoYWQgdGhlIHByZXZpb3VzIHR3byBwbHVzIHRoaXMgb25lLiBEaWQgdGhlIHBy
ZXZpb3VzIHR3byBnZXQgbWVyZ2VkIGluCj4gdGhlIG1lYWludGltZSBvciBhcmUgdGhleSBzdGls
bCB1bmRlcmUgcmV2aWV3PwoKSSBtZXJnZWQgdGhlbSBpbiB0aGUgbWVhbnRpbWUuCgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
