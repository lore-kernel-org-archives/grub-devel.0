Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NvB1e-0007RX-K8
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2010 11:00:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NvB1c-0007RA-MV
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:00:40 -0400
Received: from [140.186.70.92] (port=40949 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NvB1a-0007Pa-Pn
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:00:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NvB1S-0005Uu-Si
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:00:32 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:50730)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NvB1S-0005Ue-MA
	for grub-devel@gnu.org; Fri, 26 Mar 2010 11:00:30 -0400
Received: by bwz19 with SMTP id 19so266754bwz.26
	for <grub-devel@gnu.org>; Fri, 26 Mar 2010 08:00:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=LSGoVuF1TOkDiljLch8s2kFV3sfLPNs28/j5i6Pyl+c=;
	b=tQvpH1ym3C36IZftgVoFtfLldPOo0EFa7p45k/P+Nd9DZ3uNvW8PBFn1UYP/uRJZuA
	lXeSC1wxiIZdKmwFKnyytdnIH4dMzyZRW8VcGLV+lToIHhvn0drxn+RfSHMgUYJngfKQ
	yopCB4Zfkkubq4ssNrg8G6WG7tdPrudjOIuTE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=luYLmIrWjWmV06v5IYK0rVaXxgvNgIJ3NOhjLb0PyBTnGLGcg2FgUpVIFCnSozPLFM
	xgQuC5S8Ttf1LQpm9GORAX98PAXaK3JkwXnG0X+rRcMH4SPbwhqqzFPhep2oiC+8Ofuc
	bwYOH0Lcmpl0DNMdIukpKBie8GwyQgSTBqqnQ=
Received: by 10.204.81.145 with SMTP id x17mr1800183bkk.31.1269615629193;
	Fri, 26 Mar 2010 08:00:29 -0700 (PDT)
Received: from debian.bg45.phnet (gprs29.swisscom-mobile.ch [193.247.250.29])
	by mx.google.com with ESMTPS id 13sm568613bwz.3.2010.03.26.08.00.26
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 26 Mar 2010 08:00:27 -0700 (PDT)
Message-ID: <4BACCBFF.7010807@gmail.com>
Date: Fri, 26 Mar 2010 16:00:15 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <81ad598c1003171807m5aaae29bhc5abc3d9e3e80637@mail.gmail.com>
In-Reply-To: <81ad598c1003171807m5aaae29bhc5abc3d9e3e80637@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigBCE642C1A3337EB029965518"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Minix subpartition support.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Mar 2010 15:00:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigBCE642C1A3337EB029965518
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Fam Zheng wrote:
> Hi,
>
> As I'm trying around minix.mod, I found that if a partition is made
> with LINUX mkfs.minix, it's well supported by GRUB and can be
> recognized when root (hdX,Y).

>
> But when it comes to the partition minix is installed in, GRUB can't
> recognize any more,
> I think the reason is in this case the partition is subpartition'ed
> into three. Then how can I access the files in those subpartitions, do
> I have to modify the minix module?
minix.mod handles only minixfs. Partititions are handled by respective
partition modules. I've just merged subpartitions support. Since minix
subpartition is actually msdos subpartition it may work as is. Please tes=
t
>
> --=20
> Best Regards!
>
> Fam
>
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigBCE642C1A3337EB029965518
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuszAYACgkQNak7dOguQgmTSwD+PU7lJpF/1UHdz4gXBFWPRTk9
OQoQFmw9NO6Coi65TQMBAJixYs2d17MjyjpevhiRiR/mEwLCI1WwZjXFHYMPrdUt
=yYtn
-----END PGP SIGNATURE-----

--------------enigBCE642C1A3337EB029965518--


