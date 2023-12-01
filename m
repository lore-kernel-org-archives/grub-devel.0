Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5026BC4167B
	for <grub-devel@archiver.kernel.org>; Fri,  1 Dec 2023 17:12:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r973R-0001Zs-V9; Fri, 01 Dec 2023 12:11:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r973Q-0001Zh-4i
 for grub-devel@gnu.org; Fri, 01 Dec 2023 12:11:52 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r973B-0004d2-Gm
 for grub-devel@gnu.org; Fri, 01 Dec 2023 12:11:51 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58674 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2207107AbjLARLf (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 1 Dec 2023 18:11:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 1 Dec 2023 18:11:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, Daniel Axtens <dja@axtens.net>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v3 0/3] Bli: fix hidden module dependency
Message-ID: <20231201171133.buvuj5ifmwloiryn@tomti.i.net-space.pl>
References: <20231116153740.23512-1-osteffen@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231116153740.23512-1-osteffen@redhat.com>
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

T24gVGh1LCBOb3YgMTYsIDIwMjMgYXQgMDQ6Mzc6MzdQTSArMDEwMCwgT2xpdmVyIFN0ZWZmZW4g
d3JvdGU6Cj4gVGhlIGJsaSBtb2R1bGUgaGFzIGEgaGlkZGVuL2ltcGxpY2l0IGRlcGVuZGVuY3kg
b24gdGhlIHBhcnRfZ3B0IG1vZHVsZS4KPiBUaGUgcGFydF9ncHQgbW9kdWxlIGhhcyB0byBiZSBs
b2FkZWQgYmVmb3JlIHRoZSBibGkgbW9kdWxlLgo+IFRoaXMgZGVwZW5kZW5jeSBpcyBub3QgcGlj
a2VkIHVwIGF1dG9tYXRpY2FsbHkgYnkgdGhlIGJ1aWxkIHN5c3RlbQo+IGJlY2F1c2UgdGhlIGJs
aSBtb2R1bGUgZG9lcyBub3QgdXNlIGFueSBmdW5jdGlvbiBvZiBwYXJ0X2dwdC4gSXQganVzdAo+
IGV4cGVjdHMgR1JVQiB0byBiZSBhYmxlIHRvIHBhcnNlIEdQVCBmb3JtYXR0ZWQgZGlza3MuCj4K
PiBUaGlzIHNlcmllcyBpbnRyb2R1Y2VzIGEgbWVjaGFuaXNtIHRoYXQgYWxsb3dzIHNwZWNpZnlp
bmcgbW9kdWxlCj4gZGVwZW5kZW5jaWVzIGV4cGxpY2l0bHkgaW4gYSBuZXcgZmlsZSBjYWxsZWQg
ZXh0cmFfZGVwcy5sc3QuCj4KPiBBbiBleHBsaWNpdCBkZXBlbmRlbmN5IGlzIHRoZW4gYWRkZWQg
Zm9yIHRoZSBibGkgbW9kdWxlIG9uIHRoZSBwYXJ0X2dwdAo+IG1vZHVsZSBhbmQgdGhlIGRvY3Vt
ZW50YXRpb24gaXMgaW1wcm92ZWQuCgpGb3IgYWxsIHBhdGNoZXMgUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCgpEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
