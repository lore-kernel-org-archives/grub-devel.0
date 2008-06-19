Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K9KSn-0001df-N6
	for mharc-grub-devel@gnu.org; Thu, 19 Jun 2008 09:46:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K9KSk-0001ar-C9
	for grub-devel@gnu.org; Thu, 19 Jun 2008 09:46:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K9KSi-0001YL-Gu
	for grub-devel@gnu.org; Thu, 19 Jun 2008 09:46:05 -0400
Received: from [199.232.76.173] (port=53196 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K9KSi-0001Y0-7a
	for grub-devel@gnu.org; Thu, 19 Jun 2008 09:46:04 -0400
Received: from rv-out-0708.google.com ([209.85.198.243]:21632)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1K9KSh-0002nH-Kt
	for grub-devel@gnu.org; Thu, 19 Jun 2008 09:46:03 -0400
Received: by rv-out-0708.google.com with SMTP id k29so7231834rvb.6
	for <grub-devel@gnu.org>; Thu, 19 Jun 2008 06:46:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=ysLDIptno2iR9faQi96SIrNjFRbvE3uOzGFhJ4cYtr0=;
	b=fImYM6vTMOCKiTOQeoz8qnL12Kw2/TM9c0+hyEEGdB/Mw1Y6tb1zQbXJrnToqPEttw
	Zn3Rrz1dMP/LlHji1PkwZZCzp8SwbdQo3FNz+spF4QSWVqVWK/eLUIYimIqMx+tHjvC6
	SVbqpSk7rO5mlLrlXZajeBUhtzltany9TV3Yc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=q/d9EFL7/1wQA7aP8OSB+MESWKKu/4+2C6i22Phkvk1wVdrHaGkx+o+AKOAjNhdViu
	7nCtHKKlGx26gkPy3lafLVsrc2Lfz7uL0KvP/73+K71d42pZRuCQvTKQ012Lx6KJeqR1
	s0TgA2ICFwHPifQ/0LkMg8/i2GDyuyMY99Qn8=
Received: by 10.140.127.13 with SMTP id z13mr6459778rvc.142.1213883162412;
	Thu, 19 Jun 2008 06:46:02 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id 27sm1000757wra.32.2008.06.19.06.46.00
	(version=SSLv3 cipher=RC4-MD5); Thu, 19 Jun 2008 06:46:01 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080619122137.GB9906@thorin>
References: <1213874531.10018.5.camel@localhost> <20080619122137.GB9906@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-X5kL6l9RZMN3xxhrqdPA"
Date: Thu, 19 Jun 2008 15:46:07 +0200
Message-Id: <1213883167.10018.11.camel@localhost>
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
X-List-Received-Date: Thu, 19 Jun 2008 13:46:06 -0000


--=-X5kL6l9RZMN3xxhrqdPA
Content-Type: multipart/mixed; boundary="=-0L7823uVni8QrUyDANrj"


--=-0L7823uVni8QrUyDANrj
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

Oops. There's a small typo in my ChangeLog entry (pc-grub-setup.c
instead of pc/grub-setup.c). It has been corrected in this version

--=-0L7823uVni8QrUyDANrj
Content-Disposition: attachment; filename=grub_setup.diff
Content-Type: text/x-patch; name=grub_setup.diff; charset=utf-8
Content-Transfer-Encoding: base64

SW5kZXg6IENoYW5nZUxvZw0KPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KUkNTIGZpbGU6IC9zb3VyY2VzL2dydWIvZ3J1
YjIvQ2hhbmdlTG9nLHYNCnJldHJpZXZpbmcgcmV2aXNpb24gMS43MjcNCmRpZmYgLXUgLXIxLjcy
NyBDaGFuZ2VMb2cNCi0tLSBDaGFuZ2VMb2cJMTkgSnVuIDIwMDggMTM6MDk6MTYgLTAwMDAJMS43
MjcNCisrKyBDaGFuZ2VMb2cJMTkgSnVuIDIwMDggMTM6MzE6MzMgLTAwMDANCkBAIC0xLDMgKzEs
OCBAQA0KKzIwMDgtMDYtMTkgIEphdmllciBNYXJ0w61uICA8bG9yZGhhYmJpdEBnbWFpbC5jb20+
DQorDQorICAqIHV0aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMgKHNldHVwKTogUmVtb3ZlIGxpdGVy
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



--=-0L7823uVni8QrUyDANrj--

--=-X5kL6l9RZMN3xxhrqdPA
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASFpjH6Sl+Fbdeo72AQLYtQ//Ztxc9mMCUTUxts42s2KlJZDcNxR3QhkU
tBowdFLz/nxrbpn+Us0cTWDqcMbdgYis15AA/pJA3xNf4TFqeI9MQcQhbeu5itpR
UiyAJRLhXs4wSSDW8rQrXKMdlkm9qUPkxSKoLMR+M0CCjNc6JDyMRE3CGsVT1jm0
1DYR6RQF54lk+eeF5j32OYdDLZ+0hp1LZThz8N1L6reEWySTJdmmJaROGOjEfuuF
MJRDb2JamNzAseCnJy3TjslT0yEC/9N6saiERRj8FgXehcpGVQsjzx2Zx7nDPdvz
X7O0dkvpg8Q/e7r7Sl2ab4V8PK8g3pTjOEj5I+o6quqVNyQpR0P6rU51WaSqBn1I
xA+YIc4Yk6BRVsX9oRxNSBhVuPs5E6BtrrgaRiLfaGQCIWzBmQnphptEQ66SAfCy
av4YGMSUpVtmkWY2a/WJhNvFNP6nW2P7ZFDmflqQo9bFq+H4ht8e1ppuYKaSGaFH
YPYW7Z0l2kKK8Sn4AFLe+ozdPeGZO4yYSBS+eES9Bq8x3YIdf5dfJ1fjlsU3rhKQ
rMUoDGh8h5u7rkzaGq90rT7ReVMd6vFeJ9nqG1KmXAjNDb/Fq7GVljgj+rQjmjyC
JLms7iefD22JXEJeBvoxD+HUihZEkJi8nfBBMkmki/xHRpWa8McM9EI7sugu9ifL
hI5ptMjLyc4=
=Cpah
-----END PGP SIGNATURE-----

--=-X5kL6l9RZMN3xxhrqdPA--



