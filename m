Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A89BC27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 16:05:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI9Qd-0004On-An; Fri, 14 Jun 2024 12:05:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sI9QX-0004LO-MD
 for grub-devel@gnu.org; Fri, 14 Jun 2024 12:05:23 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sI9QW-0006KE-3w
 for grub-devel@gnu.org; Fri, 14 Jun 2024 12:05:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37514 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2172245AbkFNQFS (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Jun 2024 18:05:18 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Jun 2024 18:05:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] docs: document fdtdump command
Message-ID: <20240614160517.nv5w2hp7flbbxo77@tomti.i.net-space.pl>
References: <20240612111229.737034-1-tobias.heider@canonical.com>
 <20240612111229.737034-2-tobias.heider@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612111229.737034-2-tobias.heider@canonical.com>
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

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDE6MTI6MjlQTSArMDIwMCwgVG9iaWFzIEhlaWRlciB3
cm90ZToKPiBTaWduZWQtb2ZmLWJ5OiBUb2JpYXMgSGVpZGVyIDx0b2JpYXMuaGVpZGVyQGNhbm9u
aWNhbC5jb20+Cj4gLS0tCj4gIGRvY3MvZ3J1Yi50ZXhpIHwgMjYgKysrKysrKysrKysrKysrKysr
KysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1n
aXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCj4gaW5kZXggZjNiZGMyNTY0Li5h
MDUwZGMwZmMgMTAwNjQ0Cj4gLS0tIGEvZG9jcy9ncnViLnRleGkKPiArKysgYi9kb2NzL2dydWIu
dGV4aQo+IEBAIC00MzczLDYgKzQzNzMsNyBAQCB5b3UgZm9yZ2V0IGEgY29tbWFuZCwgeW91IGNh
biBydW4gdGhlIGNvbW1hbmQgQGNvbW1hbmR7aGVscH0KPiAgKiBldmFsOjogICAgICAgICAgICAg
ICAgICAgICAgICBFdmFsdWF0ZSBhZ3J1bWVudHMgYXMgR1JVQiBjb21tYW5kcwo+ICAqIGV4cG9y
dDo6ICAgICAgICAgICAgICAgICAgICAgIEV4cG9ydCBhbiBlbnZpcm9ubWVudCB2YXJpYWJsZQo+
ICAqIGZhbHNlOjogICAgICAgICAgICAgICAgICAgICAgIERvIG5vdGhpbmcsIHVuc3VjY2Vzc2Z1
bGx5Cj4gKyogZmR0ZHVtcDo6ICAgICAgICAgICAgICAgICAgICAgUmV0cmlldmUgZGV2aWNlIHRy
ZWUgaW5mb3JtYXRpb24KPiAgKiBmd3NldHVwOjogICAgICAgICAgICAgICAgICAgICBSZWJvb3Qg
aW50byB0aGUgZmlybXdhcmUgc2V0dXAgbWVudQo+ICAqIGdkYmluZm86OiAgICAgICAgICAgICAg
ICAgICAgIFByb3ZpZGUgaW5mbyBmb3IgZGVidWdnaW5nIHdpdGggR0RCCj4gICogZ2V0dGV4dDo6
ICAgICAgICAgICAgICAgICAgICAgVHJhbnNsYXRlIGEgc3RyaW5nCj4gQEAgLTQ5MDQsNiArNDkw
NSwzMSBAQCBzdWNoIGFzIEBjb2Rle2lmfSBhbmQgQGNvZGV7d2hpbGV9IChAcHhyZWZ7U2hlbGwt
bGlrZSBzY3JpcHRpbmd9KS4KPiAgQGVuZCBkZWZmbgo+Cj4KPiArQG5vZGUgZmR0ZHVtcAo+ICtA
c3Vic2VjdGlvbiBmZHRkdW1wCj4gKwo+ICtAZGVmZm4gQ29tbWFuZCBmZHRkdW1wIEAKPiArIFtA
b3B0aW9uey0tcHJvcH0gQHZhcntwcm9wfV0gQAo+ICsgW0BvcHRpb257LS1zZXR9IEB2YXJ7dmFy
aWFibGV9XQo+ICtSZXRyaWV2ZSBkZXZpY2UgdHJlZSBpbmZvcm1hdGlvbi4KPiArCj4gK1RoZSBA
Y29tbWFuZHtmZHRkdW1wfSBjb21tYW5kIHJldHVybnMgdGhlIHZhbHVlIG9mIGEgcHJvcGVydHkg
aW4gdGhlIGRldmljZQo+ICt0cmVlIHByb3ZpZGVkIGJ5IHRoZSBmaXJtd2FyZS4gIFRoZSBAb3B0
aW9uey0tcHJvcH0gb3B0aW9uIGRldGVybWluZXMgd2hpY2gKPiArcHJvcGVydHkgdG8gc2VsZWN0
Lgo+ICsKPiArVGhlIGRlZmF1bHQgYWN0aW9uIGlzIHRvIHByaW50IHRoZSB2YWx1ZSBvZiB0aGUg
cmVxdWVzdGVkIGZpZWxkIHRvIHRoZSBjb25zb2xlLAo+ICtidXQgYSB2YXJpYWJsZSBuYW1lIGNh
biBiZSBzcGVjaWZpZWQgd2l0aCBAb3B0aW9uey0tc2V0fSB0byBzdG9yZSB0aGUgdmFsdWUKPiAr
aW5zdGVhZCBvZiBwcmludGluZyBpdC4KPiArCj4gK0ZvciBleGFtcGxlLCB0aGlzIHdpbGwgc3Rv
cmUgYW5kIHRoZW4gZGlzcGxheSB0aGUgbW9kZWwgc3RyaW5nLgo+ICsKPiArQGV4YW1wbGUKPiAr
ZmR0ZHVtcCAtLXByb3AgbW9kZWwgLS1zZXQgbWFjaGluZV9tb2RlbAo+ICtlY2hvICRtYWNoaW5l
X21vZGVsCj4gK0BlbmQgZXhhbXBsZQo+ICtAZW5kIGRlZmZuCgpQbGVhc2UgbWVyZ2UgdGhlIGRv
YyB1cGRhdGUgd2l0aCBwYXRjaCAjMS4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
