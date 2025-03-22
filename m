Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59AF2C35FFC
	for <grub-devel@archiver.kernel.org>; Sat, 22 Mar 2025 13:43:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvz7N-0000ZP-FB; Sat, 22 Mar 2025 09:42:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1tvz7K-0000Z5-Kc
 for grub-devel@gnu.org; Sat, 22 Mar 2025 09:42:26 -0400
Received: from darkstar.slint.fr ([172.105.89.79])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1tvz7G-00041L-Ng
 for grub-devel@gnu.org; Sat, 22 Mar 2025 09:42:24 -0400
Received: from [192.168.243.155] (unknown [80.215.231.157])
 by darkstar.slint.fr (Postfix) with ESMTPSA id 6AF5E164541
 for <grub-devel@gnu.org>; Sat, 22 Mar 2025 13:41:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1742647312; bh=p/83aGl6sPOAf1gzHtbLkx4bx/FpzF4/B5WC8UFl71c=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=bi0Wwvj3ThZVZ5EF3+S/vnFNDqQp5nUI1R5JsRFmjghKbYUSvA2/pSbO6z6flBSJJ
 Dwkw/9UOqn6RC/fxYgUNFgNwr8IeJ/CkLs3E+Xu6vvAfnZ2hiY7N+7QtQuCc0UD0PG
 cUOIOkGgpJ2w1p8/JBUWzcrKRABSCFkCZ0PwFalpv6d9ay5V0Fjr4hRysCwfm4xKWi
 0ksU7TmeGIv9m1WDRUSUnUNEYK7IV+LF9XoeojXjJBs/UJ6PFTBuXYvdtAI+L3AHpH
 bghoXq3MbAWrgLSBUQv1yTzqKWRLzs9Q0Fm3gs9mOJDr3iSH07xT2P4vdjJ/ZrQ1kU
 af9eSUehKSwFg==
Message-ID: <ad37eb6c-4f3c-43f4-9ec7-3023ba424ff4@slint.fr>
Date: Sat, 22 Mar 2025 13:42:17 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] Rust in GRUB
To: grub-devel@gnu.org
References: <CAEaD8JPf2yn4CHVz6gogKqr7sbS+rgoDT8AHQ2wkq7oLG-RU3A@mail.gmail.com>
 <xlaszckjsJ2RaEvB79J23nl3ERNXzLzaOypACV9TPrwVlYAdDK5CCSG0Hmswt-GPQP3Zk5a0uLx-YkSw1qJp5KADS2-G91K6k_5VD08iBrw=@fomin.one>
Content-Language: en-US
Autocrypt: addr=didier@slint.fr; keydata=
 xsBNBFY6fG8BCADH4Hf/OaE2MwXRFMrU/9oDd+YPqR/wkhmIv0veDio84fsWA5qMz1De7TEv
 dNuxIVYTznuVOd/9lpdfxQ1KV9rgD7yoBPLmjbQA1vVjB+1QylIQUV0B9AYFUsxZP32Ic2pg
 TS3US/WiZyx+/jS50ri4kvT9iDtIEu7WBWFr8YMOoq3oLkHI8Y7gBG0WsK9XYN09glhtI+bA
 jLPr/ezwEg5M3FDb4U7XFq7GcA6EEzanKMAOHdZl3lta7dv5gpgdj+38j5jPfV1cJW+J1fha
 63X72xxXGs7V6J7NGpnW7SAKfTAMXsPXZwwGIuqMQs1Z89I+2ZPJPOoV8zMncTsWzHStABEB
 AAHNH0RpZGllciBTcGFpZXIgPGRpZGllckBzbGludC5mcj7CwHkEEwEKACMCGwMHCwkIBwMC
 AQYVCAIJCgsEFgIDAQIeAQIXgAUCYZVPGAAKCRDVAgLvYMA+6pOxCADB2pKmm/LgncWREzob
 Z6M+RsvgzvGS/48ik/E/TH2KyPO/hn+Fzbj4MmMwQdqz5YPfdBmkcM7WyDzkPaukzfS8QUvl
 VKyWQ92pqpbI/JUeShI+DLMKV7LZxiPinMBuKmpyLdpxuhk08g2+6F8X6ztbl8mbXQy5jcIZ
 zKQ442N0D4wnn8VXM0tb0uonmqc6ly7dcmkQ/GI7Q0tF/hkn4n3g1Lh6+K1jBqEIC9vn/c6X
 yf67ec+CwbE0GtgVM1FR1R0J1y/6vkYWr7gZHhnzgwKr6k1wzCGkVUyCSpFwB2oeANT9c0qP
 rgn4YjoYQIHS3vMWd630vRyOfqwetWXmVjPxzsBNBFY6fG8BCACqDQKHSw0ElDkwPPpNguL0
 ujOyygO30xlLyfW9pWOEycHSLhLzvDTlFkvr5IxvyCDBIFBdzpkeQqh1+ZxrFliwWyj+9/ro
 JlIjxeAyNs2xQZ7tQM6K5xtbUs8O5YtkCCO3OegAiLgmzzgxes79Qy+V3ciKbl+vrsNu7T9r
 o3zZhyinci1eOCcKEtXFPQW5P4woB+6+JheN9pIiDkjojmdC+xkvDadP7kJYKp19Itys/CbN
 vxEoOLsgeJhsZSmNU2QNhXkLfr7+AC99fb/c5ZDTNPRBqgLJCp+gTxn1QVJrAbq2OP3refmS
 RxdA3yUDMjxEeHwDNZJL9aEtTDlTzPk5ABEBAAHCwF8EGAEKAAkCGwwFAmGVT44ACgkQ1QIC
 72DAPuqjhwgApl0pdNIrbU+8Hn0mr3CTEXxPaTbAU2bYFPDiBaEvXsBGoz8xJ6EZQnywbC7o
 l5wFtVT08LKDewLHaL78zS+Q8rv5sNmWwzMAaipFtZg67e/rU3V5tw4E12nUghyMzQpngUur
 lZPMFlB9IZN9681cXuv2sZzAZlR2+3PsSAftpPQxReoSC7hj3dfiCiAis19G3A184HClA5MB
 I5heGinSz7R/AXhkiej8HZZzz9ZPkS7aeL8HsZKqCwZvViutbGmpm+V70JnbRAHLFjYb+Se3
 rdUWWAXcca4Ry8HCLTo5iK9xCTQh5gEuJ7ROdOXeY4SvMiqWjYhlrsR0qhTv9q/gfg==
