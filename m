Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnnII-0005Z3-2r
	for mharc-grub-devel@gnu.org; Tue, 03 Dec 2013 05:33:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41562)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnnI6-0005T2-PM
	for grub-devel@gnu.org; Tue, 03 Dec 2013 05:33:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnnHy-0007Xl-DW
	for grub-devel@gnu.org; Tue, 03 Dec 2013 05:33:18 -0500
Received: from mail-ea0-x22b.google.com ([2a00:1450:4013:c01::22b]:36293)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VnnHy-0007Xb-6f
	for grub-devel@gnu.org; Tue, 03 Dec 2013 05:33:10 -0500
Received: by mail-ea0-f171.google.com with SMTP id h10so9975155eak.30
	for <grub-devel@gnu.org>; Tue, 03 Dec 2013 02:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=3qr7/b7DHp2YC0mBJrnXkgb5y2vngb+cCbljOgqF9Rc=;
	b=nTgG1WB/3dwBE3e5axEsik7cE9ItFxUa/j0ay4akEbhNDuafcHOtTf8GOS7O2HqjOh
	p3fahBdtwmbNXvJxmGVjEXSYrFXjHzUE6RvFH+gimYFBINYr3lGyIeMz6HYrrqlx3vDD
	8BeqOqIpCDJxjVae2qcBzkhhQy0wrUHLVxUBihdwdm4SvRvsr4ZjfimrlRAEUrIkbggn
	pCkczWsE46vgm7FP7uwkn2GVzEdfGl4uGLznOUufTkaM37WxLMqs4Tldeg3Yt8VkxLZq
	G9Hy68gH6uVk1gbwl/PlEHesqrvq/WUM08GUEgGb61gXdZapXe0Nvc6C25aqCcHkXsNb
	VuHQ==
X-Received: by 10.14.4.67 with SMTP id 43mr2089147eei.70.1386066789393;
	Tue, 03 Dec 2013 02:33:09 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id l4sm45182604een.13.2013.12.03.02.33.08
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 03 Dec 2013 02:33:08 -0800 (PST)
Message-ID: <529DB363.7080003@gmail.com>
Date: Tue, 03 Dec 2013 11:33:07 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: Fabio Fantoni <fabio.fantoni@m2r.biz>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>	<alpine.DEB.2.00.1311131848160.27356@procyon.dur.ac.uk>	<5283DD8F.5080103@gmail.com>	<alpine.DEB.2.00.1311141213350.11266@procyon.dur.ac.uk>	<alpine.DEB.2.00.1311141657530.28334@procyon.dur.ac.uk>	<52850918.1040406@gmail.com>	<alpine.DEB.2.00.1311141835430.28334@procyon.dur.ac.uk>	<52851D28.1090905@gmail.com>	<52851D77.6060203@gmail.com>	<alpine.DEB.2.00.1311142058000.23922@procyon.dur.ac.uk>	<5285440B.2040301@gmail.com>	<5293733B.3090604@m2r.biz>	<alpine.DEB.2.00.1311251913210.16022@procyon.dur.ac.uk>	<5294E157.90708@m2r.biz>	<20131126221221.3fe316e3@opensuse.site>	<5295D867.9050306@m2r.biz>	<5295DCA0.2010805@gmail.com>	<529616EA.4000504@m2r.biz>	<529617B7.2020507@gmail.com>	<52961CD5.1040009@m2r.biz>
	<20131127213552.3120f5e5@opensuse.site>
	<52973FF8.7040502@m2r.biz> <52974D98.3090608@gmail.com>
	<5297508C.40607@m2r.biz> <52987A43.9070806@m2r.biz>
	<52987D7F.3050006@gmail.com> <52988F86.6050008@m2r.biz>
	<529DB2F1.4080509@m2r.biz>
In-Reply-To: <529DB2F1.4080509@m2r.biz>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2BMIFKAMJEKXEFVDRXFVS"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22b
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel <xen-devel@lists.xensource.com>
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
X-List-Received-Date: Tue, 03 Dec 2013 10:33:27 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2BMIFKAMJEKXEFVDRXFVS
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 03.12.2013 11:31, Fabio Fantoni wrote:
> If you need more tests/informations tell me and I'll post them.
I've already asked you for exact kernel that I can download (and SHA512
to check it's the same one) and got only vague response


------enig2BMIFKAMJEKXEFVDRXFVS
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKds2MACgkQmBXlbbo5nOt5YwD9HPgSA845jEFQr3x1MDAsNQyZ
1gHiszw/A9i3AG0GV3IBAIipqu/QLLxIMA5P6KYSx4tht2j5FO66QcvZ9iCs+1F/
=iGq3
-----END PGP SIGNATURE-----

------enig2BMIFKAMJEKXEFVDRXFVS--

