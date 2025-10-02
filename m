Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0570ACAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 15:39:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4LNp-0003Bo-CF; Thu, 02 Oct 2025 11:38:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4LNm-0003Bc-A8
 for grub-devel@gnu.org; Thu, 02 Oct 2025 11:38:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4LNd-0004TY-SC
 for grub-devel@gnu.org; Thu, 02 Oct 2025 11:38:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33022 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S78670AblJBPiF (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Oct 2025 17:38:05 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Oct 2025 17:38:03 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v3 3/9] util/grub-editenv: add fs_envblk write helper
Message-ID: <20251002153803.y6p2fupjukdcvkaz@tomti.i.net-space.pl>
References: <20251002064622.154952-1-mchang@suse.com>
 <20251002064622.154952-4-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251002064622.154952-4-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDI6NDY6MTZQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlzIHBhdGNoIGFkZHMgdGhlIGZ1bmN0aW9uIGZzX2Vu
dmJsa193cml0ZSB0byB1cGRhdGUgdGhlIHJlc2VydmVkCj4gZW52aXJvbm1lbnQgYmxvY2sgb24g
ZGlzay4gVGhlIGhlbHBlciB0YWtlcyBhbiBpbiBtZW1vcnkgZW52YmxrIGJ1ZmZlcgo+IGFuZCB3
cml0ZXMgaXQgYmFjayB0byB0aGUgZGV2aWNlIGF0IHRoZSBsb2NhdGlvbiBkZWZpbmVkIGJ5IHRo
ZQo+IGZzX2VudmJsayBzcGVjaWZpY2F0aW9uLiBJdCBwZXJmb3JtcyBzaXplIGNoZWNrcyBhbmQg
dXNlcyBmaWxlIHN5bmMgdG8KPiBlbnN1cmUgdGhhdCB0aGUgdXBkYXRlZCBkYXRhIGlzIGZsdXNo
ZWQuCj4KPiBUaGUgaGVscGVyIGlzIGFsc28gYWRkZWQgaW50byB0aGUgZnNfZW52YmxrIG9wcyB0
YWJsZSwgdG9nZXRoZXIgd2l0aCB0aGUKPiBvcGVuIGhlbHBlciBmcm9tIHRoZSBwcmV2aW91cyBw
YXRjaC4gV2l0aCB0aGlzIGNoYW5nZSB0aGUgYmFzaWMgaW5wdXQKPiBhbmQgb3V0cHV0IHBhdGgg
Zm9yIGFuIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIGlzIGNvbXBsZXRlLiBUaGUKPiBjaG9p
Y2Ugb2Ygd2hpY2ggdmFyaWFibGVzIHNob3VsZCBiZSB3cml0dGVuIGV4dGVybmFsbHkgd2lsbCBi
ZSBoYW5kbGVkCj4gYnkgbGF0ZXIgcGF0Y2hlcy4KPgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwg
Q2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBh
MTNAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
