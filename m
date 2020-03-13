Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jClbS-00037P-4q
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 10:47:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41834)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <olaf@aepfle.de>) id 1jClbO-00037F-TL
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:47:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <olaf@aepfle.de>) id 1jClbN-0004Bd-Ty
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:47:54 -0400
Received: from mo6-p00-ob.smtp.rzone.de ([2a01:238:20a:202:5300::8]:21470)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <olaf@aepfle.de>) id 1jClbN-00043y-8g
 for grub-devel@gnu.org; Fri, 13 Mar 2020 10:47:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1584110869;
 s=strato-dkim-0002; d=aepfle.de;
 h=References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 X-RZG-CLASS-ID:X-RZG-AUTH:From:Subject:Sender;
 bh=Mz+0QKWhICJRRotMKlIVHK/5GPEdKo9GKYJgkf9Sa5s=;
 b=tJItTvclZLvwyq9yasaou4DcMkKKmYUcqKyA4n1BN1C/hB/7jg7WG+8Mm4IyWKjd2k
 X/D9D4Kp8rM6HvpU/plMj/wjnzdm2duuhtdvAJWeoCH6YAylxRl6yad4q6oamoIUFdxA
 ctY7efK3X3ivQuaJ0ZRWq1hOHquYun4tpBtb3CZoNYMrvcjBZbGsxJvhoFZlRkC+/TAn
 jUCo3CNkKl9wpDYxWUxwLsavwKTp+MY1Ut9zjdd+3KtDZ3wCkaoA4ni7QxC7k90uOooS
 vtDTJR4+Lkruv4FRyAx2co+qeBmo235NmzXsaYWgHli1gh+0cjl+pTVPUFwx5UEDfSmx
 UelA==
X-RZG-AUTH: ":P2EQZWCpfu+qG7CngxMFH1J+3q8wa/QED/SSGq+wjGiUC44eztn93Z9OGdNZlwIP8Q=="
X-RZG-CLASS-ID: mo00
Received: from sender by smtp.strato.de (RZmta 46.2.0 SBL|AUTH)
 with ESMTPSA id u021a0w2DElmyPZ
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Fri, 13 Mar 2020 15:47:48 +0100 (CET)
Date: Fri, 13 Mar 2020 15:47:30 +0100
From: Olaf Hering <olaf@aepfle.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, phcoder@gmail.com
Subject: Re: avoiding quotes in kernel cmdline
Message-ID: <20200313154730.57576613.olaf@aepfle.de>
In-Reply-To: <20200313142633.nm2iggabojsledf2@tomti.i.net-space.pl>
References: <20200313120250.7d0eb886.olaf@aepfle.de>
 <20200313115932.4dgu3plhwdovmy7r@tomti.i.net-space.pl>
 <20200313133212.0671603c.olaf@aepfle.de>
 <20200313140757.jsdm4c66ag6pozir@tomti.i.net-space.pl>
 <20200313152008.52bd938c.olaf@aepfle.de>
 <20200313142633.nm2iggabojsledf2@tomti.i.net-space.pl>
X-Mailer: Claws Mail 2019.12.31 (GTK+ 2.24.32; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 boundary="Sig_/uQ2I8ZMz.L3xo21u4790pRC"; protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:238:20a:202:5300::8
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Mar 2020 14:47:56 -0000

--Sig_/uQ2I8ZMz.L3xo21u4790pRC
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Am Fri, 13 Mar 2020 15:26:33 +0100
schrieb Daniel Kiper <dkiper@net-space.pl>:

> Adding Vladimir. There is a chance that he knows why it was added...

I just checked why this did not show up earlier.

With 20190718T143316.4e75b2ae3 and command "linux ($root)/file var=3D'str'"=
 nothing is escaped.
The command "linux ($root)/boot/vmlinuz ${cmdline} var=3D"str" var=3D'str'"=
 from my earlier example results in this cmdline:

BOOT_IMAGE=3D(hd0,msdos2)/boot/vmlinuz \"str1\" \'str2\' console=3DttyS0,11=
5200 quiet var=3Dstr var=3Dstr

I just noticed now that in the production code I use since months the singl=
e quotes disappeared, and the consumers of /proc/cmdline do not care about =
this detail.

So in the end I may just remove the existing single quote from my code any =
everything should work fine for the consumers of /proc/cmdline.


Olaf

--Sig_/uQ2I8ZMz.L3xo21u4790pRC
Content-Type: application/pgp-signature
Content-Description: Digitale Signatur von OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE97o7Um30LT3B+5b/86SN7mm1DoAFAl5rnQIACgkQ86SN7mm1
DoBO6Q/8DS2zCnv1TzkA4SACviblPH9PNVI8vCnvosECYGgfsOjDkVdET2TrD5CG
tnaYzXPch1U+s8hlff7ZOxIxGEE2kbt2OUGKkBiirlD7ka8py4idaqhpB5o9Emz7
XAKypBhLTi/umsSWM7ntZZfqyhPvkCIBoPzyMyY+rOP3R+bioVKU8COPE/bBRVKq
7B9YiRx0Rus5d4s5S8Ap5rbc8QeCk2yFkp8X8FHZmaESIujSoYc1ir+QnZxk7Cz0
nZfzQanA6mwadSkSQG1ByQZUZSbXmSf8PgvP6Spcj9sCaJIO0x3uQ6nZSnasrTXk
el2wp4HfMZhceFZMwEk6E5Xvt2KtyHDHxN189J5fedX1lYhZFi95vU8jMKm6ABUd
TU4q9pOIq33eU/oIPk243R/k5ffYxheIyKIBoI4F82bvrTkYEi9rX7NofXtAP9sZ
3k2wt5an3zDtLTi9F7ay1KeX3WoEa1jOnqttFmlSwzTD7eDO6w9ri8as1YUevIIH
wwJJmBOBdNaomzPudbc8ck2NE1DO9zaCRq4xreRW+mtUrFBuDLu+sk8ETDSXrM6g
Btptkwt7uUjusbQBn8vavryzWtzwmu6BkcgYrgRu+5onhSIdjW1gaKMa18Co+MsY
I8tpE7OFpS9DYZgHMAaG8FFta9jae71A0G0mhLmywGL/7hps9SY=
=HnzD
-----END PGP SIGNATURE-----

--Sig_/uQ2I8ZMz.L3xo21u4790pRC--

