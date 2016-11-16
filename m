Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6xX6-0007HQ-6I
	for mharc-grub-devel@gnu.org; Wed, 16 Nov 2016 05:33:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55742)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1c6xX4-0007HG-9R
	for grub-devel@gnu.org; Wed, 16 Nov 2016 05:33:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1c6xX1-00019K-5t
	for grub-devel@gnu.org; Wed, 16 Nov 2016 05:33:34 -0500
Received: from mx2.suse.de ([195.135.220.15]:43915)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1c6xX0-00018y-O8
	for grub-devel@gnu.org; Wed, 16 Nov 2016 05:33:31 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 667F8ABD3;
	Wed, 16 Nov 2016 10:33:28 +0000 (UTC)
Subject: Re: [PATCH 1/2] arm64: Move firmware fdt search into global function
To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
References: <1456701744-202295-1-git-send-email-agraf@suse.de>
	<77c2cdca-3a1c-f5be-c60e-00a8051d047d@gmail.com>
	<20161115210022.GG16470@router-fw-old.local.net-space.pl>
	<40ae70b1-9aeb-1f5c-2cd3-8fef929d9103@suse.de>
	<20161116102822.GJ16470@router-fw-old.local.net-space.pl>
Cc: arvidjaar@gmail.com, leif.lindholm@linaro.org
From: Alexander Graf <agraf@suse.de>
Message-ID: <f07df9d1-7da9-a6c1-8c77-9e5908eebc61@suse.de>
Date: Wed, 16 Nov 2016 11:33:26 +0100
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.12; rv:45.0)
	Gecko/20100101 Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <20161116102822.GJ16470@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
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
X-List-Received-Date: Wed, 16 Nov 2016 10:33:35 -0000



On 16/11/2016 11:28, Daniel Kiper wrote:
> On Tue, Nov 15, 2016 at 10:07:39PM +0100, Alexander Graf wrote:
>>
>>
>> On 15/11/2016 22:00, Daniel Kiper wrote:
>>> On Sat, Nov 12, 2016 at 12:03:33PM +0300, Andrei Borzenkov wrote:
>>>> 29.02.2016 02:22, Alexander Graf ??????????:
>>>>> Searching for a device tree that EFI passes to us via configuration
>>>>> tables
>>>>> is nothing architecture specific. Move it into generic code.
>>>>>
>>>>> Signed-off-by: Alexander Graf <agraf@suse.de>
>>>>> ---
>>>>> grub-core/kern/efi/init.c    | 22 ++++++++++++++++++++++
>>>>> grub-core/loader/arm64/fdt.c | 24 +-----------------------
>>>>> include/grub/efi/efi.h       |  2 ++
>>>>> 3 files changed, 25 insertions(+), 23 deletions(-)
>>>>>
>>>>> diff --git a/grub-core/kern/efi/init.c b/grub-core/kern/efi/init.c
>>>>> index e9c85de..fb90ecd 100644
>>>>> --- a/grub-core/kern/efi/init.c
>>>>> +++ b/grub-core/kern/efi/init.c
>>>>> @@ -72,6 +72,28 @@ grub_machine_get_bootlocation (char **device, char
>>>>> **path)
>>>>>     }
>>>>> }
>>>>>
>>>>> +void *
>>>>> +grub_efi_get_firmware_fdt (void)
>>>>> +{
>>>>> +  grub_efi_configuration_table_t *tables;
>>>>> +  grub_efi_guid_t fdt_guid = GRUB_EFI_DEVICE_TREE_GUID;
>>>>> +  void *firmware_fdt = NULL;
>>>>> +  unsigned int i;
>>>>> +
>>>>> +  /* Look for FDT in UEFI config tables. */
>>>>> +  tables = grub_efi_system_table->configuration_table;
>>>>> +
>>>>> +  for (i = 0; i < grub_efi_system_table->num_table_entries; i++)
>>>>> +    if (grub_memcmp (&tables[i].vendor_guid, &fdt_guid, sizeof
>>>>> (fdt_guid)) == 0)
>>>>> +      {
>>>>> +	firmware_fdt = tables[i].vendor_table;
>>>>> +	grub_dprintf ("linux", "found registered FDT @ %p\n", firmware_fdt);
>>>>> +	break;
>>>>> +      }
>>>>> +
>>>>> +  return firmware_fdt;
>>>>> +}
>>>>> +
>>>>
>>>> Is it relevant for x86? I cannot even find anything related to FDT or
>>>> "device tree" in UEFI spec, it falls under vendor extensions. What other
>>>> use it has except in Linux loader?
>>>>
>>>> I really fail to see why it should be moved into core until at least one
>>>> more non-trivial caller is present.
>>>
>>> Hmmm... It looks that I was too fast. TBH, I can agree to some extend.
>>> Should we revert this patch or just #ifdef relevant code? Revert seems
>>> better for me.
>>
>> Uh, the point of the function was to share code between 32bit and 64bit
>> arm platforms which are completely separate archs.
>>
>> There's also effort underway to run with device tree on x86:
>>
>>   https://plus.google.com/+ChristopherFriedt/posts/SfDifuC1xsR
>
> OK but right know we build FDT code for every EFI platform. This
> is not nice because not every EFI platform uses/knows FDT (at least
> today). So, I think that we should revert that patch and then you
> can provide another patch which puts FDT code in separate file, e.g.
> grub-core/kern/efi/fdt.c build only on platforms supporting FDT.
> Does it make sense?

It probably makes a lot more sense to move it to that file rather than 
revert the patches, as this is patch 1/2 and you would have to revert 
the actual 32bit arm enablement as well, breaking bisectability for 
32bit arm.


Alex

