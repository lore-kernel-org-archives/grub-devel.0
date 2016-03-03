Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1abGlq-0007sq-Ko
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2016 19:05:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53294)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1abGln-0007pb-Q1
	for grub-devel@gnu.org; Wed, 02 Mar 2016 19:05:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1abGlk-0003TU-FY
	for grub-devel@gnu.org; Wed, 02 Mar 2016 19:05:31 -0500
Received: from g4t3427.houston.hp.com ([15.201.208.55]:34324)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1abGlk-0003So-AE
	for grub-devel@gnu.org; Wed, 02 Mar 2016 19:05:28 -0500
Received: from G4W9120.americas.hpqcorp.net (g4w9120.houston.hp.com
	[16.210.21.15]) (using TLSv1.2 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by g4t3427.houston.hp.com (Postfix) with ESMTPS id 0107774
	for <grub-devel@gnu.org>; Thu,  3 Mar 2016 00:05:21 +0000 (UTC)
Received: from G4W9120.americas.hpqcorp.net (2002:10d2:150f::10d2:150f) by
	G4W9120.americas.hpqcorp.net (2002:10d2:150f::10d2:150f) with Microsoft
	SMTP Server (TLS) id 15.0.1076.9; Thu, 3 Mar 2016 00:04:46 +0000
Received: from G4W6303.americas.hpqcorp.net (16.210.26.228) by
	G4W9120.americas.hpqcorp.net (16.210.21.15) with Microsoft SMTP Server
	(TLS)
	id 15.0.1076.9 via Frontend Transport; Thu, 3 Mar 2016 00:04:46 +0000
Received: from G9W0745.americas.hpqcorp.net ([169.254.3.239]) by
	G4W6303.americas.hpqcorp.net ([16.210.26.228]) with mapi id
	14.03.0169.001; Thu, 3 Mar 2016 00:04:46 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH v2 3/3] disk: read into cache directly
Thread-Topic: [PATCH v2 3/3] disk: read into cache directly
Thread-Index: AQHRdBiRM+sJ22MrLU+H6nCMXgOTVp9G1Ynw
Date: Thu, 3 Mar 2016 00:04:45 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295C349CFC@G9W0745.americas.hpqcorp.net>
References: <1456877652-19389-1-git-send-email-leif.lindholm@linaro.org>
	<1456877652-19389-4-git-send-email-leif.lindholm@linaro.org>
In-Reply-To: <1456877652-19389-4-git-send-email-leif.lindholm@linaro.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.210.192.236]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.201.208.55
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
X-List-Received-Date: Thu, 03 Mar 2016 00:05:33 -0000



> -----Original Message-----
> From: grub-devel-bounces+elliott=3Dhp.com@gnu.org [mailto:grub-devel-
> bounces+elliott=3Dhp.com@gnu.org] On Behalf Of Leif Lindholm
> Sent: Tuesday, March 01, 2016 6:14 PM
> To: grub-devel@gnu.org
> Subject: [PATCH v2 3/3] disk: read into cache directly
>=20
> From: Andrei Borzenkov <arvidjaar@gmail.com>
>=20
...
>  void
> +grub_disk_cache_free (struct grub_cache_buffer *buf)
> +{
> +  if (!buf->count)
> +    /* FIXME This means corruption; what can we do? */
> +    return;
> +
> +  if (!--buf->count)
> +    {
> +      grub_free (buf->data);
> +      grub_free (buf);
> +    }
> +}
...
> -      if (cache->data && ! cache->lock)
> +      if (cache->buffer && ! cache->lock)
>  	{
> -	  grub_free (cache->data);
> -	  cache->data =3D 0;
> +	  grub_disk_cache_free (cache->buffer);
> +	  cache->buffer =3D 0;
...
> +      if (cache->buffer)
> +	grub_disk_cache_free (cache->buffer);

It's pretty common for free() functions to do NULL pointer
checks so the caller doesn't have to; grub_free() is one
such example.  That makes cleanup code a bit safer.  You=20
might want to follow that pattern for this function.


---
Robert Elliott, HPE Persistent Memory




