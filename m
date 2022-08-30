Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oT9Oj-0004eO-2j
	for mharc-grub-devel@gnu.org; Tue, 30 Aug 2022 18:07:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54892)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philm@manjaro.org>) id 1oT9Oh-0004c0-Ka
 for grub-devel@gnu.org; Tue, 30 Aug 2022 18:07:51 -0400
Received: from mail.manjaro.org ([116.203.91.91]:50740)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philm@manjaro.org>) id 1oT9Of-0004U2-0n
 for grub-devel@gnu.org; Tue, 30 Aug 2022 18:07:51 -0400
Message-ID: <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=manjaro.org; s=2021;
 t=1661897256;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=PunLXz3+MOzxqZeBC6phZey+2hgRIatErqYcP9ibHa4=;
 b=HcTzN5OtiYkk6wd87AhpTqG1cgd/HjLFGw+9IZSKFb14w97Jrpivb6loJ7Qdd1VsUzJWqf
 jIzQjYvMkQiWA02Y1WeqGzlNFGbu+noMHkP3gqGc1+CgMdCskHREH7igXnb9GphptlZwRK
 U6uoK5li1okIUnCJfwtBdo2fkp91d2uoZ4FoNcRii2Rgsf2LDAp1xY6jNWVmI19jRmKAmY
 Weu9Wzog2qfeqjr1nRWa1idiFzSOUeED47+vpEdOzGloJehW6qxQJ4o5jjKojknMgaiENU
 bfXmEn0Dl5VhcMTmQ/fJsXw6RPv3Z71SurNPA+qAIbMXoIvRo+Ca6iGjAzDNng==
Date: Wed, 31 Aug 2022 00:07:33 +0200
MIME-Version: 1.0
To: Javier Martinez Canillas <javierm@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>,
 Robbie Harwood <rharwood@redhat.com>
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
 <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>
Content-Language: en-US
From: =?UTF-8?Q?Philip_M=c3=bcller?= <philm@manjaro.org>
Organization: Manjaro Community
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
In-Reply-To: <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------y7F5bvKQ9rLVovLuhSJ10t1k"
Authentication-Results: ORIGINATING;
 auth=pass smtp.auth=philm@manjaro.org smtp.mailfrom=philm@manjaro.org
Received-SPF: pass client-ip=116.203.91.91; envelope-from=philm@manjaro.org;
 helo=mail.manjaro.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 30 Aug 2022 22:07:51 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------y7F5bvKQ9rLVovLuhSJ10t1k
Content-Type: multipart/mixed; boundary="------------UYTEjjxQuWvOeLvqCqZtJki1";
 protected-headers="v1"
From: =?UTF-8?Q?Philip_M=c3=bcller?= <philm@manjaro.org>
To: Javier Martinez Canillas <javierm@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>,
 Robbie Harwood <rharwood@redhat.com>
Message-ID: <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
 <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>
In-Reply-To: <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>

