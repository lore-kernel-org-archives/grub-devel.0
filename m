Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6FE15D4337D
	for <grub-devel@archiver.kernel.org>; Thu,  7 Nov 2024 17:12:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t962e-0003kL-3i; Thu, 07 Nov 2024 12:11:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <James.Bottomley@HansenPartnership.com>)
 id 1t962a-0003ix-Pr
 for grub-devel@gnu.org; Thu, 07 Nov 2024 12:11:28 -0500
Received: from bedivere.hansenpartnership.com ([96.44.175.130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <James.Bottomley@HansenPartnership.com>)
 id 1t962Y-0002W8-IA
 for grub-devel@gnu.org; Thu, 07 Nov 2024 12:11:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=hansenpartnership.com; s=20151216; t=1730999479;
 bh=Eub+b1hYiabkOzDRwU9TBUzwlysbpjdXU06IkEDe/Vs=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
 b=Kxk4/g8jBlfD9RpsK/76+lSB4iQuol2toK1z0B0mghae2GpcrqDQqAkbZf3NeOHJQ
 1MBgbTj1IOLaWS82qLesaic+Qr+aoPmfuikrR6q2z/Ibn78EkcKRFBVj7zBBvJGeH5
 J+LP2cvNqVBwXbhuzka6JiP8jUI+v36u2zLM09ec=
Received: from localhost (localhost [127.0.0.1])
 by bedivere.hansenpartnership.com (Postfix) with ESMTP id 8522512810F2;
 Thu, 07 Nov 2024 12:11:19 -0500 (EST)
Received: from bedivere.hansenpartnership.com ([127.0.0.1])
 by localhost (bedivere.hansenpartnership.com [127.0.0.1]) (amavis, port 10024)
 with ESMTP id 2sst47cBeTwt; Thu,  7 Nov 2024 12:11:19 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=hansenpartnership.com; s=20151216; t=1730999478;
 bh=Eub+b1hYiabkOzDRwU9TBUzwlysbpjdXU06IkEDe/Vs=;
 h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
 b=PYfvD4/VQpygfaJS/dwupt30TuhGvqzMHyKdU/vV8su5xgoh7+l5AlwTgvQX3Th+2
 KZiznZ/T5GrRlWkcPLbe9Ea1AchIXspu99NKnAkM6MyyRgttKk0Me5Oc7SycsMDIv/
 fMdiGHzX8wh3kj4jInSMIEnolmAw9lXbDnian8k0=
Received: from lingrow.int.hansenpartnership.com (unknown
 [IPv6:2601:5c4:4302:c21::a774])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by bedivere.hansenpartnership.com (Postfix) with ESMTPSA id 8626C12801E8;
 Thu, 07 Nov 2024 12:11:17 -0500 (EST)
Message-ID: <9bbbdf78bd87702a5a0b60e777ad58946bb40377.camel@HansenPartnership.com>
Subject: Re: [PATCH v21 33/33] docs: Document TPM2 key protector
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>, Hernan
 Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com,  jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com,  daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com,  jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com, Vladimir Serbinenko
 <phcoder@gmail.com>
Date: Thu, 07 Nov 2024 12:11:15 -0500
In-Reply-To: <7453827a-e6d0-4a5c-a03c-4324511cfdb5@linux.ibm.com>
References: <20241104073208.8692-1-glin@suse.com>
 <20241104073208.8692-34-glin@suse.com>
 <7453827a-e6d0-4a5c-a03c-4324511cfdb5@linux.ibm.com>
User-Agent: Evolution 3.42.4 
MIME-Version: 1.0
Received-SPF: pass client-ip=96.44.175.130;
 envelope-from=James.Bottomley@HansenPartnership.com;
 helo=bedivere.hansenpartnership.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gV2VkLCAyMDI0LTExLTA2IGF0IDE4OjQ4IC0wNTAwLCBTdGVmYW4gQmVyZ2VyIHdyb3RlOgo+
IAo+IAo+IE9uIDExLzQvMjQgMjozMiBBTSwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6
Cj4gPiBVcGRhdGUgdGhlIHVzZXIgbWFudWFsIHRvIGFkZHJlc3MgVFBNMiBrZXkgcHJvdGVjdG9y
IGluY2x1ZGluZyB0aGUKPiA+IHR3bwo+ID4gcmVsYXRlZCBjb21tYW5kcywgdHBtMl9rZXlfcHJv
dGVjdG9yX2luaXQgYW5kCj4gPiB0cG0yX2tleV9wcm90ZWN0b3JfY2xlYXIsCj4gPiBhbmQgdGhl
IHVzZXItc3BhY2UgdXRpbGl0eTogZ3J1Yi1wcm90ZWN0Lgo+ID4gCj4gPiBTaWduZWQtb2ZmLWJ5
OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiA+IC0tLQo+IAo+ID4gK0BleGFtcGxlCj4gPiAr
IyBAa2Jke2RkIGlmPS9kZXYvdXJhbmRvbSBvZj1sdWtzLmtleSBicz0xIGNvdW50PTEyOH0KPiA+
ICsjIEBrYmR7Y3J5cHRzZXR1cCBsdWtzQWRkS2V5IC9kZXYvc2RhMiBsdWtzLmtleSAtLXBia2Rm
PXBia2RmMiAtLQo+ID4gaGFzaD1zaGE1MTJ9Cj4gPiArQGVuZCBleGFtcGxlCj4gPiArCj4gPiAr
QHN1YnNlY3Rpb24gU1JLIG1vZGUKPiA+ICsKPiA+ICtUbyB1bmxvY2sgdGhlIHBhcnRpdGlvbiB3
aXRoIFNSSyBtb2RlLCBhc3N1bWUgdGhhdCB0aGUgc2VhbGVkIGtleQo+ID4gaXMgaW4KPiA+ICtA
ZmlsZXsoaGQwLGdwdDEpL2VmaS9ncnViL3NlYWxlZC50cG19LCB0aGUgZm9sbG93aW5nIEdSVUIg
Y29tbWFuZHMKPiA+ICt1bnNlYWwgdGhlIGRpc2sga2V5IHdpdGggU1JLIG1vZGUgYW5kIHN1cHBs
eSBpdCB0bwo+ID4gQGNvbW1hbmR7Y3J5cHRvbW91bnR9Lgo+ID4gKwo+ID4gK0BleGFtcGxlCj4g
PiArZ3J1Yj4gQGtiZHt0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLQo+ID4ga2V5ZmlsZT0oaGQw
LGdwdDEpL2VmaS9ncnViL3NlYWxlZC50cG19Cj4gPiArZ3J1Yj4gQGtiZHtjcnlwdG9tb3VudCAt
dSA8VVVJRD4gLVAgdHBtMn0KPiA+ICtAZW5kIGV4YW1wbGUKPiAKPiBZb3UgbWF5IGFsc28gd2Fu
dCB0byBnaXZlIGFuIGV4YW1wbGUgd2l0aCAtLXRwbTJrZXk9IGJlY2F1c2UgaXQgd2lsbAo+IGdv
IAo+IGFsb25nIHdpdGggdGhlIGdydWItcHJvdGVjdCAtLXRwbTJrZXkgb3B0aW9uIHRoYXQgeW91
IHNob3cuIEFuZCB5b3UKPiBtYXkgCj4gd2FudCB0byBwb2ludCB0aGF0IG91dCB0byB0aGUgdXNl
ciBvbmUgd2hlbiBzaG93aW5nIGdydWItcHJvdGVjdCB3aXRoCj4gLS10cG0ya2V5LCBiZWNhdXNl
IG90aGVyd2lzZSB0aGUga2V5IGNyZWF0ZWQgYnkgZ3J1Yi1wcm90ZWN0IC0tCj4gdHBtMmtleSAK
PiBjYW5ub3QgYmUgcmVhZCBzaW5jZSB0aGUga2V5IGZvcm1hdHMgKHRoZXJlIGFyZSAyIGtleSBm
b3JtYXRzKSBkbyBub3QKPiBtYXRjaCBhbmQgeW91J2QgbmVlZCBzb21lIHNvcnQgb2YgdHJvdWJs
ZSBzaG9vdGluZyBzZWN0aW9uLi4uCgpJJ3ZlIHNhaWQgcHJldmlvdXNseSBzaW5jZSBub3RoaW5n
IHNlZW1zIHRvIHVzZSB0aGUgbm9uLXN0YW5kYXJkIGtleXMsCnRoZXJlJ3Mgbm8gcmVhbCByZWFz
b24gdG8gY29kZSB0aGVtIGluIGEgcmVsZWFzZS4gIEhvd2V2ZXIsIGV2ZW4gaWYgeW91CmhhdmUg
dGhlbSwgdGhlIHN0YW5kYXJkIFRQTSBrZXkgZm9ybWF0IGlzIGRlc2lnbmVkIHRvIGJlIGNvbXBs
ZXRlbHkKcmVjb2duaXphYmxlLCBzaW5jZSB0aGV5IHNob3VsZCBhbHdheXMgYmVnaW4gMHgzMCBo
YXZlIHRoZSBoZXggc3RyaW5nCjA2MDY2NzgxMDUwYSAodGhhdCdzIE9CSkVDVCA6Mi4yMy4xMzMu
MTAuMS41KSBlbWJlZGRlZCBhdCBvZmZzZXQgMiBvciAzCihkZXBlbmRpbmcgb24gaG93IGxvbmcg
dGhlIGluaXRpYWwgU0VRVUVOQ0UgaXMpLCBzbyB5b3Ugc2hvdWxkIGJlIGFibGUKdG8gc2NhbiB0
aGUgZmlsZSBhbmQgcmVjb2duaXplIHRoYXQgaXQncyBhIHN0YW5kYXJkIFRQTSBrZXkuCgpKYW1l
cwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
