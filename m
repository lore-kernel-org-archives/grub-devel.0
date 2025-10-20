Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D27ACCD1A7
	for <grub-devel@archiver.kernel.org>; Mon, 20 Oct 2025 16:37:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vAssv-0004yM-2z; Mon, 20 Oct 2025 12:37:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <logang@deltatee.com>)
 id 1vAsss-0004wx-Ty
 for grub-devel@gnu.org; Mon, 20 Oct 2025 12:37:23 -0400
Received: from ale.deltatee.com ([204.191.154.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <logang@deltatee.com>)
 id 1vAssq-0003IP-Mo
 for grub-devel@gnu.org; Mon, 20 Oct 2025 12:37:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
 MIME-Version:Date:Message-ID:content-disposition;
 bh=v1dtrxv+nUMqUog3eP9kGFy1LNEV6nSFhbqhULOyj4I=; b=ox6FlTC3wRbFO6s3MbmRXrH4di
 rgz7vo1uYKgIrnaD2O/HTnO19C7wY1JBvSi0scaqsdJ5jMOioan02iXhqnVRNCrlfhWI+lIq7xddw
 J6k5LauSEexkrT9loeMcn3dc24DxtenICU6oYspR+cZOq7/jyNi4oetZP78jtFT76iNNLr+5+pQyn
 SMjtGLp8GXvqVosYgM9J0iK4Gn1aFjPlO/cvHmNiELCqoO9+vZiv630Btvuynoc0xUhzDdMbJvS6c
 ufTQKvnkcIGj6T3xKIG+eS4DdZD5oHJsMUrrYDA9AY6h2pMrTpx1nMjiA1jhRq1XrpMHjz/A5FMvI
 ro836g0w==;
Received: from guinness.priv.deltatee.com ([172.16.1.162])
 by ale.deltatee.com with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <logang@deltatee.com>) id 1vAssk-0000000HBIp-299m;
 Mon, 20 Oct 2025 10:37:15 -0600
Message-ID: <77175b59-5902-4a2b-b0fd-7fc3c6c2f0ef@deltatee.com>
Date: Mon, 20 Oct 2025 10:37:13 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daniel Kiper <dkiper@net-space.pl>
References: <20251014201421.5279-1-logang@deltatee.com>
 <20251014201421.5279-2-logang@deltatee.com>
 <20251015155238.4laavjqsfjsv2wmn@tomti.i.net-space.pl>
 <55422411-a611-49cb-9653-80348f6eea9c@deltatee.com>
 <20251020161640.nhqslyfusji6pb3u@tomti.i.net-space.pl>
Content-Language: en-CA
In-Reply-To: <20251020161640.nhqslyfusji6pb3u@tomti.i.net-space.pl>
X-SA-Exim-Connect-IP: 172.16.1.162
X-SA-Exim-Rcpt-To: dkiper@net-space.pl, grub-devel@gnu.org,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 nagy.elemer.karoly@gmail.com
X-SA-Exim-Mail-From: logang@deltatee.com
Subject: Re: [PATCH 1/4] io: Implement zstdio decompression
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)
Received-SPF: pass client-ip=204.191.154.188; envelope-from=logang@deltatee.com;
 helo=ale.deltatee.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Logan Gunthorpe via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Logan Gunthorpe <logang@deltatee.com>, grub-devel@gnu.org,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 =?UTF-8?Q?Nagy_Elem=C3=A9r_K=C3=A1roly?= <nagy.elemer.karoly@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAyMDI1LTEwLTIwIDEwOjE2LCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24gRnJpLCBPY3Qg
