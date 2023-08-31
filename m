Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B4BE9C83F35
	for <grub-devel@archiver.kernel.org>; Thu, 31 Aug 2023 17:47:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbllR-0005qx-1t; Thu, 31 Aug 2023 13:47:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbllE-0005lx-Hv
 for grub-devel@gnu.org; Thu, 31 Aug 2023 13:47:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbllC-00021X-1Y
 for grub-devel@gnu.org; Thu, 31 Aug 2023 13:47:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46724 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2193752AbjHaRqx (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 31 Aug 2023 19:46:53 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 31 Aug 2023 19:46:52 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Anthony PERARD <anthony.perard@citrix.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] templates/linux_xen: Fix XSM entries generation
Message-ID: <20230831174652.6ytmbpnhwyhjjf6r@tomti.i.net-space.pl>
References: <20230815140053.54547-1-anthony.perard@citrix.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230815140053.54547-1-anthony.perard@citrix.com>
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

T24gVHVlLCBBdWcgMTUsIDIwMjMgYXQgMDM6MDA6NTNQTSArMDEwMCwgQW50aG9ueSBQRVJBUkQg
dmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gSXQgdHVybnMgb3V0IHRoYXQgc2V0dGluZyAkeGVuX3Zl
cnNpb24gaW4gbGludXhfZW50cnlfeHNtKCkgb3ZlcnJpZGUKPiAkeGVuX3ZlcnNpb24gaW4gdGhl
IGxvb3Agb3ZlciAkeGVuX2xpc3QuIFRoaXMgbWVhbnMgdGhhdCBvbmx5IG9uZQoKcy94ZW5fbGlz
dC9yZXZlcnNlX3NvcnRlZF94ZW5fbGlzdC8/CgpJIGV4cGVjdCB5b3UgYmFzZWQgeW91ciBwYXRj
aCBvbiBlYXJsaWVyIHZlcnNpb24gb2YgdGhlIEdSVUIgd2hpY2ggdXNlZAokeGVuX2xpc3QgaW4g
ZmFjdC4gRGlkIG5vdCB5b3U/IEFuZCB0aGlzIGJyaW5ncyBhbm90aGVyIHF1ZXN0aW9uLgpJcyB0
aGlzIHBhdGNoZWQgYmFzZWQgb24gbGF0ZXN0IEdSVUIgZ2l0IG1hc3RlciBicmFuY2g/Cgo+IGVu
dHJ5IHBlciBYZW4gdmVyc2lvbiBpcyBnb2luZyB0byBlbmFibGUgWFNNLCBidXQgYWxsIGZ1cnRo
ZXIgZW50cmllcwo+IGFyZSBnb2luZyB0byBoYXZlICIoWFNNIGVuYWJsZWQpIiBpbiB0aGVpciB0
aXRsZXMgd2l0aG91dCBlbmFibGluZwo+IFhTTS4KPgo+IFdoZW4gYSAieGVucG9saWN5LSR4ZW5f
dmVyc2lvbiIgZmlsZSB3YXMgZm91bmQgZm9yIHRoZSBjdXJyZW50Cj4gJHhlbl92ZXJzaW9uLCBp
dCB3b3VsZCBiZSBvdmVyd3JpdGUgJHhlbl92ZXJzaW9uIHRvIGFkZCAiKFhTTQoKcy9iZS8vCgo+
IGVuYWJsZWQpIiB0byB0aGUgbWVudSBlbnRyeSB0aXRsZS4gT25jZSBjaGFuZ2UsIHRoZSBuZXh0
IGNhbGwgdG8KCnMvY2hhbmdlL3VwZGF0ZWQvPwoKPiBsaW51eF9lbnRyeV94c20oKSB3b3VsZCBh
bHNvIGhhdmUgdGhpcyBtb2RpZmllZCAkeGVuX3ZlcnNpb24gYW5kIHdvdWxkCj4gbG9vayBmb3Ig
dGhlIGZpbGUgInhlbnBvbGljeS0qKFhTTSBlbmFibGVkKSIgYW5kIGZhaWwuCj4KPiBTaWduZWQt
b2ZmLWJ5OiBBbnRob255IFBFUkFSRCA8YW50aG9ueS5wZXJhcmRAY2l0cml4LmNvbT4KCk90aGVy
d2lzZSBwYXRjaCBMR1RNLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
