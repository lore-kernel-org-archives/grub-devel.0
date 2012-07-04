Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SmRZM-00082t-Ju
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2012 11:32:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:49765)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.jansa@gmail.com>) id 1SmRZJ-00082e-MP
	for grub-devel@gnu.org; Wed, 04 Jul 2012 11:32:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <martin.jansa@gmail.com>) id 1SmRZE-0000HL-Gv
	for grub-devel@gnu.org; Wed, 04 Jul 2012 11:32:41 -0400
Received: from mail-bk0-f41.google.com ([209.85.214.41]:43642)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <martin.jansa@gmail.com>) id 1SmRZE-0000HC-70
	for grub-devel@gnu.org; Wed, 04 Jul 2012 11:32:36 -0400
Received: by bkcjc3 with SMTP id jc3so4542240bkc.0
	for <grub-devel@gnu.org>; Wed, 04 Jul 2012 08:32:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-disposition:user-agent;
	bh=vHYaNf4PpABQCKMYyVuDKEXHWI1gKGZcECnOEFy0658=;
	b=FG6zg7WgRecpD3xxHDi9gxbMrgwuUCp4BdLlT2b81atj6apnqCbGnHiFAM6E0JKv6I
	jviu/HHsfijmdG2AN5IRWlHgYR2/LEWEOWKMmHC6FUD80FxpEBXV0Mm86tzhsy62WOcg
	yu85KkQGSJWxJYiPucbtDhEty1hZED+vK2fjdNsRu0wUe8ZhhI5hlTmH/157UUOvq4ah
	7mUPCzwaSfsaPe+qIpFa3FjkChHcet1WBI+uAQvnzrW+dgezak32KPKDLJcurB0Pltxv
	E94CFyUkvVXx0GBbDCwK3jKcxud3XYVf22mIdFxsAymItAVtNTS4+YrehuecNRF+lsyY
	MatQ==
Received: by 10.205.126.14 with SMTP id gu14mr12252806bkc.137.1341415952860;
	Wed, 04 Jul 2012 08:32:32 -0700 (PDT)
Received: from localhost ([94.230.152.246])
	by mx.google.com with ESMTPS id n5sm19214035bkv.14.2012.07.04.08.32.31
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 04 Jul 2012 08:32:32 -0700 (PDT)
Date: Wed, 4 Jul 2012 17:32:25 +0200
From: Martin Jansa <martin.jansa@gmail.com>
To: grub-devel@gnu.org
Subject: Fix for grub-2.0 build on systems with eglibc-2.16
Message-ID: <20120704153225.GC15100@jama.jama.net>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="1sNVjLsmu1MXqwQ/"
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Wed, 04 Jul 2012 15:32:43 -0000


--1sNVjLsmu1MXqwQ/
Content-Type: multipart/mixed; boundary="2JFBq9zoW8cOFH7v"
Content-Disposition: inline


--2JFBq9zoW8cOFH7v
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi, this fixes grub-2.0 build for me on gentoo with eglibc-2.16
installed.

--=20
Martin 'JaMa' Jansa     jabber: Martin.Jansa@gmail.com

--2JFBq9zoW8cOFH7v
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="remove-gets.patch"
Content-Transfer-Encoding: quoted-printable

# Bazaar merge directive format 2 (Bazaar 0.90)
# revision_id: martin.jansa@gmail.com-20120704151815-g750ptj0vmw1eis8
# target_branch: http://bzr.savannah.gnu.org/r/grub/trunk/grub/
# testament_sha1: 1c14caf607a0200c0f6c4357baa520d6d5a0297b
# timestamp: 2012-07-04 17:30:47 +0200
# base_revision_id: phcoder@gmail.com-20120702093131-icp126375ts4ftuh
#=20
# Begin patch
=3D=3D=3D modified file 'grub-core/gnulib/stdio.in.h'
--- grub-core/gnulib/stdio.in.h	2010-09-20 10:35:33 +0000
+++ grub-core/gnulib/stdio.in.h	2012-07-04 15:18:15 +0000
@@ -140,8 +140,10 @@
 /* It is very rare that the developer ever has full control of stdin,
    so any use of gets warrants an unconditional warning.  Assume it is
    always declared, since it is required by C89.  */
+#if defined gets
 #undef gets
 _GL_WARN_ON_USE (gets, "gets is a security hole - use fgets instead");
+#endif
=20
 #if @GNULIB_FOPEN@
 # if @REPLACE_FOPEN@

