Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJ8d9-0007r3-Hr
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 11:09:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJ8d8-0007oH-C3
	for grub-devel@gnu.org; Wed, 16 Jul 2008 11:09:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJ8d6-0007kP-OG
	for grub-devel@gnu.org; Wed, 16 Jul 2008 11:09:21 -0400
Received: from [199.232.76.173] (port=40536 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJ8d6-0007kG-BC
	for grub-devel@gnu.org; Wed, 16 Jul 2008 11:09:20 -0400
Received: from wx-out-0506.google.com ([66.249.82.226]:21158)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KJ8d5-00079G-U6
	for grub-devel@gnu.org; Wed, 16 Jul 2008 11:09:20 -0400
Received: by wx-out-0506.google.com with SMTP id h28so2715822wxd.24
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 08:09:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=0jkCyclqzNZN+7i01wyzVzEaZXGMZgGebJMmWKmlwbA=;
	b=DmBh/OygXKBexJm0H2PsNG6Vp1VoMJjDEFYbu3Zfj6WIRJnj1rrAwbMIVxHnDX7PHy
	6WBlVJeZ1xymQrc07AS2ObPmsWQEszVq+CY1ZRJoTzS1uSVa7aPWkcQJ8bKare+dA7f+
	5yYkfIqG7RG9fLBwuM1GGFfQIcGiyNNOuwAcI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=Juw6UIrmWpc1hwW/0h0VVF4OviNW6ceKVKjx0TKUM0dF8KaqAPpNFm0FrdLnTgKxqv
	njXzU6zQyzFHZ3yUd6yFZ29xsYeLfm/svJ6FJo4d2ECcaOvoh8hPovjDpaO47X3Z4LuU
	rF/YApKb6yqm+UNu5BQN8NTVy9/dZGdQGeRpE=
Received: by 10.70.74.11 with SMTP id w11mr136648wxa.47.1216220959109;
	Wed, 16 Jul 2008 08:09:19 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id i14sm8856630wxd.37.2008.07.16.08.09.15
	(version=SSLv3 cipher=RC4-MD5); Wed, 16 Jul 2008 08:09:17 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1215282973.26019.183.camel@localhost>
References: <20080702142245.GA21064@thorin>
	<1215027160.9353.125.camel@localhost> <20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost> <20080704000829.GE4074@thorin>
	<1215135163.26019.44.camel@localhost> <20080704142125.GC2663@thorin>
	<1215182702.26019.130.camel@localhost> <20080704185723.GB32625@thorin>
	<1215204095.26019.142.camel@localhost> <20080705120757.GA1647@thorin>
	<1215282973.26019.183.camel@localhost>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-aY47qhb2E2s9Zh88NTvf"
Date: Wed, 16 Jul 2008 17:09:05 +0200
Message-Id: <1216220945.13612.13.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Wed, 16 Jul 2008 15:09:22 -0000


--=-aY47qhb2E2s9Zh88NTvf
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

I see the ext4 patch was checked in recently. Can the "forbid-incompat"
patch with the new, specific error messages be committed too then? I'm
submitting an updated version (i.e. against the current HEAD) because
new lines were added.

PS: does the ext4 patch add support for META_BG? it should be added to
the list of supported incompat features then.

--=-aY47qhb2E2s9Zh88NTvf
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASH4PEKSl+Fbdeo72AQJXDg/9Gnb5B3fg+Mm2/Nc6fWfVxrfYGyRSr5id
sZLxP4EM3Xxzu1IpxaUI0sk7PC5VNNmAgnGTMQVUPbV6uzuNDRCrgLUumWtY4NiE
he0le8ele/MzHEaYTii+ycFwYZ6/OwFgmdJxzlm4jMCZmMpJ6SXqqmejmv5xOZZA
/BwKctIiA5CjKGA1j7qHl9HhuD6CHkk7uUri/am3EJDHNQIH9mmFsmHMCKhePaH2
Br/E/VbziNJDqbfTtFhPbLn0JCPx+DGFSosuFncO3jyks5vznGGJjBog6sry1EvK
xO3YhJlyxbmSHepvYGjpcOtEhHu8eSmtrPs3cb3zUl0YL12VRo99ArmwUxvli7DR
/UqxyJE8/hZ6LJ9oq21kb1boVjG0FVxYo+mpCZs81lAsaB0BMvuPGMzzLKtIiIXp
6/F1KEdrFeTxc052VCb7mi8IrDbwrispi3AY1jL9XsyTwf4+QL1X2aDDuzt/KETV
M1/QOslaWtwIO13jrCbel+NxdtYu13UZnZsnGk8DPxWIi5x4VgtU+Y8oQyN62BJ2
cNCviI3s1oVbloMhKIADoDxPdEm5hQyBmiPArXzZXu0/tdEgdjQgobpZQJ/v3o0q
2K4J8dcv7R8zZh8w77wf4t0NCn55/HN4jRdsWdQNXlUzgnxuhOWJcE+6IHyp7DlZ
khsyN8h7wqs=
=2FXG
-----END PGP SIGNATURE-----

--=-aY47qhb2E2s9Zh88NTvf--



