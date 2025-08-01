Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DFFE2C87FCB
	for <grub-devel@archiver.kernel.org>; Fri,  1 Aug 2025 13:37:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhpw9-0006O7-Ks; Fri, 01 Aug 2025 09:36:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wbx@openadk.org>) id 1uholv-0006Uk-JY
 for grub-devel@gnu.org; Fri, 01 Aug 2025 08:22:04 -0400
Received: from helium.openadk.org ([89.238.66.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wbx@openadk.org>) id 1uholt-0003e9-5g
 for grub-devel@gnu.org; Fri, 01 Aug 2025 08:22:03 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=openadk.org; s=2022;
 t=1754050916; bh=JFznno966WRY1MtPSP3mdeOZh4xWG8DfUQnHtWbc6+0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=H4dAPsNUPybbaGjwdPHI5FZV8pqX53fFxiPM+cgMTFcLyGBEk3iDQnnDVxZrqLaEp
 MjO06M1Q7tBCvaOjW4I0+zdwKKLAbwkwAyCzYdGR5ldSMMbrmSA1WmdSzeq9NmzqTu
 y2yFK/XY9FjQ+LPYKS+8DOJwFCSqtjIH5t2Ea17p5yzfmLgVe8JWc6FqUg4QokZVOp
 jLj9N5ELDfLEUzCJAT6w+UcR29vs2ZjR1VIFvSxHS+2lLGgxxZM0q9g8fXiWea1ZT0
 pG26UEr1lkQDnXBdnv4jaBQo6qSbF76G09zr2Qy8VvQDunRqqr4tZI1V9/rpjVZuiS
 z01OZSULbO7Dg==
Received: by helium.openadk.org (Postfix, from userid 1000)
 id 18FF835203A0; Fri,  1 Aug 2025 14:21:55 +0200 (CEST)
Date: Fri, 1 Aug 2025 14:21:55 +0200
From: Waldemar Brodkorb <wbx@openadk.org>
To: Gary Lin <glin@suse.com>
Cc: Waldemar Brodkorb <wbx@openadk.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>,
 Michael Chang <mchang@suse.com>
Subject: Re: [PATCH 0/7] Support Argon2 KDF
Message-ID: <aIyxYxKsPrQgB6DS@waldemar-brodkorb.de>
References: <20250731021923.23144-1-glin@suse.com>
 <aIx8f1PF4sXuFOhi@waldemar-brodkorb.de>
 <4axj3i2rv6ffh3xy4axtdopinh7ldzabgm4rhxtgwa3g3ndbly@26io53viedhy>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <4axj3i2rv6ffh3xy4axtdopinh7ldzabgm4rhxtgwa3g3ndbly@26io53viedhy>
X-Operating-System: Linux 6.1.0-32-amd64 x86_64
Received-SPF: pass client-ip=89.238.66.15; envelope-from=wbx@openadk.org;
 helo=helium.openadk.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 01 Aug 2025 09:34:38 -0400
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

SGkgR2FyeSwKR2FyeSBMaW4gd3JvdGUsCgo+IE9uIEZyaSwgQXVnIDAxLCAyMDI1IGF0IDEwOjM2
OjE1QU0gKzAyMDAsIFdhbGRlbWFyIEJyb2Rrb3JiIHdyb3RlOgo+ID4gSGkgR2FyeSwKPiBIaSBX
YWxkZW1hciwKPiAKPiA+IEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdyb3RlLAo+ID4gCj4gPiA+
IFRoaXMgcGF0Y2ggc2VyaWVzIGltcG9ydHMgdGhlIEFyZ29uMiBjb2RlIGFuZCB0ZXN0cyBmcm9t
IGxpYmdjcnlwdCBhbmQKPiA+ID4gYWRkcyBBcmdvbjIgc3VwcG9ydCB0byBMVUtTMi4KPiA+IAo+
ID4gSSBhbSB0cnlpbmcgdG8gdXNlIHlvdXIgcGF0Y2ggc2VyaWVzLCBidXQgY29tcGlsYXRpb24g
aXMgZmFpbGluZy4KPiA+IEkgYW0gdXNpbmcgRGViaWFuIDEyIHdpdGggZ2NjIDEyLgo+ID4gCj4g
PiBBdHRhY2hlZCBpcyB0aGUgbG9nZmlsZSBvZiB0aGUgbWFrZSBpbnZvY2F0aW9uIHdpdGggdGhl
IGZhaWx1cmVzLgo+ID4gCj4gPiBBbnkgaWRlYXMgd2h5IGl0IGlzIHdvcmtpbmcgZm9yIHlvdT8g
T2xkZXIgZ2NjPyBPciBhcmUgeW91IHVzaW5nCj4gPiAtLWRpc2FibGUtd2Vycm9yIGluIHRoZSBj
b25maWd1cmUgc3RlcD8KPiA+IAo+IEkgZGlkbid0IHRvdWNoIGFyY2ZvdXIuYy4gQXJlIHlvdSB1
c2luZyBnaXQgbWFzdGVyPyBDb3VsZCB5b3UgdHJ5IHRvCj4gcmVtb3ZlIGdydWItY29yZS9saWIv
bGliZ2NyeXB0LWdydWIvIGFuZCBydW4gJ2F1dG9nZW4uc2gnIHRvIHVwZGF0ZQo+IGxpYmdjcnlw
dC1ncnViPwoKVGhhbmtzISBUaGF0IG1hZGUgaXQgd29yay4gU29ycnkgZm9yIHRoZSBub2lzZSwg
SSBmb3Jnb3QgdG8KYXV0b2dlbi5zaCBhZnRlciBwdWxsaW5nIHRoZSBsYXRlc3Qgc3R1ZmYuCkF0
IGxlYXN0IEkgc2VlIG5vIHJlZ3Jlc3Npb24gYWZ0ZXIgaW5zdGFsbGluZyBncnViIHdpdGggeW91
ciBwYXRjaApzZXQuIE5leHQgSSB0cnkgdG8gY29udmVydCB0byBhcmdvbjIuCgpiZXN0IHJlZ2Fy
ZHMKIFdhbGRlbWFyCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
