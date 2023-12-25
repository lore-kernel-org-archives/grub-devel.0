Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9AE4C3DA6E
	for <grub-devel@archiver.kernel.org>; Mon, 25 Dec 2023 13:46:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rHlHR-0002FO-7X; Mon, 25 Dec 2023 08:46:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xiang@kernel.org>) id 1rHfMR-0001W9-NX
 for grub-devel@gnu.org; Mon, 25 Dec 2023 02:26:51 -0500
Received: from sin.source.kernel.org ([145.40.73.55])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xiang@kernel.org>) id 1rHfMO-0001aQ-Of
 for grub-devel@gnu.org; Mon, 25 Dec 2023 02:26:51 -0500
Received: from smtp.kernel.org (transwarp.subspace.kernel.org [100.75.92.58])
 by sin.source.kernel.org (Postfix) with ESMTP id 3194CCE0E10;
 Mon, 25 Dec 2023 07:26:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A288CC433C7;
 Mon, 25 Dec 2023 07:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1703489195;
 bh=fgSYTFiB+O+aYZNfzv+a2kiRerMvdUdLi4xGNQ4GwmE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=NHWyKskxWvnbLFwEaXNTF0BfAuSPbDwnRjNud7rFtkfu+pc36nNumPsKkDe9kDUWp
 j8RXoaVe82kfMKBytphMAn/hEALH5iMnSpMtlk19VnCkMcOJx6jFPFdZdJhd3R+7+p
 BAKptKaeWsJ5xizzwXSuh8YWItYpNAswN83trgG0LM+zdCwBZlF4RZjY6Ck1wa3aog
 PcD2l5YjYkN/7qP5ftVLCVs5Wxjb7QK5iQTHhXJPk8wefNDNraxMRYv1ABC5EhpGZd
 mAn77R9BEpbaA9ijuC5olOYJ6VuCP0rCyEWn5m+HGfRNX7WNHG9Qtcjrhjb8dQcsX8
 v/9eXjGFRvS9A==
Date: Mon, 25 Dec 2023 15:26:28 +0800
From: Gao Xiang <xiang@kernel.org>
To: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: jefflexu@linux.alibaba.com, Yifan Zhao <zhaoyifan@sjtu.edu.cn>,
 development@efficientek.com
Subject: Re: [PATCH 1/2] fs/erofs: Add support for EROFS
Message-ID: <ZYkupIvLX4HKlUoF@debian>
References: <000a01d9bb0c$1b486030$51d92090$@sjtu.edu.cn>
 <20230720123726.2669f0f1@crass-HP-ZBook-15-G2>
 <e4259ffa-3fea-fc6f-3965-e76562efcecc@linux.alibaba.com>
 <ZPorD9iUKeSXrzxI@tomti.i.net-space.pl>
 <106296ad-d7b5-0e4f-bef8-8577b24c64a8@linux.alibaba.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <106296ad-d7b5-0e4f-bef8-8577b24c64a8@linux.alibaba.com>
Received-SPF: pass client-ip=145.40.73.55; envelope-from=xiang@kernel.org;
 helo=sin.source.kernel.org
