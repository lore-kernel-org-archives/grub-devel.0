Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K9KK9-00048u-3u
	for mharc-grub-devel@gnu.org; Thu, 19 Jun 2008 09:37:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K9KK7-00046n-Et
	for grub-devel@gnu.org; Thu, 19 Jun 2008 09:37:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K9KK5-00044z-Ov
	for grub-devel@gnu.org; Thu, 19 Jun 2008 09:37:11 -0400
Received: from [199.232.76.173] (port=57842 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K9KK5-00044h-JA
	for grub-devel@gnu.org; Thu, 19 Jun 2008 09:37:09 -0400
Received: from yx-out-1718.google.com ([74.125.44.158]:3398)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1K9KK5-0006ka-6t
	for grub-devel@gnu.org; Thu, 19 Jun 2008 09:37:09 -0400
Received: by yx-out-1718.google.com with SMTP id 34so120722yxf.66
	for <grub-devel@gnu.org>; Thu, 19 Jun 2008 06:37:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=GAQFb+i3HkDFt2u4UAyr5wXI80LGzSoqep6zlc7XCMA=;
	b=QnoJfDbWK8TcyEW178d2NG6KNEcmfYSQd5fbMNtPf2wB5ZKSJUy+dt7OU0c+DStBx0
	0pO8Wa0R6GRnXdvdNo8yfO0+PJPO0wGFnMr5WI32H+1MrBXV2IgL2hz9ZG+hsyD6Fby6
	nOkaFRXhBhGFMd41okff5ajSySzxpTgXCHdVQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=hs5yb4u451vKxmhlXfwOapQm0j08DgmVPDeyPwW2Mgas3o2hrRH8rPb76YkS3XcyUE
	yFuBoTFVNt/jqSKgrKMMvxGNzfJRJQep1Om/5/Uxm8NBKNhXqH1HyJa17zkwnl8Tft/u
	YxCveh4JcSzzxno/QJk4N02oe/WY7QjpLHiO0=
Received: by 10.151.46.3 with SMTP id y3mr3175701ybj.89.1213882618703;
	Thu, 19 Jun 2008 06:36:58 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id o29sm1098795elf.14.2008.06.19.06.36.48
	(version=SSLv3 cipher=RC4-MD5); Thu, 19 Jun 2008 06:36:55 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080619122137.GB9906@thorin>
References: <1213874531.10018.5.camel@localhost> <20080619122137.GB9906@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-4W+UF8Y7S6FeR4zAo5CC"
Date: Thu, 19 Jun 2008 15:36:46 +0200
Message-Id: <1213882606.10018.9.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Small fix in i386 grub-setup
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 19 Jun 2008 13:37:11 -0000


--=-4W+UF8Y7S6FeR4zAo5CC
Content-Type: multipart/mixed; boundary="=-v66gRn5iiMhaGJpWFP6j"


--=-v66gRn5iiMhaGJpWFP6j
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El jue, 19-06-2008 a las 14:21 +0200, Robert Millan escribi=C3=B3:
> On Thu, Jun 19, 2008 at 01:22:11PM +0200, Javier Mart=C3=ADn wrote:
> > Hi there - I have found that a grub-setup in i386 recently got borked,
> > and now inserts the core.img filename twice in the path while looking
> > for it the second time: the program tried to find the file
> > "/boot/grubcore.img/core.img" which is obviously wrong. This is a fix,
> > or so I think - it seems the right thing given the function prototype
> > and it works for me.
>=20
> Thanks.  Please could you include a ChangeLog entry?
>=20

Erm, ok... I didn't know if I just had to write it here or include it in
the patch, so I did the latter

--=-v66gRn5iiMhaGJpWFP6j
Content-Disposition: attachment; filename=grub_setup.diff
Content-Type: text/x-patch; name=grub_setup.diff; charset=utf-8
Content-Transfer-Encoding: base64

SW5kZXg6IENoYW5nZUxvZw0KPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KUkNTIGZpbGU6IC9zb3VyY2VzL2dydWIvZ3J1
YjIvQ2hhbmdlTG9nLHYNCnJldHJpZXZpbmcgcmV2aXNpb24gMS43MjcNCmRpZmYgLXUgLXIxLjcy
NyBDaGFuZ2VMb2cNCi0tLSBDaGFuZ2VMb2cJMTkgSnVuIDIwMDggMTM6MDk6MTYgLTAwMDAJMS43
MjcNCisrKyBDaGFuZ2VMb2cJMTkgSnVuIDIwMDggMTM6MzE6MzMgLTAwMDANCkBAIC0xLDMgKzEs
OCBAQA0KKzIwMDgtMDYtMTkgIEphdmllciBNYXJ0w61uICA8bG9yZGhhYmJpdEBnbWFpbC5jb20+
DQorDQorICAqIHV0aWwvaTM4Ni9wYy1ncnViLXNldHVwLmMgKHNldHVwKTogUmVtb3ZlIGxpdGVy
YWwgImNvcmUuaW1nIiBpbiBhIGNhbGwgdG8NCisgIHJlc29sdmUgdGhlIGNvcmUgaW1hZ2UgbG9j
YXRpb24gdGhhdCBlZmZlY3RpdmVseSBhcHBlbmRlZCB0aGUgbmFtZSB0d2ljZS4NCisNCiAyMDA4
LTA2LTE5ICBSb2JlcnQgTWlsbGFuICA8cm1oQGF5YmFidHUuY29tPg0KIA0KIAkqIGNvbW1hbmRz
L3NlYXJjaC5jIChzZWFyY2hfbGFiZWwsIHNlYXJjaF9mc191dWlkLCBzZWFyY2hfZmlsZSk6IFBy
aW50DQpJbmRleDogdXRpbC9pMzg2L3BjL2dydWItc2V0dXAuYw0KPT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KUkNTIGZp
bGU6IC9zb3VyY2VzL2dydWIvZ3J1YjIvdXRpbC9pMzg2L3BjL2dydWItc2V0dXAuYyx2DQpyZXRy
aWV2aW5nIHJldmlzaW9uIDEuMzcNCmRpZmYgLXUgLXIxLjM3IGdydWItc2V0dXAuYw0KLS0tIHV0
aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMJMTggSnVuIDIwMDggMTc6MzU6MjYgLTAwMDAJMS4zNw0K
KysrIHV0aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMJMTkgSnVuIDIwMDggMTM6MzE6MzQgLTAwMDAN
CkBAIC0zNjgsNyArMzY4LDcgQEANCiAgIA0KICAgLyogTWFrZSBzdXJlIHRoYXQgR1JVQiByZWFk
cyB0aGUgaWRlbnRpY2FsIGltYWdlIGFzIHRoZSBPUy4gICovDQogICB0bXBfaW1nID0geG1hbGxv
YyAoY29yZV9zaXplKTsNCi0gIGNvcmVfcGF0aCA9IGdydWJfdXRpbF9nZXRfcGF0aCAoREVGQVVM
VF9ESVJFQ1RPUlkgImNvcmUuaW1nIiwgY29yZV9maWxlKTsNCisgIGNvcmVfcGF0aCA9IGdydWJf
dXRpbF9nZXRfcGF0aCAoREVGQVVMVF9ESVJFQ1RPUlksIGNvcmVfZmlsZSk7DQogICANCiAgIC8q
IEl0IGlzIGEgR29vZCBUaGluZyB0byBzeW5jIHR3byB0aW1lcy4gICovDQogICBzeW5jICgpOw0K



--=-v66gRn5iiMhaGJpWFP6j--

--=-4W+UF8Y7S6FeR4zAo5CC
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASFpg7qSl+Fbdeo72AQJaUA//USQM7HJrrWITFJz1YCq37ZDove5bD2DE
Umz1ltywAsLeyRfmu4GdeeaN5G5K/IlFX4AfB0JXd6IkuB4lZzUBStfS6mLe1Pin
v5GbcjBpIlRw1AOhn4lTjZ4o40zXnfmtv4+ByF4RQgPapj8TlA3RaIgBYhXr/sAZ
62NKpNLSpjHW5N7WDc41ndJ/AxBJgQuPj4iOGdFYS9KfeZvhjLDSuVmLLbtgUG7Z
ZBBXjrX7cCtVmHXakm+Nit+/wsAurX8tFmfLTGneZntPz3TSYI0YgrYTYzI837+v
fs3oKa+bZazTqYtckwysV28dTNBrPMrBtEpgk+gCWOZRLnjiC/qxlDNoXl35O230
T/oX3VEcOcNvM/NheOGnPx9HzRUkxwi7iPZ2X4qVVXElqzBcE+2q4oV5vpQnALgK
VsTARDUPEs+eDkODZ6CakuH43XNwI+3FnDKg/zAZvjIsUHsrL7XP2QIk9oJ5VTtP
rZENVEtqElWMf+I92AdlJuNjjJNiyafWDKxzouEA/Mzm0rKiD6gSuUMPHJz5K49N
hdXkv8F3PrNrFiPDj5HX4Q+mP+FgjfMuGNn3WIMqXAULFzRV1cDNlExv46ZJk6Io
XAjNODqt/VbXhHHmQFbFgZnqgqw3DehqyP7BFwYs8juw0N5GB56t6PcKqPCYWRp6
vTpibXyA40A=
=VxAa
-----END PGP SIGNATURE-----

--=-4W+UF8Y7S6FeR4zAo5CC--



