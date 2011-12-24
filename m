Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ReMId-0005VP-5D
	for mharc-grub-devel@gnu.org; Sat, 24 Dec 2011 02:45:47 -0500
Received: from eggs.gnu.org ([140.186.70.92]:58724)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1ReMIY-0005Qv-Nn
	for grub-devel@gnu.org; Sat, 24 Dec 2011 02:45:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1ReMIW-0006Pg-Up
	for grub-devel@gnu.org; Sat, 24 Dec 2011 02:45:42 -0500
Received: from acsinet15.oracle.com ([141.146.126.227]:31436)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1ReMIW-0006Pa-My
	for grub-devel@gnu.org; Sat, 24 Dec 2011 02:45:40 -0500
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pBO7jcUR002630
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 24 Dec 2011 07:45:39 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pBO7jctR002239
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 24 Dec 2011 07:45:38 GMT
Received: from abhmt106.oracle.com (abhmt106.oracle.com [141.146.116.58])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pBO7jbPT022627
	for <grub-devel@gnu.org>; Sat, 24 Dec 2011 01:45:37 -0600
Received: from [192.168.2.8] (/24.5.177.108)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 23 Dec 2011 23:45:37 -0800
Subject: Re: RFC: New multiboot2 memory map entry type
References: <alpine.GSO.2.00.1111082122560.9801@oretfbsg>
	<4ECF98BC.4050106@gmail.com>
	<1B5AE297-7721-42A2-8F65-E2929E2877C5@oracle.com>
	<CAELHeEcaDzNZUPFyJ5Fqx1NNjS1fCyQn0vvrSXQWEVz49tc3bg@mail.gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailer: iPhone Mail (9A405)
In-Reply-To: <CAELHeEcaDzNZUPFyJ5Fqx1NNjS1fCyQn0vvrSXQWEVz49tc3bg@mail.gmail.com>
Message-Id: <65394F19-6327-450B-B19C-14B891EBB78D@oracle.com>
Date: Fri, 23 Dec 2011 23:45:36 -0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090204.4EF58323.0057,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Sat, 24 Dec 2011 07:45:44 -0000

Hi,

  In a perfect world, I agree that would be enough, but sometimes an is need=
s to know, specifically, the UEFI-defined map itself to work around firmware=
 bugs.  I see no reason why both your proposal and mine couldn't coexist.

  --S

On Dec 23, 2011, at 10:37 PM, Brendan Trotter <btrotter@gmail.com> wrote:

> Hi,
>=20
> On Sat, Dec 24, 2011 at 3:01 PM, Seth Goldberg <seth.goldberg@oracle.com> w=
rote:
>>> On 09.11.2011 06:25, Seth Goldberg wrote:
>>>> The proposal is to add an additional type (value =3D 6) that denotes ru=
ntime memory that some firmware marks as required to be mapped to take advan=
tage of services after the end of boot (UEFI is the canonical example).  Wit=
hout this information, it's impossible for a multiboot2-compliant OS to set u=
p proper mappings for this memory.
>=20
>>   I'm actually withdrawing this request in exchange for a multiboot2 info=
 tag that includes the EFI memory map (as returned by GetMemoryMap()).  I th=
ink this is better because it's more complete and provides an OS with a much=
 more complete set of map information (an array of EFI_MEMORY_DESCRIPTOR str=
uctures, as per the UEFI 2.0 spec) for UEFI systems (and considering the wor=
karounds required to fully utilize UEFI, this is a necessity), so the propos=
al is (based on the http://bzr.savannah.gnu.org/r/grub/branches/multiboot2/ r=
epo):
>=20
> I think the multiboot memory map should be in a single, clear,
> consistent and complete format; and shouldn't just be a "dumb" copy of
> whatever each different type of firmware felt like providing; and a
> multiboot OS should be able to use that single, clear, consistent and
> complete memory map without caring about where it came from or what
> type of firmware booted GRUB.
>=20
> My recommendation would be "base_address, size, type, attributes,
> NUMA_domain", where the multiboot specification determines the
> meanings for "type" and the meanings of bits in the "attributes"
> bit-field without any regard for any other specification; and where
> the boot loader (GRUB) also uses the ACPI SRAT (or any other
> information, if possible) to try to determine the NUMA domain that
> each area belongs to (and any "hot-plug RAM" areas).
>=20
> Suggested types would be:
> - reserved (includes "unknown", areas used by legacy devices, ROMs, APICs,=
 etc)
