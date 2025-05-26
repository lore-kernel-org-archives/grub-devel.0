Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 54F3DC54FB3
	for <grub-devel@archiver.kernel.org>; Mon, 26 May 2025 20:32:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJeU5-0003OF-Kw; Mon, 26 May 2025 16:31:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJeU3-0003Nv-RN
 for grub-devel@gnu.org; Mon, 26 May 2025 16:31:43 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJeTz-0002TD-RQ
 for grub-devel@gnu.org; Mon, 26 May 2025 16:31:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748291494; bh=jB8co384brgxiw5Zf0bGFSlRHUoBEqP++irxV0PolZg=;
 h=Date:Subject:To:References:From:Cc:In-Reply-To:From;
 b=lu4cDYRxfq58iGaqyQh2PikZh8iF1yecUiJDe3T583G4KCAP0D37h+ErL+IkVcwYr
 WnPygMuN2daMoKe+vUzdu0uLmSezUFKhQn0ze00uForZd0keYTVZXKAxG6JioywD+u
 rUgyXxCYQ5XI9NeNB8sM+LLH5iOYgE43CsiEkioouzb9P/b5ivlfWEtkMopR3sN177
 wxCllveilX/y231tGMqIJ/DgqNQLoG0SAXdrFP8LrGvgnRw7Rrd/F6WIGMuOTiqOmz
 GqS38xiXwwaJ2qUtawGb39q3/kX4kbjac+GM0QBZuV4nW6Rq6qLdnQxQdX2a1JK0j+
 1TwEESJpEjc8g==
Received: from [10.42.1.2] (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id C4A794F2E63;
 Mon, 26 May 2025 20:31:34 +0000 (UTC)
Message-ID: <87a59f46-0d01-41ed-a6ca-06bcaf6d2209@jwo.cz>
Date: Mon, 26 May 2025 22:26:16 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] Exporting variables to upper levels
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <853421b8-f534-45a9-9c21-0769148fc4a5@jwo.cz>
 <CAEaD8JMwPCu_cQ1axeaP2k9uHki5J9DW=6vgAbqXbtcrPFx-ZQ@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAEaD8JMwPCu_cQ1axeaP2k9uHki5J9DW=6vgAbqXbtcrPFx-ZQ@mail.gmail.com>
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
Cc: =?UTF-8?B?SmnFmcOtICdiaW5kaWZmJyBXb2xrZXI=?= <projects@jwo.cz>,
 grub-devel@gnu.org
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

