Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RiA3G-0004sf-7m
	for mharc-grub-devel@gnu.org; Tue, 03 Jan 2012 14:29:38 -0500
Received: from eggs.gnu.org ([140.186.70.92]:47828)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RiA3C-0004qr-1r
	for grub-devel@gnu.org; Tue, 03 Jan 2012 14:29:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RiA3A-0004gJ-3S
	for grub-devel@gnu.org; Tue, 03 Jan 2012 14:29:34 -0500
Received: from mail-ee0-f41.google.com ([74.125.83.41]:40242)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RiA39-0004g4-Pf
	for grub-devel@gnu.org; Tue, 03 Jan 2012 14:29:32 -0500
Received: by eekc41 with SMTP id c41so17530544eek.0
	for <grub-devel@gnu.org>; Tue, 03 Jan 2012 11:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	bh=84iTlhwew23mI6nR8UZqEyU6sIA2TJ67U5NRbkIdsOM=;
	b=KMNrh4/N17ZhV5xToSmcLM2dgvBf39b1PDKBuOfQoBOA9NC64I/dzX5NOJzYqwOncg
	9V8/DaimPT84zxgqS3Zs2yOwSS4ollELBI6AmvV5yfwcqyF8T9FRS2wHJl3QtZFph/Gl
	ZE4YfJ0eZBMlAhqbFmDBecmishF7WaH/mpBwY=
Received: by 10.213.10.200 with SMTP id q8mr3799524ebq.18.1325618970432;
	Tue, 03 Jan 2012 11:29:30 -0800 (PST)
Received: from debian.x201.phnet (41-131.203-62.cust.bluewin.ch.
	[62.203.131.41])
	by mx.google.com with ESMTPS id s16sm209551419eef.2.2012.01.03.11.29.24
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 03 Jan 2012 11:29:28 -0800 (PST)
Message-ID: <4F035705.8060409@gmail.com>
Date: Tue, 03 Jan 2012 20:29:09 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.24) Gecko/20111114 Icedove/3.1.16
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: RFC: New multiboot2 memory map entry type
References: <alpine.GSO.2.00.1111082122560.9801@oretfbsg>	<4ECF98BC.4050106@gmail.com>	<1B5AE297-7721-42A2-8F65-E2929E2877C5@oracle.com>	<CAELHeEcaDzNZUPFyJ5Fqx1NNjS1fCyQn0vvrSXQWEVz49tc3bg@mail.gmail.com>
	<65394F19-6327-450B-B19C-14B891EBB78D@oracle.com>
In-Reply-To: <65394F19-6327-450B-B19C-14B891EBB78D@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.83.41
Cc: Seth Goldberg <seth.goldberg@oracle.com>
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
X-List-Received-Date: Tue, 03 Jan 2012 19:29:35 -0000

