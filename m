Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0865DC48260
	for <grub-devel@archiver.kernel.org>; Tue, 13 Feb 2024 09:45:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rZpIr-0004U5-HC; Tue, 13 Feb 2024 04:42:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <grub-devel@iam.tj>) id 1rZpIq-0004Mb-0c
 for grub-devel@gnu.org; Tue, 13 Feb 2024 04:42:12 -0500
Received: from soggy.cloud ([2a01:7e00:e000:151::1] helo=iam.tj)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <grub-devel@iam.tj>) id 1rZpIn-0000Lk-VY
 for grub-devel@gnu.org; Tue, 13 Feb 2024 04:42:11 -0500
Received: from [IPV6:2a01:7e00:e001:ee00:4bb4:9ead:d043:6c] (unknown
 [IPv6:2a01:7e00:e001:ee00:4bb4:9ead:d043:6c])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by iam.tj (Postfix) with ESMTPSA id AC4F0347B9
 for <grub-devel@gnu.org>; Tue, 13 Feb 2024 09:42:05 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=iam.tj; s=2019;
 t=1707817325; bh=UwB015Og0K8wuUP0EAzRe0NV4P5Qz1W9gDB2tDI1gvM=;
 h=Date:To:From:Subject:From;
 b=BeA7nXrnHkrg3DH/1zcy7ZLzIJq7+Y7SV9whMNevn2zUFaVjad70NWU4z7NlhGFY8
 KF+jr4NKEB1r77lw3awu5RT5cTWYY84chLUbfEraHkZcC+Eg3eMKPyUhHUMhHgrqSZ
 sW4Ap0sOFbn7MGOyMTWHQ7jH32fVmIqvd31n+XF+jYqd3CfrzJVIGrV60OD3OjErhG
 dRILCnpYaEngFvgeGZk3Y7cak0aY0bS+6OxFkNSPpP2c+SZQ2KipJbNIPoRP+NzVIq
 kOSlJUZtl70zhzHx5G3WqACjPrWHrzg/60idUIzE55FM/hQDx8onNHkVA95WFENYw3
 7Uc02VH9OARgg==
