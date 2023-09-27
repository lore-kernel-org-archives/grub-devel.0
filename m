Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3479E80A99
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 06:52:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlOOi-0002NO-Mp; Wed, 27 Sep 2023 02:51:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlOOg-0002NE-Rt
 for grub-devel@gnu.org; Wed, 27 Sep 2023 02:51:46 -0400
Received: from mout02.posteo.de ([185.67.36.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlOOe-0001Yk-PG
 for grub-devel@gnu.org; Wed, 27 Sep 2023 02:51:46 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id 926E6240103
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 08:51:42 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1695797502; bh=AIdwa52hhmQmebRqtaJxX9CZPqT10TIdB3QVLnSmQyA=;
 h=Subject:To:From:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=b7R1YOa1K4c4tT7TRaAa4dvMz2P5nUfgZawfMEdpxL9YSp+Fqio9RR3gbZmjPOW6O
 E2WkjKWcq0cgBVz0OcWxQJtZP6mgNN9+k+fL/Ruk16/ZyCKO90m9HIcHSr4Dxh/Ldz
 ibEJHjtvIVF6moljFAxB8MEFM0D8rlB5Q1vWnYt/hp71GOIGuxYkUVQ1pnygFIkkqc
 z9w5pSAsVWiqK3T646A1VY/ST+8Q9DgzxOxtLW9CjUlDTdplwf4ldERfuIRMDrM9w+
 jLM5NQYkNDyyiJx79UFnEID/oAw0S/WpIflho1meYefsTk9Bb47Agtx48rNX5dJeZV
 Zj5JaxsHNxLOQ==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4RwS2Q1ZLvz6tvx
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 08:51:42 +0200 (CEST)
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: grub-devel@gnu.org
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <CAEaD8JOmzNpjx_N6WRHQHgFMAQwB6Q4Ywh9jjHotq-SV-KL0aw@mail.gmail.com>
 <daa84538-80ef-e215-015d-e59bbcb963d2@posteo.de>
From: darkpenguin <darkpenguin@posteo.de>
Message-ID: <19c6c708-8330-2d8e-7c92-8c9426d1bab5@posteo.de>
Date: Wed, 27 Sep 2023 06:51:38 +0000
MIME-Version: 1.0
In-Reply-To: <daa84538-80ef-e215-015d-e59bbcb963d2@posteo.de>
Received-SPF: pass client-ip=185.67.36.66; envelope-from=darkpenguin@posteo.de;
 helo=mout02.posteo.de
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

SGVyZSBpcyBhbiB1cGRhdGVkIHBhdGNoIHRoYXQgdXNlcyBHUlVCX0VOQUJMRV9MSU5VWF9MQUJF
TD10cnVlIGluc3RlYWQuCgpTdXBwb3J0aW5nIHdoaXRlc3BhY2Ugb3Igb3RoZXIgc3ltYm9scyBp
biB0aGUgbGFiZWwgZG9lc24ndCBtYWtlIHNlbnNlCnVudGlsIHdlIGNhbiBmaWd1cmUgb3V0IGhv
dyB0byBwcm9wZXJseSBzcGVjaWZ5IHRoZW0gaW4gZ3J1Yi5jZmcgLSBzbwpmYXIsIG5vdGhpbmcg
SSd2ZSB0cmllZCB3b3JrcyAoZXNjYXBpbmcsIHF1b3RpbmcsICUyMCwgXHgyMCkuCgoKLS0tCmRp
ZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25maWcuaW4gYi91dGlsL2dydWItbWtjb25maWcuaW4K
aW5kZXggMzJjNDgwZGFlLi5mYjUwMDBkM2YgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta2NvbmZp
Zy5pbgorKysgYi91dGlsL2dydWItbWtjb25maWcuaW4KQEAgLTI0NCw2ICsyNDQsNyBAQCBleHBv
cnQgR1JVQl9ERUZBVUxUIFwKICAgR1JVQl9ESVNBQkxFX1VVSUQgXAogICBHUlVCX0RJU0FCTEVf
TElOVVhfVVVJRCBcCiAgIEdSVUJfRElTQUJMRV9MSU5VWF9QQVJUVVVJRCBcCisgIEdSVUJfRU5B
QkxFX0xJTlVYX0xBQkVMIFwKICAgR1JVQl9ESVNBQkxFX1JFQ09WRVJZIFwKICAgR1JVQl9WSURF
T19CQUNLRU5EIFwKICAgR1JVQl9HRlhNT0RFIFwKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2Nv
bmZpZ19saWIuaW4gYi91dGlsL2dydWItbWtjb25maWdfbGliLmluCmluZGV4IDA4OTUzMjg3Yy4u
ZGQ3MjZjNGIzIDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtjb25maWdfbGliLmluCisrKyBiL3V0
aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KQEAgLTE1OCwxNCArMTU4LDIyIEBAIHByZXBhcmVfZ3J1
Yl90b19hY2Nlc3NfZGV2aWNlICgpCiAgIGZpCiAgIGlmIFsgIngke0dSVUJfRElTQUJMRV9VVUlE
fSIgIT0gInh0cnVlIiBdICYmCmZzX3V1aWQ9ImAiJHtncnViX3Byb2JlfSIgLS1kZXZpY2UgJEAg
LS10YXJnZXQ9ZnNfdXVpZCAyPiAvZGV2L251bGxgIiA7IHRoZW4KICAgICBoaW50cz0iYCIke2dy
dWJfcHJvYmV9IiAtLWRldmljZSAkQCAtLXRhcmdldD1oaW50c19zdHJpbmcgMj4KL2Rldi9udWxs
YCIgfHwgaGludHM9CisKKyAgICBpZiBbICJ4JHtHUlVCX0VOQUJMRV9MSU5VWF9MQUJFTH0iID0g
Inh0cnVlIiBdIFwKKyAgICAgICAgJiYgWyAtYiAiL2Rldi9kaXNrL2J5LWxhYmVsLyQoYmxraWQg
LWwgLXQgVVVJRD0ke2ZzX3V1aWR9IC1zCkxBQkVMIC1vIHZhbHVlKSIgXTsgdGhlbgorICAgICAg
ZGV2aWNlPSItLWxhYmVsICQoYmxraWQgLWwgLXQgVVVJRD0ke2ZzX3V1aWR9IC1zIExBQkVMIC1v
IHZhbHVlKSIKKyAgICBlbHNlCisgICAgICBkZXZpY2U9Ii0tZnMtdXVpZCAke2ZzX3V1aWR9Igor
ICAgIGZpCisKICAgICBpZiBbICJ4JGhpbnRzIiAhPSB4IF07IHRoZW4KICAgICAgIGVjaG8gImlm
IFsgeFwkZmVhdHVyZV9wbGF0Zm9ybV9zZWFyY2hfaGludCA9IHh5IF07IHRoZW4iCi0gICAgICBl
Y2hvICIgIHNlYXJjaCAtLW5vLWZsb3BweSAtLWZzLXV1aWQgLS1zZXQ9cm9vdCAke2hpbnRzfSAk
e2ZzX3V1aWR9IgorICAgICAgZWNobyAiICBzZWFyY2ggLS1uby1mbG9wcHkgLS1zZXQ9cm9vdCAk
e2hpbnRzfSAke2RldmljZX0iCiAgICAgICBlY2hvICJlbHNlIgotICAgICAgZWNobyAiICBzZWFy
Y2ggLS1uby1mbG9wcHkgLS1mcy11dWlkIC0tc2V0PXJvb3QgJHtmc191dWlkfSIKKyAgICAgIGVj
aG8gIiAgc2VhcmNoIC0tbm8tZmxvcHB5IC0tc2V0PXJvb3QgJHtkZXZpY2V9IgogICAgICAgZWNo
byAiZmkiCiAgICAgZWxzZQotICAgICAgZWNobyAic2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVp
ZCAtLXNldD1yb290ICR7ZnNfdXVpZH0iCisgICAgICBlY2hvICJzZWFyY2ggLS1uby1mbG9wcHkg
LS1zZXQ9cm9vdCAke2RldmljZX0iCiAgICAgZmkKICAgZmkKICAgSUZTPSIkb2xkX2lmcyIKZGlm
ZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIGIvdXRpbC9ncnViLmQvMTBfbGludXgu
aW4KaW5kZXggY2MzOTNiZTdlLi4wNGI5NzNmZTcgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi5kLzEw
X2xpbnV4LmluCisrKyBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCkBAIC02MSw2ICs2MSw5IEBA
IGlmICggWyAieCR7R1JVQl9ERVZJQ0VfVVVJRH0iID0gIngiIF0gJiYgWwoieCR7R1JVQl9ERVZJ
Q0VfUEFSVFVVSUR9IiA9ICJ4IiBdICkKIGVsaWYgWyAieCR7R1JVQl9ERVZJQ0VfVVVJRH0iID0g
IngiIF0gXAogICAgIHx8IFsgIngke0dSVUJfRElTQUJMRV9MSU5VWF9VVUlEfSIgPSAieHRydWUi
IF07IHRoZW4KICAgTElOVVhfUk9PVF9ERVZJQ0U9UEFSVFVVSUQ9JHtHUlVCX0RFVklDRV9QQVJU
VVVJRH0KK2VsaWYgWyAieCR7R1JVQl9FTkFCTEVfTElOVVhfTEFCRUx9IiA9ICJ4dHJ1ZSIgXSBc
CisgICAgJiYgWyAtYiAiL2Rldi9kaXNrL2J5LWxhYmVsLyQoYmxraWQgLWwgLXQgVVVJRD0ke0dS
VUJfREVWSUNFX1VVSUR9Ci1zIExBQkVMIC1vIHZhbHVlKSIgXTsgdGhlbgorICBMSU5VWF9ST09U
X0RFVklDRT1MQUJFTD0iJChibGtpZCAtbCAtdCBVVUlEPSR7R1JVQl9ERVZJQ0VfVVVJRH0gLXMK
TEFCRUwgLW8gdmFsdWUpIgogZWxzZQogICBMSU5VWF9ST09UX0RFVklDRT1VVUlEPSR7R1JVQl9E
RVZJQ0VfVVVJRH0KIGZpCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
