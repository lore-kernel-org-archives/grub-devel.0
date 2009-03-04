Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LewQ3-00043D-P0
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 14:06:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LewPz-0003zr-IT
	for grub-devel@gnu.org; Wed, 04 Mar 2009 14:06:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LewPw-0003wb-RF
	for grub-devel@gnu.org; Wed, 04 Mar 2009 14:06:11 -0500
Received: from [199.232.76.173] (port=56492 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LewPw-0003wG-FF
	for grub-devel@gnu.org; Wed, 04 Mar 2009 14:06:08 -0500
Received: from mail-bw0-f172.google.com ([209.85.218.172]:40771)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <plr.vincent@gmail.com>) id 1LewPv-00066S-6i
	for grub-devel@gnu.org; Wed, 04 Mar 2009 14:06:08 -0500
Received: by bwz20 with SMTP id 20so2936274bwz.42
	for <grub-devel@gnu.org>; Wed, 04 Mar 2009 11:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:to:subject:date
	:user-agent:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id;
	bh=IY3mq2gNv8C/ZaPduZst6b9PhoN52+e9uioV7yq/wgA=;
	b=t9QBCNHR7XK+LFA/WnxxRf5Rf7b4agv/fAbHjk7uf9yu5ESrgesnXj02gaxg9RUhWg
	juuWLOMzRVqq1usW5QvdocZ5U5RS90zcQEEC/ukzLL2+jgSCa3JVto7utWhU0gokT+n6
	r8i14sPUZR+vv0ivfwZrNaTHCri5H8MawIrts=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:to:subject:date:user-agent:references:in-reply-to:mime-version
	:content-type:content-transfer-encoding:message-id;
	b=FAHSnWWItseSWQSrzzXTfUH6QCt1YD0KszigxcAFjh80zm3g3KHSj/RTkKOtsikS9i
	IyNrBjQTVbU86GaNtHxTyip8OMFkHYLuTSHwbNwP6gdiIPFLAAkEA/Ng1diihwr5nuUt
	NNMC4bXZr9xYtRH1cf1CnXzYLJ3PyCFch4kpg=
Received: by 10.223.115.146 with SMTP id i18mr204012faq.6.1236193564163;
	Wed, 04 Mar 2009 11:06:04 -0800 (PST)
Received: from x2 (ALille-154-1-23-139.w86-196.abo.wanadoo.fr [86.196.14.139])
	by mx.google.com with ESMTPS id
	k29sm5844778fkk.36.2009.03.04.11.06.03
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 04 Mar 2009 11:06:03 -0800 (PST)
From: Vincent Pelletier <plr.vincent@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 4 Mar 2009 20:05:56 +0100
User-Agent: KMail/1.9.9
References: <20090303.181539.225802738.davem@davemloft.net>
In-Reply-To: <20090303.181539.225802738.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart15653123.rEEbez7CvO";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200903042006.00458.plr.vincent@gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 7/7]: Get cob-webs out of sparc64-ieee1275.rmk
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
X-List-Received-Date: Wed, 04 Mar 2009 19:06:13 -0000

--nextPart15653123.rEEbez7CvO
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Le Wednesday 04 March 2009 03:15:39 David Miller, vous avez =E9crit=A0:
> There is no way anyone tried to build the sparc target in
> years :-)

Literaly years. More than 3 I think.
I gave it a try ~2 1/2 years ago, and started writing a patch... And gave u=
p.
Thanks a lot for taking care of this. I had a very fun time discovering=20
sparc64 as I wrote it, and I stopped before making anything usable. I hope=
=20
you won't find too much bad code (sorry about that cache flush).

I guess I'll fire up my good ol' ultra 10 to celebrate this :) .

=2D-=20
Vincent Pelletier

--nextPart15653123.rEEbez7CvO
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEABECAAYFAkmu0RUACgkQFEQoKRQyjtVB9wCdG7BvZJOKgPH8Ghfspqkci0BI
IvgAoKOvowfh68iVBT05vv/SMZ9aNY2G
=/Wxo
-----END PGP SIGNATURE-----

--nextPart15653123.rEEbez7CvO--


