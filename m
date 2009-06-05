Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MCa3q-0004Pu-7r
	for mharc-grub-devel@gnu.org; Fri, 05 Jun 2009 10:06:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MCa3n-0004P7-EI
	for grub-devel@gnu.org; Fri, 05 Jun 2009 10:06:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MCa3m-0004OB-0E
	for grub-devel@gnu.org; Fri, 05 Jun 2009 10:06:18 -0400
Received: from [199.232.76.173] (port=38114 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MCa3l-0004O0-LX
	for grub-devel@gnu.org; Fri, 05 Jun 2009 10:06:17 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:11468)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1MCa3k-00086e-Gp
	for grub-devel@gnu.org; Fri, 05 Jun 2009 10:06:17 -0400
Received: by fg-out-1718.google.com with SMTP id l27so192799fgb.7
	for <grub-devel@gnu.org>; Fri, 05 Jun 2009 07:06:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=h4/9tNSKqVg0uZbhUTRJ6f7I3FiXIIkKoKq6Rv3b3OE=;
	b=KMeD09HYwSVBUsz/bjpf79EvNIhQo+H+K5OMNszpTKJvXq6ayrwIrInAxnKk73AFwM
	bfaw9GHLK7a6EOM/EhucDKpQpYj4hrKP4aSXQb6U6Ndpe4juJxW7Qsv4/i0G9iNsOYOQ
	QsSWwooOVIkm0QsZbOON7gKRkrTPE9Zr/HADM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=IqlMJHectqAtAia5/5M8xNQbOlWg/eJ2oZEHw6WtdrKKLruvGWy4NQHWHz9Z9481CR
	n7avuwJ4c8S56GvzvO2K1JD53nXkIP3mzadRTwfvuZT8R6khTm0sYWO/oYJOha7F6/Mq
	BTzvNZ1wNaP3vi4AkzpoWOuEb/xd3xAMcDeBc=
Received: by 10.86.59.18 with SMTP id h18mr3926883fga.14.1244210774866;
	Fri, 05 Jun 2009 07:06:14 -0700 (PDT)
Received: from ?192.168.1.100? (89.141.11.145.dyn.user.ono.com [89.141.11.145])
	by mx.google.com with ESMTPS id 4sm2324594fge.28.2009.06.05.07.06.13
	(version=SSLv3 cipher=RC4-MD5); Fri, 05 Jun 2009 07:06:14 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0906050655r77c009f8w63169ec3bd53857f@mail.gmail.com>
References: <49E3E0FB.1070907@verizon.net>
	<1243764078.22342.10.camel@accesodirecto.casa>
	<d7ead6de0905310436r5fbfb55duabdf1751bbeb5b1a@mail.gmail.com>
	<1243774114.8044.2.camel@accesodirecto.casa>
	<d7ead6de0905310900k4c59b0ddq102cc4d2fccfa5d2@mail.gmail.com>
	<4A22DC18.7000709@t-online.de>
	<1243800832.8044.80.camel@accesodirecto.casa>
	<d7ead6de0906010253s11fd3a00jdd5d5623db71615f@mail.gmail.com>
	<1243888872.27231.2.camel@accesodirecto.casa>
	<d7ead6de0906011445k30742b2dx4f0253a4344397bd@mail.gmail.com>
	<d7ead6de0906050655r77c009f8w63169ec3bd53857f@mail.gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-fBRh1tCPebT8+X8xgivd"
Date: Fri, 05 Jun 2009 16:06:47 +0200
Message-Id: <1244210807.24320.20.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Fri, 05 Jun 2009 14:06:20 -0000


--=-fBRh1tCPebT8+X8xgivd
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

I think you should move this patch to a new thread, first because most
people in the list seem to no longer watch this one, and second because
it touches many files apart from drivemap itself. That said, I still
don't see the situation in which such an override would be used.

Oh, and I would rather see disk->dev->id =3D=3D GRUB_DISK_DEVICE_BIOSDISK_I=
D
than a strcmp with a magic string literal.
--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-fBRh1tCPebT8+X8xgivd
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKKSZyAAoJEKSl+Fbdeo728PAP/AoDtBGpN+7/BSjs/q2fWPsQ
F3hVzez/TD1twaPi6hBYZmv117Gkdw2dahfya6LD6o8hZoUxpuzsgEE18GdvJ2qz
FXtsMHDGPHnMbi3Nirm+I1690Mry75wI+rvLhnqND+QgfZDWBifXVhhI3yJj6WYv
TZQbiaUMhe8kqSIj7iqeIgvFcT9LuAVNiolQQNX7umy3uaqYXdfA4yEbTg8s3ij2
Y1bBdVobJe29x0zUmAlDMZoWp71XZ9GX3AE7p/SHsqvO14qh174bXdg3ujw2pHbF
cBtWgVnWXs1gRU24qeTPHZw7YcIuJlQjazmps0EbmFKESEVebVC6YX87eUtqY1Z/
Aw2pakSojmqwOM4GGMsEPS2eOlwyMi5IZtOV8Bip/RMeWEFB+po5xwi4TthKp7Ua
PyMMsp3geJ9+4q5lfGMkIjgjoc79B0PShosHjBi/X2hYl/FaNR0G9H9U91c++WTq
o8rrzMpCwAp3T+aYBX9mfQW7zWC8w1MyhzCVQ9m7eupzkL/aoU74PTnXhHhbXW7Q
EYwBZW7HKcSNPaSDRxMkJraEM2u2Tzixz5BwxlvEW73PZBgpDVPMGm9h+ggb8XUc
MONz7DIxOtnhf4vF9AxJjhK1rFrzR5ASMs+Uj5E4wPU73veAJvkTwmWTrT9dHd3X
/CeKoNZHXsHf47cGvdZD
=MUd+
-----END PGP SIGNATURE-----

--=-fBRh1tCPebT8+X8xgivd--



