Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45C10EEAA4E
	for <grub-devel@archiver.kernel.org>; Thu, 14 Sep 2023 14:45:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgnaU-0003sJ-2d; Thu, 14 Sep 2023 10:44:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgnaP-0003s0-O1
 for grub-devel@gnu.org; Thu, 14 Sep 2023 10:44:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qgnaO-0001FN-6s
 for grub-devel@gnu.org; Thu, 14 Sep 2023 10:44:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35598 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2202161AbjINOor (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Sep 2023 16:44:47 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Sep 2023 16:44:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] More ls improvements
Message-ID: <20230914144446.zjmblloaxb6qpedo@tomti.i.net-space.pl>
References: <cover.1692039025.git.development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1692039025.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gTW9uLCBBdWcgMTQsIDIwMjMgYXQgMDE6NTc6MDZQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gQ3VycmVudGx5IHdoZW4gZ2l2ZW4gYSBwYXRoIHRvIGEgZmlsZSwgbHMgd2lsbCBv
cGVuIHRoZSBmaWxlIHRvIGRldGVybWluZQo+IGlmIGl0cyBpcyB2YWxpZCBhbmQgdGhlbiBydW4g
dGhlIGFwcHJvcHJpYXRlIHByaW50IGZ1bmN0aW9uLCBpbiBjb250cmFzdCB0bwo+IGRpcmVjdG9y
eSBhcmd1bWVudHMgdGhhdCB1c2UgdGhlIGRpcmVjdG9yeSBpdGVyYXRvciBhbmQgY2FsbGJhY2sg
b24gZWFjaAo+IGZpbGUuIE9uZSBpc3N1ZSB3aXRoIHRoaXMgaXMgdGhhdCBvcGVuaW5nIGEgZmls
ZSBkb2VzIG5vdCBhbGxvdyBhY2Nlc3MgdG8KPiBpdHMgbW9kaWZpY2F0aW9uIHRpbWUgaW5mb3Jt
YXRpb24sIHdoZXJlYXMgdGhlIGluZm8gb2JqZWN0IGZyb20gdGhlIGNhbGxiYWNrCj4gY2FsbGVk
IGJ5IHRoZSBkaXJlY3RvcnkgaXRlcmF0b3IgZG9lcyBhbmQgdGhlIGxvbmdsaXN0IHByaW50IGZ1
bmN0aW9uIHdpbGwKPiBwcmludCB0aGUgbW9kaWZpY2F0aW9uIHRpbWUgaWYgcHJlc2VudC4gVGhl
IHJlc3VsdCBpcyB0aGF0IHdoZW4gbG9uZ2xpc3RpbmcKPiBscyBhcmd1bWVudHMsIGRpcmVjdG9y
eSBhcmd1bWVudHMgc2hvdyBtb2RpdGljYXRpb24gdGltZXMgYnV0IGZpbGUgYXJndW1lbnRzCj4g
ZG8gbm90LiBQYXRjaCAyIHJlY3RpZmllcyB0aGlzIGFuIGluIHRoZSBwcm9jZXNzIHNpbXBsaWZp
ZXMgdGhlIGNvZGUgcGF0aAo+IGJ5IHVzaW5nIHRoZSBkaXJlY3RvcnkgaXRlcmF0b3IgZm9yIGZp
bGUgYXJndW1lbnRzIGFzIHdlbGwuCj4KPiBUaGUgaW1wbGVtZW50YXRpb24gb2YgcGF0Y2ggMiBl
eHBvc2VkIGEgYnVnIGluIGdydWJfZGlza19yZWFkKCkgd2hpY2ggaXMKPiBmaXhlZCBpbiBwYXRj
aCAxLgo+Cj4gUGF0Y2hlcyAzIGFuZCA0IGFpbSB0byBtYWtlIHRoZSBvdXRwdXQgb2YgR1JVQidz
IGxzIGxvb2sgbW9yZSBsaWtlIEdOVSdzCj4gbHMgb3V0cHV0LiBBbmQgcGF0Y2ggNCBhbHNvIGZp
eGVzIGFuIGlzc3VlIHdoZXJlIHRoZXJlIGFyZSBibGFuayBsaW5lcwo+IGJldHdlZW4gY29uc2Vj
dXRpdmUgZmlsZSBhcmd1bWVudHMuCgpUaGlzIHNlcmllcyBpcyBuaWNlIGltcHJvdmVtZW50IGFu
ZCBkb2VzIG5vdCBwb3NlIHNpZ25pZmljYW50IHJlZ3Jlc3Npb24KcmlzayBmb3IgdGhlIHJlbGVh
c2UuIEF0IGxlYXN0IEkgY2Fubm90IHNlZSBpdC4uLiA6LSkKClNvLCBSZXZpZXdlZC1ieTogRGFu
aWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
