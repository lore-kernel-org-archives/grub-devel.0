Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ud58c-00039l-Aa
	for mharc-grub-devel@gnu.org; Thu, 16 May 2013 16:50:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56035)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ud58T-00039E-IS
	for grub-devel@gnu.org; Thu, 16 May 2013 16:50:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ud58O-0002cY-4c
	for grub-devel@gnu.org; Thu, 16 May 2013 16:50:49 -0400
Received: from mail-ea0-x236.google.com ([2a00:1450:4013:c01::236]:36069)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ud58N-0002cI-Rk
	for grub-devel@gnu.org; Thu, 16 May 2013 16:50:43 -0400
Received: by mail-ea0-f182.google.com with SMTP id r16so2089003ead.41
	for <grub-devel@gnu.org>; Thu, 16 May 2013 13:50:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=jCfF6+H0vC6ZUWUeYcMqdsgBuagIiqQqKhPh8tsPtwQ=;
	b=G/nt8l3yIVSTZKt2tBmPB7AT/jdz89UwAsXBCdngMvplvt8koUdFqOzFn2xGPsd5Ek
	4gqVS0kNSuMzu/2VeTVpoYfY5BNex3azKUeyXex6e5U7VByW3i2gbqfwzjRBNWtaXjtV
	ZnkHaLEogSsMA4LjSkU85NPoBIpdFXHvj4BlMGf882thkxne/3hPZubuAAeLtQAm6dkH
	H4imTzrEVNpp7MgW7I+87pd1y4gG1vwSn5Iv79B9JvWsiHDuAbJ4cItj0ANb/ymNMcSI
	zEweSS00HrpDN2Yd3Rp4h4b6AKb8u7BvMD2ov564vB5LXAmZL4UjoryT6bJ5S240JhnA
	i7nQ==
X-Received: by 10.15.52.70 with SMTP id o46mr120707998eew.14.1368737441880;
	Thu, 16 May 2013 13:50:41 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPSA id l6sm13326427eem.9.2013.05.16.13.50.40
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 16 May 2013 13:50:41 -0700 (PDT)
Message-ID: <51954692.6050005@gmail.com>
Date: Thu, 16 May 2013 22:50:26 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Why do I have cutesy little stars appearing on my grub-terminal?
References: <BLU173-W39B3BB10EA26AC7C0D9F97FDA30@phx.gbl>
In-Reply-To: <BLU173-W39B3BB10EA26AC7C0D9F97FDA30@phx.gbl>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA516AB640959C967FC5165E4"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::236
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
X-List-Received-Date: Thu, 16 May 2013 20:50:57 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA516AB640959C967FC5165E4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 16.05.2013 22:12, Gerard Butler wrote:

> I tried googling this, but nothing showed up, and as far as I know, the=

> only way to set a terminal background is by putting a line for
> GRUB_BACKGROUND in /etc/default/grub. But I never did any of this. This=

> just came up randomly during a reboot. The stars are random, the amount=

> of stars and their positions change as well as their rotations. There's=

> also nothing related to them in my grub theme. So any ideas why this is=

> happening?
>=20

Perhaps someone replaced your GRUB with a slightly modified one as a pran=
k.

>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel




--------------enigA516AB640959C967FC5165E4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGVRpoACgkQNak7dOguQgk5NgD+M4m+dsoGZXPJv2Vf1ju0rgYp
EJtkEVBGRzNEN7COVA8A/Rg5UnItFfPs7gMCnLnCSSdouaP4GrR/Ra+4KS0b3DlC
=f5pw
-----END PGP SIGNATURE-----

--------------enigA516AB640959C967FC5165E4--