X-Spam_score_int: -69
X-Spam_score: -7.0
X-Spam_bar: -------
X-Spam_report: (-7.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-2.594,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 25 Dec 2023 08:46:00 -0500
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

SGkgRGFuaWVsLAoKT24gRnJpLCBTZXAgMDgsIDIwMjMgYXQgMTA6MDQ6NTNBTSArMDgwMCwgR2Fv
IFhpYW5nIHdyb3RlOgo+IEhpLAo+IAo+IE9uIDIwMjMvOS84IDAzOjU3LCBEYW5pZWwgS2lwZXIg
d3JvdGU6Cj4gPiBIaSBHYW8sCj4gPiAKPiA+IE9uIFdlZCwgU2VwIDA2LCAyMDIzIGF0IDAxOjQ2
OjI1UE0gKzA4MDAsIEdhbyBYaWFuZyB3cm90ZToKPiA+ID4gSGkgRGFuaWVsLAo+ID4gPiAKPiA+
ID4gT24gMjAyMy83LzIxIDAxOjM3LCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+ID4gPiBPbiBU
aHUsIDIwIEp1bCAyMDIzIDIxOjE0OjIyICswODAwCj4gPiA+ID4gPHpoYW95aWZhbkBzanR1LmVk
dS5jbj4gd3JvdGU6Cj4gPiA+ID4gCj4gPiA+ID4gPiBUaGFuayB5b3UgZm9yIHRoZSByZXBseSEK
PiA+ID4gPiA+IAo+ID4gPiA+ID4gQXMgWGlhbmcgcG9pbnRlZCBvdXQsIHdlIGJlbGlldmUgdGhh
dCB1bmNvbXByZXNzZWQgc3VwcG9ydCBmb3IKPiA+ID4gPiA+IEVST0ZTIGlzIHN0aWxsIHZhbHVh
YmxlLCBzbyBJIHdvdWxkIGJlIHZlcnkgZ3JhdGVmdWwgaWYgdGhpcwo+ID4gPiA+ID4gc3VwcG9y
dCBjb3VsZCBiZSBtZXJnZWQgaW50byB0aGUgR1JVQiBtYWlubGluZS4KPiA+ID4gPiAKPiA+ID4g
PiBZZXMsIEkgYmVsaWV2ZSB0aGlzIHdpbGwgZ2V0IG1lcmdlZCBpbnRvIG1hc3Rlci4gVGhlIHF1
ZXN0aW9uIGlzCj4gPiA+ID4gIndoZW4iLCBhZnRlciBvciBiZWZvcmUgcmVsZWFzZS4gTm93IHRo
YXQgSSBrbm93IHRoYXQgdGhlIGNvbXByZXNzaW9uIGlzCj4gPiA+ID4gb24gYSBwZXItZmlsZSBi
YXNpcyBhbmQgc28gdGhpcyB2ZXJzaW9uIGNhbiBzdGlsbCBiZSB3aWRlbHkgdXNlZCAod2l0aAo+
ID4gPiA+IHRoZSBjb25kaXRpb24gdGhhdCB0aGUga2VybmVsIGFuZCBpbml0cmQgYXJlIHVuY29t
cHJlc3NlZCBieSBFUk9GUyksIEkKPiA+ID4gPiBhbSBpbiBzdXBwb3J0IG9mIGhhdmluZyB0aGlz
IGluY2x1ZGVkIGluIHRoZSB1cGNvbWluZyByZWxlYXNlLgo+ID4gPiA+IFVsdGltYXRlbHkgdGhl
IGRlY2lzaW9uIGlzIERhbmllbCdzIHRob3VnaC4KPiA+ID4gCj4gPiA+IHBpbmcuLiBNYXkgSSBh
c2sgd2hhdCdzIHlvdXIgb3BpbmlvbiBvZiBFUk9GUyB1bmNvbXByZXNzZWQgc3VwcG9ydAo+ID4g
PiBmb3IgR1JVQi4gIEkgYXNzdW1lIGNvbXByZXNzZWQgRVJPRlMgc3VwcG9ydCBuZWVkcyBtb3Jl
IHdvcmsgdG8gZG8sCj4gPiA+IHNvIGNvdWxkIHdlIHN1cHBvcnQgdW5jb21wcmVzc2VkIHN1cHBv
cnQgYXMgdGhlIGZpcnN0IHN0ZXAgc2luY2UKPiA+ID4gRVJPRlMgc3VwcG9ydHMgcGVyLWZpbGUg
Y29tcHJlc3Npb24gY29uZmlndXJhdGlvbj8KPiA+ID4gCj4gPiA+IFRoZSB2NCB2ZXJzaW9uIGlz
IGFscmVhZHkgZmluaXNoZWQgd2l0aCBHbGVubidzIFJWQjoKPiA+ID4gaHR0cHM6Ly9saXN0cy5n
bnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjMtMDcvbXNnMDAxMDIuaHRtbAo+ID4g
Cj4gPiBXZSBhcmUgaW4gdGhlIEdSVUIgMi4xMiByZWxlYXNlIHByb2Nlc3MgYW5kIGJ1c3kgd2l0
aCBpdC4gSSB3aWxsIHRha2UKPiA+IGEgbG9vayBhdCB0aGUgcGF0Y2ggc2V0IGFmdGVyIHRoZSBy
ZWxlYXNlLiBTb3JyeSBmb3IgZGVsYXkuCj4gCj4gT2theSwgdGhhbmtzLgoKSXQgc2VlbXMgdGhh
dCBHUlVCIDIuMTIgaGFzIGJlZW4gYWx3YXlzIHJlbGVhc2VkLiAgSXMgaXQgcG9zc2libGUgdG8K
Y29uc2lkZXIgdGhpcyB0byB0aGUgdXBzdHJlYW0/CgpBbHNvIEVST0ZTIGhhcyBzb21lIG1vcmUg
aW5mb3JtYXRpb24gb24gdGhlIHdlYnBhZ2VzOgpodHRwczovL2Vyb2ZzLmRvY3Mua2VybmVsLm9y
ZyAKCj4gCj4gPiAKCi4uLgoKPiA+ID4gPiAKPiA+ID4gPiBJIGhhdmUgbm90IGxvb2tlZCBpbnRv
IFpGUydzIHVzYWdlIG9mIGl0cyBpbnRlcm5hbCBsaWJyYXJ5LCBub3IgaG93Cj4gPiA+ID4gaGFy
ZCBpdCB3b3VsZCBiZSB0byBtYWtlIGl0IGEgc2VwYXJhdGUgbW9kdWxlLiBCdXQgSSBwcmVmZXIg
dGhlCj4gPiA+ID4gc2VwYXJhdGUgbW9kdWxlIGFwcHJvYWNoLiBQZXJoYXBzIERhbmllbCBjYW4g
c3BlYWsgdG8gaGlzIHByZWZlcnJlZD4gbWV0aG9kLgo+ID4gCj4gPiBJIGFncmVlIHdpdGggR2xl
bm4sIHBsZWFzZSBwdXQvbW92ZSBsejQgY29tcHJlc3Npb24gY29kZSB0byBzZXBhcmF0ZSBtb2R1
bGUuCj4gCj4gVGhhbmtzIGZvciB0aGUgY29uZmlybWF0aW9uIG9uIHRoaXMgc3R1ZmYhCgpGb3Ig
RVJPRlMgc3VwcG9ydCBmb3IgY29tcHJlc3NlZCBmaWxlcywgaXQgc3RpbGwgbmVlZHMgc29tZSB3
b3JrL3JldmlldwoobWFpbmx5IHNlcGVyYXRlIG1vZHVsZXMpIHRvIGRvIGFueXdheS4gIElNSE8s
IHdlIGNvdWxkIGFkZHJlc3MgdGhlbQpzdGVwLWJ5LXN0ZXAuCgpUaGFua3MsCkdhbyBYaWFuZwoK
PiAKPiBUaGFua3MsCj4gR2FvIFhpYW5nCj4gCj4gPiAKPiA+IERhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
