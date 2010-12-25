Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PWTf0-0002gJ-Cn
	for mharc-grub-devel@gnu.org; Sat, 25 Dec 2010 07:55:46 -0500
Received: from [140.186.70.92] (port=40430 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PWTey-0002g9-JM
	for grub-devel@gnu.org; Sat, 25 Dec 2010 07:55:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PWTex-0001Zd-5p
	for grub-devel@gnu.org; Sat, 25 Dec 2010 07:55:44 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:39758)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PWTew-0001ZX-WB
	for grub-devel@gnu.org; Sat, 25 Dec 2010 07:55:43 -0500
Received: by wyj26 with SMTP id 26so7778147wyj.0
	for <grub-devel@gnu.org>; Sat, 25 Dec 2010 04:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=SJn76c7vwqV7uh4T/6IHLjusl3bDEH4+8wAO1LX69x0=;
	b=H2qKN+0XH1xBB2FMlIFJuxYZHgIJ1lfaKckhGfIi3r/yNTG2wayX1I0ijcJQV3vKhE
	lBvyDcyAXzAGCZqxPPTbYqvPbQlezsGX3PaDk2jlShtsK5uVIraf+3gJVH9xT+iIBzFe
	LjLJ1R5EguZBjWANnLAiQrZ3aJzAI0Ce+oCTg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=k+3lfa/qcG1Ec0QcV/nG2eioHW2vZibGO/4OnBaO/PxaUzYudCKCAO72MSDpcvZ+S8
	iOZ771OC2a+i+ptLoW3Xc12BdKsid4fw2zYDwBkmMbV3eHaYk4C4nYAVbKiKFhtb8vg7
	+eo72BWRlxOXaCEB/cR/M6OC6jjO3FBdwgzRI=
Received: by 10.227.197.131 with SMTP id ek3mr6222808wbb.211.1293281741067;
	Sat, 25 Dec 2010 04:55:41 -0800 (PST)
Received: from debian.bg45.phnet (12-131.62-81.cust.bluewin.ch [81.62.131.12])
	by mx.google.com with ESMTPS id 11sm6889486wbi.0.2010.12.25.04.55.39
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 25 Dec 2010 04:55:40 -0800 (PST)
Message-ID: <4D15E9CA.8050006@gmail.com>
Date: Sat, 25 Dec 2010 13:55:38 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101211 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20101223092315.15724.12376.reportbug@localhost.localdomain>	<20101223115616.GF12396@riva.ucam.org>	<1293105953.22419.15.camel@zakaz.uk.xensource.com>
	<1293138115.3582.1.camel@localhost.localdomain>
In-Reply-To: <1293138115.3582.1.camel@localhost.localdomain>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig376555D42A25034BEC9CD681"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bug#607867: grub-common: shouty "XEN" in menu items
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 25 Dec 2010 12:55:45 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig376555D42A25034BEC9CD681
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 12/23/2010 10:01 PM, Ian Campbell wrote:
> On a related note how about this patch too:
>  =20
Could you supply the ChangeLog?
> =3D=3D=3D modified file 'util/grub.d/20_linux_xen.in'
> --- util/grub.d/20_linux_xen.in	2010-12-21 12:49:29 +0000
> +++ util/grub.d/20_linux_xen.in	2010-12-23 20:58:19 +0000
> @@ -73,10 +73,12 @@
>      prepare_boot_cache=3D"$(prepare_grub_to_access_device ${GRUB_DEVIC=
E_BOOT} | sed -e "s/^/\t/")"
>    fi
>    printf '%s\n' "${prepare_boot_cache}"
> -  message=3D"$(gettext_printf "Loading Linux %s ..." ${version})"
> +  xmessage=3D"$(gettext_printf "Loading Xen %s ..." ${xen_version})"
> +  lmessage=3D"$(gettext_printf "Loading Linux %s ..." ${version})"
>    cat << EOF
> -	echo	'$message'
> +	echo	'$xmessage'
>  	multiboot	${rel_xen_dirname}/${xen_basename} placeholder ${xen_args}
> +	echo	'$lmessage'
>  	module	${rel_dirname}/${basename} placeholder root=3D${linux_root_dev=
ice_thisversion} ro ${args}
>  EOF
>    if test -n "${initrd}" ; then
>
>
>
>  =20
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig376555D42A25034BEC9CD681
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0V6coACgkQNak7dOguQgkSGwEAjjNShFgbD2By7MgaU3nYP708
H9UjPggFslLOJ669ab8A/3UHDJB9GgfJ2jBaoW4Zm2UuH0iJALWxanWrM7dy9XKF
=kqcv
-----END PGP SIGNATURE-----

--------------enig376555D42A25034BEC9CD681--

