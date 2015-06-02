Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YzpHy-0004bM-3X
	for mharc-grub-devel@gnu.org; Tue, 02 Jun 2015 12:43:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44348)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YzpHu-0004Qz-KJ
	for grub-devel@gnu.org; Tue, 02 Jun 2015 12:43:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YzpHt-0004uY-Fs
	for grub-devel@gnu.org; Tue, 02 Jun 2015 12:43:38 -0400
Received: from mail-wi0-x233.google.com ([2a00:1450:400c:c05::233]:34180)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YzpHt-0004uU-8y
	for grub-devel@gnu.org; Tue, 02 Jun 2015 12:43:37 -0400
Received: by wibut5 with SMTP id ut5so75352050wib.1
	for <grub-devel@gnu.org>; Tue, 02 Jun 2015 09:43:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=cpqEgK5fIQvBBdXjzDAQcxhMlbtCfkvBLh0E/E8x+sc=;
	b=U0cLxoAxxbdejy87YJQ8Euh3pjvAa/M4LG5R+FSubfSEp+nwcvx9TFMCFi6j7zU9Ul
	QwV7grA4GNvPQralLnK1wUo8L0PHziy8Pw3tNie1OmzVIS8yTs8BFY81qAzA2ua/7eTd
	XLC3VgNtG0LBjCEaHOEBz5c7SgvGHbye3KeEuShaRBBTpmjU22jarILpEZZl0v1Qb2aY
	tnDO9JUc1lkOLFatklKI9edW4hRdmz9Rq1jJNnSXd5X2wgySp/0So7ecMmMF5XoH8Z7j
	jj67lbzkcwwMHi7FNFNRufSgRnV6FwOFlShnGmLpu2IVdREmotZXHhJYO6eR6U1wcJTR
	belg==
X-Received: by 10.195.11.3 with SMTP id ee3mr53049239wjd.89.1433263416627;
	Tue, 02 Jun 2015 09:43:36 -0700 (PDT)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by mx.google.com with ESMTPSA id
	fa8sm22447416wib.14.2015.06.02.09.43.33 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 02 Jun 2015 09:43:35 -0700 (PDT)
Message-ID: <556DDD34.3090704@gmail.com>
Date: Tue, 02 Jun 2015 18:43:32 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.7.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 2/2] disk/ahci.c: Wrap too long line
References: <1432835841.3378.47.camel@users.sourceforge.net>
	<1432836218.3378.50.camel@users.sourceforge.net>
In-Reply-To: <1432836218.3378.50.camel@users.sourceforge.net>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="5VJ2KGHWvvATWtS2VHwWWOCUG9j9onoNu"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::233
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
X-List-Received-Date: Tue, 02 Jun 2015 16:43:40 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--5VJ2KGHWvvATWtS2VHwWWOCUG9j9onoNu
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Please avoid sending patches to fix formatting of single lines. It's too
cumbersome. If you care about such issues (I don't), let the file go
through indent and proofread the result.
On 28.05.2015 20:03, Paul Menzel wrote:
> Date: Thu, 28 May 2015 19:50:51 +0200
>=20
> Using the macros the line is too long, so wrap it.
> ---
>  grub-core/disk/ahci.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/grub-core/disk/ahci.c b/grub-core/disk/ahci.c
> index 0825998..fa7aa88 100644
> --- a/grub-core/disk/ahci.c
> +++ b/grub-core/disk/ahci.c
> @@ -552,7 +552,9 @@ grub_ahci_pciinit (grub_pci_device_t dev,
>  		      adevs[i]->hba->ports[adevs[i]->port].sata_error);
> =20
>  	adevs[i]->hba->ports[adevs[i]->port].command
> -	  =3D (adevs[i]->hba->ports[adevs[i]->port].command & 0x0fffffff) | (=
1 << 28) | GRUB_AHCI_HBA_PORT_CMD_SPIN_UP | GRUB_AHCI_HBA_PORT_CMD_POWER_=
ON;
> +	  =3D (adevs[i]->hba->ports[adevs[i]->port].command & 0x0fffffff) | (=
1 << 28)
> +	  | GRUB_AHCI_HBA_PORT_CMD_SPIN_UP
> +	  | GRUB_AHCI_HBA_PORT_CMD_POWER_ON;
> =20
>  	/*  struct grub_disk_ata_pass_through_parms parms2;
>  	    grub_memset (&parms2, 0, sizeof (parms2));
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--5VJ2KGHWvvATWtS2VHwWWOCUG9j9onoNu
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlVt3TQACgkQmBXlbbo5nOsOPgD8CzSt9EhhVIoOiwIcFZ6jwAy9
2OOyYXv6Qok8cK9nrbMA/Rr577YfNU/NDJ7gWGZSy9OgRnovxfeV5qYm4ElCym+a
=RxHn
-----END PGP SIGNATURE-----

--5VJ2KGHWvvATWtS2VHwWWOCUG9j9onoNu--

