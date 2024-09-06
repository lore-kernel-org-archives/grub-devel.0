Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F25DCE6FE41
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 18:11:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smdQ0-0006KQ-QM; Fri, 06 Sep 2024 14:10:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1smdPz-0006CB-Gm
 for grub-devel@gnu.org; Fri, 06 Sep 2024 14:10:47 -0400
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1smdPx-0005Z1-Fv
 for grub-devel@gnu.org; Fri, 06 Sep 2024 14:10:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1725646239; x=1726251039; i=scdbackup@gmx.net;
 bh=cay6iNVoVhPuPM6dK6SuMRrHLXeH0k5CpHsXn1uXYsc=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=hKMJ2EAZKNPlN8MRQO+jRGGcqu4gKs4jBp7t1AgHGOPiAv37mv+6H5H80/u2tU/Z
 5Dzrr70rfgt68+0uN+t3/eJlF4uVZB+r0z6qytdCMzt0r2MQxO4IQ8SnXl5PvIoOh
 BXDnxMoRE2BbLtgRLp4v6eguOPjLKLIfC+QYYBvMec7hkLU4oQu9P9WqS8s+ulWm9
 BR2vF4oJ5LD+MrGJZFpVSYLy189CWDi5oB72382BwFxa2mqZWGJfEXsGv0DZQudho
 XSOusS6TpR46NG4FMXI90KpK8kq1JubhSVNJtoSlg+tNLPMS+D6hTKUzy5dzrSKAl
 aZSY1oOsbJG5qA9O8w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.172.163]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1M8ykg-1sineq3zLa-00GQGv for <grub-devel@gnu.org>; Fri, 06 Sep 2024 20:10:39
 +0200
Date: Fri, 06 Sep 2024 20:09:50 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
References: <20240906132914.27842-1-safinaskar@zohomail.com>
In-Reply-To: <20240906132914.27842-1-safinaskar@zohomail.com>
Message-Id: <16015310275666828457@scdbackup.webframe.org>
X-Provags-ID: V03:K1:bz6rybgq7gpMDem09DQL+5EoKivGJn1y5J0XfsrTI/YPyeRZWRK
 eQFT7zQ87eZ1bNLAyaZlTaDNfWYsqpItSjmyGcie8W19RTCQedncXaf6wkBjoM0cgzBJ6iU
 OVgMKhi7UzzEhKP8HB1XIO5i1NmFtbovEFB6WL8htpwU0S88Pgc2U0Xsl2TS9E63UQa/2WK
 UqDvDgdtXvaRyhxlZEsQw==
UI-OutboundReport: notjunk:1;M01:P0:jX0BjM08D94=;ivYUwdEHKtIKDtRghg5H7imPvVt
 tJo7Q2U6YlZxtBT6mnawGAcadrBPOvJFYLbhLNISRjBlaUbJMdUGtJYGPRW/Umw4qLD6GoWZt
 4ua8fCXg/yq4AZsxxRz2mbUky1Op4JBEM1wZ2twyYZkmyI6xl0kXh4DisMQ2d2OIKLvVowUHS
 H56TYM/fFVP6VryckL/jL774+7VogDZ8k3tjOIiEc7lcJCQjZ2zdQg18bPQNgitRLPVEVc2On
 RFm5F4BK4CWvapsmZdvhlu2s4qejswNRD7A+EBxu2BVLKvM+9aqCzcrmVuJGciQLd8pOeAvJY
 TW/gzuk4zmKdnF6gLGL/yNXOMhMN3taoMyYOx15b0Pq8/D5fO1nPKYiA6rwUwMnvBqRI1zvF9
 2GeZ0F6Z4vxcov8wbLRYm4iC0c6RtI3+9Ejx9Say9ZeH/IGcPOcKJLNbtVmMmOwQWpTbj4SGl
 N6MZOZ1RyIUCrokg4ZiT80R68rINaREpUrNExbv057hhRv21urZdtmmwhG/vBOvBZdHFT26ae
 FvLlfnkitbZOxfYgGF1XMip6IxseiIIr2J9C56O4+/qWAXBgD5o1o/R3M61E0TrGq//T6h3Vk
 V/UfiqKVQvz+e0acGGAe5f62H1b7KljRK5+YxxXoAT9GXnQXLiRyCgmYlg2po5DShXkygVkGX
 X8N55EAU2Vivgy1mE1sN0t//qDWLfslvYYyeLC2PlFh9opKHd105j9ieXu2VvggWj6dv+VyDV
 djTIzVVSX4isOIVd13GbGb+8GR1FFMbzGt5HHMK0bdg1F9Jr3yaSExO7t8AajeonE7YiGEtMV
 YPa0RqiUjy7PNTfY3x00Xwmcq2pAvS44LhFu1PDaiTMjpt02JGRs3hoY47SNLXnt/q6RDb/Eu
 6HdIz46gpocxcYw==
