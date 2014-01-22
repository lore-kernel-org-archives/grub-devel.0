Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5zEi-0000tK-Vu
	for mharc-grub-devel@gnu.org; Wed, 22 Jan 2014 09:57:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52285)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5zEY-0000s9-RY
	for grub-devel@gnu.org; Wed, 22 Jan 2014 09:56:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5zEQ-0001bT-At
	for grub-devel@gnu.org; Wed, 22 Jan 2014 09:56:50 -0500
Received: from mail-ee0-x22d.google.com ([2a00:1450:4013:c00::22d]:59680)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W5zEQ-0001bF-3w
	for grub-devel@gnu.org; Wed, 22 Jan 2014 09:56:42 -0500
Received: by mail-ee0-f45.google.com with SMTP id b15so4890154eek.4
	for <grub-devel@gnu.org>; Wed, 22 Jan 2014 06:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=GJbu1GFakp+Nri8YPoewJTMUfVgGjrx+PZHQhtsdDPg=;
	b=jrSXnyySSBd/zxq9TkPLBqXVw9lPNPP5aIrPa2NV3dTRbczTIH9VfIPQvuoTOTQ8Dk
	pQNq8urHCBFvbotoCHGqr/haCi1pWMvfVDMHHwQDuTO5CvOTc4GOdS4Vy8K/Eg330dgk
	QNRh32Vb/apyA3g+fZnOCWU+ilrKuRNuZ+3wENxoeGITgUylDLAuvKFmZzWy/nkG6B+R
	sTZx04f3GoFOtj/JT0ptpHLkB3l2TjMR7ZAaDny9w1sLgvxHudY+gdighivtA7l9TKRO
	27SXuQ5Sidxb3j0PEQCnSXE3KpHQraWNaWPMWNt0FWe1RO6XEEmCmSvkXOmVSKKOeCDw
	7QnA==
X-Received: by 10.14.221.193 with SMTP id r41mr411296eep.92.1390402601228;
	Wed, 22 Jan 2014 06:56:41 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id x2sm27995851eeo.8.2014.01.22.06.56.40
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 22 Jan 2014 06:56:40 -0800 (PST)
Message-ID: <52DFDC27.6050905@gmail.com>
Date: Wed, 22 Jan 2014 15:56:39 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Allow separate boot block and core.img location?
References: <20140117120107.316960@gmx.com>
	<BA69B461-B885-425D-B596-7F84BD35883C@colorremedies.com>
In-Reply-To: <BA69B461-B885-425D-B596-7F84BD35883C@colorremedies.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="R6bI01516ilaWH3WHc5p4E63cFegTpKKC"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22d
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
X-List-Received-Date: Wed, 22 Jan 2014 14:56:59 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--R6bI01516ilaWH3WHc5p4E63cFegTpKKC
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 21.01.2014 19:02, Chris Murphy wrote:
>>> 3. Truecrypt encrypted "primary" for Windows
Use truecrypt loader. That's funny how truecrypt guys push their agenda
but never there when it comes to coding or even testing.


--R6bI01516ilaWH3WHc5p4E63cFegTpKKC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLf3CcACgkQmBXlbbo5nOv93wD+JvwIOu8zTM3hOlkBYpPwaZtC
SzJJrUHVPHTwIs/a7rUA/2QqsAeXsFyBtZJyhhYmVr7c4V44jXO65M+V64Pry8I9
=pJx6
-----END PGP SIGNATURE-----

--R6bI01516ilaWH3WHc5p4E63cFegTpKKC--

