Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NqnGb-0000To-SU
	for mharc-grub-devel@gnu.org; Sun, 14 Mar 2010 08:50:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NqnGZ-0000RN-2p
	for grub-devel@gnu.org; Sun, 14 Mar 2010 08:49:59 -0400
Received: from [140.186.70.92] (port=35439 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NqnGW-0000Q2-Uw
	for grub-devel@gnu.org; Sun, 14 Mar 2010 08:49:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NqnGV-0002Sa-Jm
	for grub-devel@gnu.org; Sun, 14 Mar 2010 08:49:56 -0400
Received: from mail-fx0-f227.google.com ([209.85.220.227]:55400)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NqnGV-0002ST-EX
	for grub-devel@gnu.org; Sun, 14 Mar 2010 08:49:55 -0400
Received: by fxm27 with SMTP id 27so2683454fxm.8
	for <grub-devel@gnu.org>; Sun, 14 Mar 2010 05:49:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=qJ+InkJ96Z841ToBIl27HuOgVZ85PxUfSBEm2jbW4lU=;
	b=Wbb9eFbGKe42Dq3habc1L2OX5niv03AD6Ne8aBZV8WfVWiJMDwBMIGM8w3W3tLYHju
	QbQa37r+t8NIi06snN1hmRPu5CSlAbgeD+Pu/qYeleWJPq0wgGJIm2S02woQ9qAyZi+P
	BUMhWUfBF/ri/wk5vbQm9vkXdqCLkh+ZgrxyY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=NbcDM+vVGU6INzaUvsC0jC4bsOCDYI3f4YSON1ta6XkDu/3LpnlS6SbcvqobXvT6mh
	zt2cHOTfiPpWng/33ve1vBAgTifSk/hlHsUZv1kfUDH12ij3uN1KYFeNIte878GZ1Ixa
	3GcOvDEGRBJl1N5rBIR+WuOfyyrr4rL8Pq+Ko=
Received: by 10.223.27.70 with SMTP id h6mr3805897fac.50.1268570994050;
	Sun, 14 Mar 2010 05:49:54 -0700 (PDT)
Received: from debian.bg45.phnet (74.101.202.62.cust.bluewin.ch
	[62.202.101.74])
	by mx.google.com with ESMTPS id 9sm6057424fks.56.2010.03.14.05.49.52
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 14 Mar 2010 05:49:52 -0700 (PDT)
Message-ID: <4B9CDB68.60202@gmail.com>
Date: Sun, 14 Mar 2010 13:49:44 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <Pine.BSM.4.64L.1003062151410.17391@herc.mirbsd.org>
In-Reply-To: <Pine.BSM.4.64L.1003062151410.17391@herc.mirbsd.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig03BFA84FE768825B2E901C62"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix =?utf-8?b?4oCcVVVJROKAnSBnZW5lcmF0aW9uIGluIGdy?=
 =?utf-8?q?ub-mkrescue?=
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
X-List-Received-Date: Sun, 14 Mar 2010 12:49:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig03BFA84FE768825B2E901C62
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thorsten Glaser wrote:
> Hi,
>
> my copy of Ecma 119 at least states that byte 17 is the time zone
> offset of the modification time which you use as =1CUUID=1D. It is set
> to 0 by your variant of mkisofs, and I=19m going to apply the same
> to makefs(8) so that it can be used instead. Hence, we should ask
> date(1) to give us Universal Time instead of local.
>
Applied. Thanks.
> For the record (not relevant for this diff, I think), I do have
> copyright assignment papers with the FSF standing (from earlier
> work on things like libtool, gcc, &) and, if desired, extend it
> to work on GRUB (either version) hereby.
>
> bye,
> //mirabilos

-------------------------

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig03BFA84FE768825B2E901C62
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuc228ACgkQNak7dOguQgm/CAD/crieNVaqo3Jm1UryNJdRDxBC
Ny172xN7J8KMFk2z47UA/ie2qPb9i+jWDP2tayLnk0Z2wU9WlcXNg5ppoR3QkPx6
=YPk0
-----END PGP SIGNATURE-----

--------------enig03BFA84FE768825B2E901C62--


