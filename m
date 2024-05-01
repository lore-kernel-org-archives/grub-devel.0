Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 116C9C4345F
	for <grub-devel@archiver.kernel.org>; Wed,  1 May 2024 21:07:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2HAp-0006kq-J0; Wed, 01 May 2024 17:07:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1s2HAl-0006aI-4K
 for grub-devel@gnu.org; Wed, 01 May 2024 17:07:28 -0400
Received: from zenith.ipv6.plouf.fr.eu.org ([2001:7a8:6d23:1::1] helo=zenith)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1s2HAf-0004QO-CH
 for grub-devel@gnu.org; Wed, 01 May 2024 17:07:25 -0400
Received: from [192.168.0.252] by zenith with esmtp (Exim 4.89)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1s2HAZ-0002td-Uq
 for grub-devel@gnu.org; Wed, 01 May 2024 23:07:15 +0200
Message-ID: <0262741a-7535-4222-b8ac-41b764ddad78@plouf.fr.eu.org>
Date: Wed, 1 May 2024 23:07:13 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] util/grub.d/30_os-prober.in: Conditionally show or
 hide chain and efi menu entries
Content-Language: en-US
To: grub-devel@gnu.org
References: <4afbf7da-3c13-4476-8c11-d762b477651c@plouf.fr.eu.org>
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <4afbf7da-3c13-4476-8c11-d762b477651c@plouf.fr.eu.org>
Received-SPF: permerror client-ip=2001:7a8:6d23:1::1;
 envelope-from=pascal@plouf.fr.eu.org; helo=zenith
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, FSL_HELO_NON_FQDN_1=0.001,
 HELO_NO_DOMAIN=0.461, KHOP_HELO_FCRDNS=0.001,
 T_SPF_PERMERROR=0.01 autolearn=no autolearn_force=no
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW55IGZlZWRiYWNrIG9uIHRoaXMgPwoKT24gMTkvMDEvMjAyNCBhdCAxNjoyNSwgUGFzY2FsIEhh
bWJvdXJnIHdyb3RlOgo+IE9uIHN5c3RlbXMgd2hpY2ggc3VwcG9ydCBtdWx0aXBsZSBib290IHBs
YXRmb3JtcyBzdWNoIGFzIEJJT1Mgb3IgRUZJLAo+IGl0IG1ha2VzIG5vIHNlbnNlIHRvIHNob3cg
bWVudSBlbnRyaWVzIHdoaWNoIGFyZSBub3Qgc3VwcG9ydGVkIGJ5Cj4gdGhlIGN1cnJlbnQgYm9v
dCBwbGF0Zm9ybS4gTWVudSBlbnRyaWVzIGdlbmVyYXRlZCBmcm9tIG9zLXByb2Jlcgo+ICdjaGFp
bicgYm9vdCB0eXBlIHVzZSBib290IHNlY3RvciBjaGFpbmxvYWRpbmcgd2hpY2ggaXMgc3VwcG9y
dGVkCj4gYnkgUEMgQklPUyBwbGF0Zm9ybSBvbmx5Lgo+IAo+IFNob3cgJ2NoYWluJyBtZW51IGVu
dHJpZXMgb25seSBpZiBib290IHBsYXRmb3JtIGlzIFBDIEJJT1MuCj4gU2hvdyAnZWZpJyBtZW51
IGVudHJpZXMgb25seSBpZiBib290IHBsYXRmb3JtIGlzIEVGSS4KPiAKPiBUaGlzIGlzIGFpbWVk
IHRvIGFsbG93IG9zLXByb2JlciB0byByZXBvcnQgYm90aCBFRkkgYW5kIFBDIEJJT1MKPiBib290
IGxvYWRlcnMgcmVnYXJkbGVzcyBvZiB0aGUgY3VycmVudCBib290IG1vZGUgb24geDg2IHN5c3Rl
bXMKPiB3aGljaCBzdXBwb3J0IGJvdGggRUZJIGFuZCBsZWdhY3kgQklPUyBib290Lgo+IAo+IFNp
Z25lZC1vZmYtYnk6IFBhc2NhbCBIYW1ib3VyZyA8cGFzY2FsQHBsb3VmLmZyLmV1Lm9yZz4KPiAt
LS0KPiBOb3RlOiBJIGRpZCBub3QgY2hhbmdlIGluZGVudGF0aW9uIHRvIGtlZXAgdGhlIHBhdGNo
IG1pbmltYWwuCj4gCj4gdjI6Cj4gLSBzaG93ICdjaGFpbicgbWVudSBlbnRyaWVzIGlmIHBsYXRm
b3JtPXBjIGluc3RlYWQgb2YgcGxhdGZvcm0hPWVmaQo+IC0gYWRkIGV4cGxhbmF0b3J5IGNvbW1l
bnRzIGluIGdlbmVyYXRlZCBjb25maWcKPiAKPiAgIHV0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5p
biB8IDYgKysrKysrCj4gICAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspCj4gCj4gZGlm
ZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbiBiL3V0aWwvZ3J1Yi5kLzMwX29z
LXByb2Jlci5pbgo+IGluZGV4IDA0M2U1ZGZlYS4uZTllMjE3MjA4IDEwMDY0NAo+IC0tLSBhL3V0
aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbgo+ICsrKyBiL3V0aWwvZ3J1Yi5kLzMwX29zLXByb2Jl
ci5pbgo+IEBAIC0xNTUsNiArMTU1LDggQEAgZm9yIE9TIGluICR7T1NQUk9CRUR9IDsgZG8KPiAg
IAo+ICAgCSAgb25zdHI9IiQoZ2V0dGV4dF9wcmludGYgIihvbiAlcykiICIke0RFVklDRX0iKSIK
PiAgICAgICAgIGNhdCA8PCBFT0YKPiArIyB0aGlzIG1lbnUgZW50cnkgaXMgc3VwcG9ydGVkIG9u
bHkgYnkgUEMgQklPUyBwbGF0Zm9ybQo+ICtpZiBbICJcJGdydWJfcGxhdGZvcm0iID0gInBjIiBd
OyB0aGVuCj4gICBtZW51ZW50cnkgJyQoZWNobyAiJHtMT05HTkFNRX0gJG9uc3RyIiB8IGdydWJf
cXVvdGUpJyAkQ0xBU1MgLS1jbGFzcyBvcyBcJG1lbnVlbnRyeV9pZF9vcHRpb24gJ29zcHJvYmVy
LWNoYWluLSQoZ3J1Yl9nZXRfZGV2aWNlX2lkICIke0RFVklDRX0iKScgewo+ICAgRU9GCj4gICAg
ICAgICBzYXZlX2RlZmF1bHRfZW50cnkgfCBncnViX2FkZF90YWIKPiBAQCAtMTc5LDYgKzE4MSw3
IEBAIEVPRgo+ICAgICAgICAgY2F0IDw8RU9GCj4gICAJY2hhaW5sb2FkZXIgKzEKPiAgIH0KPiAr
ZmkKPiAgIEVPRgo+ICAgICAgIDs7Cj4gICAgICAgZWZpKQo+IEBAIC0xODcsNiArMTkwLDggQEAg
RU9GCj4gICAJREVWSUNFPSR7REVWSUNFJUAqfQo+ICAgCW9uc3RyPSIkKGdldHRleHRfcHJpbnRm
ICIob24gJXMpIiAiJHtERVZJQ0V9IikiCj4gICAgICAgICBjYXQgPDwgRU9GCj4gKyMgdGhpcyBt
ZW51IGVudHJ5IGlzIHN1cHBvcnRlZCBvbmx5IGJ5IEVGSSBwbGF0Zm9ybQo+ICtpZiBbICJcJGdy
dWJfcGxhdGZvcm0iID0gImVmaSIgXTsgdGhlbgo+ICAgbWVudWVudHJ5ICckKGVjaG8gIiR7TE9O
R05BTUV9ICRvbnN0ciIgfCBncnViX3F1b3RlKScgJENMQVNTIC0tY2xhc3Mgb3MgXCRtZW51ZW50
cnlfaWRfb3B0aW9uICdvc3Byb2Jlci1lZmktJChncnViX2dldF9kZXZpY2VfaWQgIiR7REVWSUNF
fSIpJyB7Cj4gICBFT0YKPiAgICAgICAgIHNhdmVfZGVmYXVsdF9lbnRyeSB8IHNlZCAtZSAicy9e
L1x0LyIKPiBAQCAtMTk1LDYgKzIwMCw3IEBAIEVPRgo+ICAgICAgICAgY2F0IDw8RU9GCj4gICAJ
Y2hhaW5sb2FkZXIgJHtFRklQQVRIfQo+ICAgfQo+ICtmaQo+ICAgRU9GCj4gICAgICAgOzsKPiAg
ICAgICBsaW51eCkKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
