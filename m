Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94A48D20693
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 03:21:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0uaU-0002Nj-7e; Tue, 15 Oct 2024 23:20:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1t0uaO-0002My-6G
 for grub-devel@gnu.org; Tue, 15 Oct 2024 23:20:32 -0400
Received: from gate.crashing.org ([63.228.1.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1t0uaM-00040t-Cz
 for grub-devel@gnu.org; Tue, 15 Oct 2024 23:20:31 -0400
Received: from [IPv6:::1] (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 49G3JNvk024508;
 Tue, 15 Oct 2024 22:19:24 -0500
Message-ID: <478d02a04c4b086d5a04c994b41ec13cc9d4e75e.camel@kernel.crashing.org>
Subject: Re: [PATCH] Re-order grub_serial_find to fix default to com0 on
 some platforms
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Adam Williamson <awilliam@redhat.com>, grub-devel@gnu.org
Cc: nfrayer@redhat.com
Date: Wed, 16 Oct 2024 14:19:23 +1100
In-Reply-To: <e52dbe387d03213c16bcdbf98d8c823d2b2e024d.camel@redhat.com>
References: <e52dbe387d03213c16bcdbf98d8c823d2b2e024d.camel@redhat.com>
User-Agent: Evolution 3.52.3-0ubuntu1 
MIME-Version: 1.0
Received-SPF: pass client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVHVlLCAyMDI0LTEwLTE1IGF0IDExOjEwIC0wNzAwLCBBZGFtIFdpbGxpYW1zb24gd3JvdGU6
Cj4gCj4gN2IxOTJlYzRjIHJlamlnZ2VkIHRoZSBzZXJpYWwgcG9ydCBkZXRlY3Rpb24gY29kZSB3
aGVuIG5vIHBvcnQKPiBpcyBleHBsaWNpdGx5IHNwZWNpZmllZC4gQmVmb3JlIDdiMTkyZWM0YyB3
ZSBkaWQKPiBncnViX3NlcmlhbF9maW5kICgiY29tMCIpIGluIHRoaXMgY2FzZSwgd2hpY2ggb24g
KmFueSogcGxhdGZvcm0KPiB3b3VsZCByZXR1cm4gYSBwb3J0IGNhbGxlZCAiY29tMCIgaWYgb25l
IHdhcyBmb3VuZCwgb3RoZXJ3aXNlIGl0Cj4gZmVsbCB0aHJvdWdoIHRvIHRoZSBsYXRlciBibG9j
a3MgYWJvdXQgbnM4MjUwIGFuZCBpZWVlMTI3NS4KPiA3YjE5MmVjNGMgY2hhbmdlZCB0aGlzIHNv
IHdlIGRvIGdydWJfc2VyaWFsX2ZpbmQgKCJhdXRvIiksIGFuZAo+IGFkZGVkIGEgYmxvY2sgdG8g
aGFuZGxlIHRoZSAiYXV0byIgc3RyaW5nIHdoaWNoIHRyaWVzIHRvIGRldGVjdAo+IGEgcG9ydCBm
cm9tIHRoZSBTUENSIGJ5IGNhbGxpbmcgZ3J1Yl9uczgyNTBfc3Bjcl9pbml0ICgpLCB0aGVuCj4g
ZmFsbHMgdGhyb3VnaCB0byBjb20wIGlmIHRoYXQgZG9lc24ndCB3b3JrLgo+IAo+IEhvd2V2ZXIs
IHRoYXQgYmxvY2sgd2FzIHBsYWNlZCBtdWNoIGxhdGVyIHRoYW4gYSBjYWxsIHdpdGggImNvbTAi
Cj4gd291bGQgYmUgaGFuZGxlZCwgYW5kIHdhcyB3cmFwcGVkIGluIHR3byBpZmRlZnMgdGhhdCBs
aW1pdCBpdHMKPiBzY29wZS4gVGhpcyBtZWFucyB0aGF0IHdlIHdvdWxkIG5vIGxvbmdlciBkZWZh
dWx0IHRvIGNvbTAgdW5sZXNzCj4gdGhlIHJlcXVpcmVtZW50cyBvZiAqYm90aCogaWZkZWZzIGFy
ZSBtZXQuCj4gCj4gVG8gZml4IHRoaXMsIG1vdmUgdGhlIGhhbmRsaW5nIG9mICJhdXRvIiB1cCB0
byBoYXBwZW4gcmlnaHQgYWZ0ZXIKPiB0aGUgZXhhY3QgcG9ydCBuYW1lIG1hdGNoIChhbmQgYmVm
b3JlIHRoZSBtaXBzL3g4Ni9FTVUvQVJDIGlmZGVmCj4ga2lja3MgaW4pLCBhbmQgY2hhbmdlIHRo
ZSBpZmRlZiB0aGF0IGlzIG1lYW50IHRvIGJsb2NrIHVzZSBvZgo+IGdydWJfbnM4MjUwX3NwY3Jf
aW5pdCBvbiBpbmFwcHJvcHJpYXRlIHBsYXRmb3JtcyB0byAqb25seSogd3JhcAo+IHRoZSBjYWxs
IHRvIGdydWJfbnM4MjUwX3NwY3JfaW5pdCwgbm90ICphbHNvKiB3cmFwIHRoZSBmYWxsYmFjawo+
IHRvIGNvbTAuCgpJIGFtIG5vdCBlbnRpcmVseSBzdXJlIHdoYXQgdGhlICJtb3ZpbmcgdXAiIGNo
YW5nZXMgaW4gcHJhY3RpY2UuIFRoZQp2YXJpb3VzIHRvcC1sZXZlbCBpZiAoKSBibG9ja3MgaW4g
Z3J1Yl9zZXJpYWxfZmluZCgpIGFsbCBvcGVyYXRlcyBvbgp0aGUgbmFtZS4KCllvdSBhcmUgYmFz
aWNhbGx5IG1vdmluZyB0aGUKCiAgaWYgKG5hbWUgaXMgImF1dG8iKQoKRnJvbSBhZnRlciB0byBi
ZWZvcmUgdGhlCgogaWYgKG5hbWUgc3RhcnRzIHdpdGggInBvcnQiKQoKSSBkb24ndCB0aGluayB0
aGF0IGluIGl0c2VsZiBoYXMgYW55IGltcGFjdCBvciBjaGFuZ2VzIGFueXRoaW5nIG90aGVyCnRo
YW4gYmVpbmcgbW92ZWQgb3V0c2lkZSBvZiB0aGUgY29uZmluZXMgb2YgdGhlIGlmZGVmLiBTbyBJ
IGFzc3VtZQp0aGF0J3Mgd2hhdCB5b3UgYXJlIGFmdGVyLgoKQ29ycmVjdCBtZSBpZiBJJ20gd3Jv
bmcgYnV0IHRoZSBvbmx5ICJpc3N1ZSIgaGVyZSBpcyB0aGF0IGlmIHlvdSBhcmUgb24KYSB0YXJn
ZXQgZm9yIHdoaWNoOgoKI2lmIChkZWZpbmVkKF9faTM4Nl9fKSB8fCBkZWZpbmVkKF9feDg2XzY0
X18pKSAmJiAhZGVmaW5lZChHUlVCX01BQ0hJTkVfSUVFRTEyNzUpICYmICFkZWZpbmVkKEdSVUJf
TUFDSElORV9RRU1VKQoKSXNuJ3QgdHJ1ZSwgdGhlbiB0aGUgbmV3ICJkZWZhdWx0IiBvZiAiYXV0
byIgd2lsbCBmYWlsIHRvIG1hdGNoIGFuIGV4aXN0aW5nCnBvcnQgaW4gdGhlIGxpc3QgY2FsbGVk
ICJjb20wIiByaWdodCA/CgpJbiB3aGljaCBjYXNlIGEgc2ltcGxlciBwYXRjaCB3b3VsZCBoYXZl
IGJlZW4gbWF5YmUgdG8ganVzdCBhZGQgdG8KdGhlIHZlcnkgdG9wIG9mIHRoZSBmdW5jdGlvbiBp
bnN0ZWFkaW5zdGVhZAoKICBpZiAoZ3J1Yl9zdHJjbXAgKG5hbWUsICJhdXRvIikgPT0gMCkKICAg
IHsKI2lmIChkZWZpbmVkKF9faTM4Nl9fKSB8fCBkZWZpbmVkKF9feDg2XzY0X18pKSAmJiAhZGVm
aW5lZChHUlVCX01BQ0hJTkVfSUVFRTEyNzUpICYmICFkZWZpbmVkKEdSVUJfTUFDSElORV9RRU1V
KQogICAgICAvKiBMb29rIGZvciBhbiBTUENSIGlmIGFueS4gSWYgbm90LCBkZWZhdWx0IHRvIGNv
bTAuICovCiAgICAgIHBvcnQgPSBncnViX25zODI1MF9zcGNyX2luaXQgKCk7CiAgICAgIGlmIChw
b3J0ICE9IE5VTEwpCiAgICAgICAgcmV0dXJuIHBvcnQ7CiNlbmRpZgogICAgICAvKiBMZWdhY3kg
ZGVmYXVsdCAqLwogICAgICBuYW1lID0gImNvbTAiOwogICAgfQoKRG9uJ3QgeW91IHRoaW5rID8K
CkNoZWVycywKQmVuLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
