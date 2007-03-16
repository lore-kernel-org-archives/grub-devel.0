Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HSGc2-0001LW-Mm
	for mharc-grub-devel@gnu.org; Fri, 16 Mar 2007 13:53:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HSGc0-0001LQ-Pv
	for grub-devel@gnu.org; Fri, 16 Mar 2007 13:53:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HSGby-0001LE-CZ
	for grub-devel@gnu.org; Fri, 16 Mar 2007 13:53:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HSGby-0001LB-7G
	for grub-devel@gnu.org; Fri, 16 Mar 2007 12:53:06 -0500
Received: from mu-out-0910.google.com ([209.85.134.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <plr.vincent@gmail.com>) id 1HSGap-000284-Ic
	for grub-devel@gnu.org; Fri, 16 Mar 2007 13:51:55 -0400
Received: by mu-out-0910.google.com with SMTP id w1so914792mue
	for <grub-devel@gnu.org>; Fri, 16 Mar 2007 10:51:53 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:from:to:subject:date:user-agent:references:in-reply-to:mime-version:content-type:content-transfer-encoding:message-id;
	b=N+rDYikXALsCCoBTqKpjpdbiNqZF467sxQPi3bwcC94uE2i6tu303HpTuHjbWVwKGFI49XVtngq2KvSysIMnqNdoxqZE8Kr6TQsiQWHS0cYLltkOa43eE4TtSMC99enOHL0txNPklj3T4t8iV4wNluJFPJL+Dsz9mvve5LqkAg4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:from:to:subject:date:user-agent:references:in-reply-to:mime-version:content-type:content-transfer-encoding:message-id;
	b=riiDje8Nkxc3t98Oum1Kx3Y9k8d/AoTas3WF3xnN82QIaV9Z3IAY5RFZQICk0kBzelAtq3VbTDl4mCYC4616yPmh7fvmdaw3mzD40l3kJP4+5CN0LkWqMU+uvkbBRzqahKJg0SUDBYle7FOnlTO7h2Tl+svZ5s7BpvV9/C3D2zE=
Received: by 10.82.188.15 with SMTP id l15mr3672544buf.1174067513526;
	Fri, 16 Mar 2007 10:51:53 -0700 (PDT)
Received: from x2 ( [90.7.112.46])
	by mx.google.com with ESMTP id e9sm7519038muf.2007.03.16.10.51.51;
	Fri, 16 Mar 2007 10:51:51 -0700 (PDT)
From: Vincent Pelletier <plr.vincent@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 16 Mar 2007 18:51:43 +0100
User-Agent: KMail/1.9.5
References: <9f50a7a00703160002rbadfb70m55120d7602cd0c96@mail.gmail.com>
In-Reply-To: <9f50a7a00703160002rbadfb70m55120d7602cd0c96@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart10775837.gEcmUNuMmm";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200703161851.49522.plr.vincent@gmail.com>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: How to generate .mk files from .rmk file ?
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
X-List-Received-Date: Fri, 16 Mar 2007 17:53:09 -0000

--nextPart10775837.gEcmUNuMmm
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Le vendredi 16 mars 2007 08:02, Jerone Young a =E9crit=A0:
> Exactly how do you generate a .mk file from the .rmk files. What is
> the ruby command line to do this?

=46rom the root of the working copy:
=2E/autogen.sh

=2D-=20
Vincent Pelletier

--nextPart10775837.gEcmUNuMmm
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD4DBQBF+tk1FEQoKRQyjtURAtPgAJ9Iy9eKcCPp09tq8TJIHTYINkXOdACWNaBm
z5pDswj7ZZ/ajK5Er+TBgw==
=dqGi
-----END PGP SIGNATURE-----

--nextPart10775837.gEcmUNuMmm--


