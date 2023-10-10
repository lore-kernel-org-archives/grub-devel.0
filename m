Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E3DCCD68E2
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 01:34:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qq1dA-0002At-2L; Mon, 09 Oct 2023 21:33:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qq1d8-0002AN-TZ
 for grub-devel@gnu.org; Mon, 09 Oct 2023 21:33:51 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qq1d6-0002XU-QT
 for grub-devel@gnu.org; Mon, 09 Oct 2023 21:33:50 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F3BC4DDFD67; Tue, 10 Oct 2023 04:32:30 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696901553;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-language:in-reply-to:references;
 bh=v4FO8I2LT/PfUU9P0wdf0TBUaFSd5/Yb4FdwduI/Wz4=;
 b=PgQQkQo+i8+v+E6QahNUkH3T7q25rmrTU/4aoAYGggRGY34mjgyX+NNRaCSMMttSlJSvja
 V5z7kJPWGZBQXcT3mBsXyNEpBpCZOcJAGX85a4T8tPUYCz1IZCEfeZtoyxkdJyVPj0iRHa
 2rQOSTyF4k4G3o8whV7MMWatQ2brToMLCMVwRcLPl4Ro9qGMkZPo1lzOp4db2iBE4o2MEu
 MSNTUbrm+XvFA57dcYkgFg32Hh3E5JoRImf++w5jre0jhpPkV9LMua84HScx2EC+0fAi2a
 8qhwLho4MhmxMUrcyOYKeocPk8HCudmj1bTJJ98DiV3ng6slUMEfmCDgG8VUbw==
Message-ID: <0b20df25-b520-8d41-c977-5af945fb4f64@valdikss.org.ru>
Date: Tue, 10 Oct 2023 04:32:28 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Subject: Re: [PATCH v2 2/2] disk: increase sector size up to 127 for LBA reads
Content-Language: en-US, ru-RU
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20231006171142.14846-1-iam@valdikss.org.ru>
 <20231006171142.14846-3-iam@valdikss.org.ru>
 <CAEaD8JNos1qJYkz5K_bDO+OPbfeLpfj==0e=fe3Xo4d8G=+AUw@mail.gmail.com>
In-Reply-To: <CAEaD8JNos1qJYkz5K_bDO+OPbfeLpfj==0e=fe3Xo4d8G=+AUw@mail.gmail.com>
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
Cc: ValdikSS <iam@valdikss.org.ru>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============0447901802191964876=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============0447901802191964876==
Content-Language: en-US, ru-RU
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------MLM5Z0BQgqJae6p8aVv7vhgm"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------MLM5Z0BQgqJae6p8aVv7vhgm
Content-Type: multipart/mixed; boundary="------------bi55qTc1FPnGWrtqBBTO2Yl3";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <0b20df25-b520-8d41-c977-5af945fb4f64@valdikss.org.ru>
Subject: Re: [PATCH v2 2/2] disk: increase sector size up to 127 for LBA reads
References: <20231006171142.14846-1-iam@valdikss.org.ru>
 <20231006171142.14846-3-iam@valdikss.org.ru>
 <CAEaD8JNos1qJYkz5K_bDO+OPbfeLpfj==0e=fe3Xo4d8G=+AUw@mail.gmail.com>
In-Reply-To: <CAEaD8JNos1qJYkz5K_bDO+OPbfeLpfj==0e=fe3Xo4d8G=+AUw@mail.gmail.com>

