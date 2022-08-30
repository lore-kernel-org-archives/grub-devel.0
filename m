Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oTASE-0007n2-Mq
	for mharc-grub-devel@gnu.org; Tue, 30 Aug 2022 19:15:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52570)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philm@manjaro.org>) id 1oTASC-0007mk-OH
 for grub-devel@gnu.org; Tue, 30 Aug 2022 19:15:33 -0400
Received: from mail.manjaro.org ([2a01:4f8:c0c:51f3::1]:60216)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philm@manjaro.org>) id 1oTAS9-0007ED-Q8
 for grub-devel@gnu.org; Tue, 30 Aug 2022 19:15:31 -0400
Message-ID: <8ae9bea7-4dee-e389-721e-15d7a9d0dadf@manjaro.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=manjaro.org; s=2021;
 t=1661901327;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cKKy1WU9r4Ols/2jNr6wJQfzxzpJYzWREKn7V3ixtPw=;
 b=OkrOIxnXwQ5GrmhaiAcPOFQBNM4IDX0zvTbn6CuM9zLp8eizwDL0OXevUYVU6dD/dtcXSB
 LqxyI/OcZq5QAGanlzAGvn7x/dnI+1of+ybh2sX8PJ/4uCuHGi3ue/DFPSKMStlJBT4mjR
 LlNIPyNh7KipUdo0HBqtbtp94iRwjVJrFAFfTLuIsq1qIAKJ0wG85IH2pXP4dN74d/pQ/P
 /p0y5WAtpdwpZQKhK/ycOoe7UvsCcI6//EJZK6JQIMgJqeBol+enuDJ7H57iBbZBy+G2bI
 rB7IhIvlUz0obTUHFlrTrrCKkVwD1rohDAirtH54qlyx36vHKAH+e/O+FORh1Q==
Date: Wed, 31 Aug 2022 01:15:25 +0200
MIME-Version: 1.0
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
Content-Language: en-US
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
 <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
 <1894ac74-5868-f54f-8013-79aaca385f9f@redhat.com>
From: =?UTF-8?Q?Philip_M=c3=bcller?= <philm@manjaro.org>
Organization: Manjaro Community
In-Reply-To: <1894ac74-5868-f54f-8013-79aaca385f9f@redhat.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------8YUEF7GDkghzatiW7fMiV22a"
Authentication-Results: ORIGINATING;
 auth=pass smtp.auth=philm@manjaro.org smtp.mailfrom=philm@manjaro.org
Received-SPF: pass client-ip=2a01:4f8:c0c:51f3::1;
 envelope-from=philm@manjaro.org; helo=mail.manjaro.org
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
X-List-Received-Date: Tue, 30 Aug 2022 23:15:33 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------8YUEF7GDkghzatiW7fMiV22a
Content-Type: multipart/mixed; boundary="------------wubh29u7TN1KzsvHqdRXAi44";
 protected-headers="v1"
From: =?UTF-8?Q?Philip_M=c3=bcller?= <philm@manjaro.org>
To: Javier Martinez Canillas <javierm@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>,
 Robbie Harwood <rharwood@redhat.com>
Message-ID: <8ae9bea7-4dee-e389-721e-15d7a9d0dadf@manjaro.org>
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's not
 supported
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CAJ0EP42xbM9ZLx+-yu4jbx2p9HBs=3zhfxP+JgGgpoAAYatyXw@mail.gmail.com>
 <7207213e-e5ee-d44e-150e-c70bde9a4fd2@redhat.com>
 <617d8190-0999-9b5f-f809-c4fccf7572cc@manjaro.org>
 <1894ac74-5868-f54f-8013-79aaca385f9f@redhat.com>
In-Reply-To: <1894ac74-5868-f54f-8013-79aaca385f9f@redhat.com>

--------------wubh29u7TN1KzsvHqdRXAi44
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMzEuMDguMjIgMDA6NDMsIEphdmllciBNYXJ0aW5leiBDYW5pbGxhcyB3cm90ZToNCj4g
VG8gcHJldmVudCB0aGF0LCBsZXQncyBwYXJ0aWFsbHkgcmV2ZXJ0IHRoZSBtZW50aW9uZWQg
Y29tbWl0IGFuZCBrZWVwIHRoZQ0KPiBvbGQgbG9naWMgdGhhdCBkaWRuJ3QgZXhlY3V0ZSB0
aGUgYGZ3c2V0dXBgIGNvbW1hbmQgYW5kIGp1c3QgaW5jbHVkZWQgYW4NCj4gZW50cnkgZm9y
IGl0IGlmIEdSVUIgaXMgZXhlY3V0ZWQgaW4gYW4gRUZJIHBsYXRmb3JtLg0KDQpJIHdhcyBh
Ym91dCB0byBkbyB0aGUgc2FtZSBvbiBteSBlbmQgd2hlbiB3ZSBkaXNjdXNzZWQgaXQgaW50
ZXJuYWxseSAuLi4NCg0KLS0gDQpCZXN0LCBQaGlsaXANCg0K

--------------wubh29u7TN1KzsvHqdRXAi44--

--------------8YUEF7GDkghzatiW7fMiV22a
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEE5M3+UKLahdWMioxwyqallhHH8H4FAmMOmg0FAwAAAAAACgkQyqallhHH8H42
3ggAt8Ab7rlz12o23M35qNIwMe/L17B7Vi8QfA+141+VI81vwLLnR0cMlUIGj9u1sr+sbfMINZdA
3nCp4cFGO3HDGf2tcJEbNkZCZrtpqU0HaBVusTQCll/F73d/fP+PJ9XYm+Jd9xlK8Xj2131wcz1U
beTmBZH0A2bLBfAJrSXj4ii/NyxkFnlhKsFDH5nSkVhbbMuicxO7b5u8CV/tQcVSZiwfo0eGVqMa
mj1YGIEIp9DK/eImVg/fln3iDns23ZonYSCNZoTonr+vcNOTxM32f5z9Qte1e580JjA82bpWjdgU
PyAVPmojUHCymshmQfOXK60CcqjGPmRhLk0DDj701g==
=/XJ0
-----END PGP SIGNATURE-----

--------------8YUEF7GDkghzatiW7fMiV22a--