> - usable RAM (combines "AddressRangeMemory", "EfiConventionalMemory",
> "EfiBootServicesCode", "EfiBootServicesData")
> - ACPI reclaimable (OS can reuse after it has finished with all ACPI table=
s)
> - boot code reclaimable (OS can reuse after it has finished with all
> multi-boot information)
> - boot module reclaimable (used to store the kernel and any modules
> that were loaded with the kernel)
> - preserved (combines "ACPI NVS", "EfiRuntimeServiceCode",
> "EfiRuntimeServicesData" and "EfiPalCode")
> - faulty RAM
> - not-present RAM (area reserved for "hot-add")
> - unused (the only type of area that is suitable for use for memory
> mapped PCI devices)
> - unusable (not used, but can't be used for memory mapped PCI devices eith=
er)
>=20
> Suggested attribute flags would be:
> - uncached (same as UEFI spec)
> - write combining (same as UEFI spec)
> - write-through (same as UEFI spec)
> - write back (same as UEFI spec)
> - uncached exportable (same as UEFI spec)
> - write protectable (same as UEFI spec)
> - read protectable (same as UEFI spec)
> - execute protectable (same as UEFI spec)
> - runtime (same as UEFI spec)
> - volatile (same as ACPI spec)
> - slow (same as ACPI spec)
> - errorLog (same as ACPI spec)
> - is hot-plug (e.g. either "usable RAM" that may be unplugged or "not
> present" RAM that may be plugged in)
> - has NUMA domain (NUMA domain field is valid if this flag is set)
>=20
> In addition, multiboot should guarantee that the memory map:
> - is sorted in order from lowest base address to highest base address
> - contains no overlapping areas
> - contains no adjacent areas of the same type, attributes and NUMA domain
> - contains no unmentioned holes (every byte in the 64-bit physical
> address space is accounted for; for example, a "32-bit physical
> addresses only" system would have a massive 1757500617114 GiB area
> marked as "unusable" at the top of the 64-bit physical address space).
>=20
> Note: on 80x86, determining the size of the physical address space
> that the system supports involves using "CPUID.function 0x80000008" if
> present (and working around the errata for Pentium 4 (family =3D 0xF,
> model =3D 3) which incorrectly reports support for 40-bit physical
> addresses when it only supports 36-bit physical addresses). If this
> CPUID function isn't supported then check feature flags to see if
> PSE36 or PAE is supported and assume 36-bit if they are, and assume
> 32-bit if they aren't (or if CPUID itself isn't supported).
>=20
> The boot loader (GRUB) would do the best it can with available
> information. For example, for an ancient PC BIOS system that doesn't
> even support "int 0x15, eax=3D0xE820" it might use "int 0x12" to get one
> usable RAM area (from zero to the start of the EBDA), then assume the
> area immediately above that up to 0x00100000 is "reserved", then use
> other old BIOS functions to determine if there's more RAM above
> 0x00100000, then have an assumed "unusable" area (in case the old BIOS
> functions didn't report all extended memory), then have an assumed
> "unused" area up to about 0xFE000000, then have an assumed "reserved"
> area up to 0xFFFFFFFF (in case of APICs, ROM, etc), then have an
> assumed "unusable" area for everything above that. After that it would
> split "usable RAM" entries to create new "boot code reclaimable" and
> "boot module reclaimable entries. Obviously the memory map will
> contain more information (and less "conservative assumptions") if the
> firmware provides more/better information to the boot loader.
>=20
>=20
> Cheers,
>=20
> Brendan
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

