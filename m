Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2153EE92734
	for <grub-devel@archiver.kernel.org>; Mon, 29 Dec 2025 15:52:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vaFXR-0001rp-7e; Mon, 29 Dec 2025 10:52:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vaFXP-0001oZ-U6
 for grub-devel@gnu.org; Mon, 29 Dec 2025 10:52:03 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vaFXO-00008x-83
 for grub-devel@gnu.org; Mon, 29 Dec 2025 10:52:03 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46698 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279197AblL2PwA (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 29 Dec 2025 16:52:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 29 Dec 2025 16:51:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, sridharm@linux.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH v2] appendedsig: Fix grub-mkimage with an unaligned
 appended signature size
Message-ID: <20251229155158.mi3cyhbtrs3vq44j@tomti.i.net-space.pl>
References: <20251224170519.17014-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251224170519.17014-1-sudhakar@linux.ibm.com>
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

T24gV2VkLCBEZWMgMjQsIDIwMjUgYXQgMTA6MzU6MTlQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFdoZW4gY3JlYXRpbmcgdGhlIGNvcmUgaW1hZ2Ugd2l0aCBhbiB1bmFsaWdu
ZWQgYXBwZW5kZWQgc2lnbmF0dXJlIHNpemUgKGUuZy4sIDQ3OSkKCnMvKGUuZy4sIDQ3OSkvLGUu
Zy4gNDc5LC8KCj4gZm9yIFBvd2VyUEMsIHRoZSBncnViLW1raW1hZ2UgYWxpZ25zIHRoZSBhcHBl
bmRlZCBzaWduYXR1cmUgc2l6ZSB0byBhIG11bHRpcGxlIG9mCj4gNCBieXRlcywgYnV0IGl0IGRv
ZXMgbm90IGZpbmQgYW5kIGFkZCB0aGUgcGFkZGluZyBuZWVkZWQgdG8gYWxpZ24gYSBtdWx0aXBs
ZSBvZiA0CgpzL2ZpbmQgYW5kIGFkZCB0aGUgcGFkZGluZy9hZGQgYSBwYWRkaW5nLwpzL3RvIGFs
aWduIGEvdG8gYWxpZ24gdG8vCgo+IGJ5dGVzIGFwcGVuZGVkIHNpZ25hdHVyZSBzaXplIGluIHRo
ZSBhcHBlbmRlZCBzaWduYXR1cmUgRUxGIG5vdGUuIFRoZXJlZm9yZSwgQWZ0ZXIKCnMvQWZ0ZXIv
YWZ0ZXIvCgo+IHNpZ25pbmcgYW5kIGluc3RhbGxpbmcgdGhpcyBjb3JlIGltYWdlLCB0aGUgZmly
bXdhcmUgdHJpZXMgdG8gcmVhZCB0aGUgbWFnaWMgc3RyaW5nCj4gIn5Nb2R1bGUgc2lnbmF0dXJl
IGFwcGVuZGVkfiIgZnJvbSB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlIEVMRiBub3RlIGJ1dCBnZXRz
IHRoZQo+IHBhcnRpYWwgbWFnaWMgc3RyaW5nIGxpa2UgIk1vZHVsZSBzaWduYXR1cmUgYXBwZW5k
ZWR+IiwgYW5kIGl0IGxlYWRzIHRvIHRoZSBhcHBlbmRlZAoKcy8sIGFuZCBpdC8uIEl0LwoKPiBz
aWduYXR1cmUgbWFnaWMgc3RyaW5nIG1hdGNoaW5nIGZhaWxpbmcuCgpzL21hdGNoaW5nIGZhaWxp
bmcvbWF0Y2ggZmFpbHVyZS8KCj4gRXhhbXBsZToKPiBncnViLW1raW1hZ2UgLU8gcG93ZXJwYy1p
ZWVlMTI3NSAtbyBjb3JlLmVsZiAtZCBncnViLWNvcmUgLXAgL2dydWIyIC14IFwKClRoZSAtZCBh
cmd1bWVudCBkb2VzIG5vdCBtYXR0ZXIgaGVyZSBhbmQgcyMvZ3J1YjIjL2dydWIjLgoKPiAgIGtl
cm5lbC5kZXIgLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSA0NzkgLi4uCj4KPiBzaWduLWZpbGUg
U0hBMjU2IC4vZ3J1Yi5rZXkgLi9ncnViLnBlbSAuL2NvcmUuZWxmIC4vY29yZS5lbGYuc2lnbmVk
Cj4KPiBXaXRob3V0IHBhZGRpbmc6IGhleGR1bXAgLUMgLi9jb3JlLmVsZi5zaWduZWQKPiAuCj4g
Lgo+IDAwMzgzNTUwICAwMCAwMCAwMCAxMyAwMCAwMCAwMSBlMCAgNDEgNTMgNjkgNjcgNDEgNzAg
NzAgNjUgIHwuLi4uLi4uLkFTaWdBcHBlfAo+IDAwMzgzNTYwICA2ZSA2NCA2NSA2NCAyZCA1MyA2
OSA2NyAgNmUgNjEgNzQgNzUgNzIgNjUgMDAgMDAgIHxuZGVkLVNpZ25hdHVyZS4ufAo+IC4KPiAu
Cj4gMDAzODM2ZjAgIGRkIDQ3IGNkIGVkIDAyIDhlIDE1IGFmICA1YiAwOSAyZSA0NCA2ZiBkYSA2
NyA4OCAgfC5HLi4uLi4uWy4uRG8uZy58Cj4gMDAzODM3MDAgIDRkIDk0IDE3IDMxIDI2IDlkIDQ3
IDk1ICBkOCA3YyBhZCAzNiAwMCBkMiA5YyA1MyAgfE0uLjEmLkcuLnwuNi4uLlN8Cj4gMDAzODM3
MTAgIDIwIGUwIGFmIDYwIDc4IGNkIDIyIGU2ICBlZCA0NSAxZSBiMSBlNyA3ZSBjZiBiNSAgfCAu
LmB4LiIuLkUuLi5+Li58Cj4gMDAzODM3MjAgIGZjIDU4IGVjIGRmIDFiIGFiIDdhIDAwICAwMCAw
MiAwMCAwMCAwMCAwMCAwMCAwMCAgfC5YLi4uLnouLi4uLi4uLi58Cj4gMDAzODM3MzAgIDAwIDAx
IGI3IDdlIDRkIDZmIDY0IDc1ICA2YyA2NSAyMCA3MyA2OSA2NyA2ZSA2MSAgfC4uLn5Nb2R1bGUg
c2lnbmF8Cj4gMDAzODM3NDAgIDc0IDc1IDcyIDY1IDIwIDYxIDcwIDcwICA2NSA2ZSA2NCA2NSA2
NCA3ZSAwYSAgICAgfHR1cmUgYXBwZW5kZWR+LnwKPgo+IFRvIGZpeCB0aGlzLCBmaW5kIGFuZCBp
bmNsdWRlIHRoZSBwYWRkaW5nIHJlcXVpcmVkIHRvIGFsaWduIGEgbXVsdGlwbGUgb2YgNCBieXRl
cyBvZgo+IGFwcGVuZGVkIHNpZ25hdHVyZSBzaXplIGluIHRoZSBhcHBlbmRlZCBzaWduYXR1cmUg
RUxGIG5vdGUuCgpGaXggdGhpcyBieSBhZGRpbmcgYSBwYWRkaW5nIHJlcXVpcmVkIHRvIGFsaWdu
IGFwcGVuZGVkIHNpZ25hdHVyZSBzaXplCmluIHRoZSBhcHBlbmRlZCBzaWduYXR1cmUgRUxGIG5v
dGUgdG8gbXVsdGlwbGUgb2YgNCBieXRlcy4KCj4gRXhhbXBsZToKPiBncnViLW1raW1hZ2UgLU8g
cG93ZXJwYy1pZWVlMTI3NSAtbyBjb3JlLmVsZiAtZCBncnViLWNvcmUgLXAgL2dydWIyIC14IFwK
ClNhbWUgY29tbWVudCBhcyBmb3IgZ3J1Yi1ta2ltYWdlIGFib3ZlLi4uCgo+ICAga2VybmVsLmRl
ciAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplIDQ3OSAuLi4KPgo+IHNpZ24tZmlsZSBTSEEyNTYg
Li9ncnViLmtleSAuL2dydWIucGVtIC4vY29yZS5lbGYgLi9jb3JlLmVsZi5zaWduZWQKPgo+IFdp
dGggcGFkZGluZzogaGV4ZHVtcCAtQyAuL2NvcmUuZWxmLnNpZ25lZAo+IC4KPiAuCj4gMDAxMzc0
NjAgIDYyIDAwIDAwIDAwIDAwIDAwIDAwIDEzICAwMCAwMCAwMSBlYyA0MSA1MyA2OSA2NyAgfGIu
Li4uLi4uLi4uLkFTaWd8Cj4gMDAxMzc0NzAgIDQxIDcwIDcwIDY1IDZlIDY0IDY1IDY0ICAyZCA1
MyA2OSA2NyA2ZSA2MSA3NCA3NSAgfEFwcGVuZGVkLVNpZ25hdHV8Cj4gLgo+IC4KPiAwMDEzNzYx
MCAgYjcgMDcgY2QgYjYgYzggY2EgOWEgNWIgIDdjIDEzIDhjIDc1IDFkIDFjIDU0IDgxICB8Li4u
Li4uLlt8Li51Li5ULnwKPiAwMDEzNzYyMCAgN2YgYzQgOWEgOGIgYmQgZDcgNzMgOGQgIDJmIDdk
IGQyIGU2IGQxIDNjIDUyIGE5ICB8Li4uLi4ucy4vfS4uLjxSLnwKPiAwMDEzNzYzMCAgNGUgMGIg
ZTUgMjQgYmEgMGEgODIgYWEgIDhlIGM1IDg2IGZhIGUxIDE5IDUwIGVjICB8Ti4uJC4uLi4uLi4u
Li5QLnwKPiAwMDEzNzY0MCAgOWYgYTcgOWEgZWQgZTUgZWQgMTMgMzUgIDAwIDAwIDAyIDAwIDAw
IDAwIDAwIDAwICB8Li4uLi4uLjUuLi4uLi4uLnwKPiAwMDEzNzY1MCAgMDAgMDAgMDEgYzIgN2Ug
NGQgNmYgNjQgIDc1IDZjIDY1IDIwIDczIDY5IDY3IDZlICB8Li4uLn5Nb2R1bGUgc2lnbnwKPiAw
MDEzNzY2MCAgNjEgNzQgNzUgNzIgNjUgMjAgNjEgNzAgIDcwIDY1IDZlIDY0IDY1IDY0IDdlIDBh
ICB8YXR1cmUgYXBwZW5kZWR+LnwKPgo+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KCklmIHlvdSBmaXggdGhlc2UgbWlub3IgaXNzdWVz
IHlvdSBjYW4gYWRkIG15IFJCIHRvIHRoZSBwYXRjaC4uLgoKRGFuaWVsCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
