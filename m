Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NA32I-0000WU-TJ
	for mharc-grub-devel@gnu.org; Mon, 16 Nov 2009 09:58:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NA32G-0000Vd-Ss
	for grub-devel@gnu.org; Mon, 16 Nov 2009 09:58:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NA32C-0000Te-2Y
	for grub-devel@gnu.org; Mon, 16 Nov 2009 09:58:32 -0500
Received: from [199.232.76.173] (port=42195 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NA32B-0000TZ-V6
	for grub-devel@gnu.org; Mon, 16 Nov 2009 09:58:27 -0500
Received: from gv-out-0910.google.com ([216.239.58.190]:61898)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NA32B-0001uh-GM
	for grub-devel@gnu.org; Mon, 16 Nov 2009 09:58:27 -0500
Received: by gv-out-0910.google.com with SMTP id c6so638680gvd.17
	for <grub-devel@gnu.org>; Mon, 16 Nov 2009 06:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=DlDpOn7gHyH+EbUmK5OCagp3H3CVRPzgr1pedQo3JhA=;
	b=gbaR0HlNV6jj19ApmV0d0HAAujCz8y5OEMgfd7qZMyHSAcH9G6K46UZwL6jU1+ACPU
	khFXOFTDS7hU2jLmjBepc2qoGfdMiZLiZBWjNKEtocWt5E4PceiUbZC1dx2sI24rTuxV
	7W76SHAO8HEpbAdeFP0dgBBppfkRG7Qs/a+rw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=AouIv+DMG0tiZKnd++QyZiIkX5P3eTkAdfZDyOQDS/FIhK6VTFS2ROUVKWO32rXHYI
	9akQShLJouO96jxgOYUv4lKUuLbZcYp4dPo06swARtU8aRwKvUMk86G0d0M6gahViidk
	fo8BzLk+9fxEstvdxl6B9+rhfirNMmEEaPBD4=
Received: by 10.216.86.129 with SMTP id w1mr1191207wee.145.1258383505010;
	Mon, 16 Nov 2009 06:58:25 -0800 (PST)
Received: from debian.bg45.phnet (gprs25.swisscom-mobile.ch [193.247.250.25])
	by mx.google.com with ESMTPS id 5sm4707803eyf.8.2009.11.16.06.58.23
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 16 Nov 2009 06:58:24 -0800 (PST)
Message-ID: <4B01688E.1070603@gmail.com>
Date: Mon, 16 Nov 2009 15:58:22 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B015812.3040808@gmail.com> <1258382562.2705.3.camel@fz.local>
In-Reply-To: <1258382562.2705.3.camel@fz.local>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD24DAC533EC998DC2D0D2086"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Cryptography
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 16 Nov 2009 14:58:33 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD24DAC533EC998DC2D0D2086
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Felix Zielcke wrote:
> Am Montag, den 16.11.2009, 14:48 +0100 schrieb Vladimir 'phcoder'
> Serbinenko:
>  =20
>> 3) PBKDF2-SHA512 password support to increase security. To generate
>> the
>> encrypted password do:
>> grub-pbkdf2 [-c iteration_count]
>> It may not work on non-unix platforms due to terminal control
>> functions
>> (disabling echo) and /dev/random (retrieving salt). Patches are
>> welcome
>> PBKDF2 is imported from gnulib=20
>>    =20
>
> I suggest to name it grub-mkpasswd.
> Even in the case we only support one password hash this makes it easier=

> for users to find then grub-pbkdf2 and to figure out what it does.
>
>  =20
I plan to add scrypt into grub-extras (partially done) and it will
require a separate tool to generate encrypted password (grub-scrypt)


--=20
Regards
Vladimir 'phcoder' Serbinenko



--------------enigD24DAC533EC998DC2D0D2086
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksBaI4ACgkQNak7dOguQgnWrQEAnvpa+BqtqqLi79FZ439TL0BY
V3+uEHppU7uF9S6uY/QA/jUnRh71iRi4BpWmh0uub2VbAez9wRDAej87IdTbe+VI
=OLta
-----END PGP SIGNATURE-----

--------------enigD24DAC533EC998DC2D0D2086--


