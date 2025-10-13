Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 35375CCD183
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 14:59:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8K0n-0000qD-73; Mon, 13 Oct 2025 10:58:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1v8J9T-0002ou-AT
 for grub-devel@gnu.org; Mon, 13 Oct 2025 10:03:51 -0400
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1v8J9L-0001ng-T7
 for grub-devel@gnu.org; Mon, 13 Oct 2025 10:03:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1760364209; x=1760969009; i=xypron.glpk@gmx.de;
 bh=8eH9SYtmJvAAGoNZ7bKJuBMzJ0niHHxxSgRJVyf4rkY=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=t0cr1ZH9fWjBrmhOqrWLT+/avMzKf9BUH/KkmPkMqLlnB48eV5LDHoxomuZ2PLhm
 0YSrHkRRj5vnT8Meq0PvDu78xSevRVtvCxsv+8ounSUNS2pXIFOMLtowLdyeu2LLc
 ZqLfxjY8ONP284BSUEETEXuhaQ7EQLz4tzHuXccPhBiigqpzsUXda0ZR+hSxAbm6h
 vG4nE0AMTHjJumIN8a4GoVFUpr9CovtjDOqepcYJ+9bmMKRj72WmBaZI6SkPc2TWz
 ZV6t80QzvwrP+RIGlwibgsItb7/KZS1ZphgIiDEKmWaw2VUkg0jGpB80SDcIXMmqR
 VWmyne3Rjt9twSFa1A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from [192.168.103.116] ([5.147.80.91]) by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MWASY-1ukmnz00pW-00Yy01; Mon, 13
 Oct 2025 16:03:29 +0200
Message-ID: <9727c7e2-6531-4e21-8b8c-23c3ae6ead99@gmx.de>
Date: Mon, 13 Oct 2025 16:03:28 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 01/12] misc: add z length modifier support
To: Daniel Kiper <dkiper@net-space.pl>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-2-mchang@suse.com>
 <20251013135307.h6ko33hcue4i3slw@tomti.i.net-space.pl>
Content-Language: en-US
In-Reply-To: <20251013135307.h6ko33hcue4i3slw@tomti.i.net-space.pl>
X-Provags-ID: V03:K1:GUwQ0v/RCkUOUFogPakRYc/NLKhySCeDdTkNQqCv9elD9S5+A1S
 paAnIyxPqiGQ+SUNAIJGxU0iVA8rg3IGmLQ9uSPr4mpMmmnCdIvw5fiPB296ahYqQduPTAm
 64AIsjetH+dBVth8MbAPLJSDuG3r4p5B/XFvktiK/rmgDnAADYAfHRHESslGm9fa6dfOFbE
 5Pxoic3D40O0VtbkncGmg==
UI-OutboundReport: notjunk:1;M01:P0:7HB+y71aA3Y=;uIbiMcFBqzuw1mMtFAL2d9oPuF+
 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
 vUSsKupzfM47gCxBQ+ipH4s3bU=
