Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8098BE82CAE
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 16:19:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlXFT-0000DX-Ow; Wed, 27 Sep 2023 12:18:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1qlXFR-0000CX-PH
 for grub-devel@gnu.org; Wed, 27 Sep 2023 12:18:49 -0400
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1qlXFP-0008SN-Fl
 for grub-devel@gnu.org; Wed, 27 Sep 2023 12:18:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.de; s=s31663417;
 t=1695831523; x=1696436323; i=xypron.glpk@gmx.de;
 bh=ID5qDOz9gnrtqSBJpLByZEvbRtqjOOTK+EB9Ztc4iDE=;
 h=X-UI-Sender-Class:Date:Subject:To:References:Cc:From:In-Reply-To;
 b=aQY9pa46zIrO7lehLdL28WXqdTDZ0gaQH9QnynXfEilGYC1y8sthL3S8ohmbamvLqLHnki98sNk
 98H7qPAegatokCgSzshqf1VXu/xgXq2MLddSJ/AFRIurir1RpJ/FKkFflaR9v2F5e6nz/hbXObBaW
 dY9qsasZFnNNjo+uNdTKmrPpqPG0B6kgjTwIEn80Skr+0TfoeF3RwkxbknmoRDtiK6KVN+PD8pqNf
 mWkV5O91Xq6Qt/Zutti9gdWc6r+Jj5lIgy/hXXlVBeqWzGlLMHOSIg+TAJNKzrqSSKlFREFhssIzd
 aAjzuXtmC6rjkuibRkFgPKeJoTpETRE91EmQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from [192.168.123.94] ([178.202.40.247]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MF3DW-1qsA151SFk-00FWSo; Wed, 27
 Sep 2023 18:18:43 +0200
Message-ID: <2dc8c8a0-c52a-4a1d-8112-a3a628df1df6@gmx.de>
Date: Wed, 27 Sep 2023 18:18:52 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] Allow specifying the boot device by its label instead
 of UUID
Content-Language: en-US
To: darkpenguin <darkpenguin@posteo.de>
References: <20230927111335.650395-1-darkpenguin@posteo.de>
 <20230927111335.650395-2-darkpenguin@posteo.de>
 <CAEaD8JOAw06K_6q=My0QQ6a3pCpv9YiO3G_-CV_kT5ueoxgbEg@mail.gmail.com>
 <6cae2e19-6f0c-5717-f851-aaf74a8401fb@posteo.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <6cae2e19-6f0c-5717-f851-aaf74a8401fb@posteo.de>
X-Provags-ID: V03:K1:PTqpcxT4tlLk6+n1dM5snjHYJOrJoCTBj2UIu362oExeiWhIJyz
 oC9+7aumEFdcayO/nYAdCb8UKYY1LLJ2avJ/S4xdZypoDqVLkew4Q9gO2oEggWx2jp6firj
 h/pk14HEbv8dQbimeltzrDumdO9WPB9VSc9cqyf2brihwXLIme95SjLnrJiuP/51boWZ3PI
 IK2UXECfprgous6EzkQkQ==
