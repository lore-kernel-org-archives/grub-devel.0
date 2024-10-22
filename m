Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1B6FCDD0D1
	for <grub-devel@archiver.kernel.org>; Tue, 22 Oct 2024 18:51:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3JyL-00068r-5A; Tue, 22 Oct 2024 14:51:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maud-lin@gmx.de>) id 1t3JyK-00068i-6D
 for grub-devel@gnu.org; Tue, 22 Oct 2024 14:51:12 -0400
Received: from mout.gmx.net ([212.227.15.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maud-lin@gmx.de>) id 1t3JyH-0004Gy-AS
 for grub-devel@gnu.org; Tue, 22 Oct 2024 14:51:11 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1729623063; x=1730227863; i=maud-lin@gmx.de;
 bh=3Aua/JMhdYchcKT9IidF2S57absl6zr1l+jiofG927c=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
 References:In-Reply-To:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=r5aqS+J/Tu/kEZOS+fRDfnqu/pWP5ZH8dTZakBJXP8ROx9uS+4Yi8b1XSXVn63Jb
 3gQDkBJ/DW6ALyMvtzTewlGjO6V4VVcuxzviip1YgNak6jZs2vPCV3tFRFqE9f+XL
 OAgXCckW9xplGkrZerBevKl/vGlfXUOKxHOKsVCL0u+grzt2YuYQwn4gIaUTLXJTv
 wHzf1BeUzpgJxCOqeOGokKKNDFY+pvfpYgWJ0mg0ujjVNPsMZUCZZ8q+qxv/bcU+f
 pff8CnUMtMBfkPuWqyYDbw5/ZGTuI3e7phE0+8/Nv6FNBeefjYKrx1+/64B1Uxunv
 E2KrQ9TqYBXgJIt6jw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from [192.168.2.167] ([84.138.111.209]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MOiDd-1tGiW82ztf-00LQUq for
 <grub-devel@gnu.org>; Tue, 22 Oct 2024 20:51:03 +0200
Message-ID: <2329eaa6-61fc-495b-a002-4031bdb567b1@gmx.de>
Date: Tue, 22 Oct 2024 20:50:26 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Allow background to be set when theme is set
To: grub-devel@gnu.org
References: <ff5e13a0-b130-4931-accd-b546a0040e8b@gmx.de>
Content-Language: en-US
In-Reply-To: <ff5e13a0-b130-4931-accd-b546a0040e8b@gmx.de>
X-Provags-ID: V03:K1:kfYKBqxlX8jHgXX13biAiKnClRLEV0nz9jxFgwXNvNglci/OyX9
 oVCK2UAauWbnCVXXcCSYoGzqrH8o2Zl5tQeS/yskQtl+CIBAmOzM18e4HSghN4QDBxUV2v7
 mSqlD6sQ2OHb8YxENyKg8y5a9BSXm+jPNF8IrkZBBgRRImE1MiClR15+ByfVrupuNx6opEP
 JDTqYiOlTJ6lqgi+918jw==
UI-OutboundReport: notjunk:1;M01:P0:X2yHAyr8AI8=;vyQU7ZHh4QKnEV1QjrE73o+i35o
 SZLaMpGymGC+2PsGKiH19n+Bh5XOJqNyBloWS8oxbGp8ulDUka5qvW5WVj2ElfgjeUQ03aBft
 K7vMa5+7xZtJdnqy/uUIrJV16YgplrxSqn7alDXNEaaCcPS+ocpjRXOYCuIyNKMmhL5pMcyFr
 BC9hPT20qH5H2QdELsrOSI+MuQPvcYsRqv3Dfn2ldTX20UgRnOUMOw3U1UPgocrPxfzRssF/5
 mtwMBQjkhebbpQe+PmDcelkBmOURKHEGQ745g3WUMzxcGsJipLWlFs6WoSzEp+OsnH5HzyCE6
 aTJfKdONd4r6bQZ2dTQfL+9lZ/SDsVQrygGbvbOMC9Uk5/saQKgWmnbMlYNTHwM+TsOtwmt/M
 yo/fu7GUbhvkarlcxxB1EsCk5TKoHw8qWSitUZAEGidSRJ5nmfYY0RrPpCt7mNZ+4OnunwRie
 mp+TXlgAjmGTsgTB+2EfMo22/Dm6gC+igz2F5+fncoU0jHUVundDxZhD8+gQ7r7LNSZqwh9jT
 6M/xMdFDo3YmRvuQBUYza6iTUnxtvb0gZZ5DR5eQ5465ILq9iMPrbOOr12M+lmN7sx9QR+o7D
 KXvhOXg9gcZhU3Z+gAYab24UngOBxrrdgT1uL3drKAfZdGygZchzq8JR/yXF+9wkRT9PJ/LDb
 rBvfFCEWoNnn+zTTPq6cXmHLiFbOc8/A9zmG+HUe0NxPJDctpwmQxjPWjETvjhVBykNu/Q9oA
 E1cbPow6Q1P31ZQU7+YzB/MgsfY2IzrIh+hi9NTQKuLo8OW0F81c0mTCuyck6kuaub5e/Zr23
 +ythkuOxPXjfIZ9G0MhLHoDw==
Received-SPF: pass client-ip=212.227.15.19; envelope-from=maud-lin@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-1.697,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
From: Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lin <maud-lin@gmx.de>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTMuMDYuMjQgMTc6MjgsIExpbiB3cm90ZToKPgo+IEhlbGxvLCBmaXJzdCB0aW1lIGNvbnRy
aWJ1dG9yIGhlcmUuCj4gSSdtIG5vdCBleHBlcmllbmNlZCB3aXRoIG1haWxpbmcgbGlzdHMgYW5k
IG1haWxpbmcgcGF0Y2hlcyBzbyBqdXN0IGxldAo+IG1lIGtub3cgaWYgSSBkbyBhbnl0aGluZyB3
cm9uZyA6KQo+Cj4gVGhpcyBwYXRjaCBzaW1wbHkgYWxsb3dzIHRoYXQgaWYgR1JVQl9CQUNLR1JP
VU5EIGFuZCBHUlVCX1RIRU1FIGlzIHNldAo+IGF0IHRoZSBzYW1lIHRpbWUsIGJvdGggcGllY2Vz
IG9mIGNvZGUgZ2V0cyBnZW5lcmF0ZWQgaW50byBncnViLmNmZyBieQo+IGdydWItbWtjb25maWcu
Cj4KPiBJZiBhIHRoZW1lIGlzIGxvYWRlZCwgdGhlIGJhY2tncm91bmQgaW1hZ2Ugd2lsbCBiZSB2
aXNpYmxlIGluc2lkZSB0aGUKPiBjb25zb2xlLgo+CkFscmVhZHkgbWFkZSBteSBmaXJzdCBtaXN0
YWtlIGFuZCBnb3QgbXkgcGF0Y2ggcmV2ZXJzZWQgbG9sLiBDb3JyZWN0ZWQKcGF0Y2ggaXMgYmVs
b3cuCgpBZ2Fpbiwgd2hlbiBzZXR0aW5nIGEgR1JVQl9USEVNRSwgdGhlIGVsaWYgZGlzYWxsb3dz
IHRoZSBHUlVCX0JBQ0tHUk9VTkQKdG8gYmUgdXNlZCwgeWV0IHdpdGggbXkgcGF0Y2ggYXBwbGll
ZCBhIHNldCBiYWNrZ3JvdW5kIGltYWdlIHdpbGwgbm90CmludGVyZmVyZSB3aXRoIHRoZSB0aGVt
ZSwgYnV0IG9ubHkgYmUgdmlzaWJsZSBhcyB0aGUgYmFja2dyb3VuZCBmb3IgdGhlCmNvbnNvbGUg
d2hlbiBvcGVuZWQgd2l0aCAnYycuCgpUaGFua3MsCkxpbgoKCmRpZmYgLS1naXQgYS91dGlsL2dy
dWIuZC8wMF9oZWFkZXIuaW4gYi91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KaW5kZXggZjg2YjY5
YmFkLi40ZThmMjU3MDIgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgorKysg
Yi91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KQEAgLTI2Myw3ICsyNjMsOSBAQCBFT0YKIMKgc2V0
IHRoZW1lPShcJHJvb3QpYG1ha2Vfc3lzdGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QgJEdS
VUJfVEhFTUVgCiDCoGV4cG9ydCB0aGVtZQogwqBFT0YKLcKgwqDCoCBlbGlmIFsgIngkR1JVQl9C
QUNLR1JPVU5EIiAhPSB4IF0gJiYgWyAtZiAiJEdSVUJfQkFDS0dST1VORCIgXSBcCivCoMKgwqAg
ZmkKKworwqDCoMKgIGlmIFsgIngkR1JVQl9CQUNLR1JPVU5EIiAhPSB4IF0gJiYgWyAtZiAiJEdS
VUJfQkFDS0dST1VORCIgXSBcCiDCoMKgwqDCoMKgwqDCoMKgICYmIGlzX3BhdGhfcmVhZGFibGVf
YnlfZ3J1YiAiJEdSVUJfQkFDS0dST1VORCI7IHRoZW4KIMKgwqDCoMKgIGdldHRleHRfcHJpbnRm
ICJGb3VuZCBiYWNrZ3JvdW5kOiAlc1xuIiAiJEdSVUJfQkFDS0dST1VORCIgPiYyCiDCoMKgwqDC
oCBjYXNlICIkR1JVQl9CQUNLR1JPVU5EIiBpbgoKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
