Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3E75C3DA4A
	for <grub-devel@archiver.kernel.org>; Wed, 14 Aug 2024 11:55:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seCaN-0006yV-Bi; Wed, 14 Aug 2024 07:54:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seCaK-0006xs-T2
 for grub-devel@gnu.org; Wed, 14 Aug 2024 07:54:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seCaJ-000319-KU
 for grub-devel@gnu.org; Wed, 14 Aug 2024 07:54:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33082 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2139668AbkHNLye (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 14 Aug 2024 13:54:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 14 Aug 2024 13:54:32 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, development@efficientek.com, phcoder@gmail.com
Subject: Re: [PATCH] tests: Let grub_cmd_cryptomount by default operate in
 /tmp rather than in /
Message-ID: <20240814115432.e52bcpw3qtaznhe2@tomti.i.net-space.pl>
References: <20240813135925.ag7ta3ftsea4icgo@tomti.i.net-space.pl>
 <837304000332993039@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <837304000332993039@scdbackup.webframe.org>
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

T24gVHVlLCBBdWcgMTMsIDIwMjQgYXQgMDY6MTQ6NDBQTSArMDIwMCwgVGhvbWFzIFNjaG1pdHQg
d3JvdGU6Cj4gSGksCj4KPiB0aGlua2luZyBtb3JlIGkgYmVsaWV2ZSB0aGF0IHRoZSBjdXJyZW50
bHkgdXNlZCBta2RpciBvcHRpb24gLXAgaXMKPiBpbmFwcHJvcHJpYXRlIGluICB0ZXN0cy9ncnVi
X2NtZF9jcnlwdG9tb3VudC5pbiAuCj4KPiBJdCBoYW1wZXJzIHByb3BlciBjbGVhbnVwIGJlY2F1
c2UgdGhlIHNjcmlwdCBjYW5ub3Qga25vdyBob3cgbWFueQo+IGRpcmVjdG9yaWVzIGluIHRoZSBw
YXRoIHRvIFRNUERJUiB3ZXJlIGNyZWF0ZWQgYW5kIG5lZWQgdG8gYmUgcmVtb3ZlZC4KPiBJdCBp
cyB1bnVzdWFsIGJlY2F1c2UgYWJvdXQgYWxsIG90aGVyIHRlc3RzIGluIEdSVUIgYXNzdW1lIHRo
YXQgbm9uLWVtcHR5Cj4gVE1QRElSIG9yIGl0cyBkZWZhdWx0ICIvdG1wIiBsZWFkIHRvIGFuIGV4
aXN0aW5nIGRpcmVjdG9yeS4KPiAoQXQgbGVhc3QgbXkgbG9jYWwgbWt0ZW1wKDEpIHJlZnVzZXMg
b24gbm9uLWV4aXN0aW5nIGNvbXBvbmVudHMgaW4KPiB0aGUgcGF0aC4pCj4KPiBJZiBpIHJlYWQg
bm8gb2JqZWN0aW9ucywgaSB3aWxsIHByb3Bvc2UgcmVtb3ZhbCBvZiAtcCBpbiBwYXRjaCB2Mi4K
CkkgYW0gT0sgd2l0aCB0aGlzIGNoYW5nZSBidXQgSSB3b3VsZCB3YW50IHRvIGhlYXIgR2xlbm4n
cyBhbmQgVmxhZGltaXIncwpvcGluaW9uIGhlcmUuCgpEYW5pZWwKClBTIEkgaGF2ZSBmaXhlZCBH
bGVubidzIGVtYWlsIGFkZHJlc3MuLi4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
