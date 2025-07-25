Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5790C87FCA
	for <grub-devel@archiver.kernel.org>; Fri, 25 Jul 2025 16:04:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ufKuQ-0001jH-KP; Fri, 25 Jul 2025 12:04:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ufKuM-0001fx-ND
 for grub-devel@gnu.org; Fri, 25 Jul 2025 12:04:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ufKuJ-0006rR-Vb
 for grub-devel@gnu.org; Fri, 25 Jul 2025 12:04:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56578 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1843040AblGYQEX (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 25 Jul 2025 18:04:23 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 25 Jul 2025 18:04:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Aaron Rainbolt <arraybolt3@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [RESEND PATCH v3 0/1] kern/xen: Add Xen command line parsing
Message-ID: <20250725160421.ksn73utlhyw2p4qx@tomti.i.net-space.pl>
References: <20250721184225.0fdd5913@kf-m2g5>
 <20250725124330.dbefpj3v5vopddcc@tomti.i.net-space.pl>
 <CAFfBHfZR6+vbB1MTQyc_JW58t=FwLsXr3CCVQ53AWCWpj7sqHw@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAFfBHfZR6+vbB1MTQyc_JW58t=FwLsXr3CCVQ53AWCWpj7sqHw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gRnJpLCBKdWwgMjUsIDIwMjUgYXQgMDk6MzE6MjhBTSAtMDUwMCwgQWFyb24gUmFpbmJvbHQg
d3JvdGU6Cj4gT24gRnJpLCBKdWwgMjUsIDIwMjUgYXQgNzo0M+KAr0FNIERhbmllbCBLaXBlciA8
ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4gPgo+ID4gSGV5LAo+ID4KPiA+IEkgd2lsbCBy
ZXZpZXcgdGhpcyBwYXRjaCBzZXQgd2hlbiB5b3UgQ0MgWGVuLWRldmVsIE1MLiBJIGhhdmUgYXNr
ZWQKPiA+IGFib3V0IHRoaXMgbGFzdCB0aW1lLi4uCj4KPiBIaSBEYW5pZWwsIHRoZSBWMyB2ZXJz
aW9uIG9mIHRoaXMgcGF0Y2ggKHdoaWNoIGlzIHRoZSBzYW1lIGFzIHRoaXMKPiB2ZXJzaW9uLCBq
dXN0IGJhc2VkIG9uIGEgbm93LW9sZGVyIGNvbW1pdCkgd2FzIGFscmVhZHkgc2VudCB0byB0aGUK
PiBYZW4tZGV2ZWwgTUwsIGFzIGNhbiBiZSBzZWVuIGF0IFsxXSwgWzJdLiBJIGRpZCBmb3JnZXQg
dG8gcmVzZW5kIHRoZQo+IHBhdGNoIHRvIHRoZSBYZW4tZGV2ZWwgTUwgd2hlbiBJIHJlc2VudCBp
dCB0byBHcnViLWRldmVsLCBidXQgaXQgaGFzCj4gYWxyZWFkeSBoYWQgd2VsbCBvdmVyIGEgbW9u
dGggdG8gYmUgcmV2aWV3ZWQgYnkgdGhlIFhlbiB0ZWFtIHdpdGggbm8KPiByZXNwb25zZS4gSWYg
eW91IHdpc2ggZm9yIG1lIHRvIHJlc2VuZCBpdCBhZ2FpbiwgSSB3aWxsIGRvIHNvIChidXQgbm90
Cj4gY29weSB0aGUgR3J1Yi1kZXZlbCBNTCBvbiBpdCBzbyBhcyB0byBhdm9pZCBleGNlc3NpdmUg
bm9pc2UpLgoKUGxlYXNlIHJlc2VuZCB0aGUgc2FtZSBwYXRjaC9lbWFpbCB0byBncnViLWRldmVs
IGFuZCBYZW4tZGV2ZWwgYXQgdGhlCnNhbWUgdGltZS4gVGhlcmUgaXMgYSBjaGFuY2Ugc29tZWJv
ZHkgd2lsbCBqdW1wIGluIGlmIGhlIHNlZXMgc29tZQppbnRlcmVzdCBvbiB0aGUgR1JVQiBzaWRl
LgoKPiBbMV0gaHR0cHM6Ly9saXN0cy54ZW5wcm9qZWN0Lm9yZy9hcmNoaXZlcy9odG1sL3hlbi1k
ZXZlbC8yMDI1LTA2L21zZzAwMjk4Lmh0bWwKPiBbMl0gaHR0cHM6Ly9saXN0cy54ZW5wcm9qZWN0
Lm9yZy9hcmNoaXZlcy9odG1sL3hlbi1kZXZlbC8yMDI1LTA2L21zZzAwMjk5Lmh0bWwKCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
