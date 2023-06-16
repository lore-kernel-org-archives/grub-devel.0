Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qA6za-000482-S9
	for mharc-grub-devel@gnu.org; Fri, 16 Jun 2023 06:47:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <antiz@archlinux.org>)
 id 1qA6zZ-00047t-D3
 for grub-devel@gnu.org; Fri, 16 Jun 2023 06:47:45 -0400
Received: from mail.archlinux.org ([95.216.189.61])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <antiz@archlinux.org>)
 id 1qA6zX-0003qO-9l
 for grub-devel@gnu.org; Fri, 16 Jun 2023 06:47:45 -0400
Message-ID: <a80c10ba-9d4f-ec85-6ddb-6f0c52c6b6b5@archlinux.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-rsa; t=1686912459;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=WfyKwees7u6t1BMDkqC8zeHYS2stsMerhpfAjvUyxqI=;
 b=Q/JswxauWpdhF/Gb3pa4YRURRRSzckeOKZMjhLd87Ri0do25M0DirgTsG65Hqmu6Hm5S/b
 tk1ihv2I7IPtuzB3PN4OHG1YCnqRiFqFGRsG7xgVUJ22KCM0WfOJ8pkMHiOOve8Ml83zet
 YsLqEqO9mmEtqRcFKjxFtQFhsR5e6ze335+GOVqyOjZoL3utLTKN/td1bBoFzho7qkrTq+
 3Rxc3nkbH/9nDDRTA6P7mAHgFvE4s72mfqWgoUJKOKNvlHFgcq55BviHDc3CA/banvLRYI
 EVTPUOpj7Gu45nbNAI293y581N7DfP3ZwobS99zNUUk3rZtkHi3+wCgJ/CY0n3CFdrCZKc
 JtergMBjpCFeZFmdZxsyGhFYzhL8Ht+4/z7KSi6Cul2i237TwmoeQ+5LB5aOCd6Q0SnrVy
 v8K8lzG5AY121NtJh1nYPzXYZkFtnaCmcEGscvBE4enGKpnKruvsNwy309w3xUfc7+jABB
 knTOUq9AqHkKZ+X2YY/Dr4PIqZpsLCXqvlupIX5VvK8ZbtMHa7GcUhvq0611AMF4q8VM9D
 oDeCoHQYo2AKira2VqKc0FjfBWIDvjx1qa2P39zBcUhYliStjHz5g4L2CNKPqK62W9tWef
 0ZfGr0lqoIVktMlp3FLLmjHOtSGXnf8A6wG1PwuKewD3Q0CUDPjV4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=archlinux.org;
 s=dkim-ed25519; t=1686912459;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=WfyKwees7u6t1BMDkqC8zeHYS2stsMerhpfAjvUyxqI=;
 b=KGmM7z3y/LoRSHUwHQWLuPTT0ML6BIB49lTfsONvUs4vs1Bd+pSSRzddlYBFlcMD3snomk
 DCD/eGBaTiSLcTBQ==
Authentication-Results: mail.archlinux.org;
 auth=pass smtp.auth=antiz smtp.mailfrom=antiz@archlinux.org
Date: Fri, 16 Jun 2023 12:48:07 +0200
MIME-Version: 1.0
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
Content-Language: en-US, fr
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Christian Hesse <list@eworm.de>, Ard Biesheuvel <ardb@kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-4-ardb@kernel.org>
 <20230612191953.740546c8@leda.eworm.net>
 <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
 <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
 <ZInZnxU6+hoIXKzC@tomti.i.net-space.pl>
 <ZIsondJJsDD10q4I@tomti.i.net-space.pl>
 <20230615233640.3b707d76@leda.eworm.net>
 <e242772d-4e8b-3885-e74c-d7aebb5ee7ef@archlinux.org>
 <ZIw6+OlOsLww+Ivw@tomti.i.net-space.pl>
