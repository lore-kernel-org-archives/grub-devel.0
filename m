Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1SN8-0000HH-NC
	for mharc-grub-devel@gnu.org; Thu, 29 Mar 2018 03:53:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46410)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1f1SN5-0000ES-Dt
	for grub-devel@gnu.org; Thu, 29 Mar 2018 03:53:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1f1SN4-0001da-Of
	for grub-devel@gnu.org; Thu, 29 Mar 2018 03:53:19 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::9]:13251)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1f1SN4-0001cn-67
	for grub-devel@gnu.org; Thu, 29 Mar 2018 03:53:18 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1522309994;
	s=strato-dkim-0002; d=aepfle.de;
	h=In-Reply-To:Content-Type:References:Message-ID:Subject:Cc:To:From:
	Date:X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
	bh=qhMfmN/L0lBRDIJvVVONAhYFEZJEzspXXQFLLI2FJ68=;
	b=n6DAVZaDYfmz9abl0KSfNDQeys5ww/bUYjW1FYVFGy1pDkBi7ADWJM3eTs0UyomzKD
	h+vrzF8apFgiv6Jx2j8fOWP7V+wEtcbrjrFMbOXzZemgpejihezyDs+en+EhH8tt51BF
	bINdUvr+W6styN0QaxXQKaCPouxUHTtlHhIRUtwIPUdipFN2KIupTQNm/+tOPttdj5uU
	lPwNtqaxQlb+iGWPT0Jc69jh2sk+kFomqXyuWo6rd+d7qoflyCxQmZxjHa0KBURgHEu0
	qdlk+M8lVRSQjTORAA1LBlYMty+Mdr2lggQw6ZY/mmAr8K5V5Jv3OgqwoGJ7Vj/ZTntK
	lCbw==
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QDiZbDmui9LcK/RdXt7GAQpV1nK0bLmERffOisLwbL3W8cCsJd32rlBJr0xQUK3OiHrPM=
X-RZG-CLASS-ID: mo00
Received: from aepfle.de ([2001:a62:816:91ff:a572:884d:f51d:1a86])
	by smtp.strato.de (RZmta 42.25 AUTH) with ESMTPSA id e0677au2T7r43mv
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve secp521r1
	with 521 ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate);
	Thu, 29 Mar 2018 09:53:04 +0200 (CEST)
Date: Thu, 29 Mar 2018 09:53:02 +0200
From: Olaf Hering <olaf@aepfle.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Hans de Goede <hdegoede@redhat.com>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 1/4] Add new "version" command
Message-ID: <20180329075302.GB28579@aepfle.de>
References: <20180328145028.21555-1-hdegoede@redhat.com>
	<20180328145028.21555-2-hdegoede@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="hHWLQfXTYDoKhP50"
Content-Disposition: inline
In-Reply-To: <20180328145028.21555-2-hdegoede@redhat.com>
User-Agent: Mutt/1.9.3 (20180221.338019b3)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::9
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 29 Mar 2018 07:53:20 -0000


--hHWLQfXTYDoKhP50
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

On Wed, Mar 28, Hans de Goede wrote:

> +  grub_printf ("%s, build %s %s\n", PACKAGE_STRING, __DATE__, __TIME__);

NACK.

Debian sells something what they call "reproducible build". Check their
website why usage of __DATE__ and __TIME__ is a bad thing.
SUSE does not want to republish an otherwise unchanged grub2 package
just because there was a need to rebuild the package.

Olaf

--hHWLQfXTYDoKhP50
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EARECAB0WIQSkRyP6Rn//f03pRUBdQqD6ppg2fgUCWrybWwAKCRBdQqD6ppg2
fh0FAKC+wvpqdFToBQpaB8DUTnqsMz3e4gCgzn/ipHBGgJZqN0yGKMw4wLfRyIQ=
=TzM6
-----END PGP SIGNATURE-----

--hHWLQfXTYDoKhP50--

