Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ReLF4-00064b-QZ
	for mharc-grub-devel@gnu.org; Sat, 24 Dec 2011 01:38:02 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35136)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1ReLF2-00064V-AH
	for grub-devel@gnu.org; Sat, 24 Dec 2011 01:38:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1ReLF0-0001CF-Qd
	for grub-devel@gnu.org; Sat, 24 Dec 2011 01:38:00 -0500
Received: from mail-vw0-f41.google.com ([209.85.212.41]:40915)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <btrotter@gmail.com>) id 1ReLF0-0001CB-M0
	for grub-devel@gnu.org; Sat, 24 Dec 2011 01:37:58 -0500
Received: by vbbfn1 with SMTP id fn1so9260324vbb.0
	for <grub-devel@gnu.org>; Fri, 23 Dec 2011 22:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=Tfh1xloVZygFlL9880Rxe0Ci7ixNotsCQqm1y5ReRtY=;
	b=NS02NyH6ZUqAUBzz8AomOFbGhlPPuAgC/WJtErzQ2zTI3XfE3Uo+tNyaaMV8YEFABS
	/Y0/9RCuwQyaY8UfOyXvCRPKpfeUdbJS+YLPiaKDok9McCW4sOl3xpgXomDvrVTOrZme
	9VT8dQF8GXRwazjQe0xps2P0kIOBML9UAPTkU=
MIME-Version: 1.0
Received: by 10.52.21.180 with SMTP id w20mr8911217vde.61.1324708677793; Fri,
	23 Dec 2011 22:37:57 -0800 (PST)
Received: by 10.220.65.70 with HTTP; Fri, 23 Dec 2011 22:37:57 -0800 (PST)
In-Reply-To: <1B5AE297-7721-42A2-8F65-E2929E2877C5@oracle.com>
References: <alpine.GSO.2.00.1111082122560.9801@oretfbsg>
	<4ECF98BC.4050106@gmail.com>
	<1B5AE297-7721-42A2-8F65-E2929E2877C5@oracle.com>
Date: Sat, 24 Dec 2011 17:07:57 +1030
Message-ID: <CAELHeEcaDzNZUPFyJ5Fqx1NNjS1fCyQn0vvrSXQWEVz49tc3bg@mail.gmail.com>
Subject: Re: RFC: New multiboot2 memory map entry type
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.41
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
X-List-Received-Date: Sat, 24 Dec 2011 06:38:01 -0000

Hi,

On Sat, Dec 24, 2011 at 3:01 PM, Seth Goldberg <seth.goldberg@oracle.com> w=
rote:
>> On 09.11.2011 06:25, Seth Goldberg wrote:
>>> The proposal is to add an additional type (value =3D 6) that denotes ru=
ntime memory that some firmware marks as required to be mapped to take adva=
ntage of services after the end of boot (UEFI is the canonical example). =
=A0Without this information, it's impossible for a multiboot2-compliant OS =
to set up proper mappings for this memory.

> =A0 I'm actually withdrawing this request in exchange for a multiboot2 in=
fo tag that includes the EFI memory map (as returned by GetMemoryMap()). =
=A0I think this is better because it's more complete and provides an OS wit=
h a much more complete set of map information (an array of EFI_MEMORY_DESCR=
IPTOR structures, as per the UEFI 2.0 spec) for UEFI systems (and consideri=
ng the workarounds required to fully utilize UEFI, this is a necessity), so=
 the proposal is (based on the http://bzr.savannah.gnu.org/r/grub/branches/=
multiboot2/ repo):

I think the multiboot memory map should be in a single, clear,
consistent and complete format; and shouldn't just be a "dumb" copy of
whatever each different type of firmware felt like providing; and a
multiboot OS should be able to use that single, clear, consistent and
complete memory map without caring about where it came from or what
type of firmware booted GRUB.

My recommendation would be "base_address, size, type, attributes,
NUMA_domain", where the multiboot specification determines the
meanings for "type" and the meanings of bits in the "attributes"
bit-field without any regard for any other specification; and where
the boot loader (GRUB) also uses the ACPI SRAT (or any other
information, if possible) to try to determine the NUMA domain that
each area belongs to (and any "hot-plug RAM" areas).

Suggested types would be:
 - reserved (includes "unknown", areas used by legacy devices, ROMs, APICs,=
 etc)
 - usable RAM (combines "AddressRangeMemory", "EfiConventionalMemory",
"EfiBootServicesCode", "EfiBootServicesData")
 - ACPI reclaimable (OS can reuse after it has finished with all ACPI table=
s)
 - boot code reclaimable (OS can reuse after it has finished with all
multi-boot information)
 - boot module reclaimable (used to store the kernel and any modules
that were loaded with the kernel)
 - preserved (combines "ACPI NVS", "EfiRuntimeServiceCode",
"EfiRuntimeServicesData" and "EfiPalCode")
 - faulty RAM
 - not-present RAM (area reserved for "hot-add")
 - unused (the only type of area that is suitable for use for memory
mapped PCI devices)
 - unusable (not used, but can't be used for memory mapped PCI devices eith=
er)

Suggested attribute flags would be:
- uncached (same as UEFI spec)
- write combining (same as UEFI spec)
- write-through (same as UEFI spec)
- write back (same as UEFI spec)
- uncached exportable (same as UEFI spec)
- write protectable (same as UEFI spec)
- read protectable (same as UEFI spec)
- execute protectable (same as UEFI spec)
- runtime (same as UEFI spec)
- volatile (same as ACPI spec)
- slow (same as ACPI spec)
- errorLog (same as ACPI spec)
- is hot-plug (e.g. either "usable RAM" that may be unplugged or "not
present" RAM that may be plugged in)
- has NUMA domain (NUMA domain field is valid if this flag is set)

In addition, multiboot should guarantee that the memory map:
- is sorted in order from lowest base address to highest base address
- contains no overlapping areas
- contains no adjacent areas of the same type, attributes and NUMA domain
- contains no unmentioned holes (every byte in the 64-bit physical
address space is accounted for; for example, a "32-bit physical
addresses only" system would have a massive 1757500617114 GiB area
marked as "unusable" at the top of the 64-bit physical address space).

Note: on 80x86, determining the size of the physical address space
that the system supports involves using "CPUID.function 0x80000008" if
present (and working around the errata for Pentium 4 (family =3D 0xF,
model =3D 3) which incorrectly reports support for 40-bit physical
addresses when it only supports 36-bit physical addresses). If this
CPUID function isn't supported then check feature flags to see if
PSE36 or PAE is supported and assume 36-bit if they are, and assume
32-bit if they aren't (or if CPUID itself isn't supported).

The boot loader (GRUB) would do the best it can with available
information. For example, for an ancient PC BIOS system that doesn't
even support "int 0x15, eax=3D0xE820" it might use "int 0x12" to get one
usable RAM area (from zero to the start of the EBDA), then assume the
area immediately above that up to 0x00100000 is "reserved", then use
other old BIOS functions to determine if there's more RAM above
0x00100000, then have an assumed "unusable" area (in case the old BIOS
functions didn't report all extended memory), then have an assumed
"unused" area up to about 0xFE000000, then have an assumed "reserved"
area up to 0xFFFFFFFF (in case of APICs, ROM, etc), then have an
assumed "unusable" area for everything above that. After that it would
split "usable RAM" entries to create new "boot code reclaimable" and
"boot module reclaimable entries. Obviously the memory map will
contain more information (and less "conservative assumptions") if the
firmware provides more/better information to the boot loader.


Cheers,

Brendan