UI-OutboundReport: notjunk:1;M01:P0:AQItPt3GVzY=;BHl9dB3cTNhZKN1j9FFratxvvq/
 dnsn7GBv5xOU5odo2dgaR1jp80ad+LyvvUVzh05Z5cbERWw/zWGClbyJUml9x+tWLaE3o0gFz
 bGd4KH4DLms0tvbu++h4jWHjx4ZkbbMNEQ2GI7O6EHOYMpdGRHFIclMp/etesQ+CCTSsdqfzb
 ou7eHT6R8zRNIqfHm1I9QLAujAbB5iN4A3VQMrAIcfJ09oQIRG5WVw0G/70YJ66oxR3GpBC3Q
 a6/jn4kGegP5MLo4j1cCWauaxXyoe5esx088inQHig3iPMHKIf8kreEHvJ3ZmGMaBBFEnEEpw
 07hiQlBDwY9A0kVLhv31P7hccjZNfyFNmoX1sruoN+7DGWkpwcBRF2Zn6XdbCLQlGR/kiNZGP
 g6mYi+gO1kZhRef016P5xDZrauB/F92cT76KSdun2+HM4/bqdVJ8cw56ISd2mi77DaofezZRq
 rLlglVVjcIdVQ6HWJWDh0zoYW/yV/7B6uODvAS+eegXBCtIVNu3W60XV+XVvA8m7C2SRDICL1
 5QYmwlgjUQta3KUhr5Pc7PboRcx2hc3e3G5l1U/F3mW2VFFQ9mbfiZCeTdRHDmCDi0CGZjWdY
 Vtn3+ThUXs3+5wqFNvXy3BIUMX6FV/068W+yCRu3p1rXqQGOn5Hdv6IriYOMQ+AS4LA2u8bsi
 dfWqDwSyZMQI0LVkX+PmW9So9GBKSzsrYmeKMvJxUA+Do+93xCYUxM8qsMSbUDasgg66gLsxZ
 l/UBPuiSz3YqjVIPM/YOqKlgk5m9Uap1j3ORXiLBci2jcaTj9ys3pBR9sRxsPWalFu9rJND6j
 8G2gEuGuDxHyu6KPOje3LgY6NVoULx3oNIgybdb1YtbcHNeCFpDHAvReTmaj/Tl5beVP2LrEe
 HsTyGGBTW1bhN4XJ/kbpJT4K7olMi1YJPDXQA7tWOeeN/WrE9oo6Dy8AeE5IJVx4rIx8rpg0b
 FvLOKJXXt2NA1ZoHvzAZcb0zhg4=
