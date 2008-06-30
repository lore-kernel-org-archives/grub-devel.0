Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDIjY-0003Hy-7g
	for mharc-grub-devel@gnu.org; Mon, 30 Jun 2008 08:43:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDIjX-0003H2-19
	for grub-devel@gnu.org; Mon, 30 Jun 2008 08:43:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDIjV-0003Fa-D3
	for grub-devel@gnu.org; Mon, 30 Jun 2008 08:43:50 -0400
Received: from [199.232.76.173] (port=33192 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDIjV-0003FU-99
	for grub-devel@gnu.org; Mon, 30 Jun 2008 08:43:49 -0400
Received: from ug-out-1314.google.com ([66.249.92.172]:13871)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KDIjU-0001kR-Q5
	for grub-devel@gnu.org; Mon, 30 Jun 2008 08:43:49 -0400
Received: by ug-out-1314.google.com with SMTP id l31so256791ugc.48
	for <grub-devel@gnu.org>; Mon, 30 Jun 2008 05:43:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=4iKuLupko0cxc9zT4qY8A6zdbS4scd70qRJ05kolHag=;
	b=Jn542AXhQOoUBGNcDhU6oIL0TCFoKJJmMQNE9Rmy3xtAzcWW24mVNqNWidO131mJJN
	OQY/OS6kd7+sUfLJ2zk7yiE3+IdbLuYvTPdGtO5/87tLnpPUXvCsu8gYe+5PNMEhpBIW
	LKnu+sTapNNbuoN5phEXlDjxUlj3ZxWFLBO/E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=lbw61rGyTEli8XKAEVDKwTExt9ZI48rTUWW3qhuPzNUcF9rZ9FAG65m17osNgGbN9q
	MEWyVrfDB5Iv5eN9bjMW+V1kQHaJDzoOEG3orO08FezBwtjPY7wjb+tKugWhHBitT5Qr
	MAuk+IeyGUYmULFWqytAs6d5Zqy74bhaex9mU=
Received: by 10.66.241.13 with SMTP id o13mr3734077ugh.78.1214829827518;
	Mon, 30 Jun 2008 05:43:47 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id 27sm556293ugp.82.2008.06.30.05.43.45
	(version=SSLv3 cipher=RC4-MD5); Mon, 30 Jun 2008 05:43:46 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806300527u5ccf6967g30948d8ce6f0e6c1@mail.gmail.com>
References: <889404A5CBB14C15B464EDBB1AE338A8@fz>
	<1214765178.6942.2.camel@localhost>
	<ca0f59980806291217v7f0315dav2024532f1fd6c232@mail.gmail.com>
	<1214769230.6942.11.camel@localhost> <20080629211957.GD24784@thorin>
	<1214794971.9353.32.camel@localhost>
	<4868C017.8040004@isaac.cedarswampstudios.org>
	<1214827937.9353.43.camel@localhost>
	<ca0f59980806300527u5ccf6967g30948d8ce6f0e6c1@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-Zue+VZI2SmIrWFS+DNpl"
Date: Mon, 30 Jun 2008 14:43:51 +0200
Message-Id: <1214829831.9353.50.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Mon, 30 Jun 2008 12:43:51 -0000


--=-Zue+VZI2SmIrWFS+DNpl
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi there,

El lun, 30-06-2008 a las 20:27 +0800, Bean escribi=C3=B3:
> Hi,
>=20
> We must not quit if the journal flag is set, even if we don't handle
> it. grub-setup runs in a active system, the journal wouldn't be empty.
> If we just quit, we can't even install.
>=20

If you mean the "needs_recovery" flag (EXT3_FEATURE_INCOMPAT_RECOVER),
the last version of the patch does with it "nicely", as it is added to
the set of "incompatible feature" flags to be ignored in the check. It's
not added to the list of supported incompatible features because true
support for recovery and replay is not implemented right now, but dirty
ext3 filesystems will still be mounted, even if it's risky without
having journal replay functionality. Ext4 filesystems, on the other
hand, will not, since the incompatible "extents" feature is neither in
the "supported" nor the "ignored" list.

--=-Zue+VZI2SmIrWFS+DNpl
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASGjVBqSl+Fbdeo72AQJGFRAAiBeuDE2Y4jrkBLnc5l1fYBNQpA1aUX5d
TEP+5a1SLuj4lEExiwzkWDSn9qXU96EgOvmGworvcu0FihV2qZS6OGmfm6+P8Q6z
FBW+gti4AQ7EHK8HkXjMkSwunJmzKBiR810U04IEKB7OC9QnazjqrLfiPbZXx4Be
KVfxTfpDin30ImzINoJhNkCFZWnSrlLEaCL7T6XyHkNdATPaHbazc1QXsUgZO6Sx
ECsr7m/Z2/+nTU/XCzQLfRndKPpx0o6GBactxB3YtElK4TcNSF2KlFsBfxs+XQQL
dQiNaSnY8hYXn5ynLdpiBXsUJBO1BV7sO+kuyAK8/lFlXBoKDgZ++8fTcMpg2HfM
MUFEmqQWRoogg30rr07YHxwgW3bblJNSPWMs7jhZn6LwIGwk8PTi7dY46Iml7+za
jS9f5pGLfEt4ip/EUZztE6Npt9L2xD/wS0H09vlprch3y8eaiOrKgnWcs6JrqGcL
5ZEJE7iXigy7UEOr5hhGQZd4Nf/4JZBYQUBPeekY6ZA7pva+dW3LJkWLJQANI1Ck
IsDYLodI/4qIIaYMRQFjvDoHFQWwQKOxzdAhy5Vh7UuZwFgmq9EI1dpV0gKHb+fG
4z8To0wdKF4gfIMOIPQUoIL1VRbQ29wBkui2HX8WMxnCWOQ8ibFS0QBt2DI/gNpT
mtFeB0waN98=
=2Jcm
-----END PGP SIGNATURE-----

--=-Zue+VZI2SmIrWFS+DNpl--



