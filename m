Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yywjc-0002Kv-Hr
	for mharc-grub-devel@gnu.org; Sun, 31 May 2015 02:28:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45653)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YywjZ-00029i-Af
	for grub-devel@gnu.org; Sun, 31 May 2015 02:28:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YywjU-0000Se-BG
	for grub-devel@gnu.org; Sun, 31 May 2015 02:28:33 -0400
Received: from mail-la0-x236.google.com ([2a00:1450:4010:c03::236]:33542)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YywjU-0000SO-4J
	for grub-devel@gnu.org; Sun, 31 May 2015 02:28:28 -0400
Received: by labpy14 with SMTP id py14so69734081lab.0
	for <grub-devel@gnu.org>; Sat, 30 May 2015 23:28:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type;
	bh=QYX/14+0e3ZavrN5NFYV9e6Ag2VuOlFJc2tOooikaRE=;
	b=xaZl0rj+aVTpjhcNQMbGMeAJTVcp7lW8ewE6oNkIsMH9ZHEl/JS1sQRmFpyr+KlZ/m
	KRxPimn9gXgzxe1RmC1ePNfixJpTTKWWKVvO87S2oLBtrqkXUKfYJj/3+G5Z0Nkta09/
	inNMYXeA0XIIwabxfre/Yz0hcpwn+cBMMDdXZ8GpSQ8aZItu3oiT9pvWyg3DT0yfwws6
	Etnsyytn+6ZjVkxVPSbF/eNX+nmp2QGO4jh9hKPfdtjAg/mqRqVFqxO0ibXpzdFWbKkx
	DIwqiAGpA+XBQQXOp2/OmruUSgJfPose8DWeHsyY6JMGQgcnjYXUSbdtSJqBE51VjUTF
	LE7g==
X-Received: by 10.152.27.1 with SMTP id p1mr15196578lag.112.1433053706599;
	Sat, 30 May 2015 23:28:26 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id o8sm3000280lal.2.2015.05.30.23.28.24
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 30 May 2015 23:28:25 -0700 (PDT)
Date: Sun, 31 May 2015 09:28:21 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Paul Menzel <paulepanter@users.sourceforge.net>
Subject: Re: [PATCH 2/2] disk/ahci.c: Wrap too long line
Message-ID: <20150531092821.501b70d0@opensuse.site>
In-Reply-To: <1432836218.3378.50.camel@users.sourceforge.net>
References: <1432835841.3378.47.camel@users.sourceforge.net>
	<1432836218.3378.50.camel@users.sourceforge.net>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	boundary="Sig_/Du+F9DV882F5pRQglJvINiT";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::236
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Sun, 31 May 2015 06:28:34 -0000

--Sig_/Du+F9DV882F5pRQglJvINiT
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Could you merge two patches?

=D0=92 Thu, 28 May 2015 20:03:38 +0200
Paul Menzel <paulepanter@users.sourceforge.net> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:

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
> -	  =3D (adevs[i]->hba->ports[adevs[i]->port].command & 0x0fffffff) | (1 =
<< 28) | GRUB_AHCI_HBA_PORT_CMD_SPIN_UP | GRUB_AHCI_HBA_PORT_CMD_POWER_ON;
> +	  =3D (adevs[i]->hba->ports[adevs[i]->port].command & 0x0fffffff) | (1 =
<< 28)
> +	  | GRUB_AHCI_HBA_PORT_CMD_SPIN_UP
> +	  | GRUB_AHCI_HBA_PORT_CMD_POWER_ON;
> =20
>  	/*  struct grub_disk_ata_pass_through_parms parms2;
>  	    grub_memset (&parms2, 0, sizeof (parms2));


--Sig_/Du+F9DV882F5pRQglJvINiT
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iEYEARECAAYFAlVqqggACgkQR6LMutpd94zcJwCfXLNEtFlbv1yOjpUfFULq2fKT
mywAn0d8jQIRg2hbn3TZbByni+FAvMkQ
=OWKm
-----END PGP SIGNATURE-----

--Sig_/Du+F9DV882F5pRQglJvINiT--

