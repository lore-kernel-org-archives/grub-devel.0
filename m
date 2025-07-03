Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0023C83F04
	for <grub-devel@archiver.kernel.org>; Thu,  3 Jul 2025 06:28:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXDQf-0006L1-J0; Thu, 03 Jul 2025 02:28:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bgoodwin423@yahoo.com>)
 id 1uXB37-0002pv-D1
 for grub-devel@gnu.org; Wed, 02 Jul 2025 23:55:50 -0400
Received: from sonic320-21.consmr.mail.ne1.yahoo.com ([66.163.191.83])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bgoodwin423@yahoo.com>)
 id 1uXB34-0000dL-Qv
 for grub-devel@gnu.org; Wed, 02 Jul 2025 23:55:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1751514940; bh=BgMARIbCJEY2tpyNfdx1Hkffadk8cbMhKRtKSqnfa5w=;
 h=Date:From:To:Subject:References:From:Subject:Reply-To;
 b=j09uwzxjVVXsZm+tGMry+Sof8oJhU2nPzPjVfBHsAPkZ2ADoO9zO2wPhnbr9BgUFqLHdA04pzvnLojFdpr+DwlfuQeZm/CiyhRPlVOa0tLuHWDnMuMRrfIgqxyw8rT4F20gqkZDZOlw/WzyiOx19EBYSGUMnnoQ37WWugJ/nXqoLa8qwHzPFErE67HzqkgN5+DzQ9tk6UoTXN8eOMFPNpQMEF6wmoDLB/Qs0nRpTHk5mt2Ao74pqTXuYRw7RyqUrn6OL6yKtgoGrrFF75K/QoJdPkNvcFq0NQHgYB7ZAyiq70jeMlh8VL3eHkJ7QE4d8/zpy5b4ZRkYzju3HHkla5w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1751514940; bh=AbLJhmAghKFmoFU90GC1YbjLNq8UVjfKmDppnAGkvqQ=;
 h=X-Sonic-MF:Date:From:To:Subject:From:Subject;
 b=sWEmo1IjyPyysiqwftDW0+YUS9y58hY8NWIRDzoH2Df3juYinPB4KmTDjnnv9VxGQgX1iE3MFYl8KNFQF93nLwm+606IJZjH+xAt5CP8qoF2kAf/uN5XVIHPyqE6dYihSy9K6qZBe3H5bIlLmHFI2Ka675dHL5IkDGYUICuSdCWudBUjqh5Cw/v7cHJEiybrbYu2RZfenxznppYrRizd7ClwZAuEQ2RJ00Sibxkhgv03qcRy8M5cNYRdNELMkqJv3fpIDTmu/ryXUgDmHFDXbZLohPOyk3VdGj5n6qAemWWTo9o9ZHQ4YLxXiwEHNJrfgEagJiUMTZozCScAhpL87g==
