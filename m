Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Var8i-000649-CM
	for mharc-grub-devel@gnu.org; Mon, 28 Oct 2013 14:02:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60393)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Var8X-00063E-IH
	for grub-devel@gnu.org; Mon, 28 Oct 2013 14:02:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Var8P-0000gS-5K
	for grub-devel@gnu.org; Mon, 28 Oct 2013 14:01:57 -0400
Received: from mail-we0-x22d.google.com ([2a00:1450:400c:c03::22d]:49512)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Var8O-0000gL-Ut
	for grub-devel@gnu.org; Mon, 28 Oct 2013 14:01:49 -0400
Received: by mail-we0-f173.google.com with SMTP id u57so7065306wes.32
	for <grub-devel@gnu.org>; Mon, 28 Oct 2013 11:01:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=1vM+mR3nDyf/Qt80Vwej6vB+DpnsDxdzcXCWWUweRSM=;
	b=XzoEb0u5+jGvxUWmIwbyy9este+9Rm4OOT7aiE1plBafSIbRndcvy902XSdjd87OKR
	fiJS1Ua7nJiuNM3l4G0zsN5WNLfBpevdEYkuth01YsV0BUd+XON7EALJSXM3Owp23mUd
	+EnJ6/ugOX4pab7W86/rNzoEwahV0UWB+HCI1SU0U6WTjEcghouJ6/TCFlZPjcXd6i6S
	PCYuRHmkyjdCPtd+cS3kCsJP0+VBspKpK3VIFeUG1TjTVlh+pm/4Hk+Kajp55PyRUdo3
	jrSzJPoasZCttRKHiSw+vKneuymGlc7NPMEXw9DsohGQhjklQAAa7ejKdD7Kal5WEwlZ
	5UxA==
X-Received: by 10.194.206.5 with SMTP id lk5mr3135885wjc.46.1382983307406;
	Mon, 28 Oct 2013 11:01:47 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id y20sm974446wib.0.2013.10.28.11.01.43
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 28 Oct 2013 11:01:46 -0700 (PDT)
Message-ID: <526EA686.70008@gmail.com>
Date: Mon, 28 Oct 2013 19:01:42 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Subject: Re: EFI and multiboot2 devlopment work for Xen
References: <20131021125756.GA3626@debian70-amd64.local.net-space.pl>
	<526599A8.9090501@gmail.com> <52663D54.2020800@gmail.com>
	<20131028162603.GA4716@phenom.dumpdata.com>
In-Reply-To: <20131028162603.GA4716@phenom.dumpdata.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2HVBTXSOEWTRKENLTXOEP"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22d
Cc: The development of GNU GRUB <grub-devel@gnu.org>, keir@xen.org,
	ian.campbell@citrix.com, stefano.stabellini@eu.citrix.com,
	Daniel Kiper <daniel.kiper@oracle.com>,
	linux-kernel@vger.kernel.org, ross.philipson@citrix.com,
	seth.goldberg@oracle.com, jbeulich@suse.com,
	boris.ostrovsky@oracle.com, xen-devel@lists.xen.org,
	richard.l.maliszewski@intel.com, david.woodhouse@intel.com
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
X-List-Received-Date: Mon, 28 Oct 2013 18:02:06 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2HVBTXSOEWTRKENLTXOEP
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


>>> Will a multiboot2 tag with whole EFI memory map solve your problem?
>> I added such a tag in documentation and wrote a patch for it (attached=
).
>> Awaiting for someone to test it to commit
>=20
> Great! I think from Xen perspective we first need to have Xen be able
> to understand multiboot2 - that is something Daniel had been working on=
=2E
> I will let Daniel talk more about it.
>=20
> Seth, would you have any time to test the patch against Solaris to
> make sure it works?
>=20
I've committed that patch. BTW do you want protected mode or long mode
entry point for x86_64 variant? Currently it's protected mode but I
planned to add long mode possibility but it wasn't a priority.



------enig2HVBTXSOEWTRKENLTXOEP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJupoYACgkQNak7dOguQglLHgD+PmVC+4w0W8GUizjCz5g3TWCi
zQsuyllMSg34CgflbR8A/AgEcTX3GYx5YVgk2DoNCwC6CvJcu6sQZAOAjhB8UnR1
=ri09
-----END PGP SIGNATURE-----

------enig2HVBTXSOEWTRKENLTXOEP--

