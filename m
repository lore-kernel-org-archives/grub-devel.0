Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F3F7AC54FB3
	for <grub-devel@archiver.kernel.org>; Mon, 26 May 2025 17:57:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJc44-0000qc-KJ; Mon, 26 May 2025 13:56:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJc43-0000qT-DO
 for grub-devel@gnu.org; Mon, 26 May 2025 13:56:43 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJc3z-0003YJ-Rd
 for grub-devel@gnu.org; Mon, 26 May 2025 13:56:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748282173; bh=t1L10EFcqh/mgLUGc87YpPcDmw4vopoDkcRmST0wnf0=;
 h=Date:From:Subject:To:From;
 b=eq1DllGPcUwPYYrkm3v9wt6uNzWY88YKm/NZcLf9JPD0qR4O6ixgi8o3mCZUFeuW8
 8KetmsCcnjICypxGENPdUtCw4w4m2LdCyoQSkpc7G1JoXqlhdVlq0Qvb2N+Ob+MRZa
 O+2TsaXKLUXnj51CGfLVVDmeIxp5j0AUQQ2hLDncqjqSSDW0M+1F19zVlPY8vOjark
 qJFr336VBAEfaLELQyUKYrwvV8bEXkp/sEPnfJoD7Rp3Mn8Ics3/kQb10POuef6QiR
 j2MkBCnb0fng4TGF7p/q6tUP7lYI1ONPdpP3nWY0hi1M8BGalZagOXNYKiAfBZpDdv
 W143uigrlJRag==
Received: from [10.42.1.2] (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1))
 (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id ADA0A4F28C4
 for <grub-devel@gnu.org>; Mon, 26 May 2025 17:56:13 +0000 (UTC)
Message-ID: <396d2e70-b486-4afb-81ad-e7cda6981ec1@jwo.cz>
Date: Mon, 26 May 2025 19:50:55 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH 0/3] Allow script-configurable GRUB menu title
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

