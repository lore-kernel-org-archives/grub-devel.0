Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WRye2-0004gX-3p
	for mharc-grub-devel@gnu.org; Mon, 24 Mar 2014 02:46:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59149)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WRyds-0004eT-OZ
	for grub-devel@gnu.org; Mon, 24 Mar 2014 02:46:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WRydk-0004tP-Ax
	for grub-devel@gnu.org; Mon, 24 Mar 2014 02:45:52 -0400
Received: from mail-ee0-x230.google.com ([2a00:1450:4013:c00::230]:44019)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WRydk-0004tE-3K
	for grub-devel@gnu.org; Mon, 24 Mar 2014 02:45:44 -0400
Received: by mail-ee0-f48.google.com with SMTP id b57so3992224eek.21
	for <grub-devel@gnu.org>; Sun, 23 Mar 2014 23:45:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=qQMi6itnY5567jVoxI84hTZCdVFhID5G6d78OVaverU=;
	b=K+FunBGTP1Lcp5ZsoSYILDzkwiGGRxisDQg2WhZobt7/OBRRjCTT/lzZM44tjwCFxw
	sj/icR67tiwbgKPPjvVHb8lwcZUUVIuFE7oCbkeIFDk/9UnJpFNkbZjldM8foWFBp4Wt
	iDmoayzrhd/dgTsN6KJKjF+1qrtukQGEQVPdv9jK7PTlfZfVRLryqlT6Ttmz/x1IY8Ne
	OvB0OGz+1AGMfbwICc4gr5MHH2WXAen2qovtBZ/qLIsVO8KB4JZChJjOYoDJ6LnlfIFH
	ed/x4Vj+5PXcqShYJEVrmQ7VdwoesL+MOwSmrAdzbkjMMtDyXMQrV/WclFGUU8z+I9iZ
	/9ww==
X-Received: by 10.14.39.65 with SMTP id c41mr1117050eeb.97.1395643543012;
	Sun, 23 Mar 2014 23:45:43 -0700 (PDT)
Received: from [192.168.42.119] (144-236.197-178.cust.bluewin.ch.
	[178.197.236.144])
	by mx.google.com with ESMTPSA id 48sm31203462eei.24.2014.03.23.23.45.39
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 23 Mar 2014 23:45:41 -0700 (PDT)
Message-ID: <532FD483.1010907@gmail.com>
Date: Mon, 24 Mar 2014 07:45:23 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH] Unable to boot very old Linux kernels
References: <1395094513-29201-1-git-send-email-piotras@gmail.com>	<532F3150.8020302@gmail.com>
	<CAFzhf4rLWN7ZmY-tDaPScv+y=jeeDSZZc6zfEn9JufSQN5-ezA@mail.gmail.com>
In-Reply-To: <CAFzhf4rLWN7ZmY-tDaPScv+y=jeeDSZZc6zfEn9JufSQN5-ezA@mail.gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="8CapfmX07hvNV705DkNQmJ5sogHK32enx"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::230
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
X-List-Received-Date: Mon, 24 Mar 2014 06:46:01 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--8CapfmX07hvNV705DkNQmJ5sogHK32enx
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.03.2014 23:50, Piotras wrote:
> This fails to allocate from low memory and falls back to top of
> physical memory, ignoring preference.=20
Likely you mistook temporary location of chunk with permanent address.
Chunks are moved right before boot.


--8CapfmX07hvNV705DkNQmJ5sogHK32enx
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlMv1I8ACgkQmBXlbbo5nOtDxwD/dgeMTFdOyiVFiuLkN0ullsXO
mI9o1tSwpAdoIxJvh9gBAIU1S6u/JJrrgs8wjqEfELWSDGU/uVyJ8H2HVrRECfq1
=S1Gv
-----END PGP SIGNATURE-----

--8CapfmX07hvNV705DkNQmJ5sogHK32enx--

