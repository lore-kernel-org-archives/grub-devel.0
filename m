Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a3Yo4-0003Mz-SI
	for mharc-grub-devel@gnu.org; Mon, 30 Nov 2015 19:28:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34295)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a3Yo2-0003Ll-MJ
	for grub-devel@gnu.org; Mon, 30 Nov 2015 19:28:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a3Ynx-0008TT-J6
	for grub-devel@gnu.org; Mon, 30 Nov 2015 19:28:30 -0500
Received: from g4t3425.houston.hp.com ([15.201.208.53]:12600)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a3Ynx-0008S0-EE
	for grub-devel@gnu.org; Mon, 30 Nov 2015 19:28:25 -0500
Received: from G9W0364.americas.hpqcorp.net (g9w0364.houston.hp.com
	[16.216.193.45]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by g4t3425.houston.hp.com (Postfix) with ESMTPS id 0781B70;
	Tue,  1 Dec 2015 00:28:17 +0000 (UTC)
Received: from G4W6302.americas.hpqcorp.net (16.210.26.227) by
	G9W0364.americas.hpqcorp.net (16.216.193.45) with Microsoft SMTP Server
	(TLS) id 14.3.169.1; Tue, 1 Dec 2015 00:25:05 +0000
Received: from G4W3202.americas.hpqcorp.net ([169.254.2.121]) by
	G4W6302.americas.hpqcorp.net ([16.210.26.227]) with mapi id
	14.03.0169.001; Tue, 1 Dec 2015 00:25:05 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: grub causing NVDIMMs to be treated as normal memory
Thread-Topic: grub causing NVDIMMs to be treated as normal memory
Thread-Index: AdEnEv4ZO4jvy+DnQlWufTVf1E4tUgAnUHKAAAnkrsAACLuxgAADia6AABiULYAADHEZMAAKtRmAAASarWAACmqRAAAnX7xgAImldzA=
Date: Tue, 1 Dec 2015 00:25:05 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295BE5F532@G4W3202.americas.hpqcorp.net>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
	<5655FFC3.9030603@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE5549A@G9W0745.americas.hpqcorp.net>
	<56567CC3.3040405@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE55713@G9W0745.americas.hpqcorp.net>
	<56573973.9060806@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE56257@G9W0745.americas.hpqcorp.net>
	<5657D4CD.7060205@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE575A4@G9W0745.americas.hpqcorp.net>
	<5658399A.8020101@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE58183@G9W0745.americas.hpqcorp.net>
In-Reply-To: <94D0CD8314A33A4D9D801C0FE68B40295BE58183@G9W0745.americas.hpqcorp.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [16.210.48.36]
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.201.208.53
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
X-List-Received-Date: Tue, 01 Dec 2015 00:28:31 -0000

> grub-core/efiemu/mm.c:
> * efiemu_alloc_requests reqorder[] - add GRUB_EFI_PERSISTENT_MEMORY
>   (although we don't want to encourage ever allocating these
>    ranges, UNUSABLE_MEMORY is already there)

Reviewing that code, since this array has one entry per=20
EFI memory type:
static grub_size_t requested_memory[GRUB_EFI_MAX_MEMORY_TYPE];

but grub_efiemu_request_memalign() is the only function
that sets the entries to non-zero values, and that function
filters out GRUB_EFI_LOADER_CODE:
	if (type >=3D GRUB_EFI_MAX_MEMORY_TYPE || type <=3D GRUB_EFI_LOADER_CODE)
	  return -2;

then the efiemu_alloc_requests() reqorder[] array entry for
GRUB_EFI_LOADER_CODE is not used.

Should the <=3D really be <, or should that entry be removed from
the reqorder[] array?  Those lines were all created together in=20
patch 5caf964d.

Regardless, I think it's best to add GRUB_EFI_PERSISTENT_MEMORY
to that filter and keep it out of the reqorder[] array, so it's
handled like GRUB_EFI_RESERVED_MEMORY_TYPE (which is the only
value < GRUB_EFI_LOADER_CODE):

  if (type <=3D GRUB_EFI_LOADER_CODE || type =3D=3D GRUB_EFI_PERSISTENT_MEM=
ORY ||
        type >=3D GRUB_EFI_MAX_MEMORY_SIZE)


---
Robert Elliott, HPE Persistent Memory