Message-ID: <af9ac05e-967f-4ea0-86cf-1af214264395@iam.tj>
Date: Tue, 13 Feb 2024 09:42:05 +0000
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-GB
To: grub-devel@gnu.org
From: TJ <grub-devel@iam.tj>
Subject: [PATCH] util/grub.d/10_linux.in: Ignore kernel if initrd required but
Autocrypt: addr=grub-devel@iam.tj; keydata=
 xsDiBEWnnNYRBACyLKyD50JqTf3652+CsZZPJ+VoYbG9Ea+I2mj2thGc08wk4YCvmNQe5IxV
 i/I55zcnANvvuLlb/SWCo7Hh180b3vp07U7l6Baxw1eYm5wueyV20enPElNM0Tw+tHveoH/d
 LFm2rvIefvAZG0InPzgu3e1W79Z4Htu05c+7n3jxewCg/SNvaZv1EfYiQvkvw7hPC+DaqkUE
 AK4x3l4oWWVJ9nPlY4xL44cpg34dxXOiaY95Py0RfVLITlIuwhkaTGq0EJBAz2u0GJtQnQzg
 Cn5PyiNHBthRdVSa8gFUaqH/qTSWbGh3kZov/lKXh1P1K6IjMbw8v7A1jVt0HaEFzSbUHk1M
 swbM6EWHfszU85/N7oPWKfn4oDSuA/9yQDzqZppTIiD+3tPvI22PBUypiG0RioODX5U2eDJz
 Iq4ugv8tZJaueD+34ANKX1RLjQ5Ykvba3UB0I+qk2BQBnnaEtiwwPPzu2CwmeRiZGKDrotXO
 IXOWxqk1fAybEEEDG3HwYvTvtkfOJNspjIZKaHfdJzfMSVKTMthsaegAWs0rVEogKEdSVUIg
 Y29udHJpYnV0aW9ucykgPGdydWItZGV2ZWxAaWFtLnRqPsJiBBMRAgAiBQJV9YlFAhsjBgsJ
 CAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDv7DekKc1ggPU+AJ4q9qJl4/PxqVG31gade385
 lE4C/ACeNtx7d3LVT2NYNtkUGIj2nshPznHOwU0EVnl8GAEQALdpZqb0376rlOHiN3wD70Hl
 v2bF1vp/gtptF+FoagTM53CJYbFKG4SQ/Q1kJbLwqLv6dTeFfLN7gQiw375F8yPfhwMXHkU5
 3KRo1wo9tTpY5x+pNXMCDh7iliMJjXE4nQWdQGVlNcm0yVDPIFwTYtW/n/lCTGb1gUTWjsAH
 7gLjD8el16LrAfKt264p1exZUrbwCC0TM7hOVqaffyY76RjuZoKfjscjsMZwmTTk7q/Puj1q
 5LuXxuIzNf+swyM8ueVpMwb8VLnZKCzPUwpdJIQZKSrrmqZTs+3M+UuPTqONVYN8X1QZEYmo
 WWFBkmWjOabnOEWQDr6LTLYRC0n3Hs/aLyPGhbYP5WBrqh2m+kRCDEcZXBsQmSNgdq6NG2k4
 TMXUTT8aOGHLGjD31SQ58D6CeqMFGkNC2UyBG6bMldhuAEmTiFRVJNWuqbldRW2/BeMJyVcq
 IXphV8IW7cJjngeeT1iOv6qg4xxwvB79giYLjgeAfbkpHLYy0r/cUvJea6NMfHGyvEIQ9I9l
 HkXOxHyZUNtoUcyisAtOGrMCR7YaZr7DQwfIjloldcvoaX1Gs3KpW/1Kp/ZRC5zTub1GrmdE
 6aM2i2ep4ESDQGuVppiiT+y6YW20m+iOJjToqUCscYQS4Ocso9lu0Ll6eVSBgAq3pZJYaVlM
 H8p5S7iuR2rtABEBAAHCSQQYEQIACQUCVnl8GAIbDAAKCRDv7DekKc1ggFkcAKDNZL7fRSJO
 weNrdPpEH9HHcjf06QCfZW5fT4NWori9zrky6JLOR/wuzTA=
