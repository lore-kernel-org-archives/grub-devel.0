Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b54OQ-0002Uk-HA
	for mharc-grub-devel@gnu.org; Tue, 24 May 2016 00:56:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34244)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1b54OO-0002UT-9K
	for grub-devel@gnu.org; Tue, 24 May 2016 00:56:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1b54OK-0003i1-5N
	for grub-devel@gnu.org; Tue, 24 May 2016 00:56:31 -0400
Received: from g9t5009.houston.hpe.com ([15.241.48.73]:53060)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1b54OJ-0003hx-So
	for grub-devel@gnu.org; Tue, 24 May 2016 00:56:28 -0400
Received: from G1W8107.americas.hpqcorp.net (g1w8107.austin.hp.com
	[16.193.72.59]) (using TLSv1.2 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by g9t5009.houston.hpe.com (Postfix) with ESMTPS id AFF9F4D;
	Tue, 24 May 2016 04:56:18 +0000 (UTC)
Received: from G1W8107.americas.hpqcorp.net (2002:10c1:483b::10c1:483b) by
	G1W8107.americas.hpqcorp.net (2002:10c1:483b::10c1:483b) with Microsoft
	SMTP Server (TLS) id 15.0.1076.9; Tue, 24 May 2016 04:56:18 +0000
Received: from G9W3616.americas.hpqcorp.net (16.216.186.51) by
	G1W8107.americas.hpqcorp.net (16.193.72.59) with Microsoft SMTP Server
	(TLS)
	id 15.0.1076.9 via Frontend Transport; Tue, 24 May 2016 04:56:18 +0000
Received: from G9W0745.americas.hpqcorp.net ([169.254.3.216]) by
	G9W3616.americas.hpqcorp.net ([16.216.186.51]) with mapi id
	14.03.0169.001; Tue, 24 May 2016 04:56:18 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, Alexander Graf
	<agraf@suse.de>
CC: "mchang@suse.com" <mchang@suse.com>
Subject: RE: [PATCH] efi: Free malloc regions on exit
Thread-Topic: [PATCH] efi: Free malloc regions on exit
Thread-Index: AQHRsdO/oqtW87uukU2L0yiffk8DcZ/Hg00A
Date: Tue, 24 May 2016 04:56:17 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B4029639B78D1@G9W0745.americas.hpqcorp.net>
References: <1463665072-32385-1-git-send-email-agraf@suse.de>
In-Reply-To: <1463665072-32385-1-git-send-email-agraf@suse.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.210.192.234]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.241.48.73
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
X-List-Received-Date: Tue, 24 May 2016 04:56:33 -0000

> -----Original Message-----
> From: Grub-devel [mailto:grub-devel-bounces+elliott=3Dhpe.com@gnu.org]
> On Behalf Of Alexander Graf
> Sent: Thursday, May 19, 2016 8:38 AM
> Subject: [PATCH] efi: Free malloc regions on exit
...
> +struct efi_allocation {

If no other file is using this, mark it as static.

> +	grub_uint64_t start_addr;

That should be grub_efi_physical_address_t.

> +	grub_uint64_t pages;

That should be grub_efi_uint64_t (the parameter type
for add_memory_regions) or grub_efi_uintn_t (the parameter
type for grub_efi_allocate_pages and grub_efi_free_pages).

> +} efi_allocated_memory[16];

Why 16 and not some other number?  Consider a #define and making
the comment about 16 in add_memory_regions more generic.

> +unsigned int efi_allocated_memory_idx =3D 0;

The C language definition guarantees that global variables
are initialized to 0.


> @@ -408,6 +414,13 @@ add_memory_regions (grub_efi_memory_descriptor_t
> *memory_map,
>  		    (void *) ((grub_addr_t) start),
>  		    (unsigned) pages);
>=20
> +      /* Track up to 16 regions that we allocate from */
> +      if (efi_allocated_memory_idx <
> ARRAY_SIZE(efi_allocated_memory)) {
> +        efi_allocated_memory[efi_allocated_memory_idx].start_addr =3D
> start;
> +        efi_allocated_memory[efi_allocated_memory_idx].pages =3D
> pages;
> +        efi_allocated_memory_idx++;
> +      }
> +

Consider printing if the magic number is exceeded, rather than
silently changing the behavior.

>        grub_mm_init_region (addr, PAGES_TO_BYTES (pages));
>=20
>        required_pages -=3D pages;
> @@ -419,6 +432,17 @@ add_memory_regions (grub_efi_memory_descriptor_t
> *memory_map,
>      grub_fatal ("too little memory");
>  }
>=20
> +void
> +grub_efi_memory_fini (void)
> +{
> +  unsigned int i;
> +
> +  for (i =3D 0; i < efi_allocated_memory_idx; i++) {
> +    grub_efi_free_pages (efi_allocated_memory[i].start_addr,
> +                         efi_allocated_memory[i].pages);
> +  }
> +}

Consider clearing efi_allocated_memory_idx after that, since=20
this function cannot be sure it's the last one to use a
global variable.

Clearing start_addr might help prevent stale pointer
reference bugs.  Pointers that are no longer valid are=20
dangerous to leave around.


---
Robert Elliott, HPE Persistent Memory




