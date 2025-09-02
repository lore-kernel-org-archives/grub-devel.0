Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 93CADCA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 13:05:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utQgb-0003Jl-MV; Tue, 02 Sep 2025 09:04:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1utPgL-0007u5-FJ
 for grub-devel@gnu.org; Tue, 02 Sep 2025 08:00:13 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1utPgG-0003yi-VI
 for grub-devel@gnu.org; Tue, 02 Sep 2025 08:00:12 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1756814397;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=elspRi2gHV7eOyBR97im6gvXD0forgqRvb+bwrkFhVI=;
 b=ZveKhqsd3v9Rey5g1WioiediS/IctqI+8nkEQCUA/g9fsHJk1LB35TeEGjqXnQbIdHHLRV
 PI6OF1JHh6sVHr2Ah0EQb+aLGS8iGRseUKA2TvsAWqrMdEsXAdU/+xVnk4Bs+qgr0Rf+0p
 jgX3Zfip67NPZ69nOY2bs52wABe37ac=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-532-Iu3W2tY0P_eoMMjvWZxmWQ-1; Tue, 02 Sep 2025 07:59:56 -0400
X-MC-Unique: Iu3W2tY0P_eoMMjvWZxmWQ-1
X-Mimecast-MFC-AGG-ID: Iu3W2tY0P_eoMMjvWZxmWQ_1756814395
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-3cceb92ea73so3083686f8f.0
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 04:59:56 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756814395; x=1757419195;
 h=in-reply-to:autocrypt:from:content-language:references:cc:to
 :subject:user-agent:mime-version:date:message-id:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=elspRi2gHV7eOyBR97im6gvXD0forgqRvb+bwrkFhVI=;
 b=nmBNSyp46FpjVIXCXEx5BgeBQpDTQ2QlT6TmiJWAq1klPw1w6zrFSpOuXItdOJPkHm
 4Qdu5vcNUxJEKpxO8LOk+f9P9bDLh2c55+WW0kwKk5CRZgLeC3v8WDGL75yfnMA+gHRM
 +VPsAX+jnUuht0TvQwpHJ3GzrHgdSvTu6K0Y+9bS3UACr4ceEFS7SGrazJSArYgZl8OL
 tvb+zQvS1RSK3V3QxFoCCOSwHO7zd15WlUrTGaogvqVHfimpoOsPvYHPjUm+aLwfkSa0
 tH1UhpX9TIsKP/MqrqSBm3sM+PtvisYGBp3OU7mplELMw4d0JhEFChMLHY6+gDwc00NM
 Y7kg==
X-Gm-Message-State: AOJu0YylDNgj69vsxnYDtpjNGGTHMg4L6EAczEOK6Bqns4yyW6pdjCPj
 dBme35gRDDN5pJwwb59VhE52Xr22raZJg2XK2FXv6fcDgMIapTdPPPYIHfTiUkjpP4+aSbgHHHM
 V72Vs/zVyqqWTF+rEeBxhktjp0o3VPicLrqMR2g5ZNBbhUEzLJGjhi794VEQAQ8IkNmia+imE7/
 TfCMJzjDwBWFM21D0CleOYSQ68n8I62z4lsIRE
X-Gm-Gg: ASbGncscyrxiGYtAX/l+w9NgfV5YEmOcRdkVMeq1LxPJ6qhLwCPJoK/oewYSOIVq9xG
 U/gC3cfcNZcMNMNBiPBdwmUAedavmcOb/mO83pReWU9f+o2MsjjUuDXavDle8/HacVYMhD/Mt0e
 WlH5YenK1kKRBZfMQvFBVIIjn+NCMP8xeplHZHqfp2lQQzj1f40KP69q+bGviCm9Vl1DS19cX48
 2vmOAKKRceMMWjcVeKkhmhXesT/5j6OlPfLE5/Ii7d0dw85AeQsu50v/SPA+ninJENRzcKYa33B
 l/jHNodMYEf8PPoEN4lJEjniWL50ht8oufEBJfOrNw==