From: Robin Candau <antiz@archlinux.org>
Autocrypt: addr=antiz@archlinux.org; keydata=
 xsFNBGPRXZEBEADGfMANmAN/uCUdnzSThtfHJB84a4kmEt5f68BzohASR6++zyl43tZhyjM1
 BVNaqL2gG0nzulpEaMkeJmcojFXnzv4d8+ess9qWUELr9P3W38HP75Lf/59+zADznoKKFSr4
 pyKBHe2YquAdokwvQkFukhxAUBeXvD/LEZzHJvCg22rVyc1RSXRAasFYe9PmQhegDFjA5XVN
 1qNYt+/R5YZtlP8kDiNIiwzUzQr6Wti61yvqE7suu5GxssjrXHwtRJAdrho8Ai4hdjfqhICC
 MrppMUZLyNNhytJrDdUW9nes9YLPGWfEmMzu7gEMvnuM6//RGjEvWSSi209cAmWwNRS6f2x+
 uCrNU0EtRgrJE3NhZPUpDKc3LNYNr+6PhwcgoTYIKY8trNjG9ML5uX/rndQPBkycIm1e7/Fr
 IVYXD6LoZHXUxVB1T82Qpcm3mNQIdQVRe14vV/jb2Huol2EnS4bsolsLDr29ouBPyUPVkekj
 nlXWqRyAAeTB6RcKbwDNAhV3TK3kiBaUPKMBEa8nfghvYvnKXSLxtowKfU+vqaxGgIgg3ZqB
 Q4QtUPGyqwVQGMFjoEYj+fSCS7pUYm9GAN/mUOvizxuVQ30HEuNdmQaJmQWGAnTzMmeseEsm
 aIIxjxKGrMC/SSt1Sla8y9AAHHSo/mRQpod8HSihh0HqrWATQwARAQABzSJSb2JpbiBDYW5k
 YXUgPGFudGl6QGFyY2hsaW51eC5vcmc+wsGUBBMBCAA+FiEEJipY7GxR9+o5Wy4t/cMEC5Ks
 p0gFAmPRXZECGwMFCQWjmoAFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AACgkQ/cMEC5Ksp0jf
 og/8DfIKFW8aFFaKb9p5S892K4s6coQiO3vTuleYULPOVKpIJPha1AtTp8Ujiu7Yx/10lLlz
 c2/ELzbZL+VCRvBwSkpfA6qIj4JhjOI/SAC5nzFzQt0Pqeyrr04rEpt+WonxiYA59eTKBNUd
 WNP4W3KXXdROXA1HKIbv+ewLWkh9jilSOGeQ80HaxewfZqRe1G0OoxFERvDfyMqtZBWhN3yy
 Gwby7dVds6mZsn9jf+8t4axZSzhTkol9pRj2gDXh5d89VBdpLb8283U8lMKDqbikIXL+HBW1
 Xb+tKb9rY2Y0FbuFCNbyVxhzf0YB5Iz92s9yluqXID5tFvBJn7wER8ZewX2Fq4laJLJU+x1l
 BFvM3yJhRnnNwF12hNQU1Hn5hfz1L2OtW8tv/bZyLFnuiZJIFZbMr0arLC1qGP8HZZM0/gmN
 mFmvd714wrcBw+VjUHOti9FXzfozDdrygTxh55U0Gdg5dc+pgLqk6QS5dhwUHzOL+pFKDYUO
 Ee5HTU5MxuNCGGJ8dDJtqZ0UGM70FU/lLS0nGRiRxsJ20zKOP9M3eg55H8XQzYQ//OC6v38j
 AF3fiEFtKN3wSE34UZCaDSFenuV39kipfKIIuujw09TzVXQTEY3bf9JLg4rNv7kZy+TKfCv8
 1onppRvMc7raUVEPGKV3lvgoTOHU/EMhDh6QllTOwU0EY9FdkQEQAKhfIMLvg8u3L9+KISdJ
 GUHFl9yUarF7579dtv8pZKo1raz/SN5MkiEv2Yg3QLwqwVoBbI/qsjUIkF5JVOtx9GnWHqWG
 LSXVl64O56bkp55UpcDvJG8WXtKawkpaDkukzcgoWyM/OcpUyoIeJHtQ1uewt2mRzp9DcarV
 Mo+8RJKw6yDa5gBCNNW8/OwjIef+HqMqZ089xaphiOyRtlpcuPGCjpLu/zMFEWIOAAS/DXdI
 PzewaoJM7AXc6ceSoEHkpHYIHQyytef5HH/vi7R8BXonI9FPilvXogQ2V5IBu9jb4k8rRHHD
 DJk2RcaB30LPjM9gIOAvQUEWNetzgYuWiU8QrIj+NiJhn0HW5StRRlzcplpP8TcLsTs1oeeT
 YF/JnfDveVPeP1w6YEjkY9VuAfzKEpk0RaQMCBdlHMibakNgLsVzzSB9RTRL+E2+5mUWXK3A
 OodRax3khRUyv+ThsEGQh42SzPQy0x89HKgrDysQEWZjq8VLLTwOFhvAgPa52ojYLtBXcIUu
 4QUeRt3afsNnS3Vix9QUZjzyICpSEcamFt4uC1CzYfroAAzTrKFClW00WJ4WfEV6YjAM4aWa
 Tlp+r1ju2H88o1adVRFqzccJCuP7OyHsha4Y1xKrouukqFV5iYgmhpQYfosZj5aXaNINFItM
 xxTKmiIf+xvqQosvABEBAAHCwXwEGAEIACYWIQQmKljsbFH36jlbLi39wwQLkqynSAUCY9Fd
 kQIbDAUJBaOagAAKCRD9wwQLkqynSDueD/9dmpmoZmRvVe+L+C8lVkUaWdJN8qCKpF2kV7DV
 mslwhRBSLD5BXslIaUjKPFut3Smw9T8j3h9lY89a8KLPQRZqnhRJdfSq0EZxkpx/rToYIxPA
 pK3UUDoERtqmFVhXxy1Aee9xaU8j/OP5Ko3LriJY9eRhxET+pRoTLwRkQnKvW2NzjzCGAdyg
 5fPLfm59D4NCC0uFCDwCFtpXHUgVOc9owf33P6YiZJBUEwIDOpXGt7UlKF+fwRoUhJpHCYJ/
 igr/ctjip9NwiLraQ5DJGhi7VV1JkakJKTKdjnEuaDeWZgl2SiUUlzFDGITM2/+HW2RUENBL
 Vs8NBnRfODYIk7KH02Wb67vbsC2XyHG2gK+7cC0C/bBajvvoFVPvrnbf792BM5V3A//OFvDU
 /eKZjC6DlTxfRA8lLW6BieIFlV5c+iVJJcT4x6cOeD2ticOGkt0lAcGhGASp9jGnWqGF9jdB
 2PluFxMbl0DDiLqy22SphzrKLSdBUWAjoWPyAzDx9zBoEvyOEfQrkGFSfhFUzvd26MhNFPOP
 Kjre3i6ZNRDNxKl0SsEz1PvPsI9opRllIm+2kYf5afiqZKYsly4ydNl3WQ02IR7ZGDfVXM8z
 58YtYYnZBkcGLLafH0584y8+mOJpcDR7wqX2IUu14qcvoRT1Cb9/6ZS5s4ZSrdhY1YEifw==
