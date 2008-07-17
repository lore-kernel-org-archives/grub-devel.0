Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJWAB-0001cT-PJ
	for mharc-grub-devel@gnu.org; Thu, 17 Jul 2008 12:17:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJWA9-0001cC-T6
	for grub-devel@gnu.org; Thu, 17 Jul 2008 12:17:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJWA7-0001bz-EK
	for grub-devel@gnu.org; Thu, 17 Jul 2008 12:17:00 -0400
Received: from [199.232.76.173] (port=53746 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJWA7-0001bw-8O
	for grub-devel@gnu.org; Thu, 17 Jul 2008 12:16:59 -0400
Received: from ug-out-1314.google.com ([66.249.92.169]:64547)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KJWA6-0001QM-KG
	for grub-devel@gnu.org; Thu, 17 Jul 2008 12:16:58 -0400
Received: by ug-out-1314.google.com with SMTP id l31so751593ugc.48
	for <grub-devel@gnu.org>; Thu, 17 Jul 2008 09:16:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=TQTohk5BijRhQOF3+8aS5ztcvZLktaurfVCKGATHR2k=;
	b=QWmi79UQDbrDL1Om3PNWn3QKgA61J7z3YzQKKRxm50dz0FuxzWjOJHHyjQRShpyWt2
	6TU6msdsyG8/VhaTWKw05EOL5e1w+ftS9Dbp3x/n3X5wFRnOdC3o5mJBS7JafsosnAFq
	TkAVa3ofZVsbW3s1dHW7kdek6yo+TZZChzSFw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=D9fufCoA4HQJ/NStwkPr/BrSrPvNXd+8xAhAs0kt9CJ9L/htcei3k9QY3aC5femxgd
	UgB183D0h9tWlrG2tSU8W1iB0zSGxtmoO/dcSu/ROPauvKDd21j6XQaHzRc/yp9JuIk7
	BL9h1H0c8CekXEF7kQT9B886wn389AWBPXE48=
Received: by 10.66.239.6 with SMTP id m6mr4033948ugh.26.1216311417118;
	Thu, 17 Jul 2008 09:16:57 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id m4sm3600934ugc.3.2008.07.17.09.16.54
	(version=SSLv3 cipher=RC4-MD5); Thu, 17 Jul 2008 09:16:55 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1216310773.16120.19.camel@dv>
References: <ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
	<487392C9.40208@isaac.cedarswampstudios.org>
	<ca0f59980807080931j158f133dpe08c964bf8e806d1@mail.gmail.com>
	<20080712144131.GE25455@thorin>
	<ca0f59980807120816j1cc3dfaewe18960abfa20091f@mail.gmail.com>
	<ca0f59980807120826x59b20111sb5c126a922ab60f@mail.gmail.com>
	<1216306949.21767.20.camel@localhost> <1216308135.16120.5.camel@dv>
	<ca0f59980807170826i58c39724w5e9a32a461f307b6@mail.gmail.com>
	<1216309517.21767.26.camel@localhost>
	<ca0f59980807170850h7a4de9dh1ac2b77ef77a125@mail.gmail.com>
	<1216310773.16120.19.camel@dv>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-9cbGTM7+a+sBtfQuOpcb"
Date: Thu, 17 Jul 2008 18:17:16 +0200
Message-Id: <1216311436.21767.33.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Thu, 17 Jul 2008 16:17:02 -0000


--=-9cbGTM7+a+sBtfQuOpcb
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

El jue, 17-07-2008 a las 12:06 -0400, Pavel Roskin escribi=C3=B3:
> On Thu, 2008-07-17 at 23:50 +0800, Bean wrote:
> > > It does not reach that point, the "unsupported machine type" message =
is
> > > thrown by this earlier check (line 59)
> >=20
> > Hi,
> >=20
> > Oh, you're right, use this patch:
>=20
> It's there already.  Now I'm trying to simplify checks and make output
> more comprehensible.
>=20
Dunno if you read the latter patch, but nevertheless those three checks
have some nasty circular dependencies. Besides, now that we're talking
about the build system, the Makefile.in file refers to the inexistent
conf/i386-coreboot.rmk file, and that's affecting every other system
because make "can't find a rule to make conf/i386-coreboot.rmk, required
for conf/i386.coreboot.mk. Halt" - I suspect a rename to/from
conf/i386-linuxbios.rmk file was left incomplete or is still uncommitted
to SVN.

--=-9cbGTM7+a+sBtfQuOpcb
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASH9wjKSl+Fbdeo72AQJy1A/+Jix5ObTeq5qUkUIgNgo7ou1E509eEztQ
GY2wqUX8Vm12SvbZxfkanUcbt1kBfn6+UJTYUHonYKbEe7WthC6T7v9bsfpfQB6p
1xX7Wms37M24xmjg2/j3vf6OYu+F8uUt1DAxJULHaIN+5ZKp9yB7AnYZll/KEmsh
MF19d9r8toMqTY4+wTe7fl7nvGf4PbJKJznX3AuIIncIqhhqGFWl7GnX9lOr+hOG
z8UtzxdE3LzsnZSZtcRrE53tgYeArnmG6iSNTX1xTjykyEdsztCM1Hthfr7mnl9r
GtcicmebgWeDOibw4KzB859gPirQTvAzS0bQwWffh4cdIzzOosxY7yVwMdyC+Mkg
drfxySec5K5QJS8OrOiqKd3XprWZLRokrr8TyeJUDmLatM0grwXgl0t/w7bx1SBc
S5rR2bjWKaLMqWLb/uDnrprD9KEDTttZM7Hkgrdm540txvXT6bkkcH2LJ1muFU9A
Ttpy2ICcEq0+Fc3GX2hV+G+XUD9CxH3QpfUqOeQ73LYTatueNKFq3A/8PtPcSgRU
xriCpKRZNy5TjCqTeqNc5AJo6NM1N+8stf8CE9WGcvoz/vW+3FtwsDcfJ89+e2+0
dqRpC8pki2yB2ig0UaiMYSfUMpk+F/Jlz0R85d63ZKPcP/b1Ejlez/hOO4Rj6Izj
aRUCM8bs4ek=
=Srcy
-----END PGP SIGNATURE-----

--=-9cbGTM7+a+sBtfQuOpcb--



