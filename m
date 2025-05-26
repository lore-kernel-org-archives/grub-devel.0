Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15853C5B542
	for <grub-devel@archiver.kernel.org>; Mon, 26 May 2025 17:34:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJbiD-0005T1-SY; Mon, 26 May 2025 13:34:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJbhy-0005Rm-Km
 for grub-devel@gnu.org; Mon, 26 May 2025 13:33:59 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJbhu-0000jC-TN
 for grub-devel@gnu.org; Mon, 26 May 2025 13:33:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748280456; bh=VP9EWQ+FafPwqedEmDxzBP7uPHpj/SYUfglbvE58jJg=;
 h=Date:From:Subject:To:From;
 b=fWYZgzRphnayJYo7YxiwwnUaA8m0aR66J719AcSN1GYYsX54BcLRAEzL5wNNKeiYN
 MUZIXC8nyfj56kdy7jI0kL+G8zNY4CrfQh4SWAuHlIvCInHaGpxwtvslvpasNVj7v1
 cF+EOqcO+lk/0LOhskaeR/QgygxGE9XVocmGnWJhZXJhAbtWmyuiOyakqkT9uO+MKJ
 5DX2EaIKTxkXem6FXYoMUL/bnwXRKmWOOzcsqQKXE/5X++46lAb/3PbV37IOOeBgam
 pNMyOIXvF3LRD9k/7KK5Q+oWPAkCy/QXQoD+78x8b/KRfCICH4iqTjV099qYntGyhu
 s2sfF8cCuZoAA==
Received: from [10.42.1.2] (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id 68C8C4F27AE
 for <grub-devel@gnu.org>; Mon, 26 May 2025 17:27:36 +0000 (UTC)
Message-ID: <a161ec7a-d839-40cd-b6d9-739b798e01bb@jwo.cz>
Date: Mon, 26 May 2025 19:22:18 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH 0/2] Exporting variables to upper levels
Content-Language: en-US
To: grub-devel@gnu.org
X-Host-Lookup-Failed: Reverse DNS lookup failed for 185.137.144.10 (failed)
Received-SPF: pass client-ip=185.137.144.10; envelope-from=projects@jwo.cz;
 helo=wolf.jwo.cz
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 RDNS_NONE=0.793, SPF_HELO_PASS=-0.001,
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
From: =?utf-8?q?Ji=C5=99=C3=AD_=27bindiff=27_Wolker_via_Grub-devel?=
 <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?B?SmnFmcOtICdiaW5kaWZmJyBXb2xrZXI=?= <projects@jwo.cz>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHB1cnBvc2Ugb2YgdGhpcyBwYXRjaCBpcyB0byBhbGxvdyBleHBvcnRpbmcgb2YgdmFyaWFi
