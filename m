Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5NiJ-0003kb-L4
	for mharc-grub-devel@gnu.org; Thu, 31 Mar 2011 15:39:27 -0400
Received: from [140.186.70.92] (port=45266 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5NN1-0007NJ-D6
	for grub-devel@gnu.org; Thu, 31 Mar 2011 15:17:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q5NN0-0004Eu-Hg
	for grub-devel@gnu.org; Thu, 31 Mar 2011 15:17:27 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:41129)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1Q5NMy-0004ER-13; Thu, 31 Mar 2011 15:17:24 -0400
Received: by wyf19 with SMTP id 19so2758450wyf.0
	for <multiple recipients>; Thu, 31 Mar 2011 12:17:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:x-enigmail-version:content-type;
	bh=tjICuV1+G+ASYeLdvy1pyasx4d/7kOGcEKK2EeBSvgo=;
	b=k46niZ0lugczuNLuUMq912KBfV58t7+4MEXNJ5YCyvSzkzjFAtDBQPyE4FuoFTpOWn
	QfJy89q/IVUgxs/64fMqNSEFSOFfIGadmAD3sMYZmX0xob+7LWr4YLRm6tso0HvrSG4V
	89jIC1oLHY1BvccBtmDehCUBz/RjSWsaQ3H/E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:x-enigmail-version:content-type;
	b=A6hw4wasyHPRElrfjAe3eFOwySUepnJ/Iu0OicDzLk/sVgZQN1VkTAGBEqUoPpWSvb
	PKKpQ0Y82wgBrpUhiFfwUmh1LbkErldRUvMt6Ts06qXQGiLmNdAWPMAYOPOypHWWw1pl
	sbRXFp9Ztjr/GRVisiOZVw9R8avkfmVIOi+0w=
Received: by 10.227.141.29 with SMTP id k29mr3053358wbu.150.1301599042760;
	Thu, 31 Mar 2011 12:17:22 -0700 (PDT)
Received: from debian.x201.phnet (gprs61.swisscom-mobile.ch [193.247.250.61])
	by mx.google.com with ESMTPS id p5sm839902wbg.28.2011.03.31.12.17.19
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 31 Mar 2011 12:17:21 -0700 (PDT)
Message-ID: <4D94D336.3020806@gmail.com>
Date: Thu, 31 Mar 2011 21:17:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Iceowl/1.0b1 Icedove/3.0.11
MIME-Version: 1.0
To: "Yoshinori K. Okuji" <okuji@gnu.org>, Felix Zielcke <fzielcke@z-51.de>,
	Robert Millan <rmh@gnu.org>, plr.vincent@gmail.com, chaac@nic.fi, 
	Colin Watson <cjwatson@debian.org>,
	Lubomir Rintel <lkundrak@v3.sk>, Yves Blusseau <blusseau@zetam.org>, 
	Colin D Bennett <colin@gibibit.com>,
	Marco Gerards <mgerards@xs4all.nl>, =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?=
	<gregoire.sutre@gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigFBF3B63CDCEA841515D85CD4"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
X-Mailman-Approved-At: Thu, 31 Mar 2011 15:39:25 -0400
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Your contributions to grub.enbug.org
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
X-List-Received-Date: Thu, 31 Mar 2011 19:17:29 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigFBF3B63CDCEA841515D85CD4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, when discussing after the temporary wiki problems it was decided
that it would be better to migrate the information from wiki into the
manual and developper manual where legal reasons permit. You have
contributed to the wiki, would you agree to consider that your
contributor agreement covers wiki as well?

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigFBF3B63CDCEA841515D85CD4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2U0zYACgkQNak7dOguQgmvEwD/Wy58JWpZNSPNF//r9hyphuuO
g5SjCN3nPCr0y8AQ5iIA/A91P9ZiYKepgvr3dbGHoAZXQFd74f8gihajpd8mBKgv
=2hkl
-----END PGP SIGNATURE-----

--------------enigFBF3B63CDCEA841515D85CD4--