X-Received: by 2002:a5d:5f93:0:b0:3da:37de:a38e with SMTP id
 ffacd0b85a97d-3da37dea6b0mr1545923f8f.54.1756814394783; 
 Tue, 02 Sep 2025 04:59:54 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGu7+XREjSR1CYDwXN4VTa3B+UsGXIlz9XcBiuW7ipFFBx3oaMKW3rNPnQrL9YDjASejpnHZg==
X-Received: by 2002:a5d:5f93:0:b0:3da:37de:a38e with SMTP id
 ffacd0b85a97d-3da37dea6b0mr1545902f8f.54.1756814394200; 
 Tue, 02 Sep 2025 04:59:54 -0700 (PDT)
Received: from [192.168.1.112] ([87.89.125.1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3cf270fbc68sm19544775f8f.6.2025.09.02.04.59.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 02 Sep 2025 04:59:53 -0700 (PDT)
Message-ID: <8938dd2e-4b43-4286-a98e-c07aad89a2c6@redhat.com>
Date: Tue, 2 Sep 2025 13:59:52 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] lsefi: fixed memory leaks
To: grub-devel@gnu.org
References: <20250902115514.415430-2-rmetrich@redhat.com>
Content-Language: fr-FR
Autocrypt: addr=rmetrich@redhat.com; keydata=
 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 uVyW
In-Reply-To: <20250902115514.415430-2-rmetrich@redhat.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 02 Sep 2025 09:04:25 -0400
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
From: =?utf-8?q?Renaud_M=C3=A9trich_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>, dkiper@net-space.pl
Content-Type: multipart/mixed; boundary="===============6478868834538145045=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============6478868834538145045==
Content-Language: fr-FR
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ANrDV2stwqtY5B0a0O0glb0b"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ANrDV2stwqtY5B0a0O0glb0b
Content-Type: multipart/mixed; boundary="------------qaJI6vNsQ50CsduB253fUOK8";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl
Message-ID: <8938dd2e-4b43-4286-a98e-c07aad89a2c6@redhat.com>
Subject: Re: [PATCH v2] lsefi: fixed memory leaks
References: <20250902115514.415430-2-rmetrich@redhat.com>
In-Reply-To: <20250902115514.415430-2-rmetrich@redhat.com>

--------------qaJI6vNsQ50CsduB253fUOK8
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGVsbG8sDQoNCkknbSB2ZXJ5IHNvcnJ5IGZvciBoYXZpbmcgc3VibWl0dGVkIGEgYnJva2Vu
IHBhdGNoIGVhcmxpZXIsIEkgZGlkbid0IA0Kbm90aWNlIEkgaGFkIG5vdCBjb21taXR0ZWQg
dGhlIGVmaS5oIGZpbGUgd2hpY2ggaXMgbm93IGRlZmluaW5nIHRoZSANCnJlcXVpcmVkIGdy
dWJfZWZpX2ZyZWVfcG9vbCgpIGZ1bmN0aW9uLg0KDQpSZW5hdWQuDQoNCkxlIDkvMi8yNSDD
oCAxOjU1IFBNLCBSZW5hdWQgTcOpdHJpY2ggYSDDqWNyaXTCoDoNCj4gU2lnbmVkLW9mZi1i
eTogUmVuYXVkIE3DqXRyaWNoIDxybWV0cmljaEByZWRoYXQuY29tPg0KPiAtLS0NCj4gICBn
cnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgfCAgNCArKysrDQo+ICAgaW5jbHVkZS9n
cnViL2VmaS9lZmkuaCAgICAgICAgIHwgMjcgKysrKysrKysrKysrKysrKysrKysrKysrKysr
DQo+ICAgMiBmaWxlcyBjaGFuZ2VkLCAzMSBpbnNlcnRpb25zKCspDQo+DQo+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgYi9ncnViLWNvcmUvY29tbWFu
ZHMvZWZpL2xzZWZpLmMNCj4gaW5kZXggN2I4MzE2ZDQxLi5iZGEyNWEzYTkgMTAwNjQ0DQo+
IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYw0KPiArKysgYi9ncnViLWNv
cmUvY29tbWFuZHMvZWZpL2xzZWZpLmMNCj4gQEAgLTEyNyw4ICsxMjcsMTIgQEAgZ3J1Yl9j
bWRfbHNlZmkgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSks
DQo+ICAgCSAgICBncnViX3ByaW50ZiAoIiAgJXBHXG4iLCBwcm90b2NvbHNbal0pOw0KPiAg
IAl9DQo+ICAgDQo+ICsgICAgICBpZiAocHJvdG9jb2xzKQ0KPiArCWdydWJfZWZpX2ZyZWVf
cG9vbCAocHJvdG9jb2xzKTsNCj4gICAgICAgfQ0KPiAgIA0KPiArICBncnViX2ZyZWUgKGhh
bmRsZXMpOw0KPiArDQo+ICAgICByZXR1cm4gMDsNCj4gICB9DQo+ICAgDQo+IGRpZmYgLS1n
aXQgYS9pbmNsdWRlL2dydWIvZWZpL2VmaS5oIGIvaW5jbHVkZS9ncnViL2VmaS9lZmkuaA0K
PiBpbmRleCBiNGQyZjJkNDYuLjUzOGJkY2RhOCAxMDA2NDQNCj4gLS0tIGEvaW5jbHVkZS9n
cnViL2VmaS9lZmkuaA0KPiArKysgYi9pbmNsdWRlL2dydWIvZWZpL2VmaS5oDQo+IEBAIC03
MSw2ICs3MSw3IEBAIEVYUE9SVF9GVU5DKGdydWJfZWZpX2dldF9tZW1vcnlfbWFwKSAoZ3J1
Yl9lZmlfdWludG5fdCAqbWVtb3J5X21hcF9zaXplLA0KPiAgIAkJCQkgICAgICBncnViX2Vm
aV91aW50bl90ICpkZXNjcmlwdG9yX3NpemUsDQo+ICAgCQkJCSAgICAgIGdydWJfZWZpX3Vp
bnQzMl90ICpkZXNjcmlwdG9yX3ZlcnNpb24pOw0KPiAgIHZvaWQgZ3J1Yl9lZmlfbWVtb3J5
X2ZpbmkgKHZvaWQpOw0KPiArDQo+ICAgZ3J1Yl9lZmlfbG9hZGVkX2ltYWdlX3QgKkVYUE9S
VF9GVU5DKGdydWJfZWZpX2dldF9sb2FkZWRfaW1hZ2UpIChncnViX2VmaV9oYW5kbGVfdCBp
bWFnZV9oYW5kbGUpOw0KPiAgIHZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl9lZmlfcHJpbnRfZGV2
aWNlX3BhdGgpIChncnViX2VmaV9kZXZpY2VfcGF0aF90ICpkcCk7DQo+ICAgY2hhciAqRVhQ
T1JUX0ZVTkMoZ3J1Yl9lZmlfZ2V0X2ZpbGVuYW1lKSAoZ3J1Yl9lZmlfZGV2aWNlX3BhdGhf
dCAqZHApOw0KPiBAQCAtMTkzLDQgKzE5NCwzMCBAQCBzdHJ1Y3QgZ3J1Yl9uZXRfY2FyZDsN
Cj4gICBncnViX2VmaV9oYW5kbGVfdA0KPiAgIGdydWJfZWZpbmV0X2dldF9kZXZpY2VfaGFu
ZGxlIChzdHJ1Y3QgZ3J1Yl9uZXRfY2FyZCAqY2FyZCk7DQo+ICAgDQo+ICtzdGF0aWMgaW5s
aW5lIGdydWJfZWZpX3N0YXR1c190DQo+ICtfX2F0dHJpYnV0ZV9fKChfX3VudXNlZF9fKSkN
Cj4gK2dydWJfZWZpX2FsbG9jYXRlX3Bvb2wgKGdydWJfZWZpX21lbW9yeV90eXBlX3QgcG9v
bF90eXBlLA0KPiArCQkJZ3J1Yl9lZmlfdWludG5fdCBidWZmZXJfc2l6ZSwNCj4gKwkJCXZv
aWQgKipidWZmZXIpDQo+ICt7DQo+ICsgIGdydWJfZWZpX2Jvb3Rfc2VydmljZXNfdCAqYjsN
Cj4gKyAgZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVzOw0KPiArDQo+ICsgIGIgPSBncnViX2Vm
aV9zeXN0ZW1fdGFibGUtPmJvb3Rfc2VydmljZXM7DQo+ICsgIHN0YXR1cyA9IGItPmFsbG9j
YXRlX3Bvb2wocG9vbF90eXBlLCBidWZmZXJfc2l6ZSwgYnVmZmVyKTsNCj4gKyAgcmV0dXJu
IHN0YXR1czsNCj4gK30NCj4gKw0KPiArc3RhdGljIGlubGluZSBncnViX2VmaV9zdGF0dXNf
dA0KPiArX19hdHRyaWJ1dGVfXygoX191bnVzZWRfXykpDQo+ICtncnViX2VmaV9mcmVlX3Bv
b2wgKHZvaWQgKmJ1ZmZlcikNCj4gK3sNCj4gKyAgZ3J1Yl9lZmlfYm9vdF9zZXJ2aWNlc190
ICpiOw0KPiArICBncnViX2VmaV9zdGF0dXNfdCBzdGF0dXM7DQo+ICsNCj4gKyAgYiA9IGdy
dWJfZWZpX3N5c3RlbV90YWJsZS0+Ym9vdF9zZXJ2aWNlczsNCj4gKyAgc3RhdHVzID0gYi0+
ZnJlZV9wb29sKGJ1ZmZlcik7DQo+ICsgIHJldHVybiBzdGF0dXM7DQo+ICt9DQo+ICsNCj4g
ICAjZW5kaWYgLyogISBHUlVCX0VGSV9FRklfSEVBREVSICovDQo=

--------------qaJI6vNsQ50CsduB253fUOK8--

--------------ANrDV2stwqtY5B0a0O0glb0b
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAmi23DkFAwAAAAAACgkQXRKQlPtuQyYK
gw//Su+KO6zUC7zSoQnIpxg4UBTX6bws+y7wukazkZd2iR/sZNR4IJl8m1eOwokI47CPLqwIHNfk
TjQxvuctNan+2pc0FVY8Z+ULwCEbCWWY8ez5iv/5smXdTD/ffMnAgwlGPBhshCYxIKzyh5ldJcmG
bHMdDKIXYT/CmfpFl4H8kI9jU3108+kB0qP9Ru84scAs5G/uuItmUchyripuY/DDr4waAGh4HQ05
z+pRYBCgtgvvtOT7TkzTkiyX7ZRLTWb7tfIZrhL26E70IU1m43fQKu6SW2zjcXpQ044yudGw3p7m
9UEFVCR/bbjomR22tU2W4p06pdzQwHzj+fVPQxvYM12YJpt/NHfiRQsldMsJ2yPuYmNGHqi8NChv
kp/rWjlLsq9m/cGUfxEzZwir7ZjegPX9CxUrD5H0/ctcurqKrxu1Dm37SsJaWH8fOL08wddUxlHo
KnkFFgmQpWzuQIWWvtlX3FzX4cSei6yZJJqhQI1Nc1OFcECdYLjz/+B/87SO5jk3r6+E4FZCX5O9
Audt4iz0fxqXqk4r4KallxGTHJpZN4b5n9hMx1TNvz3g4tLpt3x5yTb4O52NlnW6OECuA1whUmv7
FrVOBcnZFpqExC2AYpE/EUeQyr24g+6y7hsPKmFe30GM3/CZNm1uKofQ2BQzLkCqG2dxhELN4obk
mXQ=
=Jgvs
-----END PGP SIGNATURE-----

--------------ANrDV2stwqtY5B0a0O0glb0b--



--===============6478868834538145045==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6478868834538145045==--


