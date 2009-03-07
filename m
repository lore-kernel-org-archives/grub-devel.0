Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lg20V-0006Ip-Co
	for mharc-grub-devel@gnu.org; Sat, 07 Mar 2009 14:16:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lg20T-0006IB-SQ
	for grub-devel@gnu.org; Sat, 07 Mar 2009 14:16:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lg20R-0006Gz-UM
	for grub-devel@gnu.org; Sat, 07 Mar 2009 14:16:21 -0500
Received: from [199.232.76.173] (port=60599 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lg20R-0006Gw-Qv
	for grub-devel@gnu.org; Sat, 07 Mar 2009 14:16:19 -0500
Received: from fg-out-1718.google.com ([72.14.220.157]:33400)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <plr.vincent@gmail.com>) id 1Lg20R-0005Ku-9Z
	for grub-devel@gnu.org; Sat, 07 Mar 2009 14:16:19 -0500
Received: by fg-out-1718.google.com with SMTP id l27so662824fgb.30
	for <grub-devel@gnu.org>; Sat, 07 Mar 2009 11:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:to:subject:date
	:user-agent:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id;
	bh=Ns8acDrQ8IElFggTew7liIsnMDfIZmLiMpH/LT3ofJ4=;
	b=b6Crmqq2PR1FRwBAU2+WajhE5XlMCObqZH/Vr/9hJdNIonzALaT1D83LE+EOha/PeU
	eqCUu5szXCI/cACAVgR/1jvxRlxeARqe5TOYZHhWVi97ibF9KjlUslIfpbfvk875HSLu
	AVp1n3MncAhBpxNB/ulbQplRtgypSVgeuMnus=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:to:subject:date:user-agent:references:in-reply-to:mime-version
	:content-type:content-transfer-encoding:message-id;
	b=WfVvJWw+yN+Jwgkaml1+9++uGA+wxXyVMeEALpa0jFNOF/Lj8iIPmTjU83qEuTsdEF
	WfAahDa3AE2SEsJXWrVRvvw+EzY1dfZMtQyk9+TwGGBU5g8G5+Yy1yMz/0oHxs6JGEqr
	KRyMGjSo0rHYYo9ejA7nmSLni770q088KVDU8=
Received: by 10.86.95.8 with SMTP id s8mr2860457fgb.16.1236453376231;
	Sat, 07 Mar 2009 11:16:16 -0800 (PST)
Received: from x2 (ALille-154-1-23-139.w86-196.abo.wanadoo.fr [86.196.14.139])
	by mx.google.com with ESMTPS id 4sm1348990fge.24.2009.03.07.11.16.15
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 07 Mar 2009 11:16:15 -0800 (PST)
From: Vincent Pelletier <plr.vincent@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 7 Mar 2009 20:16:07 +0100
User-Agent: KMail/1.9.9
References: <20090304.173209.205614276.davem@davemloft.net>
	<20090306.163847.69930483.davem@davemloft.net>
	<20090307103736.GC20540@thorin>
In-Reply-To: <20090307103736.GC20540@thorin>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart4289180.h6pDn1dGLJ";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200903072016.13346.plr.vincent@gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 0/10]: Respin of sparc patches.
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
X-List-Received-Date: Sat, 07 Mar 2009 19:16:22 -0000

--nextPart4289180.h6pDn1dGLJ
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Le Saturday 07 March 2009 11:37:36 Robert Millan, vous avez =E9crit=A0:
> I'm not sure how many of us are experienced with sparc (Vincent?  Who
> else?).

I wouldn't call me experienced, except if it only means that I did=20
experimentation with that arch :) .

> I'm very interested to see proper sparc support completed/merged.  Your
> effort is much appreciated.

+1

=2D-=20
Vincent Pelletier

--nextPart4289180.h6pDn1dGLJ
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEABECAAYFAkmyx/cACgkQFEQoKRQyjtU06QCgguxIV+jXWxnxAtn1HjWEJo8m
YhEAn3c24O4PT14s3vBarFjVnDb/RLQT
=OqQ5
-----END PGP SIGNATURE-----

--nextPart4289180.h6pDn1dGLJ--