X-YMail-OSG: 9JDSTpQVM1l0zE2qFWG6iWqxPmy.hC.wudl8eKvyxBp6nKmf3_T57CageOJnvTi
 Hogx5jT3l54Nr0JLt7sveME2lCWDYucB80BQGSG9MiOgfEgNtnwPH4YKAD5mTszELNgOyjitjBAD
 ME5XDxTqzZmnmvH_5osKKzy09NUh_o3yCY_6MQMegiIMG6.lakEZkwzIXKYvUARdzXlMDQJ7K5zf
 Sp.CmKoavhCFarD8RXL6Mp0C5K0DMcVZPUOyGVtN67HCQAJyjPH8Ez8Ote4k9x8kI28KnRVXs.Mm
 Np5pV9zDtlwVAMwujJRJCmRouj0xq8f1cc2kivzFr4ZJ3XqcMxIIoWo0s.8HBuTf17kBP2Nfr1j7
 tT4AHQ5ej7vDDUt1y6Qqly1FmPBtKvXlHHuwPdAAbSCVxiD1WCMDDF4kNzpDEhcHyRDosJN_UnTj
 5INGUGh.koeCcBnG4g4VeZonIF7T0GY7fYVsKYuQTejKXQcQ8R7KRnyR2zfRBdc0XHd20dBjB0Fj
 _GaXdir_YKP9V9jhZdJfAJmJzn0o6CZ015wbDe8gm00k0SWABWmv9ds_4_7wpX8ujikxTh.pgqyN
 3feDum9FLSChxhfQgIIQBS7Rod37inWd5qR9zzw2LtgDm6tAQ2zaWlXGVwJ2G6KaeKpYw4iZHBCI
 GJ_z36Jl49MZjYUMisJBdmqouF0WLs15Z_ofshelko5ZOSjDUhgkROCG41zPlTQd5.QpwEmEhvNd
 nQ9pErjobhZ84TENrptg_KF9NpsqbWyPPuMEjkJEGJMIGUf7iV5k91h0TGjDynwjrP2zQLkwgL3d
 UHnQ1KiwN2vyd0o7rku4TBZbOh01LW23wJa1XGrbhjle_gFCpb7krXypoV93xDJs_cXLC5mXaQrb
 b2uWw4GWzxW4dNWaLjGdHjxCC5Dk6Ia9ZZ3w66tUM1l5cf0If8YFKSjq5UXqZs_MXVOljBiFfefP
 4VcqalZ9tATpF6CgcvGin_2xOUtlyGRYRkScwO6z85ObanchbaB5xFOhGWZDcNpq2DeR0QCwJIEp
 K0nGEKDnMV9fzCtnZp_kyQNtOzLyGSCbOGJHJ5rOpIQ0GB7ig3RcOkOtve51dlGfNyzjBO6R3d05
 AlhIv.isAP8vswS.k97CE4lHYjLwdv8Y42nTf.ZumflqvXUc_3JhH2mp0LF6.CUbGkKKOojpu94m
 DMKfArXcu8gvAcnFsWbAfevVrHSasrr7KHEfze4n3H7X_8MZwJJM4xrNbHumEpVz7oRGJKQG7o2l
 mFVM.lI2Ig548Xf7aXZOpYga8vmTjOTBEr4D55t05G2woBc9ZecqZoTIcioGUEMEYo5VKxYttHzG
 7OQXXYmXqzgwLbEcg4YPqPAyzqg5CU8220Ut0eLh8aLwAc0WBE1_AQLsnw8MagtEu4TsevG_pi9a
 GfAwyLUNX8_yfjLH1xIWXCErkW2dMxtuG98f61xAHBz8TJOP1SHqRF3cTnM1ATmkWYnbVcYbXpmN
 D6taNtn2j5qazKlZGJz8JHMwkZs0FEw5ebN1TEh0lqfWvLCPaeCkoKL_6tRv7DLajq_BwXW0UZAu
 iOEYDOIGhMYtYUa5VcZiX5u1j5G0EAuQIxsIOtxScELRp7BxxEAkiG2Mx9PCUiReEBpMeW2BbEeN
 bRT0S8R8KEgghxyBZo1xC1EAG75hF8Q0XtsMJk0VZDWam6RQLWAsGzhfzgu4J0bYx.zsdCfEoseB
 Hg5Ml4fIwTKTSnUK6KlqdEkDQuODfM_lkLSTRKVDPY4X6cW0_k.smMLRxlV8rIWbMnXASlGYkW_I
 c.mBbHgJzcEo3VgWBwoxfy7zzBHWMA0bQFXgJW01uBERz5GfLFd_Wwx7ncy2mj12Zk8BLBuyht1j
 Cio02j_O4UpARs2W47ddC29ZfCNSfgxQQqmDmdFc0t3GK0NEeK8rrpDZYUix18OJRBjr9McLhQmV
 uh_8ECXgYF.trelRMuTMMtMX3fMkvO2KlrR4YT.ei0HvLzswy5Os7RrooWVCnaGF9cJ2JsNxm8bZ
 .5vsdtKogFl2SY8vcqdYhR3XMzncWGoaTTJQkRZlXZQ9SJ.NLfvwNsGER57z4NpKvrDj7O.P_.9Z
 RXTGPP4DcG8PNqGNfg0xjGHbdMGuCgsOD5iK7Xv3vqfevLDCcrDhwvV6MLsMtQiRZO8oiyCV_s..
 HSOGUQmMMkxocUDdbjH1J3XNgRz4McBQhfAx2eTxVWno624rxzbgvINXtKEOv.ydQ0.oibmMCory
 D4d.JXUY3JjFke_Q5nLpfQru7KfeDrkbXv8Y4zDtnGXFEJKB66CGhFFs58RHnavu_rGBUHEkJjT0
 zPt.yTTZ2BQ--
X-Sonic-MF: <bgoodwin423@yahoo.com>
X-Sonic-ID: 2ac99f22-721e-4176-8859-43054c345249
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic320.consmr.mail.ne1.yahoo.com with HTTP; Thu, 3 Jul 2025 03:55:40 +0000
Date: Thu, 3 Jul 2025 03:55:08 +0000 (UTC)
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Message-ID: <1357026734.2146730.1751514908956@mail.yahoo.com>
Subject: Suggestion
MIME-Version: 1.0
Content-Type: multipart/mixed; 
 boundary="----=_Part_2146729_447929821.1751514908956"
