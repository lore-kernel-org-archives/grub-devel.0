Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBbnw-0008WG-Qg
	for mharc-grub-devel@gnu.org; Fri, 20 Nov 2009 17:18:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBbnu-0008W0-E7
	for grub-devel@gnu.org; Fri, 20 Nov 2009 17:18:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBbnq-0008VY-TN
	for grub-devel@gnu.org; Fri, 20 Nov 2009 17:18:10 -0500
Received: from [199.232.76.173] (port=60724 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBbnq-0008VV-QG
	for grub-devel@gnu.org; Fri, 20 Nov 2009 17:18:06 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:55886)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NBbnq-0002sH-Dn
	for grub-devel@gnu.org; Fri, 20 Nov 2009 17:18:06 -0500
Received: by bwz7 with SMTP id 7so4118049bwz.26
	for <grub-devel@gnu.org>; Fri, 20 Nov 2009 14:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=FpIarGTbzV741Dt0fAk66pd7GXq+nRSKvPz0W60e3ew=;
	b=ryW0pj/Wg+fWN/Gqt/HkouLJ9cN7ONeXugEVREA2RCC3S7l8uqeID5Wc8X23iK6R5y
	aqrFhU3lxTp43jrYLlxr1AYcTSqapbqLN2UgZaWWGENiNUY3OjHmV1iUSUo7BghLqnXn
	Q5iVAofKjfC87NK84WMru/Edf8E7xCbkEh0I0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=Q7sXgacB905W8s7VQPzVKIyN6GMgLsZUFNKL4BIzj+Eo619+7ikKnZmrepsOa8Dihu
	MweMYGOmCExgCsJ9B2EGF/04ePNHkGJdDwMGv2IUvAsvFLSv3plUpzZ/7t/4SbRwLKf4
	KGEtc3bDtBRszEGsWbZvraUZHgSfzl4uVG0yU=
Received: by 10.204.27.21 with SMTP id g21mr1814012bkc.133.1258755484779;
	Fri, 20 Nov 2009 14:18:04 -0800 (PST)
Received: from debian.bg45.phnet (gprs01.swisscom-mobile.ch [193.247.250.1])
	by mx.google.com with ESMTPS id 14sm548301bwz.5.2009.11.20.14.18.03
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 20 Nov 2009 14:18:04 -0800 (PST)
Message-ID: <4B07158F.2020404@gmail.com>
Date: Fri, 20 Nov 2009 23:17:51 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>, 
	Colin D Bennett <colin@gibibit.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig38E1FA1E5EBEF6EA7A3398F2"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: gfxmenu available in experimental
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
X-List-Received-Date: Fri, 20 Nov 2009 22:18:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig38E1FA1E5EBEF6EA7A3398F2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. After various delays with various cause I'm proud to
announce the availability of Colin's gfxmenu into experimental branch of
grub2.
Experimental branch is a bzr branch available at
http://bzr.savannah.gnu.org/r/grub/branches/experimental/ and of which I
was appointed as developper in charge. It's use is to hold the code
which needs testing or various fixes before being merged in mainstream
but is generally good. Let's hope it will accelerate developpement avoid
the code being put on hold too long and (together with bazaar) enhance
collaboration.
gfxmenu is a project done by Colin D Bennett during Google Summer of
Code 2008 edition for adding GUI menu support for GRUB2. More infos are
available at http://grub.gibibit.com/
Google Summer of Code is an event sponsored and organised by Google with
aim to promote Free Software developpement by paying students for
implementing goals approved by various Free Software projects.
Known issues with gfxmenu:
1) It's slow. At least in qemu. More things are repainted than really nee=
ded
2) Menus aren't multi-resolutin adapted. We probably need the ability to
specify coordinates in percents of width/height rather than in pixels
Example menu is available at
http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz . It's not yet
decided whether central repository for themes will be created.
GRUB developpers kindly request you to test experimental branch and
report any bugs. Ideas and patches are of course welcome. But please
retain from comments on what should be our priorities since developers
spend their free time on what they feel is interesting/funny/useful. If
you really want something to be done you have only 3 ways to do it:
1) Do it yourself. Patches are welcome.
2) Hire someone to do it. Many grub2 developpers including myself accept
paid jobs in Free Software.
3) Forbid your kids to do it. New generation of Free Software devs is
welcome

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig38E1FA1E5EBEF6EA7A3398F2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksHFZcACgkQNak7dOguQgmNOgEAmLMfMt3zDlGtq3GyEQ3Vefh5
RAGo0OqBHCM8GcdMYl8A/Ra9h3uiRgPA3bF0OqB90lmSJ3/lG4/z5K9+48vksp8X
=y/fx
-----END PGP SIGNATURE-----

--------------enig38E1FA1E5EBEF6EA7A3398F2--


