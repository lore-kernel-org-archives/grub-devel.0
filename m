Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me5c8-0000nx-OP
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 07:15:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me5c4-0000nI-U6
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:15:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me5c3-0000mq-Lv
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:15:23 -0400
Received: from [199.232.76.173] (port=40507 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me5c2-0000mX-IY
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:15:22 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:55111 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1Me5c2-0008Du-98
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:15:22 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id D5BAD7E2F6
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 13:15:19 +0200 (SAST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=FnOdiopZtp1yN
	uC26I96hXXc+rk=; b=sM8UE+I0SOPzlwBL5N9fCA0C/0BZyK3gtbjPLkayNz2SZ
	w8EhFY8+oneqepXLKbQk4SSfrqMja2Gwd6eoqhwfZUqEjxLL6sknwXnSdtA08m82
	D/rUU8HSbc3GmtUMd12G3yITbw7kCDzwOyyXoJd04pIAAIJ+Lcu4CzrQT2WWmo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=Q3qbBtB
	B7fMhSf0mQBcUCAm/aFdhidGymMuSbN62LHz0XUh+HrVM3ozjAbCdRQPybeU7dHt
	yag2gty6WrP1g5xuOquTfgd5Xr/oWows57yT5FNw/VD1UeO9icQGbo9LzrXR6yqx
	i/fBX+XVbOTxPQT2zztsupM3y+SqDLD2syR8=
Received: from molech (dsl-241-125-225.telkomadsl.co.za [41.241.125.225])
	by mail.mene.za.net (Postfix) with ESMTPSA id 0263A7E2EE
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 13:15:19 +0200 (SAST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 20 Aug 2009 13:15:04 +0200
User-Agent: KMail/1.9.10
References: <4A8BDB5B.5000407@labri.fr>
	<200908201033.21202.michael@gorven.za.net>
	<a5d587fb0908200358j1a5a279as4175b322361b261b@mail.gmail.com>
In-Reply-To: <a5d587fb0908200358j1a5a279as4175b322361b261b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart3754391.SkNARUPa5p";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200908201315.13428.michael@gorven.za.net>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 Aug 2009 11:15:26 -0000

--nextPart3754391.SkNARUPa5p
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Thursday 20 August 2009 12:58:50 Michal Suchanek wrote:
> How does TPM protest your machine from physical access? I thought it's
> a small chip somewhere on the board, not a steel case around the
> machine.

The TPM can be configured to only divulge the secret once it's been proven=
=20
that only the intended software is running.

=2D-=20
http://michael.gorven.za.net
PGP Key ID 1E016BE8
S/MIME Key ID AAF09E0E

--nextPart3754391.SkNARUPa5p
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASo0wQYOxIz1l+OmhAQrrLg/+IrsemIqOb4Xvf5PF3Ae34aoKfZzpf9Qa
glt9b2kOdnaPRCh4Xd+q81gOxB56lz7CYXpeG+WJqZrysfbx8VcQn0lLpkrxqvkD
CWM/zsdZjx2DZzC6mQALy32e/s3GWeZjckUS1iGYG4pN9D/cNrrVsoksHr9bC4y/
oyg9alZcgKxdPmBWKb1FGsnzVVAhnN1vIa/x8sh3hBL8GbYsFLRiWIXfk7NPRDOX
Q++8MGtQelvAyZJN+0RMy32lN4Vvvd88vz6lmpyXOQEbsTJBEDYn6pAJqO8tmrbc
fXBxhQv5QrLc5QpPT2j2xy5mu10LFbzrHSXs2oW/0E5nvmAlWBiJaSUhaWyPlzCr
Eg8jq9VbyRBCB0UK/CvO5TbIHmQru5eYuTk3+HN5Fu/TSw7e/m6KU++m9Eyxrgr5
cjUHZi2kiAettRvNTRevszboc97KZfAZMZyXpxlt5CSucj7nc918XXg5ptD6XWqN
ZlbhR/MlSocdtc4h4exwZPnAKzOJ1Azt4MR8ITUJ+drMbesgqHnMk2GT2afKR4u/
DSCF9zhXwQYRUcVbhOCj863TrOj4NLYnBQQ+IWXsJ5sthcCqPh93gaCLTjYt0iXt
/LQnWkaqRmV1FyXmJ2Br4/YFkJNQOJFTUzsAXwlHuyknA0KDTD/B1yszft71lBVK
iqpu14wj/ls=
=4mEK
-----END PGP SIGNATURE-----

--nextPart3754391.SkNARUPa5p--