PiBQbGVhc2UgZXhwbGFpbiB3aGF0IHByb2JsZW0geW91IHRyeSB0byBzb2x2ZS4gQmFzaCBkb2Vz
bid0IGRvIGFueXRoaW5nIAo+IG9mIHRoZSBraW5kLiBXaHkgc2hvdWxkIHdlPyBMb29rcyBsaWtl
IGEgc29sdXRpb24gd2l0aG91dCBhIHByb2JsZW0KCkknbGwgcHJvdmlkZSB5b3UgYW4gZXhhbXBs
ZSBzY3JpcHQgc2ltaWxhciB0byBvbmUgd2hpY2ggSSB1c2UsIGhlYXZpbHkKc2ltcGxpZmllZCB0
byBwcmVzZW50IG9ubHkgdGhlIHNwZWNpZmljIGlzc3VlOgoKc2V0IGtlcm5fdHR5PXR0eQptZW51
ZW50cnkgIlN0YXJ0IHN5c3RlbSIgewogICBsaW51eCAva2VybmVsIHR0eT0ka2Vybl90dHkgW+KA
pl0KfQpzdWJtZW51ICJLZXJuZWwgY29uc29sZSBjb25maWd1cmF0aW9uIG9wdGlvbnMiIHsKICAg
bWVudWVudHJ5ICJVc2Ugc2VyaWFsIGNvbnNvbGUgQCAxMTUyMDAgYmQiIHsKICAgICBzZXQga2Vy
bl90dHk9dHR5UzAsMTE1MjAwCiAgICAgZXhwb3J0IC1nIGtlcm5fdHR5CiAgIH0KICAgbWVudWVu
dHJ5ICJVc2Ugc2NyZWVuIiB7CiAgICAgc2V0IGtlcm5fdHR5PXR0eQogICAgIGV4cG9ydCAtZyBr
ZXJuX3R0eQogICB9Cn0Kc3VibWVudSAiU3lzdGVtIGRpc3RyaWJ1dGlvbiIgewogICAjIFvigKZd
Cn0KClRoaXMgaXMgbXkgcHJpbWFyeSB1c2UtY2FzZS4gSSB3YW50IHRvIGNoYW5nZSBlbnZpcm9u
bWVudCB2YXJpYWJsZXMKdXNlZCBmcm9tIHNjb3BlcyBhYm92ZSB0aGUgc2NvcGVzIGluIHdoaWNo
IHRoZSBzdWJtZW51cyBhcmUgZXhlY3V0ZWQuCgpUaGlzIGFsbG93cyBtZSB0byBjcmVhdGUgYW4g
dXNlci1mcmllbmRseSBib290YWJsZSBVU0IvQ0QgaW1hZ2UgYWxsb3dpbmcKdG8gcGVyZm9ybSBj
b25maWd1cmF0aW9uIG9mIHRoZSBzeXN0ZW0gYmVmb3JlIHN0YXJ0aW5nIHRoZSBzeXN0ZW0uIFNp
bmNlCkkgaGF2ZSBtdWx0aXBsZSBvcHRpb25zIHRvIGNvbmZpZ3VyZSwgdXNpbmcgZGVlcGx5IG5l
c3RlZCBzdWJtZW51cyB3b3VsZApiZSB0aXJpbmcgZm9yIHRoZSB1c2VyIChzaW5jZSB0aGV5IHdv
dWxkIGhhdmUgdG8gZ28gdGhyb3VnaCBhbGwgdGhlCm1lbnVzIG9uIGV2ZXJ5IGJvb3QpIGFuZCBp
dCB3b3VsZCBub3QgYWxsb3cgdG8gc2F2ZSB0aGUgc2V0dGluZ3MgZm9yIHRoZQpuZXh0IGJvb3Qg
dXNpbmcgc2F2ZV9lbnYuCgoKQmFzaCBkb2VzIGhhdmUgdGhpcywgYnV0IGl0IGlzIHRoZSBkZWZh
dWx0IGJlaGF2aW9yLCB1bmxpa2UgdGhlIGJlaGF2aW9yCmluIEdSVUIgZm9yIHRoZSDigJhzdWJt
ZW514oCZIGNvbW1hbmQuIENvbnNpZGVyIHRoaXMgYmFzaCBzY3JpcHQ6CgokIGNhdCB0ZXN0LnNo
CmZvbz1iYXIKZnVuY3Rpb24gdXd1IHsKICAgICAgICAgZm9vPWJhegp9CnV3dQplY2hvICRmb28K
JCBiYXNoIHRlc3Quc2gKYmF6CgpBc3NpZ25lbW50IHBlcmZvcm1lZCBpbiBhIGZ1bmN0aW9uIHRh
a2VzIGVmZmVjdCBpbiB0aGUgcGFyZW50IHNjb3BlLgoKSWYgeW91IHJ1biBlcXVpdmFsZW50IHNj
cmlwdCBpbiB0aGUgR1JVQiAoanVzdCBwcmVwZW5kIOKAmHNldOKAmSB0byB0aGUKYXNzaWdubWVu
dCBsaW5lcyksIHRoZSBiZWhhdmlvciBpcyBzdGlsbCBleGFjdGx5IHRoZSBzYW1lLiBIb3dldmVy
LAp0aGlzIGlzIG5vdCB0cnVlIGZvciB3aGVuIHVzZWQgZnJvbSB0aGUg4oCYc3VibWVudeKAmSBj
b21tYW5kLiBUcnkgdGhpcwppbiB0aGUgR1JVQjoKCnNldCBmb289YmFyCnN1Ym1lbnUgImZvbyBj
b25maWd1cmF0aW9uIiB7CgltZW51ZW50cnkgInNldCBmb28iIHsKCQlzZXQgZm9vPWJhegoJfQp9
Cm1lbnVlbnRyeSAiZGlzcGxheSBmb28iIHsKCWVjaG8gJGZvbwoJcmVhZAp9CgpXaGVuIHRoZSBs
YXR0ZXIgbWVudSBlbnRyeSBpcyBleGVjdXRlZCwgaXQgd2lsbCBzdGlsbCBkaXNwbGF5IOKAnGJh
cuKAnSwKYmVjYXVzZSB0aGUg4oCYc3VibWVudeKAmSBjcmVhdGVzIGEgbmV3IGVudmlyb25tZW50
IHZhcmlhYmxlIHNjb3BlLgoKVGhlIG9ubHkgdHdvIGFsdGVybmF0aXZlcyB0byB0aGlzIHdvdWxk
IGJlIGVpdGhlciBjcmVhdGluZyBhIGNvbXBsZXRlbHkKY3VzdG9tIGludGVyZmFjZSB1c2luZyDi
gJhlY2hv4oCZIGFuZCDigJhyZWFk4oCZLCBvciBjcmVhdGluZyBhIHNpbmdsZSBmbGF0Cm1lbnUu
IFRoZSBmaXJzdCBvcHRpb24gd291bGQgbWFrZSB0aGUgcHJlLWJvb3QgdXNlciBpbnRlcmZhY2Ug
aGFyZGVyIHRvCnVzZS4gVGhlIGxhdHRlciBvcHRpb24gd2lsbCBjYXVzZSB0aGF0IHRoZSBtZW51
IGlzIGEgaW5jb21wcmVoZW5zaWJsZQptZXNzLCB3aGVuIHRoZXJlIGlzIGEgbG90IG9mIGNvbmZp
Z3VyYXRpb24gb3B0aW9ucy4KCkFuZCBiZWNhdXNlIEkgZG9uJ3Qgd2FudCB0byBicmVhayBjb21w
YXRpYmlsaXR5IHdpdGggZXhpc3Rpbmcgc2NyaXB0cywKSSBkZWNpZGVkIHRvIG1ha2UgdGhlIGV4
cG9ydGluZyB2YXJpYWJsZXMgdXAgZnJvbSBzdWJtZW51cyBleHBsaWNpdC4KCgpUaGFua3MuCmJp
bmRpZmYKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
