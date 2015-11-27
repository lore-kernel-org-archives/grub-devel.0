Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a2HVy-0005zA-Pi
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2015 06:48:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41867)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a2HVw-0005yz-GU
	for grub-devel@gnu.org; Fri, 27 Nov 2015 06:48:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a2HVv-0000xj-FK
	for grub-devel@gnu.org; Fri, 27 Nov 2015 06:48:32 -0500
Received: from mail-ob0-x22f.google.com ([2607:f8b0:4003:c01::22f]:35248)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a2HVv-0000xY-8K
	for grub-devel@gnu.org; Fri, 27 Nov 2015 06:48:31 -0500
Received: by obbnk6 with SMTP id nk6so80857329obb.2
	for <grub-devel@gnu.org>; Fri, 27 Nov 2015 03:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=/a6sHqAsqyVeUR688OCWHwtbXk4mjOfsq7yJiETs9go=;
	b=RmHHdGK4QwU0AdBYn8QW2zULgxopq8OgHYK8/aFhuvbvXIsvflYiBsxoySC9BdIAW4
	54YrS4b45uavL6b4M/cHnkBu2PzDR6fJrtf+mPMsa/KOtaLOBcx5dl3doBR+eqJC0Zjp
	3Pk2lsBPbQ8q/9Sngc38JXG3HNT352iNzXTcfbssQ4ehfQYFgzjxGk7+McGPL+JnBwVy
	prje826Ae9w6gh68Cs2hahH/PAnVgHkOhfkyiYM+axZ+ShpAVu0hZlteoZgkTLJwFGLi
	pJM196bJALCqUudwdPe31ywiNBaQDkUCXux99TEuAtjYArJWi+xb48PZkAUyWmHw2kBr
	KtNg==
MIME-Version: 1.0
X-Received: by 10.60.35.130 with SMTP id h2mr31970662oej.6.1448624910626; Fri,
	27 Nov 2015 03:48:30 -0800 (PST)
Received: by 10.202.102.151 with HTTP; Fri, 27 Nov 2015 03:48:30 -0800 (PST)
In-Reply-To: <5658399A.8020101@gmail.com>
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
Date: Fri, 27 Nov 2015 14:48:30 +0300
Message-ID: <CAA91j0WG3-m1Zmw1n-BrX8POfwkR4KDWewchLJA4-W6BVos7Bw@mail.gmail.com>
Subject: Re: grub causing NVDIMMs to be treated as normal memory
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22f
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
X-List-Received-Date: Fri, 27 Nov 2015 11:48:33 -0000

On Fri, Nov 27, 2015 at 2:08 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> What about this patch for the passing of pram?

It is incomplete. You need to handle make_efi_memtype() as well as
efiemu where I am not sure what is the right thing to do (and we
probably have zero chance to test it in real life anyway).

> diff --git a/grub-core/mmap/efi/mmap.c b/grub-core/mmap/efi/mmap.c
> index 900a4d6..0c03c5d 100644
> --- a/grub-core/mmap/efi/mmap.c
> +++ b/grub-core/mmap/efi/mmap.c
> @@ -118,6 +118,12 @@ grub_efi_mmap_iterate (grub_memory_hook_t hook,
> void *hook_data,
>                 GRUB_MEMORY_NVS, hook_data);
>           break;
>
> +       case GRUB_EFI_PERSISTENT_MEMORY:
> +         hook (desc->physical_start, desc->num_pages * 4096,
> +               GRUB_MEMORY_PRAM, hook_data);
> +         break;
> +
> +

Extra empty line.

>         default:
>           grub_printf ("Unknown memory type %d, considering reserved\n",
>                        desc->type);
> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> index 24a05c5..2bbfe34 100644
> --- a/include/grub/efi/api.h
> +++ b/include/grub/efi/api.h
> @@ -476,6 +476,7 @@ enum grub_efi_memory_type
>      GRUB_EFI_MEMORY_MAPPED_IO,
>      GRUB_EFI_MEMORY_MAPPED_IO_PORT_SPACE,
>      GRUB_EFI_PAL_CODE,
> +    GRUB_EFI_PERSISTENT_MEMORY,
>      GRUB_EFI_MAX_MEMORY_TYPE
>    };
>  typedef enum grub_efi_memory_type grub_efi_memory_type_t;
> diff --git a/include/grub/memory.h b/include/grub/memory.h
> index 083cfb6..1003a9c 100644
> --- a/include/grub/memory.h
> +++ b/include/grub/memory.h
> @@ -30,6 +30,7 @@ typedef enum grub_memory_type
>      GRUB_MEMORY_ACPI =3D 3,
>      GRUB_MEMORY_NVS =3D 4,
>      GRUB_MEMORY_BADRAM =3D 5,
> +    GRUB_MEMORY_PRAM =3D 7,

GRUB_MEMORY_PERSISTENT is probably more clear.

>      GRUB_MEMORY_COREBOOT_TABLES =3D 16,
>      GRUB_MEMORY_CODE =3D 20,
>      /* This one is special: it's used internally but is never reported
>>>> Note (b): The internal GRUB_MEMORY_CODE (20) value is
>>>> leaking through to the E820 table.
>>>>
>>>> That appears to be from this patch on 2013-10-14:
>>>>     6de9ee86 Pass-through unknown E820 types
>>>
>>> If we are discussing ACPI 6.0 systems here, it explicitly says that
>>> values above 12 should be treated as reserved. Does it cause
>>> problems?
>>
>> All undefined values are reserved for future standardization;
>> the meaning they might have in the future is unpredictable.
>>
>> Software compatible with ACPI 6.0 is supposed to treat them as
>> reserved, but software compatible with a future version of ACPI
>> might interpret them as having some different meaning that isn't
>> compatible with GRUB_MEMORY_CODE.
>>
>> Some companies used e820 type 12 to mean persistent memory without
>> getting that assigned by the ACPI WG, so that value was
>> contaminated.  We should probably mark 20 as contaminated too,
>> given this issue.
>>
> I see now that we have leaked 16 (coreboot tables) as well. Could we
> mark 16 as contaminated as well?
> For memory code: should we just pass reserved in linux e820 or is it
> better to keep doing this bug given possible reliance on it by other
> software?

I think it is better to leave it as is as long as those values can be reser=
ved.

