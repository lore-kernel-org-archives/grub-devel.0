Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46041C54ED1
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 13:24:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJuHW-00053c-Iu; Tue, 27 May 2025 09:23:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJuHT-000532-Ly
 for grub-devel@gnu.org; Tue, 27 May 2025 09:23:47 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJuHJ-0000JD-0d
 for grub-devel@gnu.org; Tue, 27 May 2025 09:23:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748352210; bh=nDPL5Zsc5k5uR8rxSgG6kWfMmtNCU2c+6ly4tZzAW4U=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=mWgH2WjP0Xami0eiqp+xGEgSJpPfgf/ZVzoMlNAOapxaQXQUpvDsi3KjK0p5yr2aJ
 wQpVWk8k/Jxl8k2Mgn3fo2W/R78nbKie7I2uITtAGAE8Ettss/BN9TBgaS8xuXr8tu
 id6Q8AQsy/KryjUopnDX2Cwh9t3LacmckUOGI+q3eNtPzXtkJsFWlJISeDuaK42U8m
 rJ3vmOeoQLvuRQaobDDVCpyeXLZwB0pqRtJwsn/eFcMVsYHvDvIdnhF5J4XUPnce4Z
 JprrLeNe1+Rnpy/tAWmnxvsoaonKGq1D0fnw2rh7cGGbKxFzptqFa2qV3CGn4ShMXw
 jt7Eky2Q+JRaQ==
Received: from [10.42.1.2] (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id 57A8B4F523D;
 Tue, 27 May 2025 13:23:30 +0000 (UTC)
Message-ID: <03daebb1-8c63-47cc-9f4c-c13933a57bbd@jwo.cz>
Date: Tue, 27 May 2025 15:18:12 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] Option to set title of submenus
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <87plfuz2bb.fsf@gnat.mail-host-address-is-not-set>
 <87a56yxlmx.fsf@jwo.cz>
 <CAEaD8JPKwd3bq_bpVtCHnKg=mbXcxnZoMRJFNH7Kqn6m_kJWWw@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAEaD8JPKwd3bq_bpVtCHnKg=mbXcxnZoMRJFNH7Kqn6m_kJWWw@mail.gmail.com>
X-Host-Lookup-Failed: Reverse DNS lookup failed for 185.137.144.10 (failed)
Received-SPF: pass client-ip=185.137.144.10; envelope-from=projects@jwo.cz;
 helo=wolf.jwo.cz
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

PiBXaHkgc3BlY2lmeWluZyB0aGUgdGV4dCBhcyBkaXJlY3QgYXJndW1lbnQgdG8gbWVudSBlbnRy
eSBub3QgZW5vdWdoPwo+IG1lbnVlbnRyeSAiVGl0bGUiIHsKPiAuLi4uCj4gfQoKU29tZXRpbWVz
LCB5b3UgY2FuIHdhbnQgdG8gaGF2ZSBzb21lIGFkZGl0aW9uYWwgaW5mb3JtYXRpb24sIHN1Y2gg
YXMKbWVudSBlbnRyeSBob3RrZXksIGluIHRoZSBzdWJtZW51IHRpdGxlIChpLmUuLCBpdHMgbGFi
ZWwgaW4gdGhlIHBhcmVudAptZW51KS4gVGhpcyB3b3VsZCByZXN1bHQgaW4gY2x1dHRlcmVkIG1l
bnUgdGl0bGVzLgoKQ29uc2lkZXIgdGhpcyBzaXR1YXRpb246CgpzdWJtZW51ICI8ZD4gRGViaWFu
IExpbnV4IiAgICAgICAtLWhvdGtleT1kIHsg4oCmIH0Kc3VibWVudSAiPGY+IEZlZG9yYSBXb3Jr
c3RhdGlvbiIgLS1ob3RrZXk9ZCB7IOKApiB9CgpNYWluIG1lbnU6ICAgICAgICAgICAgICAgR05V
IEdSVUIgIHYyLnh4CiAg4pSM4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSQCgpUaGUgZmlyc3Qgc3VibWVudTogICAgICA8
ZD4gRGViaWFuIExpbnV4CiAg4pSM4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSQCgpUaGF0IHdvdWxkIHJlc3VsdCBpbiDi
gJw8ZD4gRGViaWFuIExpbnV44oCdIGRpc3BsYXllZCBpbiB0aGUgbWVudSB0aXRsZSwKaW5zdGVh
ZCBvZiBvbmx5IOKAnERlYmlhbiBMaW51eOKAnSwgd2hlbiB5b3UgY2FuIHNldCB0aGUgdGl0bGUg
bWFudWFsbHkKdG8gcHJlY2lzZWx5IHdoYXQgeW91IG5lZWQuCgpFdmVuIHdvcnNlIHNpdHVhdGlv
biBoYXBwZW5zIHdoZW4gdGhlIHNjcmlwdCBhdXRob3IgdHJpZXMgdG8gbWFrZSBzb21lCnBhcnRz
IG9mIHRoZSBtZW51IGVudHJ5IGxhYmVsIHJpZ2h0LWFsaWduZWQgZXRjLiBFeGFtcGxlOgoKCgpz
dWJtZW51ICJEZWJpYW4gTGludXggICAgICAgIDxkPiIgLS1ob3RrZXk9ZCB7IOKApiB9CnN1Ym1l
bnUgIkZlZG9yYSBXb3Jrc3RhdGlvbiAgPGY+IiAtLWhvdGtleT1kIHsg4oCmIH0KCk1haW4gbWVu
dTogICAgICAgICAgICAgICBHTlUgR1JVQiAgdjIueHgKICDilIzilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilJAKICDilIYK
VGhlIGZpcnN0IHN1Ym1lbnU6ICAgRGViaWFuIExpbnV4ICAgICAgICA8ZD4KICDilIzilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDi
lIDilJAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