Received-SPF: pass client-ip=2a01:7e00:e000:151::1;
 envelope-from=grub-devel@iam.tj; helo=iam.tj
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SSBoYXZlIHJlY2VudGx5IHNlZW4gc2V2ZXJhbCBidWdzIG9uIERlYmlhbiBhbmQgVWJ1bnR1IHdo
ZXJlYnkgd2hlbiBhCm5ldyBrZXJuZWwgcGFja2FnZSBpcyBpbnN0YWxsZWQgdGhlIGhvc3QgdXNl
cyBES01TIHRvIGJ1aWxkIGEgbW9kdWxlIGFuZAp0aGF0IGJ1aWxkIGZhaWxzIChvZnRlbiB0aGUg
Y2FzZSB3aXRoIG52aWRpYSwgYnV0IGNhbiBhbHNvIGFmZmVjdApvdGhlcnMsIGUuZy4gam9vbCku
VGhlIGtlcm5lbCBpbnN0YWxsIHNjcmlwdHMgc3RvcCBiZWZvcmUgdGhlIGluaXRyZC5pbWcKaGFz
IGJlZW4gY3JlYXRlZCBidXQgYWZ0ZXIgdGhlIGtlcm5lbCBpbWFnZSBoYXMgYmVlbiBpbnN0YWxs
ZWQuCgpXaGVuIG5vbi10ZWNobmljYWwgb3duZXJzL29wZXJhdG9ycyB0aGVuIGZvbGxvdyAncmFu
ZG9tJyBzdWdnZXN0aW9ucwpmcm9tIHdlYiBzZWFyY2hlcyBvciBzdXBwb3J0IGNoYXQgYW5kIGRv
IGB1cGRhdGUtZ3J1YmAgb3IKYGdydWItbWtjb25maWdgIEdSVUIgY3JlYXRlcyBhIG5ldyBtZW51
ZW50cnkgd2l0aG91dCBhbiAiaW5pdHJkIgpzdGF0ZW1lbnQgYW5kIHRoYXQgcmVzdWx0cywgb24g
Ym9vdGluZywgd2l0aCBhIGtlcm5lbCBwYW5pYyB3aXRoCnVub2J2aW91cyBtZXNzYWdlcy4KClRo
aXMgaGFzIGJlZW4gYSBwcm9ibGVtIGZvciBhdCBsZWFzdCBhIGRlY2FkZSBidXQgdW50aWwgbm93
IG5vIGVmZm9ydApoYXMgYmVlbiBtYWRlIHRvIGRlYWwgd2l0aCB0aGUgcm9vdCBjYXVzZS4KCklm
IHRoaXMgcGF0Y2ggKG9yIG1vZGlmaWNhdGlvbnMgb2YgaXQpIGlzIGFjY2VwdGVkIGl0IGFsbG93
cyBkaXN0cm9zIHRvCmFkZCBsb2dpYyB0byB0aGVpciBrZXJuZWwgcGFja2FnZSBpbnN0YWxsIHNj
cmlwdHMgc2ltaWxhciB0byB0aGlzLCB0aGF0CkkndmUgdXNlZCBpbiBhIERlYmlhbiBwcm9vZi1v
Zi1jb25jZXB0OgoKZGlmZiAtLWdpdCBhL2RlYmlhbi90ZW1wbGF0ZXMvaW1hZ2UucG9zdGluc3Qu
aW4KYi9kZWJpYW4vdGVtcGxhdGVzL2ltYWdlLnBvc3RpbnN0LmluCmluZGV4IDI1ZTdkZDY1NDYu
LjcwNDFkMTBhNGQgMTAwNzU1Ci0tLSBhL2RlYmlhbi90ZW1wbGF0ZXMvaW1hZ2UucG9zdGluc3Qu
aW4KKysrIGIvZGViaWFuL3RlbXBsYXRlcy9pbWFnZS5wb3N0aW5zdC5pbgpAQCAtMTEsNiArMTEs
NyBAQCBkZXBtb2QgJHZlcnNpb24KCiBpZiBbIC1mIC9saWIvbW9kdWxlcy8kdmVyc2lvbi8uZnJl
c2gtaW5zdGFsbCBdOyB0aGVuCiAgICAgY2hhbmdlPWluc3RhbGwKKyAgICB0b3VjaCAiJHtpbWFn
ZV9wYXRoJS8qfS9pbml0cmQuaW1nLSR7dmVyc2lvbn0ucmVxdWlyZWQiCiBlbHNlCiAgICAgY2hh
bmdlPXVwZ3JhZGUKIGZpCgpXaGVuIGluIHVzZSBncnViIHJlcG9ydHMgZS5nOgoKRm91bmQgbGlu
dXggaW1hZ2U6IC9ib290L3ZtbGludXotNi4xLjAtMTgtYW1kNjQKTWlzc2luZyByZXF1aXJlZCAn
aW5pdHJkLmltZy02LjEuMC0xOC1hbWQ2NCc7IGlnbm9yaW5nIGtlcm5lbCB2ZXJzaW9uCjYuMS4w
LTE4LWFtZDY0CkZvdW5kIGxpbnV4IGltYWdlOiAvYm9vdC92bWxpbnV6LTYuMS4wLTE4LWFtZDY0
Ck1pc3NpbmcgcmVxdWlyZWQgJ2luaXRyZC5pbWctNi4xLjAtMTgtYW1kNjQnOyBpZ25vcmluZyBr
ZXJuZWwgdmVyc2lvbgo2LjEuMC0xOC1hbWQ2NAoKLS0tCgpPbiBzb21lIGRpc3Ryb3MgaWYgdGhl
IGtlcm5lbCBwYWNrYWdlIGluc3RhbGxhdGlvbiBmYWlscyBmb3Igc29tZSByZWFzb24KYW4gaW5p
dGlhbHJhbWZzIGZpbGUgbWF5IG5vdCBiZSBjcmVhdGVkIGFsdGhvdWdoIGl0IGlzIHJlcXVpcmVk
IGZvciBhCnN1Y2Nlc3NmdWwgYm9vdC4KClVudGlsIG5vdyBncnViIHdpbGwgc3RpbGwgY3JlYXRl
IHRoZSBtZW51ZW50cnkgY2F1c2luZyBhIGtlcm5lbCBwYW5pYwp3aGVuIHVzZWQgKGFzIHdpbGwg
aGFwcGVuIGlmIGl0IGlzIHRoZSBkZWZhdWx0IGVudHJ5IGFmdGVyIGEga2VybmVsCnBhY2thZ2Ug
dXBncmFkZSkuCgpBbGxvdyBvdGhlciB0b29scyB0byBpbmRpY2F0ZSB0aGF0IHRoZSBmaWxlIG11
c3QgZXhpc3QgZm9yIGEKbWVudWVudHJ5IGZvciB0aGF0IGtlcm5lbCB2ZXJzaW9uIHRvIGJlIGNy
ZWF0ZWQuCgpDcmVhdGVkIGJ5IGtlcm5lbCBwYWNrYWdlIGluc3RhbGxhdGlvbiBzY3JpcHQsIG9y
IG1hbnVhbGx5LCBpZgoKL2Jvb3QvJHtpbml0cmRfZmlsZX0ucmVxdWlyZWQKCmV4aXN0cyB3aGVu
CgovYm9vdC8ke2luaXRyZF9maWxlfQoKZG9lcyBub3QgR1JVQiB3aWxsIHNraXAgY3JlYXRpbmcg
dGhlIG1lbnVlbnRyeSBmb3IgdGhpcyBrZXJuZWwuCgpTaWduZWQtb2ZmLWJ5OiBUaiA8bGludXhA
aWFtLnRqPgotLS0KIHV0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIHwgNyArKysrKysrCiAxIGZpbGUg
Y2hhbmdlZCwgNyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMTBfbGlu
dXguaW4gYi91dGlsL2dydWIuZC8xMF9saW51eC5pbgppbmRleCBjYzM5M2JlN2UuLjA0MGMxNTcx
MyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4KKysrIGIvdXRpbC9ncnViLmQv
MTBfbGludXguaW4KQEAgLTIzNiw4ICsyMzYsMTUgQEAgZm9yIGxpbnV4IGluICR7cmV2ZXJzZV9z
b3J0ZWRfbGlzdH07IGRvCiAgICAgaWYgdGVzdCAtZSAiJHtkaXJuYW1lfS8ke2l9IiA7IHRoZW4K
ICAgICAgIGluaXRyZF9yZWFsPSIke2l9IgogICAgICAgYnJlYWsKKyAgICBlbGlmIHRlc3QgLWUg
IiR7ZGlybmFtZX0vJHtpfS5yZXF1aXJlZCIgOyB0aGVuCisgICAgICBnZXR0ZXh0X3ByaW50ZiAi
TWlzc2luZyByZXF1aXJlZCAnJXMnOyBpZ25vcmluZyBrZXJuZWwgdmVyc2lvbiAlc1xuIiAiJChl
Y2hvICRpKSIgIiQoZWNobyAkdmVyc2lvbikiID4mMgorICAgICAgbGludXg9IiIKKyAgICAgIGJy
ZWFrCiAgICAgZmkKICAgZG9uZQorICBpZiB0ZXN0IC16ICIkbGludXgiOyB0aGVuCisgICAgIGNv
bnRpbnVlCisgIGZpCiAKICAgaW5pdHJkPQogICBpZiB0ZXN0IC1uICIke2luaXRyZF9lYXJseX0i
IHx8IHRlc3QgLW4gIiR7aW5pdHJkX3JlYWx9IjsgdGhlbgotLSAKMi4zOS4yCgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