Received-SPF: pass client-ip=212.227.17.20; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 13 Oct 2025 10:58:53 -0400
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
From: Heinrich Schuchardt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>, Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTAvMTMvMjUgMTU6NTMsIERhbmllbCBLaXBlciB3cm90ZToKPiBPbiBUaHUsIE9jdCAwOSwg
MjAyNSBhdCAwMzoxODozNFBNICswODAwLCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsIHdy
b3RlOgo+PiBBZGQgc3VwcG9ydCBmb3IgdGhlICd6JyBsZW5ndGggbW9kaWZpZXIgaW4gdGhlIHBy
aW50ZiBjb2RlLiBUaGlzIGFsbG93cwo+PiBwcmludGluZyBvZiBzaXplX3QgYW5kIHNzaXplX3Qg
dmFsdWVzIHVzaW5nICV6dSwgJXpkIGFuZCByZWxhdGVkCj4+IGZvcm1hdHMuIFRoZSBwYXJzZXIg
bWFwcyAneicgdG8gdGhlIGNvcnJlY3QgaW50ZWdlciB3aWR0aCBiYXNlZCBvbgo+PiBzaXplb2Yg
KHNpemVfdCkuCj4+Cj4+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNl
LmNvbT4KPj4gLS0tCj4+ICAgZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgMjAgKysrKysrKysrKysr
KysrKysrKysKPj4gICAxIGZpbGUgY2hhbmdlZCwgMjAgaW5zZXJ0aW9ucygrKQo+Pgo+PiBkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4+
IGluZGV4IDJiNzkyMjM5My4uZmY2MTRhZGQ1IDEwMDY0NAo+PiAtLS0gYS9ncnViLWNvcmUva2Vy
bi9taXNjLmMKPj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCj4+IEBAIC0yNiw2ICsyNiw3
IEBACj4+ICAgI2luY2x1ZGUgPGdydWIvaTE4bi5oPgo+PiAgICNpbmNsdWRlIDxncnViL3R5cGVz
Lmg+Cj4+ICAgI2luY2x1ZGUgPGdydWIvY2hhcnNldC5oPgo+PiArI2luY2x1ZGUgPHN0ZGRlZi5o
Pgo+Pgo+PiAgIHVuaW9uIHByaW50Zl9hcmcKPj4gICB7Cj4+IEBAIC03MzksNiArNzQwLDkgQEAg
cGFyc2VfcHJpbnRmX2FyZ19mbXQgKGNvbnN0IGNoYXIgKmZtdDAsIHN0cnVjdCBwcmludGZfYXJn
cyAqYXJncywKPj4gICAgIENPTVBJTEVfVElNRV9BU1NFUlQgKHNpemVvZiAobG9uZykgPD0gc2l6
ZW9mIChsb25nIGxvbmcpKTsKPj4gICAgIENPTVBJTEVfVElNRV9BU1NFUlQgKHNpemVvZiAobG9u
ZyBsb25nKSA9PSBzaXplb2YgKHZvaWQgKikKPj4gICAJCSAgICAgICB8fCBzaXplb2YgKGludCkg
PT0gc2l6ZW9mICh2b2lkICopKTsKPj4gKyAgQ09NUElMRV9USU1FX0FTU0VSVCAoc2l6ZW9mIChz
aXplX3QpID09IHNpemVvZiAodW5zaWduZWQpCj4+ICsJCSAgICAgICB8fCBzaXplb2YgKHNpemVf
dCkgPT0gc2l6ZW9mICh1bnNpZ25lZCBsb25nKQo+PiArCQkgICAgICAgfHwgc2l6ZW9mIChzaXpl
X3QpID09IHNpemVvZiAodW5zaWduZWQgbG9uZyBsb25nKSk7Cj4+Cj4+ICAgICBmbXQgPSBmbXQw
Owo+PiAgICAgd2hpbGUgKChjID0gKmZtdCsrKSAhPSAwKQo+PiBAQCAtNzczLDExICs3NzcsMTcg
QEAgcGFyc2VfcHJpbnRmX2FyZ19mbXQgKGNvbnN0IGNoYXIgKmZtdDAsIHN0cnVjdCBwcmludGZf
YXJncyAqYXJncywKPj4gICAJZm10Kys7Cj4+Cj4+ICAgICAgICAgYyA9ICpmbXQrKzsKPj4gKyAg
ICAgIGlmIChjID09ICd6JykKPj4gKwl7Cj4+ICsJICBjID0gKmZtdCsrOwo+PiArCSAgZ290byBk
b19jb3VudDsKPj4gKwl9Cj4+ICAgICAgICAgaWYgKGMgPT0gJ2wnKQo+PiAgIAljID0gKmZtdCsr
Owo+PiAgICAgICAgIGlmIChjID09ICdsJykKPj4gICAJYyA9ICpmbXQrKzsKPj4KPj4gKyBkb19j
b3VudDoKPj4gICAgICAgICBzd2l0Y2ggKGMpCj4+ICAgCXsKPj4gICAJY2FzZSAncCc6Cj4+IEBA
IC04NzQsNiArODg0LDE0IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25zdCBjaGFyICpmbXQw
LCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCj4+ICAgCSAgY29udGludWU7Cj4+ICAgCX0KPj4K
Pj4gKyAgICAgIGlmIChjID09ICd6JykKPj4gKwl7Cj4+ICsJICBjID0gKmZtdCsrOwo+PiArCSAg
aWYgKHNpemVvZiAoc2l6ZV90KSA9PSBzaXplb2YgKHVuc2lnbmVkIGxvbmcpKQo+IAo+IFRoaXMu
Li4KPiAKPj4gKwkgICAgbG9uZ2ZtdCA9IDE7Cj4+ICsJICBlbHNlIGlmIChzaXplb2YgKHNpemVf
dCkgPT0gc2l6ZW9mICh1bnNpZ25lZCBsb25nIGxvbmcpKQo+IAo+IC4uLiBhbmQgdGhpcyBzaG91
bGQgYmUgYnVpbGQgdGltZSBjaGVjay4uLgoKSGVsbG8gRGFuaWVsLAoKVGhlIGNvbXBpbGVyIHdp
bGwgZXZhbHVhdGUgdGhlIGN1cnJlbnQgaWZzIGF0IGJ1aWxkIHRpbWUgaWYgeW91IGRvbid0IApi
dWlsZCB3aXRoIE8wLgoKRG8geW91IHByZWZlciB1c2luZyAjaWYgdG8gaWY/CgpPdGhlciBwcm9q
ZWN0cyBnbyB0aGUgb3Bwb3NpdGUgd2F5LiBJbiBVLUJvb3Qgd2UgdHJ5IHRvIHJlcGxhY2UgI2lm
IGJ5IAppZiB3aGVyZSBwb3NzaWJsZSB0byBlbnN1cmUgdGhhdCBldmVuIGlmIGEgYnVpbGQgdGlt
ZSBjaGVjayBpcyBtYWRlIHRoZSAKY29kZSBpbiB0aGUgdW51c2VkIGJyYW5jaCBpcyBzeW50YXgg
Y2hlY2tlZC4KCkJlc3QgcmVnYXJkcwoKSGVpbnJpY2gKCj4gCj4+ICsJICAgIGxvbmdmbXQgPSAy
Owo+PiArCX0KPiAKPiBEYW5pZWwKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBn
bnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
