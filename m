Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 512EFCD8CAE
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 18:30:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqHVP-00076s-Ub; Tue, 10 Oct 2023 14:30:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qqHVD-0006ig-Mz
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:30:50 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qqHV7-0002RW-Ja
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:30:41 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3521ADE397B; Tue, 10 Oct 2023 21:30:23 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696962634;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=U2tlT/qgaRe8STnt5Q1CcJNR7pJHgNWHhG0cWIbNdrg=;
 b=vLw7Q96xrKzHhQ7ITLRI/Hj5pK2ykkVV6VhZs3euvDFAF3irFrM/g8E+osxCmU242vkl/O
 zg7k41O6Dur3oyDP5NFmlq+tPQtaeDDpPBHYLnb/iv/98/qDjAu5GculzYt0UY3aBl53uH
 9iL9myHFoOQ0VG+f+CiYSOr0fsHoONmKDEGYxQtWvsOdda4/0MX0PDsfknde2mewdy4opo
 /PdNCNYY4tXVcCk1wUuzAscwMCr64Tz7XwqS2AaODNasK7fgXub0rn/fW0abALKh8yL+7R
 5uJLo4cQqzRySjV+YwLNvBVC+37ooWP+LagCInAx9s58igBwiVoTq1PGP0sz5Q==
Message-ID: <0342a435-3c1f-abf4-0da6-737e7e41aeb8@valdikss.org.ru>
Date: Tue, 10 Oct 2023 21:30:22 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH v2 0/2] disk: use maximum number of sectors for LBA
Content-Language: en-US, ru-RU
To: Daniel Kiper <dkiper@net-space.pl>, development@efficientek.com,
 phcoder@gmail.com
References: <20231006171142.14846-1-iam@valdikss.org.ru>
 <20231009150821.y2zubyp6w3nr5wzr@tomti.i.net-space.pl>
 <20231010113411.jefk2c2wvrlbz52o@tomti.i.net-space.pl>
In-Reply-To: <20231010113411.jefk2c2wvrlbz52o@tomti.i.net-space.pl>
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=185.177.150.13; envelope-from=iam@valdikss.org.ru;
 helo=mail.valdk.tel
X-Spam_score_int: -53
X-Spam_score: -5.4
X-Spam_bar: -----
X-Spam_report: (-5.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-3.339,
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
From: ValdikSS via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>, grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="===============8927920904702463861=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============8927920904702463861==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------pF201e9gSyPkvoPaT7dngb2g"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------pF201e9gSyPkvoPaT7dngb2g
Content-Type: multipart/mixed; boundary="------------Y5rvnd20YV72miOS9c1wl4Tw";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: Daniel Kiper <dkiper@net-space.pl>, development@efficientek.com,
 phcoder@gmail.com
Cc: grub-devel@gnu.org
Message-ID: <0342a435-3c1f-abf4-0da6-737e7e41aeb8@valdikss.org.ru>
Subject: Re: [PATCH v2 0/2] disk: use maximum number of sectors for LBA
References: <20231006171142.14846-1-iam@valdikss.org.ru>
 <20231009150821.y2zubyp6w3nr5wzr@tomti.i.net-space.pl>
 <20231010113411.jefk2c2wvrlbz52o@tomti.i.net-space.pl>
In-Reply-To: <20231010113411.jefk2c2wvrlbz52o@tomti.i.net-space.pl>

--------------Y5rvnd20YV72miOS9c1wl4Tw
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTAuMTAuMjAyMyAxNDozNCwgRGFuaWVsIEtpcGVyIHdyb3RlOg0KPiBWYWxkaWtTUywg
VmxhZGltaXIgYW5kIEkgYWdyZWVkIHdlIHdpbGwgdGFrZSBwYXRjaCAjMSBpbnRvIHRoZSBy
ZWxlYXNlLg0KPiBUaGUgcGF0Y2ggIzIgd2lsbCBiZSBtZXJnZWQgYWZ0ZXIgdGhlIHJlbGVh
c2UuIFRob3VnaCBwbGVhc2UgdXBkYXRlIGJvdGgNCj4gcGF0Y2hlcyBhbmQgcG9zdCB2MyBu
b3cuDQo+IA0KPiBUaGFuayB5b3UgZm9yIGRlYnVnZ2luZyBhbmQgZml4aW5nIHRoaXMgaXNz
dWUhDQo+IA0KPiBEYW5pZWwNCg0KRG9uZSwgY2hlY2sgdjMuDQo=

--------------Y5rvnd20YV72miOS9c1wl4Tw--

--------------pF201e9gSyPkvoPaT7dngb2g
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUlmD4FAwAAAAAACgkQXNcgLu+I93I5
sw/9ETzykgAz7g4+0vtcZVUPAjEJglecfVeDwYnEr3tDSpAI+ciAFIrg2a4u6iwqu9MzMl2Bwel5
b1hwtSlVRb8692wdlA3eJxNDEQHf+CIrgdZo1EuJcPoKGCv9eLAYJLriAz/riVO9eJziQ5eeR9j7
eGoN96q73vmkhTG1VuaWDNKn4jMkiey0Zx6StCSH1QOg5uWKxL2fLlXL71wBZH0hvT6DIwbprHx3
ZpLiXEyVMe52auhE6/5X6e3k4SmKjTGy13S5ZLY//wpUQsVZ/ijh9kkB2DGF02JT5zVoiXCQyhQR
Sxg1buKXOAtmLQPI76gBf0QWvopOUNT7JUzH/mjCOnFArrE5jIZfEyeGMwtObB7S5kvs1NOx5muv
78kfTt9WVNTzYRzyN0vv8SwFLcUHGsY3/6FqrhQa9wEgfW0fURwMBV58sVPZcYSGT0y2tvDAgDCx
SXUy4mnR7rRl3seawTNnUw/BgjO4vjqcbvDV4TaB0X2PRLCsvGyPom61plBHF9l0XjeIjWds6vwt
mG9DRGeTPgPInQoUSzzFj3Uk2tsPQQuVpm/w3p4KGkfEjxDNw2jH+8aq6TKhiDbRN1xoQ5V8Gcgb
w/DuJfaGCEf76CprM7EOJt3Y+ERDNzRkjz3mx4JUF1I2Urs+Dl/fjDa2ANfJSuYo8O++cfz+8XWM
c0g=
=kLR8
-----END PGP SIGNATURE-----

--------------pF201e9gSyPkvoPaT7dngb2g--


--===============8927920904702463861==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8927920904702463861==--

