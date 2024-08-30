Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 67D63CA1007
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 15:56:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk3yk-0000lQ-0t; Fri, 30 Aug 2024 11:56:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk3yh-0000lA-Jd
 for grub-devel@gnu.org; Fri, 30 Aug 2024 11:55:59 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk3yf-0002DX-Ge
 for grub-devel@gnu.org; Fri, 30 Aug 2024 11:55:59 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41924 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2237412AbkH3Pzz (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 30 Aug 2024 17:55:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 30 Aug 2024 17:55:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 19/25] tpm2_key_protector: Support authorized policy
Message-ID: <20240830155553.2vry6qzuzxuvm5z6@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-20-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-20-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTk6MDJQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gVGhpcyBjb21taXQgaGFuZGxlcyB0aGUgVFBNMl9Qb2xpY3lBdXRo
b3JpemUgY29tbWFuZCBmcm9tIHRoZSBrZXkgZmlsZQo+IGluIFRQTSAyLjAgS2V5IEZpbGUgZm9y
bWF0Lgo+Cj4gVFBNMl9Qb2xpY3lBdXRob3JpemUgaXMgdGhlIGVzc2VudGlhbCBjb21tYW5kIHRv
IHN1cHBvcnQgYXV0aG9yaXplZAo+IHBvbGljeSB3aGljaCBhbGxvd3MgdGhlIHVzZXJzIHRvIHNp
Z24gVFBNIHBvbGljaWVzIHdpdGggdGhlaXIgb3duIGtleXMuCj4gUGVyIFRQTSAyLjAgS2V5IEZp
bGUoKjEpLCBDb21tYW5kUG9saWN5IGZvciBUUE0yX1BvbGljeUF1dGhvcml6ZQo+IGNvbXByaXNl
cyAnVFBNMkJfUFVCTElDIHB1YmtleScsICdUUE0yQl9ESUdFU1QgcG9saWN5X3JlZicsIGFuZAo+
ICdUUE1UX1NJR05BVFVSRSBzaWduYXR1cmUnLiBUbyB2ZXJpZnkgdGhlIHNpZ25hdHVyZSwgdGhl
IGN1cnJlbnQgcG9saWN5Cj4gZGlnZXN0IGlzIGhhc2hlZCB3aXRoIHRoZSBoYXNoIGFsZ29yaXRo
bSB3cml0dGVuIGluICdzaWduYXR1cmUnLCBhbmQgdGhlbgo+ICdzaWduYXR1cmUnIGlzIHZlcmlm
aWVkIHdpdGggdGhlIGhhc2hlZCBwb2xpY3kgZGlnZXN0IGFuZCAncHVia2V5Jy4gT25jZQo+IFRQ
TSBhY2NlcHRzICdzaWduYXR1cmUnLCBUUE0yX1BvbGljeUF1dGhvcml6ZSBpcyBpbnZva2VkIHRv
IGF1dGhvcml6ZSB0aGUKPiBzaWduZWQgcG9saWN5Lgo+Cj4gVG8gY3JlYXRlIHRoZSBrZXkgZmls
ZSB3aXRoIGF1dGhvcml6ZWQgcG9saWN5LCBoZXJlIGFyZSB0aGUgcGNyLW9yYWNsZSgqMikKPiBj
b21tYW5kczoKPgo+ICAgIyBHZW5lcmF0ZSB0aGUgUlNBIGtleSBhbmQgY3JlYXRlIHRoZSBhdXRo
b3JpemVkIHBvbGljeSBmaWxlCj4gICAkIHBjci1vcmFjbGUgXAo+IAktLXJzYS1nZW5lcmF0ZS1r
ZXkgXAo+IAktLXByaXZhdGUta2V5IHBvbGljeS1rZXkucGVtIFwKPiAJLS1hdXRoIGF1dGhvcml6
ZWQucG9saWN5IFwKPiAJY3JlYXRlLWF1dGhvcml6ZWQtcG9saWN5IDAsMiw0LDcsOQo+Cj4gICAj
IFNlYWwgdGhlIHNlY3JldCB3aXRoIHRoZSBhdXRob3JpemVkIHBvbGljeQo+ICAgJCBwY3Itb3Jh
Y2xlIFwKPiAJLS1rZXktZm9ybWF0IHRwbTIuMCBcCj4gCS0tYXV0aCBhdXRob3JpemVkLnBvbGlj
eSBcCj4gCS0taW5wdXQgZGlzay1zZWNyZXQudHh0IFwKPiAJLS1vdXRwdXQgc2VhbGVkLmtleSBc
Cj4gCXNlYWwtc2VjcmV0Cj4KPiAgICMgU2lnbiB0aGUgcHJlZGljdGVkIFBDUiBwb2xpY3kKPiAg
ICQgcGNyLW9yYWNsZSBcCj4gCS0ta2V5LWZvcm1hdCB0cG0yLjAgXAo+IAktLXByaXZhdGUta2V5
IHBvbGljeS1rZXkucGVtIFwKPiAJLS1mcm9tIGV2ZW50bG9nIFwKPiAJLS1zdG9wLWV2ZW50ICJn
cnViLWZpbGU9Z3J1Yi5jZmciIFwKPiAJLS1hZnRlciBcCj4gCS0taW5wdXQgc2VhbGVkLmtleSBc
Cj4gCS0tb3V0cHV0IHNlYWxlZC50cG0gXAo+IAlzaWduIDAsMiw0LDcsOQo+Cj4gVGhlbiBzcGVj
aWZ5IHRoZSBrZXkgZmlsZSBhbmQgdGhlIGtleSBwcm90ZWN0b3IgdG8gZ3J1Yi5jZmcgaW4gdGhl
IEVGSQo+IHN5c3RlbSBwYXJ0aXRpb246Cj4KPiB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtYSBS
U0EgLS10cG0ya2V5PShoZDAsZ3B0MSkvYm9vdC9ncnViMi9zZWFsZWQudHBtCj4gY3J5cHRvbW91
bnQgLXUgPFBBUlRfVVVJRD4gLVAgdHBtMgo+Cj4gRm9yIGFueSBjaGFuZ2UgaW4gdGhlIGJvb3Qg
Y29tcG9uZW50cywganVzdCBydW4gdGhlICdzaWduJyBjb21tYW5kIGFnYWluCj4gdG8gdXBkYXRl
IHRoZSBzaWduYXR1cmUgaW4gc2VhbGVkLnRwbSwgYW5kIFRQTSBjYW4gdW5zZWFsIHRoZSBrZXkg
ZmlsZQo+IHdpdGggdGhlIHVwZGF0ZWQgUENSIHBvbGljeS4KCkFnYWluLCB0aGlzIHNob3VsZCBs
YW5kIGluIHRoZSBHUlVCIGRvY3MgYXMgd2VsbC4uLgoKPiAoKjEpIGh0dHBzOi8vd3d3LmhhbnNl
bnBhcnRuZXJzaGlwLmNvbS9kcmFmdC1ib3R0b21sZXktdHBtMi1rZXlzLmh0bWwKPiAoKjIpIGh0
dHBzOi8vZ2l0aHViLmNvbS9va2lyY2gvcGNyLW9yYWNsZQo+Cj4gU2lnbmVkLW9mZi1ieTogR2Fy
eSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZh
bmJAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgLi4uL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rv
ci9tb2R1bGUuYyAgICAgIHwgNzIgKysrKysrKysrKysrKysrKysrKwo+ICAxIGZpbGUgY2hhbmdl
ZCwgNzIgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy90
cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlf
cHJvdGVjdG9yL21vZHVsZS5jCj4gaW5kZXggNzk0NDA0NzRiLi5hOTgxMDljNDMgMTAwNjQ0Cj4g
LS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwo+ICsr
KyBiL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMKPiBAQCAt
NjE4LDYgKzYxOCw3NSBAQCBncnViX3RwbTJfcHJvdGVjdG9yX3BvbGljeXBjciAoVFBNSV9TSF9B
VVRIX1NFU1NJT04gc2Vzc2lvbiwKPiAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiAgfQo+Cj4g
K3N0YXRpYyBncnViX2Vycl90Cj4gK2dydWJfdHBtMl9wcm90ZWN0b3JfcG9saWN5YXV0aG9yaXpl
IChUUE1JX1NIX0FVVEhfU0VTU0lPTiBzZXNzaW9uLAo+ICsJCQkJICAgICBzdHJ1Y3QgZ3J1Yl90
cG0yX2J1ZmZlciAqY21kX2J1ZikKPiArewo+ICsgIFRQTTJCX1BVQkxJQyBwdWJrZXk7Cj4gKyAg
VFBNMkJfRElHRVNUIHBvbGljeV9yZWY7Cj4gKyAgVFBNVF9TSUdOQVRVUkUgc2lnbmF0dXJlOwo+
ICsgIFRQTTJCX0RJR0VTVCBwY3JfcG9saWN5Owo+ICsgIFRQTTJCX0RJR0VTVCBwY3JfcG9saWN5
X2hhc2g7Cj4gKyAgVFBNSV9BTEdfSEFTSCBzaWdfaGFzaDsKPiArICBUUE1UX1RLX1ZFUklGSUVE
IHZlcmlmaWNhdGlvbl90aWNrZXQ7Cj4gKyAgVFBNX0hBTkRMRSBwdWJrZXlfaGFuZGxlID0gMDsK
PiArICBUUE0yQl9OQU1FIHB1Ym5hbWU7Cj4gKyAgVFBNX1JDIHJjOwo+ICsgIGdydWJfZXJyX3Qg
ZXJyOwo+ICsKPiArICBncnViX1RzczJfTVVfVFBNMkJfUFVCTElDX1VubWFyc2hhbCAoY21kX2J1
ZiwgJnB1YmtleSk7Cj4gKyAgZ3J1Yl9Uc3MyX01VX1RQTTJCX0RJR0VTVF9Vbm1hcnNoYWwgKGNt
ZF9idWYsICZwb2xpY3lfcmVmKTsKPiArICBncnViX1RzczJfTVVfVFBNVF9TSUdOQVRVUkVfVW5t
YXJzaGFsIChjbWRfYnVmLCAmc2lnbmF0dXJlKTsKPiArICBpZiAoY21kX2J1Zi0+ZXJyb3IgIT0g
MCkKPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJG
YWlsZWQgdG8gdW5tYXJzaGFsIHRoZSBidWZmZXIgZm9yIFRQTTJfUG9saWN5QXV0aG9yaXplIikp
Owo+ICsKPiArICAvKiBSZXRyaWV2ZSBQb2xpY3kgRGlnZXN0ICovCj4gKyAgcmMgPSBUUE0yX1Bv
bGljeUdldERpZ2VzdCAoc2Vzc2lvbiwgTlVMTCwgJnBjcl9wb2xpY3ksIE5VTEwpOwo+ICsgIGlm
IChyYyAhPSBUUE1fUkNfU1VDQ0VTUykKPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VS
Ul9CQURfREVWSUNFLCBOXygiRmFpbGVkIHRvIGdldCBwb2xpY3kgZGlnZXN0IChUUE0yX1BvbGlj
eUdldERpZ2VzdDogMHgleCkuIiksIHJjKTsKPiArCj4gKyAgLyogQ2FsY3VsYXRlIHRoZSBkaWdl
c3Qgb2YgdGhlIHBvbGN5IGZvciBWZXJpZnlTaWduYXR1cmUgKi8KPiArICBzaWdfaGFzaCA9IFRQ
TVRfU0lHTkFUVVJFX2dldF9oYXNoX2FsZyAoJnNpZ25hdHVyZSk7Cj4gKyAgaWYgKHNpZ19oYXNo
ID09IFRQTV9BTEdfTlVMTCkKPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURf
QVJHVU1FTlQsIE5fKCJGYWlsZWQgdG8gZ2V0IHRoZSBoYXNoIGFsZ29yaXRobSBvZiB0aGUgc2ln
bmF0dXJlIikpOwo+ICsKPiArICByYyA9IFRQTTJfSGFzaCAoTlVMTCwgKFRQTTJCX01BWF9CVUZG
RVIgKikmcGNyX3BvbGljeSwgc2lnX2hhc2gsCgpBIG5pdCwgd3JvbmcgY2FzdCBjb2Rpbmcgc3R5
bGUuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
