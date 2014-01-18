Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4bFH-0002FL-Rm
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 14:07:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49643)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4bF8-0002F9-3F
	for grub-devel@gnu.org; Sat, 18 Jan 2014 14:07:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4bEz-0001U6-ME
	for grub-devel@gnu.org; Sat, 18 Jan 2014 14:07:42 -0500
Received: from mail-ee0-x234.google.com ([2a00:1450:4013:c00::234]:42956)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4bEz-0001U2-FC
	for grub-devel@gnu.org; Sat, 18 Jan 2014 14:07:33 -0500
Received: by mail-ee0-f52.google.com with SMTP id e53so2656876eek.25
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 11:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=HX51Ql2lugFemjq5tSKXF3IHM0vWRQwd7QjXX1rHaf4=;
	b=Pj0hzuZCcGu7E3xBCyKzuSX4DY2e7dosaStMt/zIx/KNQZnR6H4jIH84ICL9BWi0gX
	mcAuc42HMhPQJkp1vVAmzHwD9gGvvS3urEaBVDyPlCTMtrUdOR2pwycUpBeYTBEzgWc4
	doxYR37XD1adhGZBHNuSlmGVLnRbenM9QqPEDKwBiKPZWncIJuUv8wZsM7/FUyNX13so
	fVSUb9NJugs7+005V6VVcutnENuEUvtEedlMXXiWKUvPuzxrjh6zWeF14cVZqk/MWaei
	isADgk7qLErshOpVpN1w4O6Z6mCRoZ8VyiiCC6r/BRp+69xpg0Dx9emOukkF8v+PDI1j
	IlWw==
X-Received: by 10.14.115.133 with SMTP id e5mr897252eeh.91.1390072052773;
	Sat, 18 Jan 2014 11:07:32 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id m47sm37509803eey.7.2014.01.18.11.07.31
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 11:07:31 -0800 (PST)
Message-ID: <52DAD0F3.9010101@gmail.com>
Date: Sat, 18 Jan 2014 20:07:31 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2] fix Mingw W64-32 cross compile failure due to printf
	redefinition in libintl.h
References: <1388253611-16848-1-git-send-email-arvidjaar@gmail.com>	<1390061390-14156-1-git-send-email-arvidjaar@gmail.com>	<52DAAAD5.5000807@gmail.com>
	<20140118230208.044b1e22@opensuse.site>
In-Reply-To: <20140118230208.044b1e22@opensuse.site>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="OfsKoroP1ofaRHhiFP9cDI5dvXhp3Gg3J"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::234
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
X-List-Received-Date: Sat, 18 Jan 2014 19:07:50 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--OfsKoroP1ofaRHhiFP9cDI5dvXhp3Gg3J
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.01.2014 20:02, Andrey Borzenkov wrote:
> +        fw.write (f.read ().replace ("(printf,f,a)", "(__printf__,f,a)=
").replace ("(printf,f,a)", "(__printf__,f,a)"))
Why replace twice?


--OfsKoroP1ofaRHhiFP9cDI5dvXhp3Gg3J
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLa0PMACgkQmBXlbbo5nOulMAD/Zcow05dBLtIgvCFvnDEd4K70
ToFQ27pKkjlMEjtI6CMA/iSuppfiiWGS6diec9GGLWwFNqdtoaWlh787iHi7k/on
=3ATR
-----END PGP SIGNATURE-----

--OfsKoroP1ofaRHhiFP9cDI5dvXhp3Gg3J--

