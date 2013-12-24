Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvIwz-0001aW-KH
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 22:46:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50230)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VvIwq-0001aM-6F
	for grub-devel@gnu.org; Mon, 23 Dec 2013 22:46:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VvIwh-0004s1-LN
	for grub-devel@gnu.org; Mon, 23 Dec 2013 22:46:24 -0500
Received: from mail-ee0-x235.google.com ([2a00:1450:4013:c00::235]:42503)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VvIwh-0004rb-Dd
	for grub-devel@gnu.org; Mon, 23 Dec 2013 22:46:15 -0500
Received: by mail-ee0-f53.google.com with SMTP id b57so2648429eek.40
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 19:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ExQ6o2TtdKU/8OYd19CR7UMvclgoAMQp/k9OAY2lb6Y=;
	b=Rk72q0rZKvmw8Jf/v71i8xRKT2JWyYNV/w1X3Jyt2iZGYGz9hwixCmvbcrWYqxp9U+
	SK8iZbYoU5edor+379zWx0ttKEWrsqhk7yi3ncUibMIjPG/GEda+K5BEPGoJ5+baBtYv
	RrHEF6RCzrlDuv40qerBDkDdVN++k0sjaNSCqyZMOEGS1Xs0zL3WT8BTS+hyIQjc9mJm
	pEvp6cL4AX++UTkmdqC94jJKjFCSbyGdTC8WpKtpO26gC6R6PZabGZpltByarSK/NCbB
	rvu0wayd62CUDx+vh/ooiUaa8bgSFrqKkeqxA97Z/bpnw0x/YSzsRSwAYBilE8sp1AR1
	WkaA==
X-Received: by 10.15.22.137 with SMTP id f9mr24284925eeu.30.1387856774311;
	Mon, 23 Dec 2013 19:46:14 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id v1sm51151836eef.9.2013.12.23.19.46.13
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 23 Dec 2013 19:46:13 -0800 (PST)
Message-ID: <52B90384.5060907@gmail.com>
Date: Tue, 24 Dec 2013 04:46:12 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: booting btrfs
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>
	<20131016065045.51027e72@opensuse.site>
	<CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
	<526DB36A.7090201@gmail.com>
	<20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
In-Reply-To: <2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="ooCTvdENUMAQR3egDStED7UAafrSbK01x"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::235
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
X-List-Received-Date: Tue, 24 Dec 2013 03:46:32 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--ooCTvdENUMAQR3egDStED7UAafrSbK01x
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 24.12.2013 04:43, Chris Murphy wrote:
> Another thing to note is that there are UEFI computers shipping that do=
n't have USB initialized by the firmware by default at boot time. So the =
user couldn't use this menu on such systems - which some have suggested w=
ill become increasingly common. This implies a snapshot tool that provide=
s the UI to choose snapshots prior to rebooting into that snapshot.
You just have to use GRUB own USB drivers on those systems.


--ooCTvdENUMAQR3egDStED7UAafrSbK01x
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlK5A4QACgkQmBXlbbo5nOsJJwEAgTatB/cAckmzmx23aHBkP3/D
bskTaoKI0l1nEajSopwA/i165Qvgee4BZr/bD2tDiBSyEosP6FkkK8eHOaBjf0wL
=+aNS
-----END PGP SIGNATURE-----

--ooCTvdENUMAQR3egDStED7UAafrSbK01x--

