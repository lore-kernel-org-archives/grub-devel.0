Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NvAIq-0001ct-R6
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2010 10:14:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NvAIn-0001c7-GX
	for grub-devel@gnu.org; Fri, 26 Mar 2010 10:14:21 -0400
Received: from [140.186.70.92] (port=36401 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NvAIi-0001a8-Pf
	for grub-devel@gnu.org; Fri, 26 Mar 2010 10:14:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NvAIh-0007H0-Pe
	for grub-devel@gnu.org; Fri, 26 Mar 2010 10:14:16 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:59618)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NvAIh-0007Gl-J4
	for grub-devel@gnu.org; Fri, 26 Mar 2010 10:14:15 -0400
Received: by bwz19 with SMTP id 19so219051bwz.26
	for <grub-devel@gnu.org>; Fri, 26 Mar 2010 07:14:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=tBnDlZJTC8mXogPP/+Pp1MykMrkpZw4NbOQkMnm+/Xc=;
	b=rMc2jmLjVufBVKg6d7Z+o0YtgPr2vXV9HPkq+hJQXYqVcdhqzRorF8dc4p2zuJqjJF
	iM1Jbx5e1fyq0XqJfu+RAwJiZu+pZOZqbOsV22a55mlnH0r1ROClQ06noiZgbbQUyGwc
	JdGXypyYrJdC87HYwwlaZkiuQLUI8JZcXhKWQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=pFaQxuwj8POh3S8iWlKvEaQffC2nFnrfXZBVw9+HF+QcQSyL4HvBxS3qnBZASq6CVt
	d7Fw2LkDMHGfC+Nq/L7FkoMyGGdXLoogXcca0jbPkgKuhTIvBC0+nYn1SX+omEvw33SH
	LuVqIz2ffMBvhelAyZkUyZeV9Dybzrtliyj8M=
Received: by 10.204.161.208 with SMTP id s16mr1102667bkx.187.1269612853131;
	Fri, 26 Mar 2010 07:14:13 -0700 (PDT)
Received: from debian.bg45.phnet (gprs29.swisscom-mobile.ch [193.247.250.29])
	by mx.google.com with ESMTPS id 13sm540452bwz.3.2010.03.26.07.14.10
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 26 Mar 2010 07:14:11 -0700 (PDT)
Message-ID: <4BACC126.9020700@gmail.com>
Date: Fri, 26 Mar 2010 15:13:58 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <affa79921003160545k33c4403dg1845774c154bf453@mail.gmail.com>
In-Reply-To: <affa79921003160545k33c4403dg1845774c154bf453@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig660791CCDC2BCE1795BB7FE5"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] support for "elif" in grub script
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
X-List-Received-Date: Fri, 26 Mar 2010 14:14:22 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig660791CCDC2BCE1795BB7FE5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Deepak Vankadaru wrote:
> Hi
>
> This is my patch submission after a while. I have submitted fixes for
> grub_printf in the past, which is still pending on merge conflicts.
>
grub_printf enhancements were considered unnecessary. grub_printf is
size-constrained and additional functionality is added to it only if
there is a good reason for it.
> Attached patch contains changes on top of "for-loops" branch to
> support "elif" construct in grub script. Please review and let me know
> if anything else needs to be done to get this comitted.
Looks good except absence of ChangeLog entry and that it doesn't apply
to current trunk. Can you fix those?
>
> Thanks
> Deepak
>
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig660791CCDC2BCE1795BB7FE5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuswS0ACgkQNak7dOguQgnbTwD/fgcZFfWHBNjnu0EE1Sv+GARS
KUPVhD/KJEHtj0o58hIA/jydp9E+qRMyI6n0D/1YWpC6Cjg92bYzoFvhPgk5aq1Y
=CyTE
-----END PGP SIGNATURE-----

--------------enig660791CCDC2BCE1795BB7FE5--


