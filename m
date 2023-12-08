Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 80711C4167B
	for <grub-devel@archiver.kernel.org>; Fri,  8 Dec 2023 12:21:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rBZql-0001rf-Uw; Fri, 08 Dec 2023 07:20:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rBZqj-0001rS-Kc
 for grub-devel@gnu.org; Fri, 08 Dec 2023 07:20:57 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rBZqi-0002K0-7w
 for grub-devel@gnu.org; Fri, 08 Dec 2023 07:20:57 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53916 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2207810AbjLHMUn (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 8 Dec 2023 13:20:43 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 8 Dec 2023 13:20:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: Olaf Hering <olaf@aepfle.de>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Axtens <dja@axtens.net>, Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v3 1/3] Allow explicit module dependencies
Message-ID: <20231208122037.cdmdbxctlswxvtsn@tomti.i.net-space.pl>
References: <20231116153740.23512-1-osteffen@redhat.com>
 <20231116153740.23512-2-osteffen@redhat.com>
 <20231206091906.3da4f6b5.olaf@aepfle.de>
 <20231206152453.ybgu63aituntxmyb@tomti.i.net-space.pl>
 <20231206163929.64c90fca.olaf@aepfle.de>
 <20231206163953.4et3yfdcn5nclngc@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231206163953.4et3yfdcn5nclngc@tomti.i.net-space.pl>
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

T24gV2VkLCBEZWMgMDYsIDIwMjMgYXQgMDU6Mzk6NTNQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFdlZCwgRGVjIDA2LCAyMDIzIGF0IDA0OjM5OjI5UE0gKzAxMDAsIE9sYWYgSGVy
aW5nIHdyb3RlOgo+ID4gV2VkLCA2IERlYyAyMDIzIDE2OjI0OjUzICswMTAwIERhbmllbCBLaXBl
ciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD46Cj4gPgo+ID4gPiBDb3VsZCB5b3UgcHJvdmlkZSB1cyBl
eGFjdCBzdGVwcyB0byByZXByb2R1Y2UgdGhlIHByb2JsZW0/Cj4gPgo+ID4gU29tZXRoaW5nIGxp
a2UgdGhpcz8KPiA+Cj4gPiBta2RpciAuYgo+ID4gY2QgJF8KPiA+IC4uL2dydWItc3JjLWRpci9j
b25maWd1cmUgW29wdGlvbnNdCj4KPiBVZ2gsIHllYWgsIHRoZSBmaWxlIGlzIG1pc3NpbmcgaW4g
dGhpcyBjYXNlLiBPbGl2ZXIsIGNvdWxkIHlvdSBmaXggdGhhdD8KPgo+ID4gQSBicmllZiBsb29r
IGF0IHRoZSBzb3VyY2VzIGluZGljYXRlcyB0aGUgbmV3IGZpbGUgY291bGQgYmUgZ2VuZXJhdGVk
IGR1cmluZyBidWlsZCwgd2l0aCAiZWNobyBjb250ZW50ID4gJEAiLgo+Cj4gT3IgY29weSBvcmln
aW5hbCBmaWxlLi4uIEJ1dCBnZW5lcmF0aW9uIGNhbiBiZSBhIGJpdCBtb3JlIHVuaXZlcnNhbC4u
LgoKT2xpdmVyLCBwaW5nPwoKSSByZWFsbHkgd2FudCB0byBjdXQgcmVsZWFzZSBuZXh0IHdlZWsg
YW5kIHRoaXMgaXMgYSBibG9ja2VyLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
