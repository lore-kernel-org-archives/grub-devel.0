Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5EB1CDB465
	for <grub-devel@archiver.kernel.org>; Mon, 16 Oct 2023 17:54:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qsRnL-0007Dy-T6; Mon, 16 Oct 2023 13:54:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qsRnK-0007DX-2L
 for grub-devel@gnu.org; Mon, 16 Oct 2023 13:54:22 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qsRnI-0000Th-9y
 for grub-devel@gnu.org; Mon, 16 Oct 2023 13:54:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58932 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2192923AbjJPRyS (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 16 Oct 2023 19:54:18 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 16 Oct 2023 19:54:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Lidong Chen <lidong.chen@oracle.com>, Jon DeVree <nuxi@vault24.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/1] fs/xfs: Incorrect short form directory data boundary
 check
Message-ID: <20231016175415.o7o6k3qx2ehkpn5a@tomti.i.net-space.pl>
References: <20230928223344.4027957-1-lidong.chen@oracle.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230928223344.4027957-1-lidong.chen@oracle.com>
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

Sm9uLCBtYXkgSSBhc2sgeW91IHRvIHRha2UgYSBsb29rIGF0IHRoaXMgcGF0Y2g/IERvZXMgbm90
IGl0IGNvbmZsaWN0CndpdGggeW91ciBYRlMgcGF0Y2ggWzFdLgoKRGFuaWVsCgpbMV0gaHR0cHM6
Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjMtMDkvbXNnMDAxMTAu
aHRtbAoKT24gVGh1LCBTZXAgMjgsIDIwMjMgYXQgMTA6MzM6NDRQTSArMDAwMCwgTGlkb25nIENo
ZW4gd3JvdGU6Cj4gQWZ0ZXIgcGFyc2luZyBvZiB0aGUgY3VycmVudCBlbnRyeSwgdGhlIGVudHJ5
IHBvaW50ZXIgaXMgYWR2YW5jZWQKPiB0byB0aGUgbmV4dCBlbnRyeSBhdCB0aGUgZW5kIG9mIHRo
ZSAnZm9yJyBsb29wLiBJbiBjYXNlIHdoZXJlIHRoZQo+IGxhc3QgZW50cnkgaXMgYXQgdGhlIGVu
ZCBvZiB0aGUgZGF0YSBib3VuZGFyeSwgdGhlIGFkdmFuY2VkIGVudHJ5Cj4gcG9pbnRlciBjYW4g
cG9pbnQgb2ZmIHRoZSBkYXRhIGJvdW5kYXJ5LiBUaGUgc3Vic2VxdWVudCBib3VuZGFyeQo+IGNo
ZWNrIGZvciB0aGUgYWR2YW5jZWQgZW50cnkgcG9pbnRlciBjYW4gY2F1c2UgYSBmYWlsdXJlLgo+
Cj4gVGhlIGZpeCBpcyB0byBpbmNsdWRlIHRoZSBib3VuZGFyeSBjaGVjayBpbnRvIHRoZSAnZm9y
JyBsb29wCj4gY29uZGl0aW9uLgo+Cj4gU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9u
Zy5jaGVuQG9yYWNsZS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9mcy94ZnMuYyB8IDcgKystLS0t
LQo+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQo+Cj4g
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy94ZnMuYyBiL2dydWItY29yZS9mcy94ZnMuYwo+IGlu
ZGV4IGI5MWNkMzJiNC4uZWJmOTYyNzkzIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9mcy94ZnMu
Ywo+ICsrKyBiL2dydWItY29yZS9mcy94ZnMuYwo+IEBAIC04MTAsNyArODEwLDggQEAgZ3J1Yl94
ZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCj4gIAlpZiAoaXRlcmF0ZV9k
aXJfY2FsbF9ob29rIChwYXJlbnQsICIuLiIsICZjdHgpKQo+ICAJICByZXR1cm4gMTsKPgo+IC0J
Zm9yIChpID0gMDsgaSA8IGhlYWQtPmNvdW50OyBpKyspCj4gKwlmb3IgKGkgPSAwOyBpIDwgaGVh
ZC0+Y291bnQgJiYKPiArCSAgICAgKGdydWJfdWludDhfdCAqKSBkZSA8ICgoZ3J1Yl91aW50OF90
ICopIGRpciArIGdydWJfeGZzX2ZzaGVscF9zaXplIChkaXItPmRhdGEpKTsgaSsrKQo+ICAJICB7
Cj4gIAkgICAgZ3J1Yl91aW50NjRfdCBpbm87Cj4gIAkgICAgZ3J1Yl91aW50OF90ICppbm9wb3Mg
PSBncnViX3hmc19pbmxpbmVfZGVfaW5vcG9zKGRpci0+ZGF0YSwgZGUpOwo+IEBAIC04NDUsMTAg
Kzg0Niw2IEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAo+
ICAJICAgIGRlLT5uYW1lW2RlLT5sZW5dID0gYzsKPgo+ICAJICAgIGRlID0gZ3J1Yl94ZnNfaW5s
aW5lX25leHRfZGUoZGlyLT5kYXRhLCBoZWFkLCBkZSk7Cj4gLQo+IC0JICAgIGlmICgoZ3J1Yl91
aW50OF90ICopIGRlID49IChncnViX3VpbnQ4X3QgKikgZGlyICsgZ3J1Yl94ZnNfZnNoZWxwX3Np
emUgKGRpci0+ZGF0YSkpCj4gLQkgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFE
X0ZTLCAiaW52YWxpZCBYRlMgZGlyZWN0b3J5IGVudHJ5Iik7Cj4gLQo+ICAJICB9Cj4gIAlicmVh
azsKPiAgICAgICAgfQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
