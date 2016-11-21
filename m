Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c8qOQ-0008Ms-QL
	for mharc-grub-devel@gnu.org; Mon, 21 Nov 2016 10:20:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1c8qOL-0008Kd-Vi
	for grub-devel@gnu.org; Mon, 21 Nov 2016 10:20:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1c8qOI-0008T6-PB
	for grub-devel@gnu.org; Mon, 21 Nov 2016 10:20:21 -0500
Received: from mx2.suse.de ([195.135.220.15]:50114)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1c8qOI-0008SU-7r
	for grub-devel@gnu.org; Mon, 21 Nov 2016 10:20:18 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 82062AB03;
	Mon, 21 Nov 2016 15:20:14 +0000 (UTC)
Subject: Re: [PATCH] efi: Move fdt helper into own file
To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
References: <1479473407-13212-1-git-send-email-agraf@suse.de>
	<20161121140836.GB22877@router-fw-old.local.net-space.pl>
Cc: arvidjaar@gmail.com, leif.lindholm@linaro.org
From: Alexander Graf <agraf@suse.de>
Message-ID: <234fbf75-3d12-aabf-0445-ef9737fbc781@suse.de>
Date: Mon, 21 Nov 2016 16:20:12 +0100
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.12; rv:45.0)
	Gecko/20100101 Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <20161121140836.GB22877@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Mon, 21 Nov 2016 15:20:25 -0000



On 21/11/2016 15:08, Daniel Kiper wrote:
> On Fri, Nov 18, 2016 at 01:50:07PM +0100, Alexander Graf wrote:
>> We only support FDT files with EFI on arm and arm64 systems, not
>> on x86. So move the helper that finds a prepopulated FDT UUID
>> into its own file and only build it for architectures where it
>> also gets called.
>>
>> Signed-off-by: Alexander Graf <agraf@suse.de>
>> ---
>>  grub-core/Makefile.core.def |  2 ++
>>  grub-core/kern/efi/fdt.c    | 50 +++++++++++++++++++++++++++++++++++++++++++++
>>  grub-core/kern/efi/init.c   | 22 --------------------
>>  include/grub/efi/efi.h      |  2 ++
>>  4 files changed, 54 insertions(+), 22 deletions(-)
>>  create mode 100644 grub-core/kern/efi/fdt.c
>>
>> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
>> index 21ad0dd..2dfa22a 100644
>> --- a/grub-core/Makefile.core.def
>> +++ b/grub-core/Makefile.core.def
>> @@ -212,8 +212,10 @@ kernel = {
>>
>>    arm_efi = kern/arm/efi/init.c;
>>    arm_efi = kern/arm/efi/misc.c;
>> +  arm_efi = kern/efi/fdt.c;
>>
>>    arm64_efi = kern/arm64/efi/init.c;
>> +  arm64_efi = kern/efi/fdt.c;
>>
>>    i386_pc = kern/i386/pc/init.c;
>>    i386_pc = kern/i386/pc/mmap.c;
>> diff --git a/grub-core/kern/efi/fdt.c b/grub-core/kern/efi/fdt.c
>> new file mode 100644
>> index 0000000..74a3669
>> --- /dev/null
>> +++ b/grub-core/kern/efi/fdt.c
>> @@ -0,0 +1,50 @@
>> +/* fdt.c - EFI Flattened Device Tree interaction */
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2006,2007  Free Software Foundation, Inc.
>
> 2016?

I just copied the header of the old file, as I didn't contribute 
anything new to it really. I don't think adding a new copyright header 
just because I split a file is reasonable.

>
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published by
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#include <grub/efi/efi.h>
>> +#include <grub/efi/console.h>
>> +#include <grub/efi/disk.h>
>> +#include <grub/term.h>
>> +#include <grub/misc.h>
>> +#include <grub/env.h>
>> +#include <grub/mm.h>
>> +#include <grub/kernel.h>
>
> Do we really need all these headers here?

Uh, probably not :). I'll condense them.

