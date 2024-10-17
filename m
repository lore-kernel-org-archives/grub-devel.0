Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 28C85D2F7DA
	for <grub-devel@archiver.kernel.org>; Thu, 17 Oct 2024 01:46:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1Faj-000436-HG; Wed, 16 Oct 2024 21:46:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1t1Faf-00042o-G9
 for grub-devel@gnu.org; Wed, 16 Oct 2024 21:46:13 -0400
Received: from gate.crashing.org ([63.228.1.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1t1Fae-0002sd-1Z
 for grub-devel@gnu.org; Wed, 16 Oct 2024 21:46:13 -0400
Received: from [IPv6:::1] (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 49H1j9sP027440
 for <grub-devel@gnu.org>; Wed, 16 Oct 2024 20:45:10 -0500
Message-ID: <4122a1fa4ff42487b93e4b1ae69afeaa39063fe2.camel@kernel.crashing.org>
Subject: Re: [PATCH v2] Re-order grub_serial_find to fix default to com0 on
 some platforms
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: grub-devel@gnu.org
Date: Thu, 17 Oct 2024 12:45:09 +1100
In-Reply-To: <7b48fa69551a4819c2e174dd5a8da532c70399fe.camel@redhat.com>
References: <7b48fa69551a4819c2e174dd5a8da532c70399fe.camel@redhat.com>
User-Agent: Evolution 3.52.3-0ubuntu1 
MIME-Version: 1.0
Received-SPF: pass client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCAyMDI0LTEwLTE2IGF0IDEwOjA5IC0wNzAwLCBBZGFtIFdpbGxpYW1zb24gd3JvdGU6
CgogLi4uLy4uLgoKPiBUbyBmaXggdGhpcywgbW92ZSB0aGUgaGFuZGxpbmcgb2YgImF1dG8iIHVw
IHRvIGhhcHBlbiBmaXJzdCwKPiBiZWZvcmUgdGhlIGlmZGVmIGFyb3VuZCAicG9ydCIgaGFuZGxp
bmcga2lja3MgaW4uIElmIHdlIGRvbid0Cj4gZmluZCBhbiBTUENSLCBjaGFuZ2UgdGhlIG5hbWUg
dG8gImNvbTAiLCBzbyBpdCB3aWxsIGJlIGhhbmRsZWQKPiBieSB0aGUgZXhpc3RpbmcgImV4YWN0
IG1hdGNoIGJ5IG5hbWUiIGJsb2NrIHRoYXQgY29tZXMgbmV4dCwKPiBqdXN0IGFzIGl0IHdhcyBi
ZWZvcmUgN2IxOTJlYzRjLiBJbiB0aGUgaGFuZGxpbmcgb2YgImF1dG8iLCBoYXZlCj4gdGhlIGlm
ZGVmIHRoYXQgaXMgbWVhbnQgdG8gYmxvY2sgZ3J1Yl9uczgyNTBfc3Bjcl9pbml0IG9uCj4gaW5h
cHByb3ByaWF0ZSBwbGF0Zm9ybXMgKm9ubHkqIHdyYXAgdGhhdCBjYWxsLCBub3QgKmFsc28qIHdy
YXAKPiB0aGUgZmFsbGJhY2sgdG8gY29tMC4KClRoaXMgYWxzbyBuaWNlbHkgYXZvaWQgZHVwbGlj
YXRpbmcgdGhlIGxvb3AuLi4KCj4gU2lnbmVkLW9mZi1ieTogQWRhbSBXaWxsaWFtc29uIDxhd2ls
bGlhbUByZWRoYXQuY29tPgoKSSB3cm90ZSB0aGUgb3JpZ2luYWwgYnVnIHNvOgoKUmV2aWV3ZWQt
Ynk6IEJlbmphbWluIEhlcnJlbnNjaG1pZHQgPGJlbmhAa2VybmVsLmNyYXNoaW5nLm9yZz4KCj4g
ZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL3NlcmlhbC5jIGIvZ3J1Yi1jb3JlL3Rlcm0vc2Vy
aWFsLmMKPiBpbmRleCA4MjYwZGNiN2EuLjhmMzdhZmQ1YyAxMDA2NDQKPiAtLS0gYS9ncnViLWNv
cmUvdGVybS9zZXJpYWwuYwo+ICsrKyBiL2dydWItY29yZS90ZXJtL3NlcmlhbC5jCj4gQEAgLTE0
NSw4ICsxNDUsMjAgQEAgZ3J1Yl9zZXJpYWxfZmluZCAoY29uc3QgY2hhciAqbmFtZSkKPiDCoHsK
PiDCoMKgIHN0cnVjdCBncnViX3NlcmlhbF9wb3J0ICpwb3J0Owo+IMKgCj4gK8KgIGlmIChncnVi
X3N0cmNtcCAobmFtZSwgImF1dG8iKSA9PSAwKQo+ICvCoMKgwqAgewo+ICsjaWYgKGRlZmluZWQo
X19pMzg2X18pIHx8IGRlZmluZWQoX194ODZfNjRfXykpICYmICFkZWZpbmVkKEdSVUJfTUFDSElO
RV9JRUVFMTI3NSkgJiYgIWRlZmluZWQoR1JVQl9NQUNISU5FX1FFTVUpCj4gK8KgwqDCoMKgwqAg
LyogTG9vayBmb3IgYW4gU1BDUiBpZiBhbnkuIElmIG5vdCwgZGVmYXVsdCB0byBjb20wLiAqLwo+
ICvCoMKgwqDCoMKgIHBvcnQgPSBncnViX25zODI1MF9zcGNyX2luaXQgKCk7Cj4gK8KgwqDCoMKg
wqAgaWYgKHBvcnQgIT0gTlVMTCkKPiArwqDCoMKgwqDCoMKgwqAgcmV0dXJuIHBvcnQ7Cj4gKyNl
bmRpZgo+ICvCoMKgwqDCoMKgIC8qIExlZ2FjeSBkZWZhdWx0LCB3aWxsIGJlIGhhbmRsZWQgYnkg
bmV4dCBzdGVwICovCj4gK8KgwqDCoMKgwqAgbmFtZSA9ICJjb20wIjsKPiArwqDCoMKgIH0KPiAr
Cj4gwqDCoCAvKgo+IC3CoMKgICogRmlyc3QgbG9vayBmb3IgYW4gZXhhY3QgbWF0Y2ggYnkgbmFt
ZSwgdGhpcyB3aWxsIHRha2UgY2FyZSBvZgo+ICvCoMKgICogTG9vayBmb3IgYW4gZXhhY3QgbWF0
Y2ggYnkgbmFtZSwgdGhpcyB3aWxsIHRha2UgY2FyZSBvZgo+IMKgwqDCoCAqIHRoaW5ncyBsaWtl
ICJjb20wIiB3aGljaCBoYXZlIGFscmVhZHkgYmVlbiBjcmVhdGVkIGFuZCB0aGF0Cj4gwqDCoMKg
ICogdGhpcyBmdW5jdGlvbiBjYW5ub3QgcmUtY3JlYXRlLgo+IMKgwqDCoCAqLwo+IEBAIC0yMDks
MTkgKzIyMSw2IEBAIGdydWJfc2VyaWFsX2ZpbmQgKGNvbnN0IGNoYXIgKm5hbWUpCj4gwqDCoMKg
wqDCoMKgIGlmIChwb3J0ICE9IE5VTEwpCj4gwqDCoMKgwqDCoMKgwqDCoCByZXR1cm4gcG9ydDsK
PiDCoMKgwqDCoCB9Cj4gLQo+IC0jaWYgKGRlZmluZWQoX19pMzg2X18pIHx8IGRlZmluZWQoX194
ODZfNjRfXykpICYmICFkZWZpbmVkKEdSVUJfTUFDSElORV9JRUVFMTI3NSkgJiYgIWRlZmluZWQo
R1JVQl9NQUNISU5FX1FFTVUpCj4gLcKgIGlmIChncnViX3N0cmNtcCAobmFtZSwgImF1dG8iKSA9
PSAwKQo+IC3CoMKgwqAgewo+IC3CoMKgwqDCoMKgIC8qIExvb2sgZm9yIGFuIFNQQ1IgaWYgYW55
LiBJZiBub3QsIGRlZmF1bHQgdG8gY29tMC4gKi8KPiAtwqDCoMKgwqDCoCBwb3J0ID0gZ3J1Yl9u
czgyNTBfc3Bjcl9pbml0ICgpOwo+IC3CoMKgwqDCoMKgIGlmIChwb3J0ICE9IE5VTEwpCj4gLcKg
wqDCoMKgwqDCoMKgIHJldHVybiBwb3J0Owo+IC3CoMKgwqDCoMKgIEZPUl9TRVJJQUxfUE9SVFMg
KHBvcnQpCj4gLcKgwqDCoMKgwqDCoMKgIGlmIChncnViX3N0cmNtcCAocG9ydC0+bmFtZSwgImNv
bTAiKSA9PSAwKQo+IC3CoMKgwqDCoMKgwqDCoMKgwqAgcmV0dXJuIHBvcnQ7Cj4gLcKgwqDCoCB9
Cj4gLSNlbmRpZgo+IMKgI2VuZGlmCj4gwqAKPiDCoCNpZmRlZiBHUlVCX01BQ0hJTkVfSUVFRTEy
NzUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
