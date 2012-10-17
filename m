Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TOI5d-0000iS-R8
	for mharc-grub-devel@gnu.org; Tue, 16 Oct 2012 21:06:29 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47572)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1TOI5Z-0000fc-LT
	for grub-devel@gnu.org; Tue, 16 Oct 2012 21:06:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1TOI5Y-0005Ol-RP
	for grub-devel@gnu.org; Tue, 16 Oct 2012 21:06:25 -0400
Received: from spam2.wiktel.com ([69.89.207.152]:54795)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rlaager@wiktel.com>) id 1TOI5Y-0005OJ-L8
	for grub-devel@gnu.org; Tue, 16 Oct 2012 21:06:24 -0400
Received: from [172.16.0.253] (thief-pool2-121-14.mncable.net [24.225.121.14])
	(authenticated bits=0)
	by spam2.wiktel.com (8.13.5.20060308/8.13.5/Debian-3ubuntu1.1) with
	ESMTP id q9H16L6A023075
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NOT);
	Tue, 16 Oct 2012 20:06:21 -0500
Message-ID: <1350435969.7415.0.camel@watermelon.coderich.net>
Subject: Re: [PATCH] Issue separate DNS queries for ipv4 and ipv6
From: Richard Laager <rlaager@wiktel.com>
To: Gustavo Luiz Duarte <gustavold@linux.vnet.ibm.com>
Date: Tue, 16 Oct 2012 20:06:09 -0500
In-Reply-To: <507E01FB.4050303@linux.vnet.ibm.com>
References: <507E01FB.4050303@linux.vnet.ibm.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-YSGLIIiE+OnP6OPLbTfK"
X-Mailer: Evolution 3.2.3-0ubuntu6 
Mime-Version: 1.0
X-bounce-key: wiktel.com-1; rlaager@wiktel.com; 1350435981;
	ijepkxgUjRy90bJ7rmf+fJDpas4; 
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 69.89.207.152
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 17 Oct 2012 01:06:26 -0000


--=-YSGLIIiE+OnP6OPLbTfK
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2012-10-16 at 21:55 -0300, Gustavo Luiz Duarte wrote:
> The default is DNS_OPTION_PREFER_IPV4.

Why prefer IPv4 when most things prefer IPv6?

--=20
Richard

--=-YSGLIIiE+OnP6OPLbTfK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)

iEYEABECAAYFAlB+BIEACgkQbfU6uV4fG872IwCfWdTNTbtdIwehFeWhquivpOpv
nzoAoPAP3zwhYCIE06lYgej9DRD5C6ip
=gKsg
-----END PGP SIGNATURE-----

--=-YSGLIIiE+OnP6OPLbTfK--


