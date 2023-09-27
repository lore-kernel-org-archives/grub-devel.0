Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A67AE82CAD
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 16:03:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlX0E-0001xs-Vf; Wed, 27 Sep 2023 12:03:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlX01-0001lb-LG
 for grub-devel@gnu.org; Wed, 27 Sep 2023 12:02:54 -0400
Received: from mout01.posteo.de ([185.67.36.65])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlWzw-0007Xy-67
 for grub-devel@gnu.org; Wed, 27 Sep 2023 12:02:53 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout01.posteo.de (Postfix) with ESMTPS id 7A150240029
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 18:02:45 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1695830565; bh=iUMWUBXVeThhSsLAWDbyRuRU6fJ2o3oPv/kZRoRKJsc=;
 h=Subject:To:From:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=TIbOFMMYPY5bINLp8UW2RWXUoE/b2G9FuvYzkiCy23mQlwEjI6BY7mENqqN6JviBF
 aqAC0NM+76PZXyGxsLHaBuC4RHsir/DX53tZhnPROdSi1AyP0vxK6obVccf12S32JE
 pVF+ZZPEgJ528e78GfY7DZ0pUyjmhx0pZgPP8c2sL7IZmFZow9UgRUEY4QxivFW8Au
 tIIov39gs3XOuj/RXNlK50k17gg72KfuigAmb3+wOfeWGroDIbxSs0ut9/ZG8FQE4U
 OaWw12vPjW1lt2ALIU96zXwNAZ+hF8V/g30PoJyNiapzDQuFRKXJ2Eav5khXK+TX3E
 nqFr5gMZhM+mg==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4RwhGF09C1z9s1x
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 18:02:44 +0200 (CEST)
Subject: Re: [PATCH 1/2] Allow specifying the boot device by its label instead
 of UUID
To: grub-devel@gnu.org
References: <20230927111335.650395-1-darkpenguin@posteo.de>
 <20230927111335.650395-2-darkpenguin@posteo.de>
 <CAEaD8JOAw06K_6q=My0QQ6a3pCpv9YiO3G_-CV_kT5ueoxgbEg@mail.gmail.com>
From: darkpenguin <darkpenguin@posteo.de>
Message-ID: <6cae2e19-6f0c-5717-f851-aaf74a8401fb@posteo.de>
Date: Wed, 27 Sep 2023 16:02:41 +0000
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOAw06K_6q=My0QQ6a3pCpv9YiO3G_-CV_kT5ueoxgbEg@mail.gmail.com>
Received-SPF: pass client-ip=185.67.36.65; envelope-from=darkpenguin@posteo.de;
 helo=mout01.posteo.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

