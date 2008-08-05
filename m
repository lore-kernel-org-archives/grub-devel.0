Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQRRa-0002Mp-3B
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 14:39:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQRRY-0002K4-5S
	for grub-devel@gnu.org; Tue, 05 Aug 2008 14:39:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQRRW-0002H6-8r
	for grub-devel@gnu.org; Tue, 05 Aug 2008 14:39:35 -0400
Received: from [199.232.76.173] (port=45317 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQRRW-0002Gt-3c
	for grub-devel@gnu.org; Tue, 05 Aug 2008 14:39:34 -0400
Received: from nf-out-0910.google.com ([64.233.182.188]:63801)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KQRRS-0006c1-Nk
	for grub-devel@gnu.org; Tue, 05 Aug 2008 14:39:34 -0400
Received: by nf-out-0910.google.com with SMTP id c7so990856nfi.26
	for <grub-devel@gnu.org>; Tue, 05 Aug 2008 11:39:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=N5QTGWTQkpgnzt71rLhoK+HXXpIMlFIb8nRfEGTzJOo=;
	b=gxk6UwZIf1/hNwa7w5RzUTozjcN4RxQ5R4Iy090L8TQXsctc8Kf2srlKJoa6JmYNN6
	L2uRCWlogRhxUPC7oDDEzlTrL7QGHjm6d1VEbirhOymLQqeICwTqv+YAnqmDKzYtPG1C
	h27poY1YBdsMAhloJZGcf6FS/tmiBoxAEAk3Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=ajuvpuwY03SfcVAKJuoMx+mFQADw1S3HF8qsZUd+yuzmMsUvodNG4vllf1v2w98Rcr
	3D5PioAlTzEFDWgtZmcLMdu9vtIqPI1CqBBIrZ8b5fYtxztuzC8+OpgNPwJsAZfkDO7z
	G7v0tAJy3JflIl6YZhBtYlyySzHFeBZj7glGE=
Received: by 10.210.120.7 with SMTP id s7mr1345082ebc.76.1217961564700;
	Tue, 05 Aug 2008 11:39:24 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id y37sm16995896iky.8.2008.08.05.11.39.22
	(version=SSLv3 cipher=RC4-MD5); Tue, 05 Aug 2008 11:39:23 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87sktjcvit.fsf@xs4all.nl>
References: <414717.45608.qm@web31604.mail.mud.yahoo.com>
	<20080725081827.42534c83@gibibit.com> <87ljzbg2yb.fsf@xs4all.nl>
	<48987410.3030005@nic.fi>  <87sktjcvit.fsf@xs4all.nl>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-stmOcW+kosfih4sLWrTY"
Date: Tue, 05 Aug 2008 20:41:53 +0200
Message-Id: <1217961713.14674.34.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Remove conf/*.mk from svn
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
X-List-Received-Date: Tue, 05 Aug 2008 18:39:36 -0000


--=-stmOcW+kosfih4sLWrTY
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El mar, 05-08-2008 a las 17:48 +0200, Marco Gerards escribi=C3=B3:
> Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> writes:
>=20
> > Marco Gerards wrote:
> >> Colin D Bennett <colin@gibibit.com> writes:
> >>> I think we should remove conf/*.mk from the Subversion repository.  I=
f
> >>> people are going to be developing on GRUB and checking out svn
> >>> branches, then I think it's fine to require them to have Ruby.  For
> >>> released tarballs that we expect non-developers to use, we just need =
to
> >>> generate the *.mk files and include them in the tarball.
> >>
> >> I do not have problems with this.  Besides this, it will stop people
> >> from sending in patches with .mk changes in it :-)
> >
> > I think Okuji's objection is based on fact that it makes it harder for
> > people to compile from sources. Now what if we would generate those
> > files when making a release? Of course this should be enabled to
> > script/makefile to make it automatically so it is not forgotten ;)
>=20
> Right.  Just to be clear, personally I didn't have these objections
> but Okuji has.
>=20
> Actually, since ruby is required to generate these files, I guess we
> can better keep the .mk files.
Why not rewrite genmk.rb in a more common language (i.e. with an
interpreter more commonly found in stock GNU installs) like Python or
Perl?

Habbit

--=-stmOcW+kosfih4sLWrTY
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASJie8KSl+Fbdeo72AQJuFhAAxN4zqUXKFBenpCvV6oOxBbm6PcZ9ylyD
fyyQDmlU4rS8dvV/OBxCgZbd+9VVkcrlDo2pQpgmc0ubHI3L4bx7p11bSUiYqe91
FUijOsO0UlvYXwxZeMZG8DEqxKgilTkADOOgDHR/vTzXqic1CaUwtEfxfR/tiDoz
DYNUP0cTi+WM6hFL/z6NB2If8HZEhGIDwo/YdAFlnJ/PMo+A/EbA/nzN8FjMBhX0
eO/MJw0if9csBHsKK8yYjzYt5WrUtoSHyeF5x6cHU9nnPnbeXtzIBhg9aBprx4BI
O7FeZRVENTMwszwgKIF2w+x1amoW7CvwAEqo1DTsnuLLc6un5NX0CvQ4RASdGjNK
8GTmAWxVjwtTt4C9dHAwJswaG4hgTCEayIPldNE1FhhJgaxUT2ZeWLT9jmvZUW3Z
pTqZOiAwOV/ViqEgo9VFmJkP53k8iGOT7vJDzg0v4SeaVfCkpwVRqw1Wj0aCeILa
XnenQCAlzYW4AtoyZhhWGWo0VBivI0bcTlR0nPMaZL1t5+KlHp1zFgWtCaqFK81N
h59dC/QAXWbtbhEMvCO7SxI+Tq9VPOn03lGA5l4x6Nd6moN3g4+vLoWaL1xShknN
W1wsk7LrX/2DZAaMU0GNYUmzuQ9NyU+vTmxgHefPwhE1uq0fa339oEg266Cd5udf
VJHNoiTji58=
=UnUs
-----END PGP SIGNATURE-----

--=-stmOcW+kosfih4sLWrTY--



