Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1It5fp-0000Wd-74
	for mharc-grub-devel@gnu.org; Fri, 16 Nov 2007 13:12:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1It5fm-0000WG-Ol
	for grub-devel@gnu.org; Fri, 16 Nov 2007 13:12:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1It5fl-0000VW-3b
	for grub-devel@gnu.org; Fri, 16 Nov 2007 13:12:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1It5fk-0000VN-VI
	for grub-devel@gnu.org; Fri, 16 Nov 2007 13:12:09 -0500
Received: from ug-out-1314.google.com ([66.249.92.172])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <plr.vincent@gmail.com>) id 1It5fk-0003mL-Cn
	for grub-devel@gnu.org; Fri, 16 Nov 2007 13:12:08 -0500
Received: by ug-out-1314.google.com with SMTP id a2so716140ugf
	for <grub-devel@gnu.org>; Fri, 16 Nov 2007 10:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:from:to:subject:date:user-agent:references:in-reply-to:mime-version:content-type:content-transfer-encoding:message-id;
	bh=U15G+tFRye24QiLcRkVEbJlfPtR+CucpWRJY27hkhVo=;
	b=PYWBqKlSkmdBnHftad7+jjoW9L12aFAXr1ujcFoxVyZGVfHDx2Wwogi5zWzZ1/VR1v/XA7OveSfJGdmOBdBjPxW20yRrbCBmHcuxgK0DYI6UelChpHsZIn4s+LhUk93MaoFjcFnYP/kVhaV+yhkJ1ftAnppu3mHL6TinRLIqN7Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:from:to:subject:date:user-agent:references:in-reply-to:mime-version:content-type:content-transfer-encoding:message-id;
	b=Yl/UOeWiKXVSTVJNSHEK76Q7tdcfYYCj6Kr2ZHhCNAb0trpgKvEhA/uggK69hW4lRxRv0RMmvo2+W6OPY/8DxvgIxuQqUpdDe5YRqlgV9vxMqpeUa+4euZoNaSByfA9HTuBnyIrT11fmFpog7IG6GyV6iDWK+N8266uMEiDn1yY=
Received: by 10.67.195.14 with SMTP id x14mr1197858ugp.1195236727042;
	Fri, 16 Nov 2007 10:12:07 -0800 (PST)
Received: from x2 ( [90.7.248.44])
	by mx.google.com with ESMTPS id p9sm4770801fkb.2007.11.16.10.12.04
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 16 Nov 2007 10:12:05 -0800 (PST)
From: Vincent Pelletier <plr.vincent@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 16 Nov 2007 19:11:58 +0100
User-Agent: KMail/1.9.7
References: <473b2b28.1219360a.64b9.ffffcf33SMTPIN_ADDED@mx.google.com>
	<20071115204352.9A4AE94078@bigbox.boeglin.org>
In-Reply-To: <20071115204352.9A4AE94078@bigbox.boeglin.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2548723.4BHJmpraKR";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200711161912.02135.plr.vincent@gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: HOWTO needed: how to add my own module to making list?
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
X-List-Received-Date: Fri, 16 Nov 2007 18:12:11 -0000

--nextPart2548723.4BHJmpraKR
Content-Type: text/plain;
  charset="iso-8859-15"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Le Thursday 15 November 2007 21:43:52 Alexandre Boeglin, vous avez =E9crit=
=A0:
> Actually I think that calling make should be enough tu rebuild the .mk
> file. Else, you can just remove the .mk file and invoke make to have it
> rebuilt from the .rmk file.

AFAIK, you must invoke ./autogen.sh to regenerate .mk files.

=2D-=20
Vincent Pelletier

--nextPart2548723.4BHJmpraKR
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHPd1yFEQoKRQyjtURAv2GAKCXCVyi1BeQTfacJdJfHVO+wnBluwCfV6am
soZybPLdCj7D/Z5izWvMETA=
=tBPn
-----END PGP SIGNATURE-----

--nextPart2548723.4BHJmpraKR--


