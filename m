Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1Z4c-0008PL-H5
	for mharc-grub-devel@gnu.org; Thu, 29 Mar 2018 11:02:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42591)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1f1Z4a-0008Oq-Cq
	for grub-devel@gnu.org; Thu, 29 Mar 2018 11:02:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <olaf@aepfle.de>) id 1f1Z4Z-00066h-IT
	for grub-devel@gnu.org; Thu, 29 Mar 2018 11:02:40 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::8]:31151)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1f1Z4Z-00062S-0s
	for grub-devel@gnu.org; Thu, 29 Mar 2018 11:02:39 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1522335756;
	s=strato-dkim-0002; d=aepfle.de;
	h=In-Reply-To:Content-Type:References:Message-ID:Subject:Cc:To:From:
	Date:X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
	bh=NO5nntRvDSiIvEWbFElYOsGC4p2SeDZ8myDaiN8OV2o=;
	b=rXabQ1HcZa50aGEkTl12vuIWzvBmJuAP1FMtzQyFGnJjbq65Gb9fo3ln1hpUB/nJ72
	xf2eKAzbV5zA4CPPkxuYRwePo1auDs/TfQOp38Jjc+mTg7lvVH3zSGJLBW3rEsm4p5AU
	GTwcwIXQj/6hUvpKpezkTEFCF8++QlMtVEtwWwZhv4y3tgkZa8JRN7D7XDT0IyCet9I/
	tjcWbo33VXRRR8UNWnhjq57K9eD66NFw93yTXkvk5TIK3+NpgQYZuChePSjcYo0I/W1G
	anMdUe1P5t6pCMs8csKk/DWZzZ0xKDPTE7fBe6RtygqCTXeIMj/mjd44CaBPt3bAirdj
	X74g==
X-RZG-AUTH: :P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QDiZbDmui9LcK/RdXt7GAQpV1nK0bLmERffOisLwbL3W8cCsJd32rlBJr0xQUK3OiHrPM=
X-RZG-CLASS-ID: mo00
Received: from aepfle.de ([2001:a62:816:91ff:a572:884d:f51d:1a86])
	by smtp.strato.de (RZmta 43.1 AUTH) with ESMTPSA id K08137u2TF2U2Nq
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve secp521r1
	with 521 ECDH bits, eq. 15360 bits RSA))
	(Client did not present a certificate);
	Thu, 29 Mar 2018 17:02:30 +0200 (CEST)
Date: Thu, 29 Mar 2018 17:02:29 +0200
From: Olaf Hering <olaf@aepfle.de>
To: Hans de Goede <hdegoede@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 1/4] Add new "version" command
Message-ID: <20180329150229.GQ30726@aepfle.de>
References: <20180328145028.21555-1-hdegoede@redhat.com>
	<20180328145028.21555-2-hdegoede@redhat.com>
	<20180329075302.GB28579@aepfle.de>
	<9c6f5546-9513-8e77-403f-1e306398c8bc@redhat.com>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="mzmkN2k+aDjaU9Rr"
Content-Disposition: inline
In-Reply-To: <9c6f5546-9513-8e77-403f-1e306398c8bc@redhat.com>
User-Agent: Mutt/1.9.3 (20180221.338019b3)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::8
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
X-List-Received-Date: Thu, 29 Mar 2018 15:02:41 -0000


--mzmkN2k+aDjaU9Rr
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

On Thu, Mar 29, Hans de Goede wrote:

> I don't think there is much value in it and I don't feel
> like spending time on this to come up with another solution.

Not sure what you are trying to fix. At least for me the version is
shown all the time at the top. And the buildtime does not add any value.
Unclear why gcc still supports these two tags these days.

Olaf

--mzmkN2k+aDjaU9Rr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EARECAB0WIQSkRyP6Rn//f03pRUBdQqD6ppg2fgUCWr0ABQAKCRBdQqD6ppg2
frb4AJ9ce4oHhJcMZzzQr/Me7Z3daGzxvACgjEhY8S/q0SFFERY0D/+21oXfRwQ=
=Z7Es
-----END PGP SIGNATURE-----

--mzmkN2k+aDjaU9Rr--

