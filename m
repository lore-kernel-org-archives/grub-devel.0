Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a1elm-0004X9-1J
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2015 13:26:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41487)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a1dVZ-0005Aj-PA
	for grub-devel@gnu.org; Wed, 25 Nov 2015 12:05:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a1dVT-0002uC-Tj
	for grub-devel@gnu.org; Wed, 25 Nov 2015 12:05:29 -0500
Received: from g9t5008.houston.hp.com ([15.240.92.66]:48793)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a1dVT-0002tr-Ot
	for grub-devel@gnu.org; Wed, 25 Nov 2015 12:05:23 -0500
Received: from G9W0364.americas.hpqcorp.net (g9w0364.houston.hp.com
	[16.216.193.45]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by g9t5008.houston.hp.com (Postfix) with ESMTPS id D577E73;
	Wed, 25 Nov 2015 17:05:22 +0000 (UTC)
Received: from G4W6303.americas.hpqcorp.net (16.210.26.228) by
	G9W0364.americas.hpqcorp.net (16.216.193.45) with Microsoft SMTP Server
	(TLS) id 14.3.169.1; Wed, 25 Nov 2015 17:04:20 +0000
Received: from G9W0745.americas.hpqcorp.net ([169.254.3.144]) by
	G4W6303.americas.hpqcorp.net ([16.210.26.228]) with mapi id
	14.03.0169.001; Wed, 25 Nov 2015 17:04:20 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
Subject: RE: grub causing NVDIMMs to be treated as normal memory
Thread-Topic: grub causing NVDIMMs to be treated as normal memory
Thread-Index: AdEnEv4ZO4jvy+DnQlWufTVf1E4tUgAd8AQAAARThNA=
Date: Wed, 25 Nov 2015 17:04:20 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295BE549D5@G9W0745.americas.hpqcorp.net>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
	<CAA91j0XnOA4AyEcFeGrJ+t7T8QFJtMsBVj6v28sNwah41mtyeg@mail.gmail.com>
In-Reply-To: <CAA91j0XnOA4AyEcFeGrJ+t7T8QFJtMsBVj6v28sNwah41mtyeg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.210.48.36]
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.240.92.66
X-Mailman-Approved-At: Wed, 25 Nov 2015 13:26:16 -0500
Cc: "linux-nvdimm@lists.01.org" <linux-nvdimm@lists.01.org>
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
X-List-Received-Date: Wed, 25 Nov 2015 17:05:31 -0000


> -----Original Message-----
> From: Linux-nvdimm [mailto:linux-nvdimm-bounces@lists.01.org] On Behalf O=
f
> Andrei Borzenkov
> Sent: Wednesday, November 25, 2015 8:08 AM
> To: The development of GNU GRUB <grub-devel@gnu.org>
> Cc: linux-nvdimm@lists.01.org
> Subject: Re: grub causing NVDIMMs to be treated as normal memory
>=20
> On Wed, Nov 25, 2015 at 2:52 AM, Elliott, Robert (Persistent Memory)
> <elliott@hpe.com> wrote:
> > We've noticed that some combinations of grub and old linux kernels
> > end up interpreting the UEFI memory map EfiPersistentMemory type 14
> > (formerly a reserved value) as regular memory in the linux e820
> > table, causing silent data corruption on the NVDIMMs.  That occurs
> > even though grub prints this message suggesting everything is safe:
> >     Unknown memory type 14, considering reserved
> >
> > In broken versions of grub, the code parsing the UEFI memory map
> > has a "default" case that falls through to the
> > GRUB_EFI_BOOT_SERVICES_DATA case,
>=20
> This is fallout of 9be4c45dbe3c877d1f4856e99ee15133c6cd2261; thank you
> for report!

Thanks, that patch was dated March 2012, which narrows the window.
Earlier versions fell through to the reserved case.
=20
> > which marks the memory range
> > as GRUB_MEMORY_AVAILABLE and ends up in e820 as regular memory.
>=20
> According to EFI spec, EfiPersistentMemory is "A memory region that
> operates as EfiConventionalMemory". Why it should be treated
> differently?

Hardware ensures that the data persists across reboots and power
cycles.  The address range must be managed by special drivers (e.g.,
the pmem block device driver) and not be included in the normal
memory management pool.  Some addresses might even hold registers
(for a block control window interface), not memory.

The ACPI NFIT (NVDIMM Firmware Interface Table) provides crucial
information for handling the address range.  The NFIT SPA (System
Physical Address) Range structures, for example, describe each
range in detail.

I'll work with the UEFI WG to fix that "operates as" wording.

---
Robert Elliott, HPE Persistent Memory


