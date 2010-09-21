Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oxr35-0000JB-Mk
	for mharc-grub-devel@gnu.org; Mon, 20 Sep 2010 20:49:31 -0400
Received: from [140.186.70.92] (port=34959 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oxr33-0000GY-4J
	for grub-devel@gnu.org; Mon, 20 Sep 2010 20:49:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oxqtk-0001jN-Ur
	for grub-devel@gnu.org; Mon, 20 Sep 2010 20:39:54 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:50959)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oxqtk-0001jE-JW
	for grub-devel@gnu.org; Mon, 20 Sep 2010 20:39:52 -0400
Received: by fxm12 with SMTP id 12so1341826fxm.0
	for <grub-devel@gnu.org>; Mon, 20 Sep 2010 17:39:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:x-enigmail-version:content-type;
	bh=I3E1ok2Z8enCL+/5X3wECdUiaICCO0MWAKRWDlOTdz8=;
	b=TFDfNsMluH7o8msTLZQNmbDPDz7JbIZriW7d8amrc4a2mEdWzXFwOhNt0HHfugZ1lE
	MwKIqlk6VstLNbVDbqy07Kfy2IK16nsUi/z3euPv8V/QaBEYsgqcJ11EGdQ0iXRG17Fo
	rp3vFlUxMpIT3Q3GBAtq6wDXmo1CO3hCIpcAo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	b=F4qyC4Pt3jMMXr61oOGeZn8nj/i92XqNVvkIPSe7W/ze9q95933z2Y9t6pOSWGUSt5
	e0N9u4nRlnStbNFxeBOvX5DMu4Y60UsX4M0vUp9/JO0oKtXTY3H3k9QikbhhnfWMgCyQ
	7KURQd79JlAbO2Wwp5fxK+n68QsLIp+g0iPNw=
Received: by 10.223.115.19 with SMTP id g19mr5321927faq.70.1285029591242;
	Mon, 20 Sep 2010 17:39:51 -0700 (PDT)
Received: from debian.bg45.phnet (127-189.203-62.cust.bluewin.ch
	[62.203.189.127])
	by mx.google.com with ESMTPS id c20sm3303117fak.33.2010.09.20.17.39.48
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 20 Sep 2010 17:39:50 -0700 (PDT)
Message-ID: <4C97FED4.2000208@gmail.com>
Date: Tue, 21 Sep 2010 02:39:48 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig7A796936C8F0BBA684952DDB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: 1.99 Release freeze
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Sep 2010 00:49:30 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig7A796936C8F0BBA684952DDB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello. A I announced before the release freeze happens at the end of
20th September. Now it's 21st September 0:26 UTC and so I officially
announce main trunk as frozen.  Only bugfixes and documentation updates
are to be done from now on to the trunk. Also patches that were approved
before freeze are still allowed in. According to my notes they are:
- "[PATCH] Handle partition devices without corresponding disk devices"
09/10/2010 06:33 PM +0100
- "[PATCH] USB serial - missing configuration" 09/15/2010 07:58 AM +0200

Also some of the improvements have a big importance/effort ratio so as
of exception they are allowed to go in:
- Detecting LVM/RAID without device.map.
- Compressing core on yeeloong
- Implementing new part of multiboot2 specification.
- Networking by Manoelo Rebelo Abranches.
- Writing embedding zone using Reed-Solomon.
- Using cache on yeeloong for videocard.
- Changing video IDs in linux loader.
- Reenabling extras

I know this list is longer than it should be but unfortunately I
couldn't finish/review them in time.

Further exceptions can be granted on case-by-case basis. And of course
the developpement in experimental can continue but I recommend everyone
to do testing and bug-hunting.

I changed version to 1.99~beta0 but I don't do any upload because of
these missing parts and known bugs.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig7A796936C8F0BBA684952DDB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkyX/tUACgkQNak7dOguQgmZ+QEAkzceWlv9ispMJ0jXfb7a3utg
FASthIzn4iEMhO3RGNkA/A4HQv4d2onTrMHF9eHkXORUB+W69GAiPG/IdK/PxAmE
=w536
-----END PGP SIGNATURE-----

--------------enig7A796936C8F0BBA684952DDB--

