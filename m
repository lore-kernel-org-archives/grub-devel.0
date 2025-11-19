Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6EE5ECF58E8
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 20:36:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLouR-0002ID-Df; Wed, 19 Nov 2025 15:36:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLouQ-0002Ge-7S
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:36:10 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLouO-00078f-Sr
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:36:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38550 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281390AblKSUgH (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 19 Nov 2025 21:36:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 19 Nov 2025 21:36:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: sudhakar@linux.ibm.com, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v1] linux/ofpath: Add missing strdup failure checks
Message-ID: <20251119203605.fgodiw7zunrgvbgo@tomti.i.net-space.pl>
References: <mailman.8407.1763554318.1058.grub-devel@gnu.org>
 <f62a0f5d446db19b37fc053130448127@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f62a0f5d446db19b37fc053130448127@linux.ibm.com>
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

T24gV2VkLCBOb3YgMTksIDIwMjUgYXQgMDc6MTg6NTJQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gT24gMjAyNS0xMS0xOSAxNzo0MSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcg
d3JvdGU6Cj4gPiBNZXNzYWdlOiAxCj4gPiBEYXRlOiBXZWQsIDE5IE5vdiAyMDI1IDE1OjMwOjQ3
ICswNTMwCj4gPiBGcm9tOiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5j
b20+Cj4gPiBUbzogZ3J1Yi1kZXZlbEBnbnUub3JnCj4gPiBDYzogU3VkaGFrYXIgS3VwcHVzYW15
IDxzdWRoYWthckBsaW51eC5pYm0uY29tPiwgc3NyaXNoQGxpbnV4LmlibS5jb20sCj4gPiAJc3Jp
ZGhhcm1AbGludXguaWJtLmNvbSwgc3RlZmFuYkBsaW51eC5pYm0uY29tCj4gPiBTdWJqZWN0OiBb
UEFUQ0ggdjFdIGxpbnV4L29mcGF0aDogQWRkIG1pc3Npbmcgc3RyZHVwIGZhaWx1cmUgY2hlY2tz
Cj4gPiBNZXNzYWdlLUlEOiA8MjAyNTExMTkxMDAwNDcuNjU3My0xLXN1ZGhha2FyQGxpbnV4Lmli
bS5jb20+Cj4gPgo+ID4gU2VnbWVudGF0aW9uIGZhdWx0cyBvciB1bmRlZmluZWQgYmVoYXZpb3Vy
IG1heSByZXN1bHQgZnJvbSBhIG51bGwKPiA+IHBvaW50ZXIKPiA+IGRlcmVmZXJlbmNlIGluIHN0
cmlwX3RyYWlsaW5nX2RpZ2l0cyBhbmQgZ3J1Yl91dGlsX2Rldm5hbWVfdG9fb2ZwYXRoIGlmCj4g
PiBzdHJkdXAoKSBmYWlscy4gVGhlcmVmb3JlLCBJIGFkZGVkIGEgTlVMTCBjaGVjayB0byBmaXgg
dGhpcy4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2Fy
QGxpbnV4LmlibS5jb20+Cj4gPiBSZXZpZXdlZC1ieTogU3Jpc2ggU3Jpbml2YXNhbiA8c3NyaXNo
QGxpbnV4LmlibS5jb20+Cj4gPiAtLS0KPgo+IFJldmlld2VkLWJ5OsKgQXZuaXNowqBDaG91aGFu
wqA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5p
ZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