Received-SPF: pass client-ip=212.227.15.15; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gOS8yNy8yMyAxODowMiwgZGFya3Blbmd1aW4gd3JvdGU6Cj4gVGhhdCdzIHdoYXQgSSdkIGxp
a2UgdG8gZG8sIGJ1dCBJIGNvdWxkbid0IGZpZ3VyZSBvdXQgaG93IHRvIG1ha2UgJ2dpdAo+IGZv
cm1hdC1wYXRjaCAtMicgb3V0cHV0IGEgc2luZ2xlIHBhdGNoLiBJdCBhbHdheXMgb3V0cHV0cyBv
bmUgcGF0Y2ggcGVyCj4gY29tbWl0Lgo+Cj4gSXMgdGhlcmUgYW4gb3B0aW9uIEkndmUgbWlzc2Vk
LCBvciBpcyB0aGVyZSBubyBvdGhlciB3YXkgdGhhbiBjcmVhdGluZyBhCj4gdGhyb3dhd2F5IHJl
cG8gdG8gc3F1YXNoIHRoZSBjb21taXRzIGJlZm9yZSBzZW5kaW5nPwoKVHJ5CgogICAgZ2l0IHJl
YmFzZSAtaSBIRUFEfjIKCk1hcmsgdGhlIHNlY29uZCBjb21taXQgYXMgZml4dXAgb3Igc3F1YXNo
LgoKQmVzdCByZWdhcmRzCgpIZWlucmljaAoKPgo+Cj4gT24gMjcvMDkvMjMgMTk6NTAsIFZsYWRp
bWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3RlOgo+PiBQbGVhc2UgZG9uJ3Qgc2VnbWVudCBw
YXRjaGVzIGxpa2UgdGhpcyBzaG93aW5nIDIgc29sdXRpb25zLiBKdXN0IGhhdmUKPj4gdGhlIHBh
dGNoIGZvciB0aGUgYWdyZWVkIHNvbHV0aW9uCj4+Cj4+IExlIG1lci4gMjcgc2VwdC4gMjAyMywg
MTM6MTQsIGRhcmtwZW5ndWluIDxkYXJrcGVuZ3VpbkBwb3N0ZW8uZGUKPj4gPG1haWx0bzpkYXJr
cGVuZ3VpbkBwb3N0ZW8uZGU+PiBhIMOpY3JpdCA6Cj4+Cj4+ICAgICAgLS0tCj4+ICAgICAgIHV0
aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gPGh0dHA6Ly9ncnViLW1rY29uZmlnX2xpYi5pbj4gfCAx
NAo+PiAgICAgICsrKysrKysrKysrLS0tCj4+ICAgICAgIHV0aWwvZ3J1Yi5kLzEwX2xpbnV4Lmlu
IDxodHRwOi8vMTBfbGludXguaW4+ICAgfCAgMyArKysKPj4gICAgICAgMiBmaWxlcyBjaGFuZ2Vk
LCAxNCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+Pgo+PiAgICAgIGRpZmYgLS1naXQg
YS91dGlsL2dydWItbWtjb25maWdfbGliLmluIDxodHRwOi8vZ3J1Yi1ta2NvbmZpZ19saWIuaW4+
Cj4+ICAgICAgYi91dGlsL2dydWItbWtjb25maWdfbGliLmluIDxodHRwOi8vZ3J1Yi1ta2NvbmZp
Z19saWIuaW4+Cj4+ICAgICAgaW5kZXggMDg5NTMyODdjLi5iZDQzYmMwMWQgMTAwNjQ0Cj4+ICAg
ICAgLS0tIGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbiA8aHR0cDovL2dydWItbWtjb25maWdf
bGliLmluPgo+PiAgICAgICsrKyBiL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gPGh0dHA6Ly9n
cnViLW1rY29uZmlnX2xpYi5pbj4KPj4gICAgICBAQCAtMTU4LDE0ICsxNTgsMjIgQEAgcHJlcGFy
ZV9ncnViX3RvX2FjY2Vzc19kZXZpY2UgKCkKPj4gICAgICAgICBmaQo+PiAgICAgICAgIGlmIFsg
Ingke0dSVUJfRElTQUJMRV9VVUlEfSIgIT0gInh0cnVlIiBdICYmCj4+ICAgICAgZnNfdXVpZD0i
YCIke2dydWJfcHJvYmV9IiAtLWRldmljZSAkQCAtLXRhcmdldD1mc191dWlkIDI+Cj4+ICAgICAg
L2Rldi9udWxsYCIgOyB0aGVuCj4+ICAgICAgICAgICBoaW50cz0iYCIke2dydWJfcHJvYmV9IiAt
LWRldmljZSAkQCAtLXRhcmdldD1oaW50c19zdHJpbmcgMj4KPj4gICAgICAvZGV2L251bGxgIiB8
fCBoaW50cz0KPj4gICAgICArCj4+ICAgICAgKyAgICBpZiBbICJ4JHtHUlVCX0RJU0FCTEVfTElO
VVhfVVVJRH0iID0gInhMQUJFTCIgXSBcCj4+ICAgICAgKyAgICAgICAgJiYgWyAtYiAiL2Rldi9k
aXNrL2J5LWxhYmVsLyQoYmxraWQgLWwgLXQgVVVJRD0ke2ZzX3V1aWR9Cj4+ICAgICAgLXMgTEFC
RUwgLW8gdmFsdWUpIiBdOyB0aGVuCj4+ICAgICAgKyAgICAgIGRldmljZT0iLS1sYWJlbCAkKGJs
a2lkIC1sIC10IFVVSUQ9JHtmc191dWlkfSAtcyBMQUJFTCAtbyB2YWx1ZSkiCj4+ICAgICAgKyAg
ICBlbHNlCj4+ICAgICAgKyAgICAgIGRldmljZT0iLS1mcy11dWlkICR7ZnNfdXVpZH0iCj4+ICAg
ICAgKyAgICBmaQo+PiAgICAgICsKPj4gICAgICAgICAgIGlmIFsgIngkaGludHMiICE9IHggXTsg
dGhlbgo+PiAgICAgICAgICAgICBlY2hvICJpZiBbIHhcJGZlYXR1cmVfcGxhdGZvcm1fc2VhcmNo
X2hpbnQgPSB4eSBdOyB0aGVuIgo+PiAgICAgIC0gICAgICBlY2hvICIgIHNlYXJjaCAtLW5vLWZs
b3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAke2hpbnRzfQo+PiAgICAgICR7ZnNfdXVpZH0iCj4+
ICAgICAgKyAgICAgIGVjaG8gIiAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tc2V0PXJvb3QgJHtoaW50
c30gJHtkZXZpY2V9Igo+PiAgICAgICAgICAgICBlY2hvICJlbHNlIgo+PiAgICAgIC0gICAgICBl
Y2hvICIgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAke2ZzX3V1aWR9
Igo+PiAgICAgICsgICAgICBlY2hvICIgIHNlYXJjaCAtLW5vLWZsb3BweSAtLXNldD1yb290ICR7
ZGV2aWNlfSIKPj4gICAgICAgICAgICAgZWNobyAiZmkiCj4+ICAgICAgICAgICBlbHNlCj4+ICAg
ICAgLSAgICAgIGVjaG8gInNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAk
e2ZzX3V1aWR9Igo+PiAgICAgICsgICAgICBlY2hvICJzZWFyY2ggLS1uby1mbG9wcHkgLS1zZXQ9
cm9vdCAke2RldmljZX0iCj4+ICAgICAgICAgICBmaQo+PiAgICAgICAgIGZpCj4+ICAgICAgICAg
SUZTPSIkb2xkX2lmcyIKPj4gICAgICBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMTBfbGludXgu
aW4gPGh0dHA6Ly8xMF9saW51eC5pbj4KPj4gICAgICBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4Lmlu
IDxodHRwOi8vMTBfbGludXguaW4+Cj4+ICAgICAgaW5kZXggY2MzOTNiZTdlLi5kMjlhMDA0ZTMg
MTAwNjQ0Cj4+ICAgICAgLS0tIGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4gPGh0dHA6Ly8xMF9s
aW51eC5pbj4KPj4gICAgICArKysgYi91dGlsL2dydWIuZC8xMF9saW51eC5pbiA8aHR0cDovLzEw
X2xpbnV4LmluPgo+PiAgICAgIEBAIC02MSw2ICs2MSw5IEBAIGlmICggWyAieCR7R1JVQl9ERVZJ
Q0VfVVVJRH0iID0gIngiIF0gJiYgWwo+PiAgICAgICJ4JHtHUlVCX0RFVklDRV9QQVJUVVVJRH0i
ID0gIngiIF0gKQo+PiAgICAgICBlbGlmIFsgIngke0dSVUJfREVWSUNFX1VVSUR9IiA9ICJ4IiBd
IFwKPj4gICAgICAgICAgIHx8IFsgIngke0dSVUJfRElTQUJMRV9MSU5VWF9VVUlEfSIgPSAieHRy
dWUiIF07IHRoZW4KPj4gICAgICAgICBMSU5VWF9ST09UX0RFVklDRT1QQVJUVVVJRD0ke0dSVUJf
REVWSUNFX1BBUlRVVUlEfQo+PiAgICAgICtlbGlmIFsgIngke0dSVUJfRElTQUJMRV9MSU5VWF9V
VUlEfSIgPSAieExBQkVMIiBdIFwKPj4gICAgICArICAgICYmIFsgLWIgIi9kZXYvZGlzay9ieS1s
YWJlbC8kKGJsa2lkIC1sIC10Cj4+ICAgICAgVVVJRD0ke0dSVUJfREVWSUNFX1VVSUR9IC1zIExB
QkVMIC1vIHZhbHVlKSIgXTsgdGhlbgo+PiAgICAgICsgIExJTlVYX1JPT1RfREVWSUNFPUxBQkVM
PSIkKGJsa2lkIC1sIC10IFVVSUQ9JHtHUlVCX0RFVklDRV9VVUlEfQo+PiAgICAgIC1zIExBQkVM
IC1vIHZhbHVlKSIKPj4gICAgICAgZWxzZQo+PiAgICAgICAgIExJTlVYX1JPT1RfREVWSUNFPVVV
SUQ9JHtHUlVCX0RFVklDRV9VVUlEfQo+PiAgICAgICBmaQo+PiAgICAgIC0tCj4+ICAgICAgMi4z
MC4yCj4+Cj4+Cj4+Cj4+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCj4+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+
PiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4+Cj4K
PiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