In-Reply-To: <ZIw6+OlOsLww+Ivw@tomti.i.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------RfcqzcktcEBo2vTDBTn7OL9B"
Received-SPF: pass client-ip=95.216.189.61; envelope-from=antiz@archlinux.org;
 helo=mail.archlinux.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 16 Jun 2023 10:47:45 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------RfcqzcktcEBo2vTDBTn7OL9B
Content-Type: multipart/mixed; boundary="------------TYkZhMZzIoGQ054N0YWzNr1G";
 protected-headers="v1"
From: Robin Candau <antiz@archlinux.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Christian Hesse <list@eworm.de>, Ard Biesheuvel <ardb@kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
Message-ID: <a80c10ba-9d4f-ec85-6ddb-6f0c52c6b6b5@archlinux.org>
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-4-ardb@kernel.org>
 <20230612191953.740546c8@leda.eworm.net>
 <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
 <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
 <ZInZnxU6+hoIXKzC@tomti.i.net-space.pl>
 <ZIsondJJsDD10q4I@tomti.i.net-space.pl>
 <20230615233640.3b707d76@leda.eworm.net>
 <e242772d-4e8b-3885-e74c-d7aebb5ee7ef@archlinux.org>
 <ZIw6+OlOsLww+Ivw@tomti.i.net-space.pl>
In-Reply-To: <ZIw6+OlOsLww+Ivw@tomti.i.net-space.pl>

--------------TYkZhMZzIoGQ054N0YWzNr1G
Content-Type: multipart/mixed; boundary="------------46vzy5s5ayKfB5xAh0IuTK8N"

--------------46vzy5s5ayKfB5xAh0IuTK8N
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