On 24.12.2011 08:45, Seth Goldberg wrote:
> Hi,
>
>    In a perfect world, I agree that would be enough, but sometimes an is needs to know, specifically, the UEFI-defined map itself to work around firmware bugs.  I see no reason why both your proposal and mine couldn't coexist.
This information is used in 2 different parts:
- First it's used for doing EFI calls. For at SetVirtualMap you need 
original map and not some more convenient representation. The code using 
these calls need to know EFI in any case and as such receiving a map in 
EFI-way shouldn't be a problem
- Early in boot one needs to know which physical memory is occupied and 
which virtual memory should be left out to allow problemless mapping 
later when using firmware-specific code. So we need to mark them somehow 
in memory map as "Writable, firmware X is here both physically or 
virtually either don't erase it and reserve virtual space or renounce 
using firmware X", in this case X=EFI. The above mentionned bugs means 
that bootservices memory will need to be marked so as well.
So I'd recommend having both in different tags, one will be used by 
firmware-independent code and another by firmware-specific code.
>    --S
>
> On Dec 23, 2011, at 10:37 PM, Brendan Trotter<btrotter@gmail.com>  wrote:
>
>> Hi,
>>
>> On Sat, Dec 24, 2011 at 3:01 PM, Seth Goldberg<seth.goldberg@oracle.com>  wrote:
>>>> On 09.11.2011 06:25, Seth Goldberg wrote:
>>>>> The proposal is to add an additional type (value = 6) that denotes runtime memory that some firmware marks as required to be mapped to take advantage of services after the end of boot (UEFI is the canonical example).  Without this information, it's impossible for a multiboot2-compliant OS to set up proper mappings for this memory.
>>>    I'm actually withdrawing this request in exchange for a multiboot2 info tag that includes the EFI memory map (as returned by GetMemoryMap()).  I think this is better because it's more complete and provides an OS with a much more complete set of map information (an array of EFI_MEMORY_DESCRIPTOR structures, as per the UEFI 2.0 spec) for UEFI systems (and considering the workarounds required to fully utilize UEFI, this is a necessity), so the proposal is (based on the http://bzr.savannah.gnu.org/r/grub/branches/multiboot2/ repo):
>> I think the multiboot memory map should be in a single, clear,
>> consistent and complete format; and shouldn't just be a "dumb" copy of
>> whatever each different type of firmware felt like providing; and a
>> multiboot OS should be able to use that single, clear, consistent and
>> complete memory map without caring about where it came from or what
>> type of firmware booted GRUB.
>>
>> My recommendation would be "base_address, size, type, attributes,
>> NUMA_domain", where the multiboot specification determines the
>> meanings for "type" and the meanings of bits in the "attributes"
>> bit-field without any regard for any other specification; and where
>> the boot loader (GRUB) also uses the ACPI SRAT (or any other
>> information, if possible) to try to determine the NUMA domain that
>> each area belongs to (and any "hot-plug RAM" areas).
>>
>> Suggested types would be:
>> - reserved (includes "unknown", areas used by legacy devices, ROMs, APICs, etc)
>> - usable RAM (combines "AddressRangeMemory", "EfiConventionalMemory",
>> "EfiBootServicesCode", "EfiBootServicesData")
>> - ACPI reclaimable (OS can reuse after it has finished with all ACPI tables)
>> - boot code reclaimable (OS can reuse after it has finished with all
>> multi-boot information)
>> - boot module reclaimable (used to store the kernel and any modules
>> that were loaded with the kernel)
>> - preserved (combines "ACPI NVS", "EfiRuntimeServiceCode",
>> "EfiRuntimeServicesData" and "EfiPalCode")
>> - faulty RAM
>> - not-present RAM (area reserved for "hot-add")
>> - unused (the only type of area that is suitable for use for memory
>> mapped PCI devices)
>> - unusable (not used, but can't be used for memory mapped PCI devices either)
>>
>> Suggested attribute flags would be:
>> - uncached (same as UEFI spec)
>> - write combining (same as UEFI spec)
>> - write-through (same as UEFI spec)
>> - write back (same as UEFI spec)
>> - uncached exportable (same as UEFI spec)
>> - write protectable (same as UEFI spec)
>> - read protectable (same as UEFI spec)
>> - execute protectable (same as UEFI spec)
>> - runtime (same as UEFI spec)
>> - volatile (same as ACPI spec)
>> - slow (same as ACPI spec)
>> - errorLog (same as ACPI spec)
>> - is hot-plug (e.g. either "usable RAM" that may be unplugged or "not
>> present" RAM that may be plugged in)
>> - has NUMA domain (NUMA domain field is valid if this flag is set)
>>
>> In addition, multiboot should guarantee that the memory map:
>> - is sorted in order from lowest base address to highest base address
>> - contains no overlapping areas
>> - contains no adjacent areas of the same type, attributes and NUMA domain
>> - contains no unmentioned holes (every byte in the 64-bit physical
>> address space is accounted for; for example, a "32-bit physical
>> addresses only" system would have a massive 1757500617114 GiB area
>> marked as "unusable" at the top of the 64-bit physical address space).
>>
>> Note: on 80x86, determining the size of the physical address space
>> that the system supports involves using "CPUID.function 0x80000008" if
>> present (and working around the errata for Pentium 4 (family = 0xF,
>> model = 3) which incorrectly reports support for 40-bit physical
>> addresses when it only supports 36-bit physical addresses). If this
>> CPUID function isn't supported then check feature flags to see if
>> PSE36 or PAE is supported and assume 36-bit if they are, and assume
>> 32-bit if they aren't (or if CPUID itself isn't supported).
>>
>> The boot loader (GRUB) would do the best it can with available
>> information. For example, for an ancient PC BIOS system that doesn't
>> even support "int 0x15, eax=0xE820" it might use "int 0x12" to get one
>> usable RAM area (from zero to the start of the EBDA), then assume the
>> area immediately above that up to 0x00100000 is "reserved", then use
>> other old BIOS functions to determine if there's more RAM above
>> 0x00100000, then have an assumed "unusable" area (in case the old BIOS
>> functions didn't report all extended memory), then have an assumed
>> "unused" area up to about 0xFE000000, then have an assumed "reserved"
>> area up to 0xFFFFFFFF (in case of APICs, ROM, etc), then have an
>> assumed "unusable" area for everything above that. After that it would
>> split "usable RAM" entries to create new "boot code reclaimable" and
>> "boot module reclaimable entries. Obviously the memory map will
>> contain more information (and less "conservative assumptions") if the
>> firmware provides more/better information to the boot loader.
>>
>>
>> Cheers,
>>
>> Brendan
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Regards
Vladimir 'φ-coder/phcoder' Serbinenko


