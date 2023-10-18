Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C1661CDB482
	for <grub-devel@archiver.kernel.org>; Wed, 18 Oct 2023 16:23:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qt9Kg-0001Mr-W3; Wed, 18 Oct 2023 12:23:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qt9Kb-0001IA-40
 for grub-devel@gnu.org; Wed, 18 Oct 2023 12:23:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qt9KY-00059e-Pt
 for grub-devel@gnu.org; Wed, 18 Oct 2023 12:23:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48790 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2197437AbjJRQX1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 18 Oct 2023 18:23:27 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 18 Oct 2023 18:23:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Jon DeVree <nuxi@vault24.org>, sebastian@breakpoint.cc, mlewando@redhat.com
Cc: grub-devel@gnu.org, lidong.chen@oracle.com
Subject: Re: [PATCH v4] fs/xfs: Fix XFS directory extent parsing
Message-ID: <20231018162325.4cfbohhcblkq3qzn@tomti.i.net-space.pl>
References: <20231018030347.36174-1-nuxi@vault24.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231018030347.36174-1-nuxi@vault24.org>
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

QWRkaW5nIE1hcnRhIGFuZCBTZWJhc3RpYW4uLi4KCk9uIFR1ZSwgT2N0IDE3LCAyMDIzIGF0IDEx
OjAzOjQ3UE0gLTA0MDAsIEpvbiBEZVZyZWUgd3JvdGU6Cj4gVGhlIFhGUyBkaXJlY3RvcnkgZW50
cnkgcGFyc2luZyBjb2RlIGhhcyBuZXZlciBiZWVuIGNvbXBsZXRlbHkgY29ycmVjdAo+IGZvciBl
eHRlbnQgYmFzZWQgZGlyZWN0b3JpZXMuIFRoZSBwYXJzZXIgY29ycmVjdGx5IGhhbmRsZXMgdGhl
IGNhc2UKPiB3aGVyZSB0aGUgZGlyZWN0b3J5IGlzIGNvbnRhaW5lZCBpbiBhIHNpbmdsZSBleHRl
bnQsIGJ1dCB0aGVuIG1pc3Rha2VubHkKPiBhc3N1bWVzIHRoZSBkYXRhIGJsb2NrcyBmb3IgdGhl
IG11bHRpcGxlIGV4dGVudCBjYXNlIGFyZSBlYWNoIGlkZW50aWNhbAo+IHRvIHRoZSBzaW5nbGUg
ZXh0ZW50IGNhc2UuIFRoZSBkaWZmZXJlbmNlIGluIHRoZSBmb3JtYXQgb2YgdGhlIGRhdGEKPiBi
bG9ja3MgYmV0d2VlbiB0aGUgdHdvIGNhc2VzIGlzIHRpbnkgZW5vdWdoIHRoYXQgaXRzIGdvbmUg
dW5ub3RpY2VkIGZvcgo+IGEgdmVyeSBsb25nIHRpbWUuCj4KPiBBIHJlY2VudCBjaGFuZ2UgaW50
cm9kdWNlZCBzb21lIGFkZGl0aW9uYWwgYm91bmRzIGNoZWNraW5nIGludG8gdGhlIFhGUwo+IHBh
cnNlci4gTGlrZSBHUlVCJ3MgZXhpc3RpbmcgcGFyc2VyLCBpdCBpcyBjb3JyZWN0IGZvciB0aGUg
c2luZ2xlIGV4dGVudAo+IGNhc2UgYnV0IGluY29ycmVjdCBmb3IgdGhlIG11bHRpcGxlIGV4dGVu
dCBjYXNlLiBXaGVuIHBhcnNpbmcgYQo+IGRpcmVjdG9yeSB3aXRoIG11bHRpcGxlIGV4dGVudHMs
IHRoaXMgbmV3IGJvdW5kcyBjaGVja2luZyBpcyBzb21ldGltZXMKPiAoYnV0IG5vdCBhbHdheXMp
IHRyaXBwZWQgYW5kIHRyaWdnZXJzIGFuICJpbnZhbGlkIFhGUyBkaXJldG9yeSBlbnRyeSIKPiBl
cnJvci4gVGhpcyBwcm9iYWJseSB3b3VsZCBoYXZlIGNvbnRpbnVlZCB0byBnbyB1bm5vdGljZWQg
YnV0IHRoZQo+IC9ib290L2dydWIvPGFyY2g+IGRpcmVjdG9yeSBpcyBsYXJnZSBlbm91Z2ggdGhh
dCBpdCBvZnRlbiBoYXMgbXVsdGlwbGUKPiBleHRlbnRzLgo+Cj4gVGhlIGRpZmZlcmVuY2UgYmV0
d2VlbiB0aGUgdHdvIGNhc2VzIGlzIHRoYXQgd2hlbiB0aGVyZSBhcmUgbXVsdGlwbGUKPiBleHRl
bnRzLCB0aGUgZGF0YSBibG9ja3MgZG8gbm90IGNvbnRhaW4gYSB0cmFpbGVyIG5vciBkbyB0aGV5
IGNvbnRhaW4KPiBhbnkgbGVhZiBpbmZvcm1hdGlvbi4gVGhhdCBpbmZvcm1hdGlvbiBpcyBzdG9y
ZWQgaW4gYSBzZXBhcmF0ZSBzZXQgb2YKPiBleHRlbnRzIGRlZGljYXRlZCB0byBqdXN0IHRoZSBs
ZWFmIGluZm9ybWF0aW9uLiBUaGVzZSBleHRlbnRzIGNvbWUgYWZ0ZXIKPiB0aGUgZGlyZWN0b3J5
IGVudHJ5IGV4dGVudHMgYW5kIGFyZSBub3QgaW5jbHVkZWQgaW4gdGhlIGlub2RlIHNpemUuIFNv
Cj4gdGhlIGV4aXN0aW5nIHBhcnNlciBhbHJlYWR5IGlnbm9yZXMgdGhlIGxlYWYgZXh0ZW50cy4K
Pgo+IFRoZSBvbmx5IHJlYXNvbiB0byByZWFkIHRoZSB0cmFpbGVyL2xlYWYgaW5mb3JtYXRpb24g
YXQgYWxsIGlzIHNvIHRoYXQKPiB0aGUgcGFyc2VyIGNhbiBhdm9pZCBtaXNpbnRlcnByZXRpbmcg
dGhhdCBkYXRhIGFzIGRpcmVjdG9yeSBlbnRyaWVzLiBTbwo+IHRoaXMgdXBkYXRlcyB0aGUgcGFy
c2VyIGFzIGZvbGxvd3M6Cj4KPiBGb3IgdGhlIHNpbmdsZSBleHRlbnQgY2FzZSB0aGUgcGFyc2Vy
IGRvZXNuJ3QgY2hhbmdlIG11Y2g6Cj4gMS4gUmVhZCB0aGUgc2l6ZSBvZiB0aGUgbGVhZiBpbmZv
cm1hdGlvbiBmcm9tIHRoZSB0cmFpbGVyCj4gMi4gU2V0IHRoZSBlbmQgcG9pbnRlciBmb3IgdGhl
IHBhcnNlciB0byB0aGUgc3RhcnQgb2YgdGhlIGxlYWYKPiAgICBpbmZvcm1hdGlvbi4gKFRoZSBw
cmV2aW91cyBib3VuZHMgY2hlY2tpbmcgc2V0IHRoZSBlbmQgcG9pbnRlciB0byB0aGUKPiAgICBz
dGFydCBvZiB0aGUgdHJhaWxlciwgc28gdGhpcyBpcyBhY3R1YWxseSBhIHNtYWxsIGltcHJvdmVt
ZW50LikKPiAzLiBTZXQgdGhlIGVudHJpZXMgdmFyaWFibGUgdG8gdGhlIGV4cGVjdGVkIG51bWJl
ciBvZiBkaXJlY3RvcnkgZW50cmllcy4KPgo+IEZvciB0aGUgbXVsdGlwbGUgZXh0ZW50IGNhc2U6
Cj4gMS4gU2V0IHRoZSBlbmQgcG9pbnRlciB0byB0aGUgZW5kIG9mIHRoZSBibG9jay4KPiAyLiBE
byBub3Qgc2V0IHVwIHRoZSBlbnRyaWVzIHZhcmlhYmxlLiBGaWd1cmluZyBvdXQgaG93IG1hbnkg
ZW50cmllcyBhcmUKPiAgICBpbiBlYWNoIGluZGl2aWR1YWwgYmxvY2sgaXMgY29tcGxleCBhbmQg
ZG9lcyBub3Qgc2VlbSB3b3J0aCBpdCB3aGVuCj4gICAgaXQgYXBwZWFycyB0byBiZSBzYWZlIHRv
IGp1c3QgaXRlcmF0ZSBvdmVyIHRoZSBlbnRpcmUgYmxvY2suCj4KPiBUaGUgYm91bmRzIGNoZWNr
IGl0c2VsZiB3YXMgYWxzbyBkZXBlbmRlbnQgdXBvbiB0aGUgZmF1bHR5IFhGUyBwYXJzZXIKPiBi
ZWNhdXNlIGl0IGFjY2lkZW50YWxseSB1c2VkICJmaWxlbmFtZSArIGxlbmd0aCAtIDEiLiBQcmVz
dW1hYmx5IHRoaXMKPiB3YXMgYWJsZSB0byBwYXNzIHRoZSBmdXp6ZXIgYmVjYXVzZSBpbiB0aGUg
b2xkIHBhcnNlciB0aGVyZSB3YXMgYWx3YXlzIDgKPiBieXRlcyBvZiBzbGFjayBzcGFjZSBiZXR3
ZWVuIHRoZSB0YWlsIHBvaW50ZXIgYW5kIHRoZSBhY3R1YWwgZW5kIG9mIHRoZQo+IGJsb2NrLiBT
aW5jZSB0aGlzIGlzIG5vIGxvbmdlciB0aGUgY2FzZSB0aGUgYm91bmRzIGNoZWNrIG5lZWRzIHRv
IGJlCj4gdXBkYXRlZCB0byAiZmlsZW5hbWUgKyBsZW5ndGggKyAxIiBpbiBvcmRlciB0byBwcmV2
ZW50IGEgcmVncmVzc2lvbm4gaW4KPiB0aGUgaGFuZGxpbmcgb2YgY29ycnVwdCBmbGllc3lzdGVt
cy4KPgo+IE5vdGVzOgo+ICogV2hlbiB0aGVyZSBpcyBvbmx5IG9uZSBleHRlbnQgdGhlcmUgd2ls
bCBvbmx5IGV2ZXIgYmUgb25lIGJsb2NrLiBJZgo+ICAgbW9yZSB0aGFuIG9uZSBibG9jayBpcyBy
ZXF1aXJlZCB0aGVuIFhGUyB3aWxsIGFsd2F5cyBzd2l0Y2ggdG8gaG9sZGluZwo+ICAgbGVhZiBp
bmZvcm1hdGlvbiBpbiBhIHNlcGFyYXRlIGV4dGVudC4KPiAqIEItdHJlZSBiYXNlZCBkaXJlY3Rv
cmllcyBzZWVtcyB0byBiZSBwYXJzZWQgcHJvcGVybHkgYnkgdGhlIHNhbWUgY29kZQo+ICAgdGhh
dCBoYW5kbGVzIG11bHRpcGxlIGV4dGVudHMuIFRoaXMgaXMgdW5saWtlbHkgdG8gZXZlciBvY2N1
ciB3aXRoaW4KPiAgIC9ib290IHRob3VnaCBiZWNhdXNlIGl0cyBvbmx5IHVzZWQgd2hlbiB0aGVy
ZSBhcmUgYW4gZXh0cmVtZWx5IGxhcmdlCj4gICBudW1iZXIgb2YgZGlyZWN0b3J5IGVudHJpZXMu
Cj4KPiBGaXhlczogZWY3ODUwYzc1IChmcy94ZnM6IEZpeCBpc3N1ZXMgZm91bmQgd2hpbGUgZnV6
emluZyB0aGUgWEZTIGZpbGVzeXN0ZW0pCj4gRml4ZXM6IGIyNDk5YjI5YyAoQWRkcyBzdXBwb3J0
IGZvciB0aGUgWEZTIGZpbGVzeXN0ZW0uKQo+IEZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5v
cmcvYnVncy8/NjQzNzYKPgo+IFNpZ25lZC1vZmYtYnk6IEpvbiBEZVZyZWUgPG51eGlAdmF1bHQy
NC5vcmc+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNv
bT4KCkpvbiwgdGhhbmsgeW91IGZvciBmaXhpbmcgdGhpcyBpc3N1ZS4KCk1hcnRhLCBTZWJhc3Rp
YW4sIGNvdWxkIHlvdSB0ZXN0IHRoaXMgcGF0Y2ggYW5kIHBhdGNoIFsxXSB0b2dldGhlcj8KCkRh
bmllbAoKWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvWlM5SDVleEhMMWcz
YUszN0BmZXlubWFuLnZhdWx0MjQub3JnL1QvI201N2IxZGY5NGUyZGY2NWFhZmY0NDRhODllZWMz
YjU0MzE4NGI2ZjA3CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