--------------bi55qTc1FPnGWrtqBBTO2Yl3
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDYuMTAuMjAyMyAyMzo1NCwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3Jv
dGU6DQo+IA0KPiANCj4gTGUgdmVuLiA2IG9jdC4gMjAyMywgMTk6MTMsIFZhbGRpa1NTIHZp
YSBHcnViLWRldmVsIDxncnViLWRldmVsQGdudS5vcmcgDQo+IDxtYWlsdG86Z3J1Yi1kZXZl
bEBnbnUub3JnPj4gYSDDqWNyaXTCoDoNCj4gDQo+ICAgICBJbmNyZWFzZSB0aGUgdmFsdWUg
ZnJvbSA2MyB0byBzcGVlZCB1cCByZWFkaW5nIHByb2Nlc3MuDQo+IA0KPiAgICAgVGhpcyBj
b21taXQgaW5jcmVhc2VzIHR3byBsaW1pdHM6IHRoZSBsb3ctbGV2ZWwgaW50IDEzaCByZWFk
aW5nIGNvZGUNCj4gICAgIGFuZCBhIGhpZ2gtbGV2ZWwgcmVhZGluZyBjb2RlIHdpdGggZGlz
ayBjYWNoZS4NCj4gDQo+IA0KPiBUaGVzZSBhcmUgMiBpbmRlcGVuZGVudCBjaGFuZ2VzIGFu
ZCBuZWVkIHRvIGJlIGRpc2N1c3NlZCBzZXBhcmF0ZWx5Lg0KPiBFLmcuIGl0IGhhcyBhbiB1
bmludGVudGlvbmFsIGVmZmVjdCBvZiBkb3VibGluZyB0aGUgY2FjaGUgc2l6ZS4gSSB3b25k
ZXIgDQo+IGlmIHRoaXMgYWxvbmUgbWlnaHQgZXhwbGFpbiB5b3VyIHNwZWVkLXVwLg0KDQpJ
dCBpcyBub3QuIFRoYXQgd2FzIHByb2JhYmx5IHRoZSBmaXJzdCB0aGluZyBJIGhhdmUgdHJp
ZWQsIGFzIEkgZm91bmQgDQpzb21ld2hhdCBzaW1pbGFyIGlzc3VlcyB3aXRoIFVFRkkgbG9h
ZGluZyBmcm9tIDIwMTIgd2hpY2ggd2VyZSBzb2x2ZWQgYnkgDQppbmNyZWFzZWQgY2FjaGU6
DQpodHRwczovL2J1Z3MubGF1bmNocGFkLm5ldC91YnVudHUvK3NvdXJjZS9ncnViMi8rYnVn
Lzk0NDM0Nw0KDQo+IFRoZSBwZXJmb3JtYW5jZSBwcm9ibGVtIGFwcGVhcnMgdG8gYmUgZHVl
IHRvIG92ZXJoZWFkIG9mIHRoZSBpbmRpdmlkdWFsIGRpc2sgcmVhZCBjYWxscy4uLg0KPiAN
Cj4gZ3J1YjIncyBkaXNrIEkvTyBsYXllciBidWZmZXJzIDggZGlzayBzZWN0b3JzIHBlciBy
ZWFkLCBoYXJkLWNvZGVkIGluIGluY2x1ZGUvZ3J1Yi9kaXNrLmggYXMgR1JVQl9ESVNLX0NB
Q0hFX1NJWkUuDQo+IA0KPiBJbmNyZWFzaW5nIEdSVUJfRElTS19DQUNIRV9TSVpFIHRvIDEw
MjQgKHBhdGNoIGF0dGFjaGVkKSBkcmFtYXRpY2FsbHkgaW1wcm92ZXMgdGhlIGxvYWQgcGVy
Zm9ybWFuY2UgZm9yIG15IEludGVsIFR1bm5lbCBNb3VudGFpbiBzeXN0ZW0gYm9vdGluZyB3
aXRoIFVFRkk6IHRvdGFsIGxvYWQgdGltZSBmb3IgbGludXggYW5kIGluaXRyZCBpcyByZWR1
Y2VkIGZyb20gYWJvdXQgNTMgc2Vjb25kcyB0byBhYm91dCAxIHNlY29uZC4NCg0KQnV0IHRo
YXQgaXMgbm90IHRoZSByZWFzb24gZm9yIG15IGlzc3VlLg0KDQpQLlMuIFZsYWRpbWlyLCBw
bGVhc2Ugc2VuZCBlbWFpbHMgdG8gbWUgd2l0aCBteSBlbWFpbCBhZGRyZXNzIGluIFRvL0ND
LCANCkknbSBub3Qgc3Vic2NyaWJlZCB0byBldmVyeSBtZXNzYWdlIGluIHRoZSBtYWlsIGxp
c3QuDQoNCg==

--------------bi55qTc1FPnGWrtqBBTO2Yl3--

--------------MLM5Z0BQgqJae6p8aVv7vhgm
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmUkqawFAwAAAAAACgkQXNcgLu+I93Kp
VhAAhCPi9g/Wetf/7dqPqD4bxS3Uf456o8hnH4T1R5ZUw0/C3BEULFb0iNhu3joxFn+rB6O/IuIR
dSrPtpbi8zjAxl6KNOGdZm7WHm5ktt3g2DPy+6IwkOO6vtycnZYXFP3+pFS7bPK6yCUQLNZNeQdS
2WJNmw1C7Q8eQaeFVYdrjoelZ34wFIr0TMuiSQaHeAfQl5pwjFePEVNEghMqTdMNK9ENpxo+Js9O
7IDMrUv+le8c9AGM12BT0jyiRVdfkcagNWUpDc9JBqfkuOWRtiWbB+squZcRdSmY/hh/IdkwqsPX
iSxmEdTe9ruJKBZ36BwzjTBDLC7rRtE4uHhbSyeYroWchiE4x6bz8hToLqgYy4yq0YLuh5HDGYkl
f5al0zNuObt0L4GwxeKoe2tyXlxrfi+rAKhJwicISDbwFvblXKeuePRxlsx1f0zcuME+VvBenVI5
0UcB6gqI05Ds2TuAZby7zmnz/Vg/Y4s4AGo7VG96xTHNQQr0bu1KFjEcmHiBibIioAHMQdO55LPO
Dc6MAlljjTL6XeAkpDLAXuosKb3mjpdvkI4S/uIVdHXjJO62N4lcLlEHbtnb2UINRWCRh/lJ0HKW
C8k2+sBUC0ZVfVlOAIPOmS6WYmtp4JmuX34VjqxfPt1NOxf2JrLNu3UHH3HFJpb1Nv2ZB5y+35K9
hLs=
=Y+t8
-----END PGP SIGNATURE-----

--------------MLM5Z0BQgqJae6p8aVv7vhgm--


--===============0447901802191964876==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0447901802191964876==--