VGhpcyBwYXRjaGVzIGFsbG93IHNldHRpbmcgY3VzdG9tIHRpdGxlIG9mIG1lbnVzIGluIHRoZSBH
UlVCIG1lbnUtYmFzZWQKaW50ZXJmYWNlLgoKVGhpcyBpbnRyb2R1Y2VzIG5ldyBlbnZpcm9ubWVu
dCB2YXJpYWJsZSDigJhncnViX21lbnVfdGl0bGXigJkgd2hpY2ggY2FuIGJlCnNldCBieSB0aGUg
c2NyaXB0IHRvIG92ZXJyaWRlIHRoZSB0aXRsZSBzaG93biBpbiB0aGUgdGV4dC1iYXNlZCBHUlVC
Cm1lbnUuIFRoaXMgcmVwbGFjZXMgdGhlIOKAnEdOVcKgR1JVQsKgwqA8dmVyc2lvbj7igJ0gbWVz
c2FnZSwgd2hpY2ggd2FzIHNldCB0bwp0aGlzIGZpeGVkIHZhbHVlIGluIHRoZSBzb3VyY2UgY29k
ZS4gTm93LCB0aGUgbW9kdWxlIOKAmG5vcm1hbOKAmSB1c2VzIG9ubHkKdGhpcyB2YXJpYWJsZSBh
cyB0aGUgdGl0bGUgdGV4dC4gQXMgcGFydCBvZiB0aGUgbW9kdWxlIGluaXRpYWxpc2F0aW9uLAp0
aGUgdmFsdWUgd2hpY2ggd2FzIHByZXZpb3VzbHkgaGFyZC1jb2RlZCwgaXMgc2V0IHRvIHRoaXMg
dmFyaWFibGUuCgpUaGUg4oCYZ3J1Yl9tZW51X3RpdGxl4oCZIHZhcmlhYmxlIGlzIGF1dG9tYXRp
Y2FsbHkgZXhwb3J0ZWQgdG8gcHJvdmlkZSB0aGUKc2FtZSB0aXRsZSBhbHNvIGluIHRoZSBzdWJt
ZW51cy4KCkkgaGF2ZSBjaG9zZW4gdGhlIOKAmGdydWJf4oCZIHByZWZpeCB0byByZWR1Y2UgcG9z
c2liaWxpdHkgb2YgY2xhc2hlcyB3aXRoCnVzZXItZGVmaW5lZCB2YXJpYWJsZXMgaW4gZXhpc3Rp
bmcgR1JVQiBzY3JpcHRzLgoKQW55IHNjcmlwdHMgdXNpbmcgdGhpcyB2YXJpYWJsZSB0byBvdmVy
cmlkZSB0aGUgdGl0bGUgd2lsbCBmYWlsIHNhZmVseSwKd2hlbiBhIHZlcnNpb24gb2YgR05VwqBH
UlVCIGJlZm9yZSB0aGVzZSBjaGFuZ2VzIGlzIHVzZWQgdG8gcnVuIHRoZW0uIFRoZQpHUlVCIHdp
bGwgZGlzcGxheSB0aGUgaGFyZC1jb2RlZCB0aXRsZSwgbm90IGNhdXNpbmcgdGhlIHNjcmlwdCB0
byBmYWlsCmFuZCBvbmx5IGRlZ3JhZGluZyB0aGUgdXNlci1leHBlcmllbmNlIGEgYml0LgoKQWRk
aXRpb25hbGx5LCBhIG5ldyBvcHRpb24g4oCYLS1tZW51dGl0bGXigJkgaXMgYWNjZXB0ZWQgYnkg
dGhlIOKAmG1lbnVlbnRyeeKAmQphbmQg4oCYc3VibWVudeKAmSBjb21tYW5kcy4gVGhpcyBvcHRp
b24gYWxsb3dzIG92ZXJyaWRpbmcgdGhlIHRpdGxlIGZvciBhCnN1Ym1lbnUuIFRoaXMgbGV2ZXJh
Z2VzIGV4aXN0aW5nIOKAmHByZWZpeOKAmSBtZWNoYW5pc20gd2hpY2ggd2FzIHByZXZpb3VzbHkK
dXNlZCBvbmx5IHRvIHByZXBlbmQgdGhlIOKAmHNldHBhcmFtc+KAmSBsaW5lIHRvIHRoZSBzb3Vy
Y2UgY29kZSBvZiBtZW51CmVudHJpZXMgYW5kIHN1Ym1lbnVzLgoKSWYgbmV3bHkgY3JlYXRlZCBz
Y3JpcHRzIHJlcXVpcmUgdG8gYmUgY29tcGF0aWJsZSBldmVuIHdpdGggcHJldmlvdXMKdmVyc2lv
bnMgb2YgR1JVQiwgdGhlIHNjcmlwdCBhdXRob3JzIGNhbiB1c2Ugb25lIG9mIHRoZXNlIGFwcHJv
YWNoZXM6CgoqIFVzZSDigJhzZXQgZ3J1Yl9tZW51X3RpdGxlPSJTb21lIHRpdGxlIuKAmSB2YXJp
YWJsZSBhc3NpZ25tZW50CiAgIGV4cGxpY2l0bHkuIFRoaXMgd2lsbCBjYXVzZSBubyBjb21wYXRp
YmlsaXR5IGlzc3Vlcy4KKiBVc2UgdGhlIOKAmC0tbWVudXRpdGxl4oCZIG9wdGlvbiBvZiB0aGUg
4oCYc3VibWVudeKAmSBjb21tYW5kIF9hZnRlcl8gdGhlIG1lbnUKICAgZW50cnkgdGl0bGUuIFRo
aXMgd2lsbCBjYXVzZSB0aGUgb3B0aW9uIHRvIGJlIHNpbGVudGx5IGlnbm9yZWQgYnkKICAgdmVy
c2lvbnMgb2YgR1JVQiBub3Qgc3VwcG9ydGluZyB0aGlzIG9wdGlvbiwgSG93ZXZlciwgdGhlIHRp
dGxlIHdpbGwKICAgYmUgcGFzc2VkIGFzIGEgcGFydCBvZiDigJhzZXRwYXJhbXPigJkgbGluZSBv
ZiB0aGUgbWVudSBlbnRyeSBvciBzdWJtZW51LgoKSSBhbHNvIGRlY2lkZWQgdG8gcmVuYW1lIHRo
ZSDigJhtc2dfZm9ybWF0dGVk4oCZIHZhcmlhYmxlIGluCuKAmGdydWJfbm9ybWFsX2luaXRfcGFn
ZSgp4oCZIGZ1bmN0aW9uIHRvIOKAmG1zZ190aXRsZeKAmSwgd2hpY2ggaXMgYSBtb3JlCmRlc2Ny
aXB0aXZlIHRpdGxlLgoKTXkgbW90aXZhdGlvbiBmb3IgdGhlc2UgY2hhbmdlcyB3YXMgdG8gbWFr
ZSBpdCBlYXNpZXIgdG8gbmF2aWdhdGUgaW4KbW9yZSBjb21wbGV4IG5lc3RlZCBtZW51cywgc3Vj
aCBhcyBvbiBsaXZlIGRpc2tzIGNvbnRhaW5pbmcgYQptdWx0aXBsaWNpdHkgb2Ygb3BlcmF0aW5n
IHN5c3RlbXMuCgpKacWZw60gV29sa2VyICgzKToKICAgQ3VzdG9taXphdGlvbiBvZiBHUlVCIG1l
bnUgdGl0bGUKICAgT3B0aW9uIHRvIHNldCB0aXRsZSBvZiBzdWJtZW51cwogICBEb2N1bWVudGF0
aW9uIGZvciB0aGUgLS1tZW51dGl0bGUgb3B0aW9uCgogIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAg
ICAgICAgICB8IDEzICsrKysrKystLQogIGdydWItY29yZS9jb21tYW5kcy9tZW51ZW50cnkuYyB8
IDUwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKICBncnViLWNvcmUvbm9ybWFs
L21haW4uYyAgICAgICAgfCAxOSArKysrKysrKystLS0tCiAgMyBmaWxlcyBjaGFuZ2VkLCA3NCBp
bnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQoKLS0gCjIuNDUuMwoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