In-Reply-To: <xlaszckjsJ2RaEvB79J23nl3ERNXzLzaOypACV9TPrwVlYAdDK5CCSG0Hmswt-GPQP3Zk5a0uLx-YkSw1qJp5KADS2-G91K6k_5VD08iBrw=@fomin.one>
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Didier Spaier via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Didier Spaier <didier@slint.fr>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjIvMDMvMjAyNSAwOTo0MiwgTWF4aW0gRm9taW4gd3JvdGU6Cj4gT24gRnJpZGF5LCBNYXJj
aCAyMXN0LCAyMDI1IGF0IDg6NTEgUE0sIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIDxw
aGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4gCj4+IEhlbGxvLCBJIHdhcyBwbGF5aW5nIHdpdGgg
YWRkaW5nIFJ1c3QgZW1iZWRkZWQgaW4gR1JVQi4gSeKAmXZlIHB1c2hlZCByZXN1bHRzIHRvIDIg
cmVwb3M6Cj4+IE1vZHVsZSBnb2VzIHRvIGh0dHBzOi8vZ2l0aHViLmNvbS9waGNvZGVyL2dydWIt
cnVzdC1oZWxsby90cmVlL21hc3Rlcgo+PiBDaGFuZ2VzIGluIEdSVUIgYXJlIGZvdW5kIGF0IGh0
dHBzOi8vZ2l0aHViLmNvbS9waGNvZGVyL0dSVUIvdHJlZS9ydXN0Cj4+IE5vdGVzIG9uIGltcGxl
bWVudGF0aW9uOgo+PiBPbmx5IGkzODYtcGMgaXMgaW1wbGVtZW50ZWQgcmlnaHQgbm93IGJ1dCBp
dOKAmXMgbm90IGEgdGVjaG5pY2FsIGxpbWl0LCBqdXN0IG90aGVycyBhcmUgbm90IGltcGxlbWVu
dGVkIHlldC4KPj4gSSBjaGFuZ2VkIEdSVUIgdG8gdXNlIEVUX0RZTiAoLnNvKSBiaW5hcmllcyBh
cyBtb2R1bGVzIGluc3RlYWQgb2YgRVRfUkVMICgubykuCj4+IEkgZGlzYWJsZWQgbXJlZ3Bhcm09
My4gLVogcmVncGFybT0zIGluIFJ1c3QgZ2VuZXJhbGx5IHdvcmtzIGJ1dCB0aGUgY2FsbHMgdG8g
bWVtY3B5KCkgc3RpbGwgdXNlcyByZWdwYXJtPTAgY2FsbGluZyBjb252ZW50aW9uLiBQZXJoYXBz
IGl04oCZcyBhIGJ1ZyBvbiBSdXN0IHNpZGUsIHBlcmhhcHMgd2UgbmVlZCBhbiBhZGFwdGVyIG9u
IG91ciBzaWRlLgo+PiBJdOKAmXMgY29tcGlsZWQgd2l0aCBwYW5pYz1hYm9ydC4gVW53aW5kaW5n
IHBhbmljcyByZXF1aXJlIHJ1c3RfZWhfcGVyc29uYWxpdHkgdGhhdCBpc27igJl0IGltcGxlbWVu
dGVkIHlldC4KPj4gc3JjL2xpYi5ycyBpcyBhbiBleGFtcGxlIG9mIGhlbGxvIHdvcmxkIGFuZCBn
cnViX2xpYi5ycyBpcyBhIGdydWItcnVzdCBhZGFwdGVyLiBJZGVhbGx5IHRoZXkgc2hvdWxkIGJl
IGluIHNlcGFyYXRlIGNyYXRlcwo+PiBFdmVyeSBtb2R1bGUgbm93IHB1bGxzIGluIHJ1c3QgcnVu
dGltZS4gSWRrIGhvdyB0byBzd2l0Y2ggdG8gYSBzaGFyZWQgcnVudGltZQo+PiBDb25zaWRlciBp
dCBtb3JlIGFuIGV4cGVyaW1lbnQgYW5kIHJlcXVlc3QgZm9yIGNvbW1lbnRzIHRoYW4gYSB3b3Jr
aW5nIHByb2R1Y3QuIEkgd291bGQgYmUgaW50ZXJlc3RlZCB0byBoZWFyIGFueSBjb21tZW50cy4g
RXNwZWNpYWxseSBpdOKAmXMgaW50ZXJlc3RpbmcgdG8gaGVhciBmcm9tIFJ1c3QgZm9sa3MgYXMg
dG8gaG93IHRvIG1ha2UgaXQgbW9yZSBpZGlvbWF0aWMgUnVzdC4KPiAKPiBJIGZvdW5kIGl0IGlu
ZGljYXRpdmUgdGhhdCB0aGUgcG9zdCBhYm91dCBpbnRyb2R1Y2luZyBSdXN0IGludG8gdGhlIHBy
b2plY3QgbGFja3MgYW55IHRlY2huaWNhbCBkaXNjdXNzaW9uIGFib3V0IHRoZSBtZXJpdHMgb2Yg
ZG9pbmcgc28uIFRoaXMgYWdyZWVzIHdpdGggdGhlIFJ1c3QgY3JpdGljaXNtIHBvaW50IHRoYXQg
YnJpbmdpbmcgUnVzdCBpbnRvIHByb2plY3QgaXMgb2Z0ZW4gY2F1c2VkIGJ5IHByb2dyYW1tZXJz
IHdhbnRpbmcgdG8gc2hvdyBvZmYgKCJtZS9wcm9qZWN0IGlzIGNvb2wgYmVjYXVzZSBpdCBoYXMg
UnVzdCIpIHJhdGhlciB0aGFuIHRlY2huaWNhbCBtZXJpdHMuCj4gCj4gQmVzdCByZWdhcmRzLAo+
IE1heGltIEZvbWluCgpIZWxsbywKCmJ5IGxhY2sgb2Yga25vd2xlZGdlIEkgaGF2ZSBubyBpZGVh
IGFib3V0IG1lcml0cyBvZiBydXN0IGNvbXBhcmVkIHRvIGFueSBvdGhlcgpwcm9ncmFtbWluZyBs
YW5ndWFnZS4KCkdlbmVyYWxseSBzcGVha2luZyBteSB3aXNoIGFzIGFuIGVuZCB1c2VyIGFuZCBw
YWNrYWdlciBpcyB0aGF0IHByb3ZpZGluZyBhIG5ldwpzdGFibGUgcmVsZWFzZSB0YWtlcyBwcmlv
cml0eSBvdmVyIGFueSBlbmhhbmNlbWVudCBvciBhZGRpdGlvbiBvZiBuZXcgZmVhdHVyZXMuCgpN
YXliZSBub3QgYW4gaXNzdWUgZm9yIERlYmlhbiwgYnV0IGhvdyBtYW55IGRpc3RyaWJ1dGlvbnMg
aGF2ZSB0aGUgcmVzb3VyY2VzCm5lZWRlZCB0byBjaGVjayBhbmQgY2FycnkgaHVuZHJlZHMgb2Yg
cGF0Y2hlcz8KCkNoZWVycywKRGlkaWVyCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
