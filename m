Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4h7K-0001wX-VZ
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 20:24:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46138)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4h7A-0001uf-Ih
	for grub-devel@gnu.org; Sat, 18 Jan 2014 20:24:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4h72-00085k-5g
	for grub-devel@gnu.org; Sat, 18 Jan 2014 20:23:52 -0500
Received: from mail-ea0-x22b.google.com ([2a00:1450:4013:c01::22b]:60977)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4h71-00085c-UN
	for grub-devel@gnu.org; Sat, 18 Jan 2014 20:23:44 -0500
Received: by mail-ea0-f171.google.com with SMTP id h10so2434142eak.30
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 17:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=3KsyxfCnCSvy06rJWIC4YJyF/dZ0XK48tx+/XSfRU18=;
	b=WBsCYVQU7jI/tSW7O1nfkBDQCqNNVeQU7TQTtcHV7Qm1b/1xL2OnPDHih5pxEU4pbB
	qaPTVp4iJ+6rsJoO30RNJxT5/Tb+wYKS5/3w1+m7J/9ty+XnZFtpWQTxkSDZUBw/kv59
	dkac4ZHdK+kkIKqsT+cQK4rDlmzwoxtx57ZKa81njKGWlU8SNByfE+Dgpkt6odR/ScfI
	tHkwNPAUoi/JWMg5qayYg2SSOyEuetY+M7eer8B0vvl/L6AfRuu8512Efq5VPwbIsl06
	f8UtIKmYeVAwT4PMDaIu2OvpPlOeoO+vz1I1LvNx7Rlqh5vXYomE+0eelP3WmEcsradr
	Oi1g==
X-Received: by 10.14.194.131 with SMTP id m3mr10391735een.2.1390094623005;
	Sat, 18 Jan 2014 17:23:43 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85]) by mx.google.com with ESMTPSA id
	l41sm39610778eep.17.2014.01.18.17.23.41 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 17:23:42 -0800 (PST)
Message-ID: <52DB291D.5050800@gmail.com>
Date: Sun, 19 Jan 2014 02:23:41 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add GRUB_WINDOWS_DLLS to make windowsdir to allow shipping
	runtime files
References: <1390062368-17349-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1390062368-17349-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="cWQikwBQ3I805QMAx2M6oxIMp2srDKnsd"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22b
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
X-List-Received-Date: Sun, 19 Jan 2014 01:24:01 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--cWQikwBQ3I805QMAx2M6oxIMp2srDKnsd
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.01.2014 17:26, Andrey Borzenkov wrote:
> export GRUB_EXTRA_DLLS=3D"/path/to/liblzma.dll /path/to/libintl.dll"
> make
> make windowszip
Perhaps a better name to indicate that you could use it to add any extra
files to zip. Perhaps GRUB_WINDOWS_EXTRA_DIST ?


--cWQikwBQ3I805QMAx2M6oxIMp2srDKnsd
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLbKR0ACgkQmBXlbbo5nOsHaAD+J1f1fFjzIwTlOF7/8gamYpzI
gUHVa3CG2Kwyr7wkTGwBAK2+H/45NnyyOUge4imEDEvak3EQ0FphWVfEgo0waXkW
=UQot
-----END PGP SIGNATURE-----

--cWQikwBQ3I805QMAx2M6oxIMp2srDKnsd--