>
>> +void *
>> +grub_efi_get_firmware_fdt (void)
>> +{
>> +  grub_efi_configuration_table_t *tables;
>> +  grub_efi_guid_t fdt_guid = GRUB_EFI_DEVICE_TREE_GUID;
>> +  void *firmware_fdt = NULL;
>> +  unsigned int i;
>> +
>> +  /* Look for FDT in UEFI config tables. */
>> +  tables = grub_efi_system_table->configuration_table;
>> +
>> +  for (i = 0; i < grub_efi_system_table->num_table_entries; i++)
>> +    if (grub_memcmp (&tables[i].vendor_guid, &fdt_guid, sizeof (fdt_guid)) == 0)
>> +      {
>> +	firmware_fdt = tables[i].vendor_table;
>> +	grub_dprintf ("linux", "found registered FDT @ %p\n", firmware_fdt);
>> +	break;
>> +      }
>> +
>> +  return firmware_fdt;
>> +}
>> +
>> diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
>> index fb90ecd..e9c85de 100644
>> --- a/grub-core/kern/efi/init.c
>> +++ b/grub-core/kern/efi/init.c
>> @@ -72,28 +72,6 @@ grub_machine_get_bootlocation (char **device, char **path)
>>      }
>>  }
>>
>> -void *
>> -grub_efi_get_firmware_fdt (void)
>> -{
>> -  grub_efi_configuration_table_t *tables;
>> -  grub_efi_guid_t fdt_guid = GRUB_EFI_DEVICE_TREE_GUID;
>> -  void *firmware_fdt = NULL;
>> -  unsigned int i;
>> -
>> -  /* Look for FDT in UEFI config tables. */
>> -  tables = grub_efi_system_table->configuration_table;
>> -
>> -  for (i = 0; i < grub_efi_system_table->num_table_entries; i++)
>> -    if (grub_memcmp (&tables[i].vendor_guid, &fdt_guid, sizeof (fdt_guid)) == 0)
>> -      {
>> -	firmware_fdt = tables[i].vendor_table;
>> -	grub_dprintf ("linux", "found registered FDT @ %p\n", firmware_fdt);
>> -	break;
>> -      }
>> -
>> -  return firmware_fdt;
>> -}
>> -
>>  void
>>  grub_efi_fini (void)
>>  {
>> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
>> index 2acf85e..e9c601f 100644
>> --- a/include/grub/efi/efi.h
>> +++ b/include/grub/efi/efi.h
>> @@ -81,7 +81,9 @@ extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
>>  						char **device,
>>  						char **path);
>>
>> +#if defined(__arm__) || defined(__aarch64__)
>>  void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
>
> It seems to me that #if defined(... is not needed here.

That's what I thought at first too. But if you leave it there, the 
function will get exposed in some module loader magic even on non-arm 
systems. I thought the goal of this patch was to remove any trace of 
this function on non-arm builds:

--- before	2016-11-21 16:18:47.654893320 +0100
+++ after	2016-11-21 16:19:23.203414706 +0100
@@ -1,5 +1,15 @@
  ./grub-core/kern/efi/fdt.c:grub_efi_get_firmware_fdt (void)
+./grub-core/symlist.c:      {"grub_efi_get_firmware_fdt", 
grub_efi_get_firmware_fdt, 1},
+Binary file ./grub-core/kernel.exec matches
+./grub-core/kernel_syms.lst:defined kernel grub_efi_get_firmware_fdt
+Binary file ./grub-core/kernel_exec-symlist.o matches
  ./grub-core/loader/arm64/fdt.c:    raw_fdt = grub_efi_get_firmware_fdt();
+./grub-core/syminfo.lst:defined kernel grub_efi_get_firmware_fdt
+Binary file ./grub-core/kernel.img matches
+./before:./grub-core/kern/efi/fdt.c:grub_efi_get_firmware_fdt (void)
+./before:./grub-core/loader/arm64/fdt.c:    raw_fdt = 
grub_efi_get_firmware_fdt();
+./before:./include/grub/efi/efi.h:void 
*EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
+./before:./include/grub/arm/linux.h:# define 
grub_arm_firmware_get_boot_data (grub_addr_t)grub_efi_get_firmware_fdt
  Binary file ./include/grub/efi/.efi.h.swp matches
  ./include/grub/efi/efi.h:void 
*EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
  ./include/grub/arm/linux.h:# define grub_arm_firmware_get_boot_data 
(grub_addr_t)grub_efi_get_firmware_fdt


Alex