Received-SPF: pass client-ip=212.227.17.22; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, safinaskar@zohomail.com, pete@akeo.ie,
 adrian15sgd@gmail.com, adrian.gibanel@btactic.com
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpBc2thciBTYWZpbiA8c2FmaW5hc2thckB6b2hvbWFpbC5jb20+IHdyb3RlOgo+IEkgQ0Mg
VGhvbWFzIFNjaG1pdHQsIGJlY2F1c2UgbXkgd29yayBzZWVtcyB0byBiZSByZWxhdGVkIHRvIHhv
cnJpc28uCgpJIGNoZWNrZWQgdGhhdCBncnViLW1rcmVzY3VlIHZhcmlhYmxlcyBlZmlkaXJfZWZp
IGFuZCBlZmlkaXJfZWZpX2Jvb3QKYXJlIG5vdCBsZWFkaW5nIHRvIGFyZ3VtZW50cyBvZiB0aGUg
eG9ycmlzbyBydW4uCkluc29mYXIgdGhpcyBjaGFuZ2UgaXMgdHJhbnNwYXJlbnQgZnJvbSB0aGUg
dmlldyBvZiB4b3JyaXNvLgoKSSBjYW4gY29uZmlybSB0aGF0IG1hbnkgZGlzdHJvIElTT3MgaGF2
ZSBhIGNvcHkgb2YgdGhlIGZpbGUgdHJlZSBvZiB0aGVpcgpFRkkgc3lzdGVtIHBhcnRpdGlvbiBh
cyBmaWxlIHRyZWUgIi9FRkkvYm9vdCIgaW4gdGhlIElTTyA5NjYwIGZpbGVzeXN0ZW0uCk5vYm9k
eSBzZWVtcyB0byBjb21wbGFpbiBhYm91dCB0aGUgbWl4ZWQgY2FzZS4KVGhpcyBjb3B5IG5vcm1h
bGx5IHBsYXlzIG5vIHJvbGUgaW4gYm9vdGluZyBidXQgaXMgcHJlc2VudCBmb3IgcmVmZXJlbmNl
CmFuZCBmb3IgY29weWluZyBvdXQgYnkgZS5nLiBSdWZ1cy4gVGhpcyBpcyBjb252ZW5pZW50IGJl
Y2F1c2UgZWxzZSBvbmUKaGFzIHRvIHNlYXJjaCBhbmQgbW91bnQgdGhlIEVGSSBzeXN0ZW0gcGFy
dGl0aW9uLgoKKEkgY2Fubm90IGp1ZGdlIHdoZXRoZXIgImdydWItbWtpbWFnZSAtcCAvRUZJL2Rl
YmlhbiIgaGFzIGFueSByZWxhdGlvbgp0byB0aGUgbmFtZXMgaW4gdGhlIElTTyA5NjYwIGZpbGVz
eXN0ZW0gb3Igd2hldGhlciB0aGUgZmlsZXN5c3RlbSB3aGVyZQppdCBtYXR0ZXJzIGlzIGNhc2Ug
c2Vuc2l0aXZlLikKCgo+IGlzbzk2NjAgZmlsZSBzeXN0ZW0gaXMgY2FzZSBzZW5zaXRpdmUgZnJv
bSBHUlVCIHBvaW50IG9mIHZpZXcuCgpUaGF0J3MgcHJvYmFibHkgYmVjYXVzZSBncnViLWNvcmUv
ZnMvaXNvOTY2MC5jIGhhcyBzdXBwb3J0IGZvciBSb2NrIFJpZGdlLgoKT25lIHdvdWxkIGhhdmUg
dG8gdXNlIHhvcnJpc29mcyBvcHRpb24gLS1ub3JvY2sgdG8ga2VlcCB4b3JyaXNvIGZyb20KcHJv
ZHVjaW5nIFJvY2sgUmlkZ2UuIE9taXR0aW5nIC1SLCAtcm9jaywgLXIsIG9yIC1yYXRpb25hbC1y
b2NrIHdvdWxkCm5vdCBzdWZmaWNlLCBvdGhlciB0aGFuIHdpdGggbWtpc29mcyBhbmQgZ2VuaXNv
aW1hZ2UuCgoKPiBTaWduZWQtb2ZmLWJ5OiBBc2thciBTYWZpbiA8c2FmaW5hc2thckB6b2hvbWFp
bC5jb20+Cj4gLS0tCj4gIHV0aWwvZ3J1Yi1ta3Jlc2N1ZS5jIHwgOCArKysrKystLQo+ICAxIGZp
bGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdp
dCBhL3V0aWwvZ3J1Yi1ta3Jlc2N1ZS5jIGIvdXRpbC9ncnViLW1rcmVzY3VlLmMKPiBpbmRleCA2
ZGM3MWE4YTEuLmM3ODY0N2ViZSAxMDA2NDQKPiAtLS0gYS91dGlsL2dydWItbWtyZXNjdWUuYwo+
ICsrKyBiL3V0aWwvZ3J1Yi1ta3Jlc2N1ZS5jCj4gQEAgLTc3MSw4ICs3NzEsMTIgQEAgbWFpbiAo
aW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiAgICAgICAgfHwgc291cmNlX2RpcnNbR1JVQl9JTlNU
QUxMX1BMQVRGT1JNX1JJU0NWNjRfRUZJXSkKPiAgICAgIHsKPiAgICAgICAgRklMRSAqZjsKPiAt
ICAgICAgY2hhciAqZWZpZGlyX2VmaSA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgaXNvOTY2
MF9kaXIsICJlZmkiKTsKPiAtICAgICAgY2hhciAqZWZpZGlyX2VmaV9ib290ID0gZ3J1Yl91dGls
X3BhdGhfY29uY2F0ICgzLCBpc285NjYwX2RpciwgImVmaSIsCj4gImJvb3QiKTsKPiArCj4gKyAg
ICAgIC8qIFRoaXMgZGlyZWN0b3J5IHNob3VsZCBiZSBuYW1lZCAiRUZJIiwgbm90ICJlZmkiLiBT
ZWUgU2VwdGVtYmVyCj4gMjAyNCBncnViLWRldmVsIGRpc2N1c3Npb24gZm9yIGRldGFpbHMKPiAr
ICAgICAgICAgKCBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwv
MjAyNC0wOS9pbmRleC5odG1sCj4gKQo+ICsgICAgICAgKi8KPiArICAgICAgY2hhciAqZWZpZGly
X2VmaSA9IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgaXNvOTY2MF9kaXIsICJFRkkiKTsKPiAr
ICAgICAgY2hhciAqZWZpZGlyX2VmaV9ib290ID0gZ3J1Yl91dGlsX3BhdGhfY29uY2F0ICgzLCBp
c285NjYwX2RpciwgIkVGSSIsCj4gImJvb3QiKTsKPiAgICAgICAgY2hhciAqaW1nbmFtZSwgKmlt
ZzMyLCAqaW1nNjQsICppbWdfbWFjID0gTlVMTDsKPiAgICAgICAgY2hhciAqZWZpaW1nZmF0LCAq
aXNvX3V1aWRfZmlsZSwgKmRpc2tkaXIsICpkaXNrZGlyX3V1aWQ7Cj4gICAgICAgIGdydWJfaW5z
dGFsbF9ta2Rpcl9wIChlZmlkaXJfZWZpX2Jvb3QpOwo+CgpSZXZpZXdlZC1ieTogVGhvbWFzIFNj
aG1pdHQgPHNjZGJhY2t1cEBnbXgubmV0PgoKCkhhdmUgYSBuaWNlIGRheSA6KQoKVGhvbWFzCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