MTcsIDIwMjUgYXQgMDU6MjM6NDhQTSAtMDYwMCwgTG9nYW4gR3VudGhvcnBlIHZpYSBHcnViLWRl
dmVsIHdyb3RlOgo+PiBNeSByZWFkIGlzIHRoYXQgdW5sZXNzIHdlIGFyZSBkZWFsaW5nIHdpdGgg
ZmlsZXMgZ3JlYXRlciB0aGFuIHRoZSB0d28KPj4gb2Zmc2V0cyBhcmUgNjRiaXRzIGFuZCB1bmxp
a2VseSB0byBldmVyIHNlZSBhIGZpbGUgdGhhdCBkb2Vzbid0IGZpdC4KPiAKPiBGaXJzdCBvZiBh
bGwsIHBsZWFzZSByZW1lbWJlciB0aGF0IHRoZSBHUlVCIGNhbiBiZSBjb21waWxlZCBmb3IgMzIt
Yml0Cj4gdGFyZ2V0cy4gU28sIHpzdGRpby0+b3V0cHV0LnNpemUgY2FuIGJlIDMyLWJpdC4uLgoK
WWVzLCBidXQgenN0ZGlvLT5vdXRwdXQuc2l6ZSBpcyBhbHdheXMgbGVzcyB0aGFuIHRoZSByZWxh
dGl2ZWx5IHNtYWxsCmJ1ZmZlciBzaXplIHJldHVybmVkIGJ5IFpTVERfRFN0cmVhbU91dFNpemUg
KCkuCgpUaGUgb25seSB2YWx1ZXMgdGhhdCBjb3VsZCBjb25jZWl2YWJseSBiZSBsYXJnZXIgdGhh
biAzMi1iaXRzIGFyZSB0aGUKb2Zmc2V0cyB3aXRoaW4gdGhlIGZpbGUgd2hpY2ggYXJlIG9mIHR5
cGUgZ3J1cF9vZmZfdCwgd2hpY2ggaXMgYSB0eXBlZGVmCm9mIGdydWJfdWludDY0X3QgYW5kLCBi
eSBteSByZWFkIG9mIHRoZSBjb2RlLCBpdCBsb29rcyBsaWtlIGl0IHNob3VsZCBiZQo2NC1iaXRz
IG9uIGFsbCBwbGF0Zm9ybXMuCgo+PiBsZW4gaXMgZ29pbmcgdG8gYmUgdGhlIHNpemUgb2YgYSBt
ZW1vcnkgYnVmZmVyIGFuZCByZXQgaXMgZ29pbmcgdG8gYmUKPj4gbGVzcyB0aGFuIG9yIGVxdWFs
IHRvIHJldC4gU28gaXQgZG9lc24ndCBzZWVtIGxpa2UgYW4gb3ZlcmZsb3cgaXMgcG9zc2libGUu
Cj4gCj4gSSB0aGluayB5b3UgbWVhbnQgImxlc3MgdGhhbiBvciBlcXVhbCB0byBsZW4iLi4uCgpZ
ZXMsIHNvcnJ5LgoKPiBJIGFtIG5vdCBzYXlpbmcgSSBkaXNhZ3JlZS4gSSByYXRoZXIgaGF2ZSBz
b21lIHJlc2VydmF0aW9ucy4gSG93ZXZlciwgaWYKPiB5b3UgY29udmluY2UgbWUgaXQgaXMgbm90
IHBvc3NpYmxlIG9yIGl0IGlzIHZlcnkgZGlmZmljdWx0IHRvIGJsb3cgdXAKPiB0aGlzIGNvZGUg
dXNpbmcgbWFsZm9ybWVkIHpzdGQgYXJjaGl2ZXMgdGhhbiBJIGFtIE9LIHdpdGggaXQuCgpJJ20g
anVzdCB3b3JyaWVkIHRoZSBjaGFuZ2UgaXMgYSBiaXQgdHJpY2t5IHRvIGdldCByaWdodCBuZWVk
aW5nIHRvCmNvbnZlcnQgaXQgdG8gYSBzdHJpbmcgb2YgZ3J1Yl9hZGQoKSBjYWxscy4gQW5kIHRo
ZSBjb252ZXJzaW9uIHNlZW1zCnJpc2t5IGVzcGVjaWFsbHkgZ2l2ZW4gdGhlIGV4aXN0aW5nIGNv
ZGUgaXQgd2FzIGNvcGllZCBmcm9tIGhhcyBiZWVuCmFyb3VuZCBmb3IgYSB3aGlsZSB3aXRob3V0
IGlzc3VlIChhcyBmYXIgYXMgSSdtIGF3YXJlKS4KCgo+IFBTIEkgYW0gZ29pbmcgdG8gY3V0IEdS
VUIgMi4xNH5yYzEgaW4gc2Vjb25kIGhhbGYgb2YgdGhlIHdlZWsuIFNvLCBpdAo+ICAgIHdvdWxk
IGJlIG5pY2UgdG8gaGF2ZSB0aGVzZSBwYXRjaGVzIGJlZm9yZSB0aGF0Li4uCk9rLCB3ZWxsIGV4
Y2VwdCBmb3IgdGhpcyBpc3N1ZSBJIHNob3VsZCBiZSBnb29kIHRvIHNlbmQgdGhlIG5leHQgdmVy
c2lvbgp0b2RheSBvciwgYXQgd29yc3QgdG9tb3Jyb3cuCgpUaGFua3MsCgpMb2dhbgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
