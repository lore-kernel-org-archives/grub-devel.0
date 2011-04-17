Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QBMhK-0006Ge-F5
	for mharc-grub-devel@gnu.org; Sun, 17 Apr 2011 03:47:10 -0400
Received: from eggs.gnu.org ([140.186.70.92]:53199)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBMhI-0006GY-M7
	for grub-devel@gnu.org; Sun, 17 Apr 2011 03:47:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBMhH-0000rk-Mb
	for grub-devel@gnu.org; Sun, 17 Apr 2011 03:47:08 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:37126)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBMhH-0000rg-IU
	for grub-devel@gnu.org; Sun, 17 Apr 2011 03:47:07 -0400
Received: by wyf19 with SMTP id 19so3889349wyf.0
	for <grub-devel@gnu.org>; Sun, 17 Apr 2011 00:47:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=wSAnpVXGanbyhL3O5uckvhFhsD7QCza1EsB6wPaS/GU=;
	b=ZDDVGmKYBWadjlqnQJnTO7Y22ba+HJSYaz//CHWIO66/hNHj0W2Zlsy3IqaIfxHdbl
	1sCXZ//Nru9MNGVTcyMdzNqtQ52uOPQ8Q9DjNwV9PX/l4HP21y0P4oZ17t01iMsr45eF
	nBtv1hTk/8jNr2uHGpLZQrZAN881ZO8V3oGo8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=h82u2UOk2WYsCeVPEntCOqri9j3xSRUYNaZP8UUQkk9VD5UBtTq60M69J/im0uRxKV
	SJd4iFS5H3Z+9BXxWZm1ms1ElQOeIyjPVTb8s43xlnmwrSIoHR0JuvxpLL3BLWYMq0h9
	UcR5tLV19u4I1pxVJUDCHRBDkOF1pZR3S+xc8=
Received: by 10.216.143.134 with SMTP id l6mr1161264wej.2.1303026426829;
	Sun, 17 Apr 2011 00:47:06 -0700 (PDT)
Received: from debian.x201.phnet (gprs45.swisscom-mobile.ch [193.247.250.45])
	by mx.google.com with ESMTPS id
	r80sm2014934wei.39.2011.04.17.00.47.03
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 17 Apr 2011 00:47:05 -0700 (PDT)
Message-ID: <4DAA9AF3.8040509@gmail.com>
Date: Sun, 17 Apr 2011 09:46:59 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: How can write the menu grub on the right in arabic language?
References: <BANLkTikc+Jh-cC_5Hu61bPgtmJDyzoaNjw@mail.gmail.com>
In-Reply-To: <BANLkTikc+Jh-cC_5Hu61bPgtmJDyzoaNjw@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig99B83A6304EBE3EAB01A3FE1"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 17 Apr 2011 07:47:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig99B83A6304EBE3EAB01A3FE1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 17.04.2011 09:32, Elham Rastgoo wrote:
>  When I write the menu grub in arabic language and move title to  the
> right
>    in grub.cfg , it just stays on  the left :(
>    Whereas I can move english title to the left or right !!!
>    why??
What exactly do you do? Can you attach your configfile/themes in question=
?
>    I use grub-1.99~rc
>    --
>    Best Regards
>    E.R
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig99B83A6304EBE3EAB01A3FE1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2qmvMACgkQNak7dOguQgnChQD/ZvYgTu1gqOpB8llkQhW89ppz
7orgQVGuBvtzKeDrULgBAJYymhVJjJtH44ZIKVD2n/ci0frzFBpT2GlWm+zcOo/q
=iFff
-----END PGP SIGNATURE-----

--------------enig99B83A6304EBE3EAB01A3FE1--

