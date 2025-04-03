Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 484A1C3601A
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 15:07:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0M9t-0005yY-LK; Thu, 03 Apr 2025 11:07:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u0M97-0005so-P0
 for grub-devel@gnu.org; Thu, 03 Apr 2025 11:06:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u0M96-0006uP-2t
 for grub-devel@gnu.org; Thu, 03 Apr 2025 11:06:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33266 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1590922AblDCPGR (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 3 Apr 2025 17:06:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 3 Apr 2025 17:06:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 5/7] keccak: Disable acceleration with SSE asm
Message-ID: <20250403150616.xjkxmc3dbemrdwxs@tomti.i.net-space.pl>
References: <20250401125921.2794962-1-phcoder@gmail.com>
 <20250401125921.2794962-5-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250401125921.2794962-5-phcoder@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gVHVlLCBBcHIgMDEsIDIwMjUgYXQgMDM6NTg6NTZQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBMaWJnY3J5cHQgY29kZSBhc3N1bWVzIHRoYXQgb24geDY0IGFsbCBTU0Ug
cmVnaXN0ZXJzIGFyZSBmYWlyIGdhbWUuCj4gV2hpbGUgaXQncyB0cnVlIHRoYXQgQ1BVcyBpbiBx
dWVzdGlvbiBzdXBwb3J0IGl0LCB3ZSBkaXNhYmxlIGl0IGluCj4gb3VyIGNvbXBpbGF0aW9uIG9w
dGlvbnMuIERpc2FibGUgdGhlIG9mZmVuZGluZyBvcHRpbWl6YXRpb24uCj4KPiBTaWduZWQtb2Zm
LWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KPiAtLS0KPiAgLi4u
L2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wMl9rZWNjYWtfc3NlLnBhdGNoIHwgMjMgKysrKysrKysr
KysrKysrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygrKQo+ICBjcmVhdGUg
bW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wMl9rZWNjYWtfc3Nl
LnBhdGNoCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8w
Ml9rZWNjYWtfc3NlLnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wMl9r
ZWNjYWtfc3NlLnBhdGNoCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAu
LmMxNTM1MThkYQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1wYXRjaGVzLzAyX2tlY2Nha19zc2UucGF0Y2gKPiBAQCAtMCwwICsxLDIzIEBACj4gK2NvbW1p
dCBiMGNmMDYyNzFkYTVmZTIwMzYwOTUzYTUzYTQ3YzY5ZGE4OTY2OWNkCj4gK0F1dGhvcjogVmxh
ZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Cj4gK0RhdGU6ICAgU3VuIEFwciA3
IDA2OjMzOjExIDIwMjQgKzAzMDAKPiArCj4gKyAgICBrZWNjYWs6IERpc2FibGUgYWNjZWxlcmF0
aW9uIHdpdGggU1NFIGFzbQo+ICsKPiArICAgIExpYmdjcnlwdCBjb2RlIGFzc3VtZXMgdGhhdCBv
biB4NjQgYWxsIFNTRSByZWdpc3RlcnMgYXJlIGZhaXIgZ2FtZS4KPiArICAgIFdoaWxlIGl0J3Mg
dHJ1ZSB0aGF0IENQVXMgaW4gcXVlc3Rpb24gc3VwcG9ydCBpdCwgd2UgZGlzYWJsZSBpdCBpbgo+
ICsgICAgb3VyIGNvbXBpbGF0aW9uIG9wdGlvbnMuIERpc2FibGUgdGhlIG9mZmVuZGluZyBvcHRp
bWl6YXRpb24uCgpQbGVhc2UgYWRkIHlvdXIgU09CIGhlcmUgdG9vLiBJZiB5b3UgZG8gdGhhdCB5
b3UgY2FuIGFkZApSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4gaGVyZSBhbmQgYWJvdmUuLi4KCkFuZCBpdCB3b3VsZCBiZSBuaWNlIGlmIHlvdSBmaXgg
dGhlc2Ugd2FybmluZ3M6CgogIEFwcGx5aW5nOiBrZWNjYWs6IERpc2FibGUgYWNjZWxlcmF0aW9u
IHdpdGggU1NFIGFzbQogIC5naXQvcmViYXNlLWFwcGx5L3BhdGNoOjI5OiB0cmFpbGluZyB3aGl0
ZXNwYWNlLgoKICAuZ2l0L3JlYmFzZS1hcHBseS9wYXRjaDozMjogdHJhaWxpbmcgd2hpdGVzcGFj
ZS4KCiAgd2FybmluZzogMiBsaW5lcyBhZGQgd2hpdGVzcGFjZSBlcnJvcnMuCgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