bGVzIHRvIHBhcmVudAplbnZpcm9ubWVudCB2YXJpYWJsZSBzY29wZXMsIG5vdCBvbmx5IHRvIHRo
ZSBuZXN0ZWQgc2NvcGVzLgoKVGhpcyBkb2VzIG5vdCBicmVhayBjb21wYXRpYmlsaXR5IHdpdGgg
YW55IGV4aXN0aW5nIG1vZHVsZXMgb3IgR1JVQgpjb25maWd1cmF0aW9uIGZpbGVzL3NjcmlwdHMu
IFRoZSBpbnRyb2R1Y2VkIGNoYW5nZWQgYXJlOgoKKiBUaGUg4oCYZXhwb3J04oCZIGNvbW1hbmQg
YmVjYW1lIGFuIGV4dGNtZC4gVGhpcyB3YXMgZG9uZSB0byBwcm9jZXNzIHRoZQogICBuZXdseSBh
ZGRlZCBvcHRpb25zLiBUaGlzIGFsc28gYWRkZWQg4oCYLS1oZWxw4oCZIGFuZCDigJgtLXVzYWdl
4oCZIG9wdGlvbnMgdG8KICAgdGhlIGNvbW1hbmQsIGJ1dCBJIHRoaW5rIHRoYXQgaXQgd2lsbCBi
ZSBoZWxwZnVsIHRvIHVzZXJzIG9mIHRoZSBHUlVCLgoqIFRoZSDigJhleHBvcnTigJkgY29tbWFu
ZCBhY2NlcHRzIGFuIOKAmC1n4oCZL+KAmC0tZ2xvYmFs4oCZIG9wdGlvbiBub3cuIEl0IGNhdXNl
cwogICBleHBvcnRpbmcgdGhlIGdpdmVuIHZhcmlhYmxlcyBub3Qgb25seSB0byB0aGUgbmV3bHkg
Y3JlYXRlZCBzY29wZXMsCiAgIGJ1dCBhbHNvIHRvIGFueSBwYXJlbnQgc2NvcGUgKHJlY3Vyc2l2
ZWx5KSwgd2hlbiB0aGlzIHNjb3BlIGV4aXRzLgoqIFRvIGNvbXBsZW1lbnQgdGhpcyBiZWhhdmlv
dXIsIHRoZSBvcHRpb24g4oCYLXXigJkv4oCYLS11bmV4cG9ydOKAmSB3YXMgYWRkZWQgdG8KICAg
dGhlIOKAmGV4cG9ydOKAmSBjb21tYW5kLiBVc2luZyB0aGlzIG9wdGlvbiB1bmRvZXMgdGhlIGV4
cG9ydGluZyBvZiB0aGUKICAgdmFyaWFibGUsIHNvIGl0IGJlY29tZXMgbG9jYWwgYWdhaW4uCiog
QSBmdW5jdGlvbiDigJhncnViX2Vudl9zZXRfZXhwb3J0X21vZGXigJkgYW5kIGl0cyBhY2NvbXBh
bnlpbmcgZW51bSB3YXMKICAgY3JlYXRlZCB0byBhbGxvdyB1bi1leHBvcnRpbmcgdmFyaWFibGVz
IGFuZCBtYWtpbmcgdGhlbSBnbG9iYWwuCgpUaGVzZSBjaGFuZ2VzIHdlcmUgcGVyZm9ybWVkIHRv
IGFsbG93IG1lIGNyZWF0aW5nIGNvbXBsZXggbWVudS1iYXNlZApwcmUtYm9vdCBjb25maWd1cmF0
aW9uIGludGVyZmFjZSBmb3IgYSBsaXZlIGRpc2sgaW1hZ2Ugb24gd2hpY2ggSSBhbQpjdXJyZW50
bHkgd29ya2luZy4gV2l0aCB0aGVzZSBjaGFuZ2VzLCBpdCBpcyBwb3NzaWJsZSB0byBjcmVhdGUg
YQpzdWJtZW51IGNvbnRhaW5pbmcgb3B0aW9ucyB0aGF0IGRvIG5vdCBjYXVzZSB0aGUgYm9vdGxv
YWRlciB0byBib290CmRpcmVjdGx5LCBidXQgb25seSBhZmZlY3QgZnVydGhlciBzZWxlY3RlZCBv
cHRpb25zLgoKSSBob3BlIHRoYXQgdGhpcyBmZWF0dXJlIHdpbGwgZmluZCBzb21lIHVzZSBpbiB2
YXJpb3VzIHNvLWNhbGxlZCBsaXZlCmRpc2tzIG9yIHRvIHByb3ZpZGUgYSBtb3JlIHVzZXItZnJp
ZW5kbHkgaW50ZXJmYWNlIGZvciBjb25maWd1cmluZyB0aGUKc3lzdGVtIGtlcm5lbCB0aGFuIHBs
YWluIGVkaXRpbmcgb2YgYSBtZW51ZW50cnkgY29tbWFuZCBsaW5lLgoKVGhlcmUgaXMgb25lIGNo
YW5nZSB3aGljaCBjb3VsZCBzZWVtIHRvIGJyZWFrIGNvbXBhdGliaWxpdHkgd2l0aApleGlzdGlu
ZyBzY3JpcHRzOyBCZWZvcmUgY2hhbmdlcyBpbnRyb2R1Y2VkIGluIHRoaXMgcGF0Y2gsIHRoZSDi
gJhleHBvcnTigJkKY29tbWFuZCBhY2NlcHRlZCBlbnZpcm9ubWVudCB2YXJpYWJsZXMgc3RhcnRp
bmcgd2l0aCBhbiBBU0NJSSBoeXBoZW4sCnNpbmNlIGl0IHdhc24ndCBhbiBleHRjbWQuIE5vdywg
aXQgcHJvY2Vzc2VzIGNvbW1hbmQtbGluZSBvcHRpb25zLCBzbyBhbgpleHRyYSDigJgtLeKAmSBt
dXN0IGJlIGFkZGVkIHRvIHByb2Nlc3MgaHlwaGVuLXByZWZpeGVkIHZhcmlhYmxlcy4KCkJ1dCBp
biByZWFsaXR5LCBhbnkgdmFyaWFibGUgbmFtZXMgc3RhcnRpbmcgd2l0aCBhIGh5cGhlbiBjYW4g
YmUgb25seQp1c2VkIGluIGEgaGFuZGZ1bCBvZiBjYXNlcywgc3VjaCBhcyBzZXR0aW5nIHRoZWly
IHZhbHVlLCBleHBvcnRpbmcgdGhlbQpvciBkaXNwbGF5aW5nIG9uIHRoZSBzY3JlZW4gdXNpbmcg
dGhlIOKAmHNldOKAmSBjb21tYW5kLiBUaGVpciB2YWx1ZXMKX2Nhbm5vdF8gYmUgZXZlbiB1c2Vk
IGluIGVzc2VudGlhbGx5IGFsbCBjb21tYW5kcywgYmVjYXVzZSB0aGUK4oCYJC1zb21ldGhpbmfi
gJkgb3Ig4oCYJHstc29tZXRoaW5nfeKAmSBzeW50YXggaXMgaW52YWxpZC4gVGhlcmVmb3JlLCBJ
IGFzc3VtZQp0aGF0IHRoaXMgY2hhbmdlIHdvdWxkIG5vdCBicmVhayBhbnkgZXhpc3RpbmcgR1JV
QiBzY3JpcHRzLgoKSmnFmcOtIFdvbGtlciAoMik6CiAgIEV4cG9ydGluZyB2YXJpYWJsZXMgdG8g
dXBwZXIgbGV2ZWxzCiAgIERvY3MgZm9yIHRoZSBuZXcgb3B0aW9ucyBvZiB0aGUg4oCYZXhwb3J0
4oCZIGNvbW1hbmQKCiAgZG9jcy9ncnViLnRleGkgICAgICAgICAgICAgfCAxMCArKysrKy0KICBn
cnViLWNvcmUva2Vybi9lbnYuYyAgICAgICB8IDExICsrKystLQogIGdydWItY29yZS9ub3JtYWwv
Y29udGV4dC5jIHwgNzAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0KICBp
bmNsdWRlL2dydWIvZW52LmggICAgICAgICB8IDExICsrKysrLQogIDQgZmlsZXMgY2hhbmdlZCwg
ODQgaW5zZXJ0aW9ucygrKSwgMTggZGVsZXRpb25zKC0pCgotLSAKMi40NS4zCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