--------------UYTEjjxQuWvOeLvqCqZtJki1
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMzAuMDguMjIgMjM6MzQsIEphdmllciBNYXJ0aW5leiBDYW5pbGxhcyB3cm90ZToNCj4+
IFlvdSBjb3VsZCBhZGQgYSBmZWF0dXJlIGZsYWcsIHdoaWNoIGNhdXNlcyBncnViLWNvcmUg
dG8gc2V0IGFuDQo+PiBlbnZpcm9ubWVudCB2YXJpYWJsZSB3aGVuIGEgbmV3IGZlYXR1cmUg
aXMgc3VwcG9ydGVkLiBTZWUgdGhlIGZlYXR1cmVzDQo+PiBhcnJheSBpbiBncnViLWNvcmUv
bm9ybWFsL21haW4uYy4NCj4+DQo+PiBZb3Ugd291bGQgdGhlbiBjaGVjayBmb3IgdGhpcyBm
ZWF0dXJlIGZsYWcgaW4gdGhlIGdydWIuZCBzbmlwcGV0DQo+PiBiZWZvcmUgY2FsbGluZyBm
d3NldHVwIC0taXMtc3VwcG9ydGVkLg0KPj4NCj4gUGxlYXNlIGRvbid0LiBBcyBtZW50aW9u
ZWQsIEkgdGhpbmsgd2Ugc2hvdWxkIGFpbSB0byBzaW1wbGlmeSB0aGUgZ3J1Yi5jZmcNCj4g
aW5zdGVhZCBvZiBtYWtpbmcgaXQgbW9yZSBjb21wbGljYXRlZC4NCg0KV2VsbCBJIHRoaW5r
IGl0IHdvdWxkIGJlIHRoZSBiZXN0IGFwcHJvYWNoIHRvIGFkZCBiYWNrd2FyZCBjb21wYXRp
YmlsaXR5IA0KYXMgbW9zdCB1c2VycyBkb24ndCBldmVuIGtub3cgb24gaG93IHRvIGluc3Rh
bGwgZ3J1YiB2aWEgZ3J1Yi1pbnN0YWxsLiANClRoYXQgaXMgZG9uZSB2aWEgdGhlIGdyYXBo
aWNhbCBpbnN0YWxsZXIgQ2FsYW1hcmVzIG9uIG1vc3QgQXJjaC1iYXNlZCANCkRpc3RyaWJ1
dGlvbnMuIFVwZGF0aW5nIHRoZSBncnViIG1lbnUgaXMgY29tbW9uIGlmIHlvdSBpbnN0YWxs
IG11bHRpcGxlIA0Ka2VybmVscyBvciB1c2Ugc25hcHNob3RzIHZpYSBCVFJGUy4NCg0KU2lt
cGx5IGNhbGxpbmcgJ2Z3c2V0dXAnIGlzIGEgYmlnIE5PLU5PIHRvIG1lIGFuZCBvdGhlcnMu
IFRoZSBvbGQgDQp2ZXJzaW9uIHJ1bnMgaW50byB0aGUgRUZJIGZpcndhcmUgb3Igc2ltcGx5
IHR1cm4gb2ZmIHRoZSBQQyBkdXJpbmcgYm9vdCwgDQp3aGljaCBjcmVhdGVzIGJvb3QgbG9v
cHMgZm9yIHNvbWUgb3IgdW5ib290YWJsZSBzeXN0ZW1zLg0KDQpJIGNoZWNrZWQgb24gbXkg
ZW5kIHdpdGggYW4gb2xkZXIgZ3J1YiBpbiAvYm9vdCBhbmQgdGhlIHVwZGF0ZWQgbWVudS5j
ZmcgDQpzY3JpcHQuIE9ubHkgd2hlbiByZW1vdmluZyB0aGUgc25pcHBldCBvZiAzMF91ZWZp
LWZpcm13YXJlIHRoZSBzeXN0ZW0gaXMgDQpib290YWJsZSBhZ2Fpbi4NCg0KQWxzbyBzb2Np
YWwgbWVkaWEgaXMgc2xvd2x5IHBpY2tpbmcgdXAgdGhhdCBpc3N1ZToNCmh0dHBzOi8vd3d3
LnlvdXR1YmUuY29tL3dhdGNoP3Y9Yl9LSHRLMmI1Y0ENCg0KLS0gDQpCZXN0LCBQaGlsaXAN
Cg0K

--------------UYTEjjxQuWvOeLvqCqZtJki1--

--------------y7F5bvKQ9rLVovLuhSJ10t1k
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEE5M3+UKLahdWMioxwyqallhHH8H4FAmMOiiUFAwAAAAAACgkQyqallhHH8H7c
Bgf+KA8yIuzQVjNX5Lw1dAgTX0nhlRSQyruLQotC3NDvnnBoYjS/SCLTp/aX6K7QiXlxDVxUIrAj
EdebREzLKsR7bPOcKiif3EobYd6pWQQjSc0OiRvcxCGC+4vm9wXRZUsufqd8PpdyLRwCUtClXaI7
/aXaC8x+RKtEBpPA3IxUrKZ7gqjV+1WdPm4X93B2kxmpmcnS5hcAs7KkGoM5FDbhd1gJiHE5hPQz
5//rylzZ16WG27s6ww71IZpOmoQCXVx5cQvwnJmpIgeK3w950sjnJNXkgQ1FZdnZIH5a5IFJ+xTk
55RUQz06fujEtrEOWl2BqfsdV7bp/wWxXUF06YpGnQ==
=sPmi
-----END PGP SIGNATURE-----

--------------y7F5bvKQ9rLVovLuhSJ10t1k--

