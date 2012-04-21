Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SLYlI-0006xd-BN
	for mharc-grub-devel@gnu.org; Sat, 21 Apr 2012 07:45:56 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42426)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SLYlC-0006vs-H7
	for grub-devel@gnu.org; Sat, 21 Apr 2012 07:45:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SLYl8-0005V2-8c
	for grub-devel@gnu.org; Sat, 21 Apr 2012 07:45:50 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:52366)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SLYl7-0005Us-Vb
	for grub-devel@gnu.org; Sat, 21 Apr 2012 07:45:46 -0400
Received: by wibhj13 with SMTP id hj13so1146851wib.12
	for <grub-devel@gnu.org>; Sat, 21 Apr 2012 04:45:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=A5DT9ZKASwzD5gzDDb0r8OdPGq2ktYW6lnRW4X1c68Q=;
	b=KBP6JzzXn0lMN1xXkAVK3fZeghm9m0st3oCdOLezJX4h0wzPjPQ1/N04ROvrCMVSWD
	nTEgDNSfDPTq7gThjLIGNjwyVmsjx959533YynRPn4tsDDOK6qX1ZBOkBhd9ZwojIyNT
	5h4tMbuQrRorDgww38V2ACDelwLclyp1+4kdn5KZVO7EldTHMr24EnPQLIf5j9jf4WF8
	fH4p/HwPHaw9KI1lV/o1jx/SW9k2K7VMLXgFAELgD/7kJu5uVPcnTFvOFunFuqd/ottA
	K1FVLrjuYBNcssvcvFfzbHj2zJFkw5BaoNPAVfynUFwgZQ2av51fQisAiCCquXCndEv5
	61HA==
Received: by 10.180.103.229 with SMTP id fz5mr17114711wib.0.1335008743825;
	Sat, 21 Apr 2012 04:45:43 -0700 (PDT)
Received: from debian.x201.phnet (100-30.203-62.cust.bluewin.ch.
	[62.203.30.100])
	by mx.google.com with ESMTPS id l5sm5076909wia.11.2012.04.21.04.45.41
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 21 Apr 2012 04:45:42 -0700 (PDT)
Message-ID: <4F929DE4.2040701@gmail.com>
Date: Sat, 21 Apr 2012 13:45:40 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Are Memory Maps sorted?
References: <CAD40709DOSPw5buAifj-84gtkzghHqzrM_4AZ0eifcwZGk0+xQ@mail.gmail.com>
In-Reply-To: <CAD40709DOSPw5buAifj-84gtkzghHqzrM_4AZ0eifcwZGk0+xQ@mail.gmail.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3281C3B1C2484CA47BA856F3"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Sat, 21 Apr 2012 11:45:54 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3281C3B1C2484CA47BA856F3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 21.04.2012 10:25, AlfaOmega08 wrote:
> Well, just as in the Subject, can we assume that Grub2 Memory Maps
> that the OS finds in the Tags are always sorted from the lowest base
> address to the highest?
>
Yes.
> Can we also assume that they do not overlap?
>
Yes
> I already noticed that on many (read "all I've been able to test on")
> PCs the memory maps will contain holes, zones of memory which use is
> unknown. Can this be considered a bug?
>
Holes are perfectly valid.
> Thanks.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig3281C3B1C2484CA47BA856F3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+SneQACgkQNak7dOguQgnezwD/aU79J68NJmjlIWi+f3g8QBxK
WdikKZNbDG2vv7da03gA/0M1vnHscubRTEcQsut1xubYDjvizK8BmDVtgWGZWmqK
=/y+m
-----END PGP SIGNATURE-----

--------------enig3281C3B1C2484CA47BA856F3--