TGUgMTYvMDYvMjAyMyDDoCAxMjozNSwgRGFuaWVsIEtpcGVyIGEgw6ljcml0wqA6DQo+IE9u
IEZyaSwgSnVuIDE2LCAyMDIzIGF0IDA5OjE1OjE5QU0gKzAyMDAsIFJvYmluIENhbmRhdSB3
cm90ZToNCj4+IExlIDE1LzA2LzIwMjMgw6AgMjM6MzYsIENocmlzdGlhbiBIZXNzZSBhIMOp
Y3JpdMKgOg0KPj4+IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+IG9u
IFRodSwgMjAyMy8wNi8xNSAxNzowNToNCj4+Pj4+IEl0IGxvb2tzIEkgd2FzIGFibGUgdG8g
cmVwcm9kdWNlIHRoaXMgcHJvYmxlbS4gSSB3aWxsIGJlIGNoZWNraW5nIHdoYXQNCj4+Pj4+
IGlzIGdvaW5nIG9uIGluIGZvbGxvd2luZyBkYXlzLi4uDQo+Pj4+IEhlcmUgWzFdIGlzIHRo
ZSBmaXguIFBsZWFzZSB0ZXN0Li4uDQo+Pj4gV29ya3MgZm9yIG1lLCB0aGFua3MhDQo+PiBX
b3JrcyBmb3IgbWUgYXMgd2VsbCwgdGhhbmtzIQ0KPiBDb29sISBUaGFua3MgZm9yIGRvaW5n
IHRlc3RzIQ0KPg0KPiBDaHJpc3RpYW4sIFJvYmluLCBtYXkgSSBhZGQgVGVzdGVkLWJ5IHRh
ZyBvbiB5b3VyIGJlaGFsZiB0byB0aGUgcGF0Y2g/DQo+DQo+IERhbmllbA0KDQpGaW5lIGJ5
IG1lIDspDQoNClRoYW5rcyBhZ2Fpbg0KDQotLSANClJlZ2FyZHMsDQpSb2JpbiBDYW5kYXUg
LyBBbnRpeg0KDQo=
--------------46vzy5s5ayKfB5xAh0IuTK8N
Content-Type: application/pgp-keys; name="OpenPGP_0xFDC3040B92ACA748.asc"
Content-Disposition: attachment; filename="OpenPGP_0xFDC3040B92ACA748.asc"
Content-Description: OpenPGP public key
Content-Transfer-Encoding: quoted-printable

-----BEGIN PGP PUBLIC KEY BLOCK-----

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
s4ZSrdhY1YEifw=3D=3D
=3Di8fF
-----END PGP PUBLIC KEY BLOCK-----

--------------46vzy5s5ayKfB5xAh0IuTK8N--

--------------TYkZhMZzIoGQ054N0YWzNr1G--

--------------RfcqzcktcEBo2vTDBTn7OL9B
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEJipY7GxR9+o5Wy4t/cMEC5Ksp0gFAmSMPecFAwAAAAAACgkQ/cMEC5Ksp0i2
Pw//cc8jU064dhGORtmYbS9vuFWQEyTu+IX2YB8QcLKIhLiaFM3nI2oifGlJbBHUwhcaw2zR+g4x
Na4RQR0BhLdhoqhkGYt6KtVZxpWvLKhYVP5cc9HkM9eH7g2d5DCpct6bOnLw+Qpj23axtLzJ2eSe
z/n2IXepp4Dli7cHC+VZMEYmX4nwIH9Gi6Wb/zbAhMHgGygVU8i6AwStiZvD/uBfqtysaY8fPI2S
VADxPdLmbO51Cd+qx4aBaLq19YEwwyOjlufCOMv+a/6dwQasa3ZYfi12mQRTRhKwUK57E6flFU4M
YzGZd0E2hYkMl8rZMHMpfqMxHTMxc+peb1DkxpTL5LqzI8APxabow50VcFzdFjvTpheZzmVcV1aB
LtckeTaiLtU0WcD4n9AdmG1T1aLdfpULhGHQX4KWG4btU3HIaeFG8d+cG3uOb8k0rynfnb72zRAz
lCrsN5C/g6vsKkYJ3kRrBgVAULI3ZqT2z+1e77GlA58Y2agKOPzaH0vSaa3ofxZpJUZXu0SijeTt
3WLOqjCO0h7VN8CFMCEdK2DTF7KC70MlcaoKJw8qGen30n1GC2420MoehPrPCFYZ5/0cxphLgyd0
gqyIvwhOuw0sS+qyCsYqdfhTixwEFT8thmfiKR2ngE1J7hmkusr+GNi1ujJa/jWU1GzG0pIzv6Bj
2gs=
=WQzl
-----END PGP SIGNATURE-----

--------------RfcqzcktcEBo2vTDBTn7OL9B--

