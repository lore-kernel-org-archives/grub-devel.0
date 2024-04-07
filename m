Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94477CD128A
	for <grub-devel@archiver.kernel.org>; Sun,  7 Apr 2024 21:41:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rtaFk-00020P-78; Sun, 07 Apr 2024 17:40:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1rtaFh-000201-EK
 for grub-devel@gnu.org; Sun, 07 Apr 2024 17:40:37 -0400
Received: from d.mail.sonic.net ([64.142.111.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1rtaFe-00075p-V4
 for grub-devel@gnu.org; Sun, 07 Apr 2024 17:40:36 -0400
Received: from 192-184-189-57.static.sonic.net
 (192-184-189-57.static.sonic.net [192.184.189.57])
 (authenticated bits=0)
 by d.mail.sonic.net (8.16.1/8.16.1) with ESMTPA id 437LeV4K021814;
 Sun, 7 Apr 2024 14:40:31 -0700
From: Forest <forestix@nom.one>
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] cryptodisk: allow the user to retry failed passphrases
Date: Sun, 07 Apr 2024 14:40:31 -0700
Message-ID: <40r51jpd7v809meomq27vgd0ok812l3plb@sonic.net>
References: <27df0jtgqhlnloor3pm9q89uhnnqlach4n@sonic.net>
 <20240404025054.641d13a6@crass-HP-ZBook-15-G2>
In-Reply-To: <20240404025054.641d13a6@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
X-Sonic-CAuth: UmFuZG9tSVYUBlBaIyy4sZQKirbn7lIuX+Sy37KLelomd4hzdNpIl3CvHeE6dB2V2CTSPO3eiX9zualX2R/QO/RYO8neypZc
X-Sonic-ID: C;5CEYdSf17hGXPcAtNC9zcw== M;AAIrdSf17hGXPcAtNC9zcw==
X-Sonic-Spam-Details: 0.0/5.0 by cerberusd
Received-SPF: pass client-ip=64.142.111.50; envelope-from=forestix@nom.one;
 helo=d.mail.sonic.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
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

T24gVGh1LCA0IEFwciAyMDI0IDAyOjUwOjU0IC0wNTAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToK
Cj5BcmUgeW91IGdldHRpbmcgZHVtcGVkIGludG8gdGhlIHJlc2N1ZSBzaGVsbCBvciB0aGUgbm9y
bWFsIHNoZWxsPyAKCkluIG15IHZpcnR1YWwgbWFjaGluZSwgdGhlIHByb21wdCBzYXlzOgoKZ3J1
YiByZXNjdWU+CgpJIGRvbid0IHRoaW5rIHRoZSBkaXN0aW5jdGlvbiBtYXR0ZXJzIGhlcmUsIHRo
b3VnaCwgc2luY2UgR1JVQiBzaGVsbHMgYW5kCnNjcmlwdHMgYXJlIGJleW9uZCBtb3N0IG9mIG15
IGZyaWVuZHMgYW5kIGZhbWlseSBtZW1iZXJzLiBUaGV5IGp1c3QgbmVlZCB0aGUKYWJpbGl0eSB0
byByZXRyeSBhIHBhc3NwaHJhc2UsIHdpdGggbm8gc3BlY2lhbCBjb25maWd1cmF0aW9uLCBldmVu
IGlmIHRoZWlyCmZhdm9yaXRlIGxpbnV4IGRpc3RybyBkaWRuJ3QgYWRkIHNjcmlwdHMgdG8gaW1w
bGVtZW50IHJldHJpZXMuCgoKPj4gKyAgICAgICAgICAgIHJldCA9IGNyLT5yZWNvdmVyX2tleSAo
c291cmNlLCBkZXYsIGNhcmdzKTsKPgo+VGhlcmUncyBhIHNwYWNpbmcgaXNzdWUgaGVyZS4KClRo
YW5rcyBmb3Igc3BvdHRpbmcgaXQuIEZpeGVkLgoKCj4+ICsJICAgIC8qIENsZWFyIHRoZSBsYXN0
IGVycm9yIHRvIGF2b2lkIHJlY292ZXJfa2V5KCkgcmV0cnkgZmFpbHVyZS4gKi8KPj4gKwkgICAg
Z3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7Cj4KPkNhbiB5b3UgZWxhYm9yYXRlIG9uIHdoYXQg
dGhlICJyZWNvdmVyX2tleSgpIHJldHJ5IGZhaWx1cmUuIiBpcz8KClllcywgSSBoYWQgYWxyZWFk
eSBiZWVuIGNvbnNpZGVyaW5nIHRoYXQuIERvbmUuIEl0IG5vdyByZWFkczoKCiJTaW5jZSByZWNv
dmVyX2tleSgpIGNhbGxzIGEgZnVuY3Rpb24gdGhhdCByZXR1cm5zIGdydWJfZXJybm8sIGEgbGVm
dG92ZXIKZXJyb3IgdmFsdWUgZnJvbSBhIHByZXZpb3VzbHkgcmVqZWN0ZWQgcGFzc3BocmFzZSB3
aWxsIHRyaWdnZXIgYSBwaGFudG9tCmZhaWx1cmUuIFdlIHRoZXJlZm9yZSBjbGVhciBpdCBiZWZv
cmUgdHJ5aW5nIGEgbmV3IHBhc3NwaHJhc2UuIgoKCj4+ICsvKiBOdW1iZXIgb2YgcGFzc3BocmFz
ZSBhdHRlbXB0cyB0aGUgdXNlciBpcyBhbGxvd2VkLiBNdXN0IGJlID4gMC4gKi8KPj4gKyNkZWZp
bmUgR1JVQl9DUllQVE9ESVNLX1BBU1NQSFJBU0VfVFJJRVMgMwo+Cj5JJ2Qgc3VnZ2VzdCBpbnN0
ZWFkIG9mIGhhdmluZyB0aGlzIGhhcmQgY29kZWQsIHRvIGluc3RlYWQgcmVhZCB0aGlzCj52YWx1
ZSBmcm9tIGEgR1JVQiBlbnZpcm9ubWVudCB2YXJpYWJsZSAobWF5YmUgbmFtZWQKPmdydWJfY3J5
cHRvZGlza19wYXNzcGhyYXNlX3RyaWVzKS4gVGhpcyBhbGxvd3MgZWFzeSBjb25maWd1cmF0aW9u
IGZyb20KPi9ldGMvZ3J1Yi5kIHNjcmlwdHMuCgpGb3IgbGFjayBvZiBkb2N1bWVudGF0aW9uIG9u
IGhvdyB0byBkbyB0aGlzLCBJIGZvbGxvd2VkIHRoZSBzaW1wbGVyIGV4YW1wbGVzCm9mIGVudmly
b25tZW50IHZhcmlhYmxlIHJlYWRpbmcgdGhhdCBJIGZvdW5kIGluIGV4aXN0aW5nIGNvZGUgKGJp
b3NudW0uYyBhbmQKcG52cmFtLmMpLiBEb25lLCBJIHRoaW5rLgoKCkknbGwgc3VibWl0IHBhdGNo
IHYyIHNob3J0bHkuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