VGhhdCdzIHdoYXQgSSdkIGxpa2UgdG8gZG8sIGJ1dCBJIGNvdWxkbid0IGZpZ3VyZSBvdXQgaG93
IHRvIG1ha2UgJ2dpdApmb3JtYXQtcGF0Y2ggLTInIG91dHB1dCBhIHNpbmdsZSBwYXRjaC4gSXQg
YWx3YXlzIG91dHB1dHMgb25lIHBhdGNoIHBlcgpjb21taXQuCgpJcyB0aGVyZSBhbiBvcHRpb24g
SSd2ZSBtaXNzZWQsIG9yIGlzIHRoZXJlIG5vIG90aGVyIHdheSB0aGFuIGNyZWF0aW5nIGEKdGhy
b3dhd2F5IHJlcG8gdG8gc3F1YXNoIHRoZSBjb21taXRzIGJlZm9yZSBzZW5kaW5nPwoKCk9uIDI3
LzA5LzIzIDE5OjUwLCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyB3cm90ZToKPiBQbGVh
c2UgZG9uJ3Qgc2VnbWVudCBwYXRjaGVzIGxpa2UgdGhpcyBzaG93aW5nIDIgc29sdXRpb25zLiBK
dXN0IGhhdmUKPiB0aGUgcGF0Y2ggZm9yIHRoZSBhZ3JlZWQgc29sdXRpb24gCj4gCj4gTGUgbWVy
LiAyNyBzZXB0LiAyMDIzLCAxMzoxNCwgZGFya3Blbmd1aW4gPGRhcmtwZW5ndWluQHBvc3Rlby5k
ZQo+IDxtYWlsdG86ZGFya3Blbmd1aW5AcG9zdGVvLmRlPj4gYSDDqWNyaXQgOgo+IAo+ICAgICAt
LS0KPiAgICAgIHV0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gPGh0dHA6Ly9ncnViLW1rY29uZmln
X2xpYi5pbj4gfCAxNAo+ICAgICArKysrKysrKysrKy0tLQo+ICAgICAgdXRpbC9ncnViLmQvMTBf
bGludXguaW4gPGh0dHA6Ly8xMF9saW51eC5pbj4gICB8ICAzICsrKwo+ICAgICAgMiBmaWxlcyBj
aGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+IAo+ICAgICBkaWZmIC0t
Z2l0IGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbiA8aHR0cDovL2dydWItbWtjb25maWdfbGli
LmluPgo+ICAgICBiL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gPGh0dHA6Ly9ncnViLW1rY29u
ZmlnX2xpYi5pbj4KPiAgICAgaW5kZXggMDg5NTMyODdjLi5iZDQzYmMwMWQgMTAwNjQ0Cj4gICAg
IC0tLSBhL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gPGh0dHA6Ly9ncnViLW1rY29uZmlnX2xp
Yi5pbj4KPiAgICAgKysrIGIvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbiA8aHR0cDovL2dydWIt
bWtjb25maWdfbGliLmluPgo+ICAgICBAQCAtMTU4LDE0ICsxNTgsMjIgQEAgcHJlcGFyZV9ncnVi
X3RvX2FjY2Vzc19kZXZpY2UgKCkKPiAgICAgICAgZmkKPiAgICAgICAgaWYgWyAieCR7R1JVQl9E
SVNBQkxFX1VVSUR9IiAhPSAieHRydWUiIF0gJiYKPiAgICAgZnNfdXVpZD0iYCIke2dydWJfcHJv
YmV9IiAtLWRldmljZSAkQCAtLXRhcmdldD1mc191dWlkIDI+Cj4gICAgIC9kZXYvbnVsbGAiIDsg
dGhlbgo+ICAgICAgICAgIGhpbnRzPSJgIiR7Z3J1Yl9wcm9iZX0iIC0tZGV2aWNlICRAIC0tdGFy
Z2V0PWhpbnRzX3N0cmluZyAyPgo+ICAgICAvZGV2L251bGxgIiB8fCBoaW50cz0KPiAgICAgKwo+
ICAgICArICAgIGlmIFsgIngke0dSVUJfRElTQUJMRV9MSU5VWF9VVUlEfSIgPSAieExBQkVMIiBd
IFwKPiAgICAgKyAgICAgICAgJiYgWyAtYiAiL2Rldi9kaXNrL2J5LWxhYmVsLyQoYmxraWQgLWwg
LXQgVVVJRD0ke2ZzX3V1aWR9Cj4gICAgIC1zIExBQkVMIC1vIHZhbHVlKSIgXTsgdGhlbgo+ICAg
ICArICAgICAgZGV2aWNlPSItLWxhYmVsICQoYmxraWQgLWwgLXQgVVVJRD0ke2ZzX3V1aWR9IC1z
IExBQkVMIC1vIHZhbHVlKSIKPiAgICAgKyAgICBlbHNlCj4gICAgICsgICAgICBkZXZpY2U9Ii0t
ZnMtdXVpZCAke2ZzX3V1aWR9Igo+ICAgICArICAgIGZpCj4gICAgICsKPiAgICAgICAgICBpZiBb
ICJ4JGhpbnRzIiAhPSB4IF07IHRoZW4KPiAgICAgICAgICAgIGVjaG8gImlmIFsgeFwkZmVhdHVy
ZV9wbGF0Zm9ybV9zZWFyY2hfaGludCA9IHh5IF07IHRoZW4iCj4gICAgIC0gICAgICBlY2hvICIg
IHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAke2hpbnRzfQo+ICAgICAk
e2ZzX3V1aWR9Igo+ICAgICArICAgICAgZWNobyAiICBzZWFyY2ggLS1uby1mbG9wcHkgLS1zZXQ9
cm9vdCAke2hpbnRzfSAke2RldmljZX0iCj4gICAgICAgICAgICBlY2hvICJlbHNlIgo+ICAgICAt
ICAgICAgZWNobyAiICBzZWFyY2ggLS1uby1mbG9wcHkgLS1mcy11dWlkIC0tc2V0PXJvb3QgJHtm
c191dWlkfSIKPiAgICAgKyAgICAgIGVjaG8gIiAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tc2V0PXJv
b3QgJHtkZXZpY2V9Igo+ICAgICAgICAgICAgZWNobyAiZmkiCj4gICAgICAgICAgZWxzZQo+ICAg
ICAtICAgICAgZWNobyAic2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVpZCAtLXNldD1yb290ICR7
ZnNfdXVpZH0iCj4gICAgICsgICAgICBlY2hvICJzZWFyY2ggLS1uby1mbG9wcHkgLS1zZXQ9cm9v
dCAke2RldmljZX0iCj4gICAgICAgICAgZmkKPiAgICAgICAgZmkKPiAgICAgICAgSUZTPSIkb2xk
X2lmcyIKPiAgICAgZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIDxodHRwOi8v
MTBfbGludXguaW4+Cj4gICAgIGIvdXRpbC9ncnViLmQvMTBfbGludXguaW4gPGh0dHA6Ly8xMF9s
aW51eC5pbj4KPiAgICAgaW5kZXggY2MzOTNiZTdlLi5kMjlhMDA0ZTMgMTAwNjQ0Cj4gICAgIC0t
LSBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIDxodHRwOi8vMTBfbGludXguaW4+Cj4gICAgICsr
KyBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIDxodHRwOi8vMTBfbGludXguaW4+Cj4gICAgIEBA
IC02MSw2ICs2MSw5IEBAIGlmICggWyAieCR7R1JVQl9ERVZJQ0VfVVVJRH0iID0gIngiIF0gJiYg
Wwo+ICAgICAieCR7R1JVQl9ERVZJQ0VfUEFSVFVVSUR9IiA9ICJ4IiBdICkKPiAgICAgIGVsaWYg
WyAieCR7R1JVQl9ERVZJQ0VfVVVJRH0iID0gIngiIF0gXAo+ICAgICAgICAgIHx8IFsgIngke0dS
VUJfRElTQUJMRV9MSU5VWF9VVUlEfSIgPSAieHRydWUiIF07IHRoZW4KPiAgICAgICAgTElOVVhf
Uk9PVF9ERVZJQ0U9UEFSVFVVSUQ9JHtHUlVCX0RFVklDRV9QQVJUVVVJRH0KPiAgICAgK2VsaWYg
WyAieCR7R1JVQl9ESVNBQkxFX0xJTlVYX1VVSUR9IiA9ICJ4TEFCRUwiIF0gXAo+ICAgICArICAg
ICYmIFsgLWIgIi9kZXYvZGlzay9ieS1sYWJlbC8kKGJsa2lkIC1sIC10Cj4gICAgIFVVSUQ9JHtH
UlVCX0RFVklDRV9VVUlEfSAtcyBMQUJFTCAtbyB2YWx1ZSkiIF07IHRoZW4KPiAgICAgKyAgTElO
VVhfUk9PVF9ERVZJQ0U9TEFCRUw9IiQoYmxraWQgLWwgLXQgVVVJRD0ke0dSVUJfREVWSUNFX1VV
SUR9Cj4gICAgIC1zIExBQkVMIC1vIHZhbHVlKSIKPiAgICAgIGVsc2UKPiAgICAgICAgTElOVVhf
Uk9PVF9ERVZJQ0U9VVVJRD0ke0dSVUJfREVWSUNFX1VVSUR9Cj4gICAgICBmaQo+ICAgICAtLSAK
PiAgICAgMi4zMC4yCj4gCj4gCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251
Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
PiAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