# Begin bundle
IyBCYXphYXIgcmV2aXNpb24gYnVuZGxlIHY0CiMKQlpoOTFBWSZTWaToPesAAfhfgAAQ2Pf/91s2
2kq////wUAUNaebQdnLC2nS7GCUQQJiaT0xMVPAFPSHqeSPUekDT1DxIMkmp4CMjQKYIZTQaBkAA
AAlCBJmmkGEGqP1QDQBkyeoyAAHMAmAmRgBGJiYTCYIaYmmAkhETaU2jKeiaaMo00ybTRAMhoAZE
8tJd05M/VpkKqZr1UWlZidFLnZHIFGBpA6iFmCP+enOp6RDhNhWZylIRZ+P1Oc1VUs/HzCkLPAxt
XwunBn7vOjjziSdUxqx9ub8/jEdn54odK76GXxknCKa3994J9cFbmU0TjYVx4PuSkX45S7lsu6fB
11tpevByhSKUFgynati1fZO2qnwXbsOnRj3eSMVDcR01oxGDH70eZVV8eHKuG/16A8oZX4GRA3HY
WkgOtgkaVTSP2e+4fqq+AdFSyaWzqIMSbODi0FMCs5i4tK754ns80FDKZDi7pJaux5hYGJNNqZJP
zqB04nTwgmOMnWmSaSehwVSt8isXiDIhjFH3WwPkYZoYudtHD1+dli7GkDvrkbPDnlQzcO42UIST
ZBHIlFlQKJxbulrJVwmiKz1E4kmKcvEYpUpWUIESBoc5sXKigHQ1wWB1DoXUYiExOCWCbUEDIz2X
B0mZugsLQzU7eyo5iF2J3SEDscqwFBNGo+8Ls4birmk8x/MQ3O7kfHfekQWJbuJUC5O1osgKvlDY
HaYcZFabX2SSVlVC06WUWBiM+xtOEiAk+vIHJhu4hU5zOaC7UMuUKogM8IIrIP2RuFu6UXzmu6CE
b0KkW+dLcUWvCemnZbAq4967czYKS2OjhUyjmIskEaKwNQQvWngeNMePErVz/fXjStE+PWKVRVXn
OefXfA5O8TDavj6OOyu79pepI9rcDfrmZdffAht1uGQNDMfM2MuwQon23kn00U6rilRZzBWI7an9
r1YNKrA7PHvE0dMjOj49RZHkOLjYjhfgemY9+IYMMacxhAYnRVZBHcNG1jejWHLdmKD5e7Q/DwM+
o8NN1T4cVciq3yGD/Yk4hXYQpFALHFoUHjMZUxk+rbkak6tSdY6Ukgasy2OCsE6LyS+GJiEZE5Y9
9YC3sznc2z5s9SLjlLQkVO4EI39Hi177Ba51BYWkaaO3QuL1V+xn8M92bnq+oFjESvXvXs/LGspc
ftjWvcipQN+TJtvzlXlJzZ58oLZxRLQrIJCRLY28qKLY9g4tKxzyI2rydlUlTbtztcOv6tS41I9p
DZdILnAmv2yXiI8O0yJhUpubNtN6frcf0hLBMEzLZEc55HAGOONL0RzW3h1ostOibFK8hC4mg1Rd
UzNgmFEbwqV/23fvbpnnCloMFq0is6wj8G67yyY0FgLQY6x+fRLWEicxF4UCjhmqJnXx7IRG6S3g
bbqtsYeWBBaJBT4AhDyHMJvvLlSGr8Y5hrQoN11iyQm72Nmp1IQ1CjmeUNoHHBybqbKXo87gTSky
xTqMvhw55hsy6lPPBngJJFQTZHr4yYWBHRwj1BZ4lhQdmR5PbUqECl+1EOivQsYqELAwpwFvcvug
4CbjkVYIDKqMVFC1rY3A6yWDFaxCbY4ickntghlpplCdtpl/NKNQZwH1JMqLaTwaOmUVSDoLh1NJ
toHJWULox5WMMVOgRQ5mpxVvixydLNaFbQaDtvYvvzSIJvsLLzgyaK3CqqMy02jpRbS4YDWsJtBo
A2QEyiKmT5i9Z6YW9BV/giVaTrhSp1GNpiaC9jXVDSx2AHUDgCsYj04hhF59vBUI0Hq0eO+H/F3J
FOFCQpOg96w=3D

--2JFBq9zoW8cOFH7v--

--1sNVjLsmu1MXqwQ/
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAk/0YgkACgkQN1Ujt2V2gBw0nACghGFcFLrtu4ZF6+hA0TMzG0We
CogAoJYm+R6i06TwICycaUlgUfHWUL0d
=mr4X
-----END PGP SIGNATURE-----

--1sNVjLsmu1MXqwQ/--

