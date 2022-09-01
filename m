Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTnj8-0005JH-Q2
	for mharc-grub-devel@gnu.org; Thu, 01 Sep 2022 13:11:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56446)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philm@manjaro.org>) id 1oTniw-0005HF-RC
 for grub-devel@gnu.org; Thu, 01 Sep 2022 13:11:28 -0400
Received: from mail.manjaro.org ([116.203.91.91]:51120)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philm@manjaro.org>) id 1oTniu-0000Os-BK
 for grub-devel@gnu.org; Thu, 01 Sep 2022 13:11:26 -0400
Message-ID: <fa0d6d89-93e0-7774-2491-e70f3f4f627f@manjaro.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=manjaro.org; s=2021;
 t=1662052272;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=lW9uA7gQV/nil/bGTQsaxELFQh0ojvvigcNR02E6YAA=;
 b=yHqP0qsYXJvAEziy1pRE7rGvgH2CHBpGpz+Y2VnKx95FO7XS7t7zJfiElgB5P92Ypo6+G/
 bEeUhqMjzfIZYIXB7iiTYh6D4KzULInXjElefTyIKTd9+l6C1MecEX2llMXbxUYtEEGlg9
 mm+p+8tfNumcfl9jK6N4lgaC+dDiu5SzQwHnyD85fPV/nNsqrx98VHf2Yn7dsK1u9zpJyZ
 m5aFAeFI4y+abJrRSuA7ctji5arWcWmIJFq6KnggV1hNbWqoZIoqds3pITdO9iKkcihZCX
 BwGauGubJkemR1dD4Ty/XxUONzV2YB9+/lpeKxBZiy7yl1NrvFw23R5kA8DFbA==
Date: Thu, 1 Sep 2022 19:11:10 +0200
MIME-Version: 1.0
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
Content-Language: en-US
To: Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
 <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>
 <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
 <1894ac74-5868-f54f-8013-79aaca385f9f@redhat.com>
 <jlgzgfkdzi0.fsf@redhat.com>
From: =?UTF-8?Q?Philip_M=c3=bcller?= <philm@manjaro.org>
Organization: Manjaro Community
In-Reply-To: <jlgzgfkdzi0.fsf@redhat.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------uYdOqONl57dUv9AXGrnKDhh7"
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
X-List-Received-Date: Thu, 01 Sep 2022 17:11:28 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------uYdOqONl57dUv9AXGrnKDhh7
Content-Type: multipart/mixed; boundary="------------ygbAQ95SpdC5kmXwgfaldspP";
 protected-headers="v1"
From: =?UTF-8?Q?Philip_M=c3=bcller?= <philm@manjaro.org>
To: Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>
Message-ID: <fa0d6d89-93e0-7774-2491-e70f3f4f627f@manjaro.org>
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
 <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>
 <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
 <1894ac74-5868-f54f-8013-79aaca385f9f@redhat.com>
 <jlgzgfkdzi0.fsf@redhat.com>
In-Reply-To: <jlgzgfkdzi0.fsf@redhat.com>

--------------ygbAQ95SpdC5kmXwgfaldspP
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMzEuMDguMjIgMjA6NDQsIFJvYmJpZSBIYXJ3b29kIHdyb3RlOg0KPiBXaGlsZSB3ZSBj
b3VsZCByZXZlcnQgdGhlIGVudGlyZSAtLWlzLXN1cHBvcnRlZCBsb2dpYyBhcyB3ZWxsLCBz
aW5jZQ0KPiB0aGlzIGlzIHVwc3RyZWFtIHByZS1yZWxlYXNlIGNvZGUsIGl0J3MgcHJvYmFi
bHkgZWFzaWVyIGZvciB0aGUNCj4gZG93bnN0cmVhbXMgdGhhdCBwdWxsZWQgdGhpcyBjaGFu
Z2UgaWYgd2UgZG9uJ3QsIHNvOg0KPiANCj4gUmV2aWV3ZWQtYnk6IFJvYmJpZSBIYXJ3b29k
PHJoYXJ3b29kQHJlZGhhdC5jb20+Lg0KDQpZZXAsIHRoYXQgd291bGQgYWxzbyB3b3JrLiBG
b3IgZXhhbXBsZSBBcmNoIGRpZCBpdCBhdCBzb21lIHBvaW50IGJ1dCANCnJlbW92ZWQgdGhl
IHJldmVydCBmb3Igc29tZSByZWFzb24gbGF0ZXIgb246DQoNCmh0dHBzOi8vZ2l0aHViLmNv
bS9hcmNobGludXgvc3ZudG9naXQtcGFja2FnZXMvY29tbWl0LzFjZDZjZTIxMmNiNDU2MzQw
YmViYTYwOTNiODllMmJkMTk2ZjkwOGINCg0KQWxzbyB0aGUgY2FsbCBvZiAnZndzZXR1cCcg
b24gbGVnYWN5IEJJT1Mgc3lzdGVtcyBtYWtlcyBub3QgbXVjaCBzZW5zZSwgDQppc24ndCBp
dD8NCg0KLS0gDQpCZXN0LCBQaGlsaXANCg0K

--------------ygbAQ95SpdC5kmXwgfaldspP--

--------------uYdOqONl57dUv9AXGrnKDhh7
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEE5M3+UKLahdWMioxwyqallhHH8H4FAmMQ564FAwAAAAAACgkQyqallhHH8H4I
cgf+NAMS7E4fc1Ey2AxUROjGyGLArL9Mys2c5UgYCT0QfdO0mkdwaYmAK60xBgykQ7EYkio1JPPO
jb/W7F2nvWHJKGaVO8ZX87dXFwuE7eMxx1WZm5lYFRCxeVzVNUlw8j3zHE3sdYMcSg6g0l9Abn3N
/6qTfbH60skG7TdoulfTxPG+5v5QNlqdYHh7a/VljjunUJ8nLBJvT86WkmTyvh8Gc0E9ooAgn+zI
Do/gbzY3vyJEiqQBwhEzSV7GELHqNI9O/CCtadjjbRO54UnDbbQT/XB9fFuvR6CbL/fxZnm4soVL
QFd+X8q1ywRaBrCB+Tk6xhnyoQFtiEBAZHm3mBA/ng==
=iNlB
-----END PGP SIGNATURE-----

--------------uYdOqONl57dUv9AXGrnKDhh7--

