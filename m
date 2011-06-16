Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QXLxc-0006uz-Bx
	for mharc-grub-devel@gnu.org; Thu, 16 Jun 2011 19:26:52 -0400
Received: from eggs.gnu.org ([140.186.70.92]:58581)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QXLxZ-0006uR-Ao
	for grub-devel@gnu.org; Thu, 16 Jun 2011 19:26:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QXLxX-0003rA-H6
	for grub-devel@gnu.org; Thu, 16 Jun 2011 19:26:49 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:46245)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QXLxX-0003r6-4v
	for grub-devel@gnu.org; Thu, 16 Jun 2011 19:26:47 -0400
Received: by vws4 with SMTP id 4so1992924vws.0
	for <grub-devel@gnu.org>; Thu, 16 Jun 2011 16:26:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=zf7XvAOfvq2j2+cSkR3B0oubzBywhJi1H70fnXI30Qg=;
	b=orbs8+KTwzDw7BpaAPD39PViFO6ZFYqMRQx0G6958Y1wOXa1aoHLEskqca4h1Rg6gx
	XrzrqepTrdfPvEOmB5LFYR0NtEheEsoPPUuNRdHYCoqtwMuMvH0DiHsQjIkRJF++IMV+
	uvspTvKecd2ABnd8BV08LbPTOxUHyrhwBjASg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=IaWah5VUHG0sni4yzGXuttKLzybVs/diiMU7UTQZgl/8TRVtkVbptteSvj13hwuvsC
	inSX95UAJOCyhj01CCay9uS4M0+Ak/SJCl24rGcvtVcCVWVnZvm/2uTIo9WQuTP9l1BL
	nmSoS0fErPKtzcmKGkHrCD5GJi3I5oIb/rBXU=
Received: by 10.52.97.33 with SMTP id dx1mr2042846vdb.34.1308266805648;
	Thu, 16 Jun 2011 16:26:45 -0700 (PDT)
Received: from debian.x201.phnet (modemcable138.7-70-69.static.videotron.ca
	[69.70.7.138])
	by mx.google.com with ESMTPS id bh17sm721754vdc.3.2011.06.16.16.26.43
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 16 Jun 2011 16:26:44 -0700 (PDT)
Message-ID: <4DFA912B.3030307@gmail.com>
Date: Thu, 16 Jun 2011 19:26:35 -0400
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.17) Gecko/20110606 Iceowl/1.0b2 Icedove/3.1.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Need help with hostdisk.c
References: <BANLkTi=g7Y4zj5sQPRUcNvotdYMszyExng@mail.gmail.com>
In-Reply-To: <BANLkTi=g7Y4zj5sQPRUcNvotdYMszyExng@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF02209D76301634BBEF1E97A"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.41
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
X-List-Received-Date: Thu, 16 Jun 2011 23:26:51 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF02209D76301634BBEF1E97A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Sorry for top posting but I'm short on time. Basically about libraries:
you'll have to refer to Solaris system docum entations. Its functions
are mainly reading from disks, determining disk characteristics and
transforming OS name into a pair of (host_disk,partition_in_grub_notation=
)
On 16.06.2011 14:19, Harshit Jain wrote:
> Hi,
>
> I am working on giving GRUB2 support on illumos. This will need
> changes in grub/grub-core/kern/emu/hostdisk.c. However, I am not able
> to determine what changes should be done in this file (eg, Different
> libraries have been included in this file depending on the kernel.
> What libraries I should include for solaris? ). I am not able to
> understand the purpose of functions properly. Kindly help me with
> hostdisk.c
>
>
> --=20
> Harshit Jain,
> India
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF02209D76301634BBEF1E97A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk36kTMACgkQNak7dOguQgl9RwD/Rhze/ec4AO3EqzW9cD9dwsVw
i25wmTLyahOUq9ZM7XEBAJYuE9X4r3NCaaN3NPRp8zFmxI9v3d8BGuvBtyG+Uu76
=cD85
-----END PGP SIGNATURE-----

--------------enigF02209D76301634BBEF1E97A--

