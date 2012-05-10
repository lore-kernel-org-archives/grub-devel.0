Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SSNNd-00057J-G8
	for mharc-grub-devel@gnu.org; Thu, 10 May 2012 03:01:41 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33008)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SSNNX-00056t-QO
	for grub-devel@gnu.org; Thu, 10 May 2012 03:01:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SSNNR-0001Ix-K8
	for grub-devel@gnu.org; Thu, 10 May 2012 03:01:35 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:53683)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SSNNR-0001Im-A7
	for grub-devel@gnu.org; Thu, 10 May 2012 03:01:29 -0400
Received: by wgbds1 with SMTP id ds1so799457wgb.30
	for <grub-devel@gnu.org>; Thu, 10 May 2012 00:01:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=e3/KGa/Xr4XopbpNnQbvnWb1a8kmVh2XJjzuzStCbZg=;
	b=QsAyyFsjk77/3s7P8cOQ28kBiJzMNbA19EvoTL0CuayJQ2FXcrrGFAi0CNU5wErNzB
	6RC5/beqw4HrBQKryQayuiQS80K8gIsV3n7QSlSSmH7IGxU90A/2U9S7UBkgvLDJQRWu
	A2yvpU+C26tS6w1WvL/ZFJWNgScUhvz8+Gk2TgqgNf5hGz8VEQF+XLM4sd53hl29ipMy
	apI+FD1KJ7lWl/lP8FvuG5DFrNRTgFIrVVMWWE27hFO802JBuwF2lbXSyXWsnNJQbFGp
	DKoECDQNXPl91aNrQM9CZ2IAUYzHUXNaGp/ehHEWeofzBt+6bGD1NSSTalN/9DKkSW7v
	qdNw==
Received: by 10.216.137.232 with SMTP id y82mr1634162wei.82.1336633287262;
	Thu, 10 May 2012 00:01:27 -0700 (PDT)
Received: from debian.x201.phnet (5-233.197-178.cust.bluewin.ch.
	[178.197.233.5])
	by mx.google.com with ESMTPS id l5sm1352883wia.11.2012.05.10.00.01.26
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 10 May 2012 00:01:26 -0700 (PDT)
Message-ID: <4FAB67C4.7020700@gmail.com>
Date: Thu, 10 May 2012 09:01:24 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Getting Started
References: <mailman.75.1336579215.3475.grub-devel@gnu.org>
	<000c01cd2e76$1d9b7b80$6500a8c0@Compaq1>
In-Reply-To: <000c01cd2e76$1d9b7b80$6500a8c0@Compaq1>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig0545F7AD00CEB9B61A1541CB"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Thu, 10 May 2012 07:01:40 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig0545F7AD00CEB9B61A1541CB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.05.2012 08:28, Steve Burtchin wrote:
> On Wed, 09 May 2012 15:09:27 +0200 Vladimir '?-coder/phcoder' Serbinenk=
o
> wrote:
>>> I am still free to install GRUB2 to the partition boot sector of any
> distro
>>> which demands it, and chainload GRUB2 from GRUB Legacy or any other b=
oot
>>> loader I choose.
>> Make sure that you understand the insecurity and unreliability of this=

>> config (blocklist issue).
> Thanks for the reminder.  GRUB2 in compatible config should have its ow=
n
> dedicated partition intentionally kept static, else it likely would bec=
ome
> unpredictably broken.
I will answer any of your emails only when you're interested in real
discussion, not exchange of provocations.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig0545F7AD00CEB9B61A1541CB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+rZ8UACgkQNak7dOguQgluugD+IAx85Vb9H7PeGx2f/MZoqMU/
G6YzGxe+3y54IMMzq5gA/RJb7UVG2FqJ8+062EqZjLTygPqZQedhyihIBpzyEjYU
=iDPL
-----END PGP SIGNATURE-----

--------------enig0545F7AD00CEB9B61A1541CB--

