Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUkYA-0000Rq-WC
	for mharc-grub-devel@gnu.org; Fri, 02 Jul 2010 14:01:19 -0400
Received: from [140.186.70.92] (port=53040 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OUk6M-00041A-Lp
	for grub-devel@gnu.org; Fri, 02 Jul 2010 13:32:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OUk6H-0001u8-5y
	for grub-devel@gnu.org; Fri, 02 Jul 2010 13:32:30 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:65351)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OUk6H-0001ts-1M
	for grub-devel@gnu.org; Fri, 02 Jul 2010 13:32:29 -0400
Received: by bwz9 with SMTP id 9so2162296bwz.0
	for <grub-devel@gnu.org>; Fri, 02 Jul 2010 10:32:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=wu1JNSzElLkH5Elt9NT7qq/QSlRSA7KKtbqBS2isAzg=;
	b=KjoGkw/a3DYCDeomGSXwPwZ85by5++5fOzAl9xSmWL12+fBldDcRl5qLxTcHIMBEiI
	x+e7Ee9uehcAam0coFRvemxGEor/Jcit8naqdDdpcGb9cUbkXU49F5xBrIrfjvkwHN17
	w52KqsfuSiATnCaUz92iIlrA/b1EQWHHDzU5I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=AviDdzkAb5Dw5gTFcCOrl89VY6nRwenDJC9zTi6Yx/qY1wk4GCUS3NePcr7xTxYu15
	9MS4ieud/DYLpclkkK0PHuVmh76oABppsXfF3pVM8dDPcxRmtecefxqaP0Eo1uykHHY8
	/ve5Lixmec1KQ5Zlzq6nu1uIWGZ81F37AMua8=
Received: by 10.204.23.207 with SMTP id s15mr882939bkb.176.1278091947809;
	Fri, 02 Jul 2010 10:32:27 -0700 (PDT)
Received: from debian.bg45.phnet (37-37.203-62.cust.bluewin.ch [62.203.37.37])
	by mx.google.com with ESMTPS id s17sm772316bkx.6.2010.07.02.10.32.26
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 02 Jul 2010 10:32:27 -0700 (PDT)
Message-ID: <4C2E22A4.5000404@gmail.com>
Date: Fri, 02 Jul 2010 19:32:20 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100702131348.GX21862@riva.ucam.org>
In-Reply-To: <20100702131348.GX21862@riva.ucam.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigD14DA357BC60476BBB87AB7A"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: mdadm 1.x device naming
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
X-List-Received-Date: Fri, 02 Jul 2010 18:01:16 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigD14DA357BC60476BBB87AB7A
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07/02/2010 03:13 PM, Colin Watson wrote:
> Does anyone object to this simple scheme?
>
>   /dev/md/NAME =3D> (md/NAME)
>   all other md device name formats as before
>
>  =20
I like the idea of prepending a name of subsystem to the named (and not
just numbered) devices. In retrospect lvm should have been named this
way (lvm/mylvmname).
> As far as I'm aware, we don't use slashes in GRUB device names right
> now, so this is a bit novel; but I wanted to minimise the chance of
> clashes and confusion, and I don't believe using a slash should actuall=
y
> do any harm.
>  =20
We already use slashes on OFW.
> Thanks,
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigD14DA357BC60476BBB87AB7A
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwuIqQACgkQNak7dOguQgkomwD9H9oSPTYV7TPzHNVihIkr2HFv
h3ZLqr/em9Fn7gdbp54A/1rxCTJe1TwfGysyhjBBgoymlk3QHrKZqsdKhx/ZCnhZ
=7Fgf
-----END PGP SIGNATURE-----

--------------enigD14DA357BC60476BBB87AB7A--

