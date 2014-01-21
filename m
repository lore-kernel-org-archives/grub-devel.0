Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5WUV-00006v-3d
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35620)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUL-0008Ld-0i
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUC-0006qt-GL
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:12 -0500
Received: from mail-ea0-x22a.google.com ([2a00:1450:4013:c01::22a]:57672)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5WUC-0006mR-9l
	for grub-devel@gnu.org; Tue, 21 Jan 2014 03:15:04 -0500
Received: by mail-ea0-f170.google.com with SMTP id k10so3547218eaj.15
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 00:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=k8aeDj40rTlCnVIb74dBeb7nv7CzGrDVhUPYA9coRxA=;
	b=OlcyQBNp9jqRjK2+llhdz5/cDAc9mbmn+WG+GkOwd779KLEyh7eqIZceSNiBoU4/zg
	9PZhgWaHB2kWXdQwIxF+p4SPSmqsAryCJc9N17UOQGIdGBpUIycd9ScX0/6Q6qLx4r3E
	nLQb7FGQdSfRQ0ajigjvkU94zLw36m68uJu3DP73T+ZNr7eZcDSlU3eM6bWQNCuTbuUY
	43UmWqEBu5QUlFZrHownHX/Pnnus00B94suchih5UumVCbIEzYUBN3ZOcI29UBluSU7K
	5SyOnlKTrZ3o7IT4B8g/HZFVmmod/EkwfgE4wrTszyrmAHFRenq8AMYExXU+rGDG015j
	C0+w==
X-Received: by 10.15.43.10 with SMTP id w10mr22375039eev.13.1390292102951;
	Tue, 21 Jan 2014 00:15:02 -0800 (PST)
Received: from [192.168.42.236] (83-224.197-178.cust.bluewin.ch.
	[178.197.224.83])
	by mx.google.com with ESMTPSA id z42sm4173688eel.3.2014.01.21.00.14.58
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 00:15:02 -0800 (PST)
Message-ID: <52DE2C79.2000507@gmail.com>
Date: Tue, 21 Jan 2014 09:14:49 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Improve ext2 driver to allow embedding of the boot loader
	code.
References: <1389301657-8236-1-git-send-email-tilmann@bubecks.de>	<52CF282C.4070408@gmail.com>
	<52CFA5FF.7070200@bubecks.de>
In-Reply-To: <52CFA5FF.7070200@bubecks.de>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="GwMmuTTeihlIavv5XWwDuxDnqKu8VSCSA"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22a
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
X-List-Received-Date: Tue, 21 Jan 2014 08:15:21 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--GwMmuTTeihlIavv5XWwDuxDnqKu8VSCSA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 10.01.2014 08:49, Dr. Tilmann Bubeck wrote:
>=20
> The blocklist is fixed and stable and will never change.
What guarantees that it won't change on grub-setup invocation? I'm under
impression that it will change on every grub-setup invocation as file
gets recreated.


--GwMmuTTeihlIavv5XWwDuxDnqKu8VSCSA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLeLHkACgkQmBXlbbo5nOs5bwD9FnMPYPYF3BbbCPg3A9fVWANN
cuS5Fm0qX3eS6gD6wdAA/Ag2KuH8S8uRux7Qu7BGb+fNrkfSPcGhydJ2RRfR6FgT
=8Wx7
-----END PGP SIGNATURE-----

--GwMmuTTeihlIavv5XWwDuxDnqKu8VSCSA--

