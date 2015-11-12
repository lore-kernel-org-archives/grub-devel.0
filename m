Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZwsFH-0001ss-75
	for mharc-grub-devel@gnu.org; Thu, 12 Nov 2015 08:48:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38208)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZwsFF-0001rO-EX
	for grub-devel@gnu.org; Thu, 12 Nov 2015 08:48:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZwsFE-0004gv-N4
	for grub-devel@gnu.org; Thu, 12 Nov 2015 08:48:57 -0500
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:35121)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZwsFE-0004gp-GJ
	for grub-devel@gnu.org; Thu, 12 Nov 2015 08:48:56 -0500
Received: by wmdw130 with SMTP id w130so154961452wmd.0
	for <grub-devel@gnu.org>; Thu, 12 Nov 2015 05:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=66S7/LtNDdnS5vWz1q264ugslO9473TS+zIfBxeqj8g=;
	b=yJK+83sqp3DLDSH2uWjffVTLB1PeGxEmijooEXY5yEJCgDCvMHZv3q/cTVVq/kgCw3
	e12XSQ35gmFKEp0MPVJsIxiBI2O2CZMdMsRQtwK/GBRQAusb3rsWzFPkQo1iU9S0yp+1
	3DoTNXUMg30DScQNPYefanvODUQ7VzdSkQ6EN7SAYVTkElE02VOyuj6wwEHu6F/vGQ+a
	5K0qLbk5OoqeEjyGI2yd8qgG7cNUX2OrkVL2/nCxgIM7TOIVcKsiIc+oMdATFJidVyll
	UvzuFMYx9j6ejODdJl3e0hdZwQatcFNeROls1P4ffu9rHRXnQzLLCB0bjUWY4vgSCx7l
	oZZQ==
X-Received: by 10.194.77.174 with SMTP id t14mr16475899wjw.23.1447336135973;
	Thu, 12 Nov 2015 05:48:55 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:863a:4bff:fe50:abc4?
	([2620:0:105f:fd00:863a:4bff:fe50:abc4])
	by smtp.gmail.com with ESMTPSA id
	pn6sm10379540wjb.15.2015.11.12.05.48.54
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 12 Nov 2015 05:48:55 -0800 (PST)
Subject: Re: [Xen-devel] [PATCH GRUB] Allow initrd concatenation on ARM64
To: Ian Campbell <ian.campbell@citrix.com>,
	The development of GRUB 2 <grub-devel@gnu.org>,
	Fu Wei <fu.wei@linaro.org>, 
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
References: <56448F4A.2090609@gmail.com> <1447334827.18450.73.camel@citrix.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <564498C6.40002@gmail.com>
Date: Thu, 12 Nov 2015 14:48:54 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.3.0
MIME-Version: 1.0
In-Reply-To: <1447334827.18450.73.camel@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="o6UQxUXaUHtBx9GSLvdAHPBEj0MOP7ljR"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Thu, 12 Nov 2015 13:48:58 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--o6UQxUXaUHtBx9GSLvdAHPBEj0MOP7ljR
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 12.11.2015 14:27, Ian Campbell wrote:
> On Thu, 2015-11-12 at 14:08 +0100, Vladimir '=CF=86-coder/phcoder' Serb=
inenko
> wrote:
>> While on it also change "xen_linux" to "xen_kernel" to be vendor-neutr=
al
>> Could someone test please? I only compile-tested it
>=20
> I was expecting this patch to include a change
> to ./util/grub.d/20_linux_xen.in to update the naming there, but it loo=
ks
> like that aspect of the original series isn't in tree yet?
>=20
We need to figure out what we should do on x86 wrt multiboot vs
multiboot2 before adapting 20_linux_xen
> BTW, you have a stray "linux" in the description of the (now) xen_kerne=
l
> command.
>=20
Fixed locally, thank you
> Ian.
>=20
> .
>=20



--o6UQxUXaUHtBx9GSLvdAHPBEj0MOP7ljR
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlZEmMYACgkQmBXlbbo5nOtWdgEAmBYJfFNnJ9wFIFAV43OUSnXP
psUFTWOX83gQoa/M3vYBAIJ3SHlTPeY8CJ7JElwdbIw2pk8JOeFSLCPOC+bAiyAj
=qQgH
-----END PGP SIGNATURE-----

--o6UQxUXaUHtBx9GSLvdAHPBEj0MOP7ljR--