References: <1357026734.2146730.1751514908956.ref@mail.yahoo.com>
X-Mailer: WebService/1.1.24076 YMailNorrin
Received-SPF: pass client-ip=66.163.191.83; envelope-from=bgoodwin423@yahoo.com;
 helo=sonic320-21.consmr.mail.ne1.yahoo.com
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.237, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Jul 2025 02:28:14 -0400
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
From: Brian Goodwin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Brian Goodwin <bgoodwin423@yahoo.com>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

------=_Part_2146729_447929821.1751514908956
Content-Type: multipart/alternative; 
	boundary="----=_Part_2146728_927083326.1751514908956"

------=_Part_2146728_927083326.1751514908956
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,
My name is Brian Goodwin. I've been using the GRUB bootloader for a long time and would like to make a suggestion.
Bootloaders for a lot of other systems have the ability to shut down/reboot the device by simply selecting an option within the menu. For example, the "Turn off this PC" button can be used to shut down the device in the modern boot menu for Windows.
Using a simple script, I created a shutdown and reboot menu option. It would be nice to have these, as it would provide an easy way to shut down/reboot the device if the user wishes to do so. I've attached a file with the scripts I wrote.
Respectfully,Brian Goodwin
------=_Part_2146728_927083326.1751514908956
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div class=3D"yahoo-style-wrap" style=3D"font-fami=
ly:Helvetica Neue, Helvetica, Arial, sans-serif;font-size:13px;"><div dir=
=3D"ltr" data-setdir=3D"false">Hi,</div><div dir=3D"ltr" data-setdir=3D"fal=
se"><br></div><div dir=3D"ltr" data-setdir=3D"false">My name is Brian Goodw=
in. I've been using the GRUB bootloader for a long time and would like to m=
ake a suggestion.</div><div dir=3D"ltr" data-setdir=3D"false"><br></div><di=
v dir=3D"ltr" data-setdir=3D"false">Bootloaders for a lot of other systems =
have the ability to shut down/reboot the device by simply selecting an opti=
on within the menu. For example, the "Turn off this PC" button can be used =
to shut down the device in the modern boot menu for Windows.</div><div dir=
=3D"ltr" data-setdir=3D"false"><br></div><div dir=3D"ltr" data-setdir=3D"fa=
lse">Using a simple script, I created a shutdown and reboot menu option. It=
 would be nice to have these, as it would provide an easy way to shut down/=
reboot the device if the user wishes to do so. I've attached a file with th=
e scripts I wrote.</div><div dir=3D"ltr" data-setdir=3D"false"><br></div><d=
iv dir=3D"ltr" data-setdir=3D"false">Respectfully,</div><div dir=3D"ltr" da=
ta-setdir=3D"false">Brian Goodwin</div></div></body></html>
------=_Part_2146728_927083326.1751514908956--

------=_Part_2146729_447929821.1751514908956
Content-Type: application/octet-stream
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="=?UTF-8?b?NDBfY3VzdG9t?="
Content-ID: <8ce92535-d734-0e91-43d2-e571ff308f2b@yahoo.com>

IyEvYmluL3NoCmV4ZWMgdGFpbCAtbiArMyAkMAojIFRoaXMgZmlsZSBwcm92aWRlcyBhbiBlYXN5
IHdheSB0byBhZGQgY3VzdG9tIG1lbnUgZW50cmllcy4gU2ltcGx5IHR5cGUgdGhlCiMgbWVudSBl
bnRyaWVzIHlvdSB3YW50IHRvIGFkZCBhZnRlciB0aGlzIGNvbW1lbnQuIEJlIGNhcmVmdWwgbm90
IHRvIGNoYW5nZQojIHRoZSAnZXhlYyB0YWlsJyBsaW5lIGFib3ZlLgoKIyBUaGlzIHNjcmlwdCBy
ZWJvb3RzIHRoZSBkZXZpY2UuCm1lbnVlbnRyeSAiUmVib290IiAtLXVucmVzdHJpY3RlZCB7CiAg
ICAgICAgY2xlYXIKICAgICAgICBlY2hvICJSZWJvb3RpbmcuLi4iCiAgICAgICAgcmVib290Cn0K
CiMgVGhpcyBzY3JpcHQgc2h1dHMgZG93biB0aGUgZGV2aWNlLgptZW51ZW50cnkgIlNodXRkb3du
IiAtLXVucmVzdHJpY3RlZCB7CiAgICAgICAgY2xlYXIKICAgICAgICBlY2hvICJTaHV0dGluZyBk
b3duLi4uIgogICAgICAgIGhhbHQKfQ==

------=_Part_2146729_447929821.1751514908956
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

------=_Part_2146729_447929821.1751514908956--

