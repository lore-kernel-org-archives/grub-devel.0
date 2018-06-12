Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fSo94-0002i4-VJ
	for mharc-grub-devel@gnu.org; Tue, 12 Jun 2018 14:35:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57150)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fSo91-0002h7-5i
	for grub-devel@gnu.org; Tue, 12 Jun 2018 14:35:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fSo8y-0007lc-G4
	for grub-devel@gnu.org; Tue, 12 Jun 2018 14:35:51 -0400
Received: from genode.genode-labs.com ([94.130.141.228]:51112)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fSo8y-0007kz-5S
	for grub-devel@gnu.org; Tue, 12 Jun 2018 14:35:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=genode-labs.com; s=2018-03; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:MIME-Version:Date:Message-ID:From:References:To:Subject:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=c0BxWxxT1aLPE/P3Y/Qh3ZCRbAYVoaQiJL6osIGxoxw=;
	b=3uOFiOJL0enl5MG+yxHFrt8nWJ
	HJRFXOkD2KQ02Zt05TbC1tawGnnsVTCVoZUBieNBy7lk9O8+uKHuBXq/rJ0fZF6FeKqam7U+SUaCM
	Q5fDDCGGzLGzcXikvZjxV7XYRevqX7ri/agJQs2FqwJ8uZd9S30vUnQuzWeqiihBSzv6i5fBIgp6X
	QoqnvBZLu6EI2pt+jhSMLVrjbvs505mlGKY+fPRlUTQhr/BpYWDvgoxrVRQ/UL55DiW+Scsw+NXy0
	qzW5aazO6ruTXJMiOXxJOLWlSfJDuWNAbFRTjUhMDHQBYLP/7LOhO1d433AWQkqa7JnxrUDX/oUxU
	9/H/6vEg==;
Received: by genode.genode-labs.com (Exim 4.89) with esmtpsa
	(TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(envelope-from <alexander.boettcher@genode-labs.com>)
	id 1fSns8-00011v-E7 ; Tue, 12 Jun 2018 20:18:25 +0200
Subject: Re: [PATCH v2] mbi: use per segment a separate relocator chunk
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>
References: <cfad8237-2275-3125-751b-8b7b7068f805@genode-labs.com>
	<20180611200906.GA10682@router-fw-old.local.net-space.pl>
From: Alexander Boettcher <alexander.boettcher@genode-labs.com>
Openpgp: preference=signencrypt
Autocrypt: addr=alexander.boettcher@genode-labs.com; prefer-encrypt=mutual;
	keydata=
	xsDiBENh6oYRBACj1vmFXEmokJh0q1apXxDLKZsoE+EpKPrTwd+3Zn9eddUPHLNSbt49g7ia
	9xp0oayb2JF0ePr9ye+NbKJKfOf96D7+kYS7S7DvWdKhaTCtCspClkTkhB+BYVWfxxjVOUnO
	rU0I7r7HpRi3q26yDVTz0jgAOVwF9adnKY04JTB60wCg7BUxM4GpebidTtLrtb8lx2kq8gUD
	+wWw32D/lbCmh2wpCBMkVeX8Le3C7mVB8U4vNG1svZ/tEkn4zqJDFktRxeHt7ySk2LG4yXC2
	yd7SZsKCX3D3qMEm1N65LTjrEDDWTWdovk7Fix/g7W2fP6dEIYu50h6Rr/kIf89aZg8Y/PQG
	pAN4sfM+dt03ESxXyAua4hBN6asRA/9D4/zjRQHYCl/DK0v0ae4QOdnHFKHphUlWLutpg9QL
	mM3Gfm+L1i7vmwEy/g/ttJhJCtyXSlViA2QSgPsryyLQXfPj5ibC92i4GlVbdXPsjEMlp88v
	axcPbopgt2+rEfefrSywIkjF6itPOqYWVrtgCu3wcp1Kcm0ifwAOYEzDBM07QWxleGFuZGVy
	IEJvZXR0Y2hlciA8YWxleGFuZGVyLmJvZXR0Y2hlckBpbmYudHUtZHJlc2Rlbi5kZT7CXgQT
	EQIAHgIbAwYLCQgHAwIDFQIDAxYCAQIeAQIXgAUCT8xr4QAKCRCqNEr0pjMls07PAJ49S5VB
	Hzv30U4bByy/XNuSUGqtUACfTA84wXAxgmNmRAztgiPlIkhbgSLOw00EQ2HrHhAQAMnzwK9t
	et1ytoSVNucqlcXF+Fo0+vReUD33pNO0cO5ALZw7YdSNi6EMqdDwy0+Y2KnmXXIMHmNCwKw/
	7qhqwE0OFvKh06BfJAKQ+YuBHK1rL7U+61OT9YnCi0468GSXKkYosN194DYMomcfQO7Fe8KN
	ysasYHyCO07rg+E85Bs62H47EGOejLzSwWIKfMFgCLErocbNnEmxYQ1XUhys/5CbbzMjkQ79
	6p7AFJUymuRGuibjRKY3UgJz46NMVIdcVVlVfL8cbArHBrNJqow1Ek/ZeRitCQKKxtOzGzjY
	o7wAlUfm0u6R04/fsMT7mLlZzsVBlf0Rg0Nun0JThev9nxjZgJvauQacFbcbvo10CwAXj90h
	6R0zxay0qI6P7wzcaz7WtRCcsWcDkQmSfwbEqRIwQAj9iVZlvBsGhMbHxohBxCx2LYuIURQs
	miFHIAzXs0+xEl8IxQKJsCwwY/ezZnxl8BTDXfTZ/lsAFH5Ki9RzRFRthjbcFwgnaYJ7R/Dd
	OmY+MOcyMB5rj5rP4i68NsOScPG4lAf8eFumtiv3F6eg3S84GePPqU+KgUt4gYUkZN5H+BlA
	NaR0DoS+lstY/d1HB2ZgqrfP0HuemL+bw9rTZuTAAVwhjJ6IOWLxgA0JafSdgUAm9skQIhhF
	VAx5oeaUTBBjTg/W1GmfG0KVd91jAAMGD/kByNzEP+QoZLFJ2i66skk9Q0J6zdXadqCox2om
	ydwTnYx7EFBka2BNzBVwnweqO6ZZTTyrIYQ6Ppx2H4X2YvmMIb3G3zmunkueglSWgwSVymub
	h3cfLEQnjoh/6Tu0j5Kv4x+5VCjx9L+VeYTs8alqqCQhxNg2jCctkUJcAAL01Pw2o0bjS08d
	+eoWQ/6BU10NkKeJr0c3yNzTpTHKsQlov+k16yEvaAML6Zp9ODTt6rkJ/Va0KdvFpxAK4ZUT
	uNTA/p0JKHQ0BqhhRR27Dccwl0km6bR2e8R68012aGcZM5k4xC9k7ARdItv95RKwgbd0veYZ
	FRs5bPqJqU1sGEz03xy6yNMUUT2QAYUt5zxdPgMu7vmEcTrawAnNfpiStRETPCOwN5hKTQVm
	1OTSKBhT4aZ7OgmyAfVY2lK9zrsz5v1Wu3aet1fIuvcfjdwv0fTkSTzlX/2pMNDZ7bCmGFSg
	Vjp1QnT7pkVqwhVrrsh7HBn133v3Ll2Oe4BmRz3MHKUTC2Vhz9p9+PAXjj23EOHIZrtz7AEF
	cuGb6m8+DtHF5yVDKhMT0k8ZFbwSYRzktX0zzwQQ2jG/vpxPJL7hQP++XaUS/nbKrvlZJzwk
	KW4gqLGKy8RwDCHmeIMeh/GfmIo8Rq3l4x9gWhv4fa8LIv1HlA8zVqZVSAzQ0F2qHE2I3sJJ
	BBgRAgAJBQJDYeseAhsMAAoJEKo0SvSmMyWzFlkAoNfdUebMy9AS4blEKD7mZEb5EldKAKC5
	39vTrz5Hkd3EiFhGX4kig6tL3w==
Message-ID: <7beeb2fe-dce7-83e0-4ad7-d26f1fc9ab67@genode-labs.com>
Date: Tue, 12 Jun 2018 20:18:19 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20180611200906.GA10682@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Spam_score: 0.0
X-Spam_score_int: 0
X-Spam_bar: /
X-Spam_report: NO_RELAYS=-0.001,URIBL_BLOCKED=0.001
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 94.130.141.228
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
X-List-Received-Date: Tue, 12 Jun 2018 18:35:54 -0000

Agree, resend it as v3 patch.

On 11.06.2018 22:09, Daniel Kiper wrote:
> On Tue, Jun 05, 2018 at 10:14:49PM +0200, Alexander Boettcher wrote:
>> Instead of setting up a all comprising relocator chunk for all segments,
>> use per segment a separate relocator chunk.
>>
>> If the ELF is non-relocatable, a single relocator chunk will comprise memory
>> (between the segments) which gets overridden by the relst() invocation of the
>> movers code in grub_relocator16/32/64_boot().
>>
>> The overridden memory may contain reserved ranges like VGA memory or ACPI
>> tables, which leads to strange boot behaviour.
>>
>> Signed-off-by: Alexander Boettcher <alexander.boettcher@genode-labs.com>
>> ---
>>  grub-core/loader/multiboot_elfxx.c | 60 +++++++++++++++++++++++---------------
>>  1 file changed, 37 insertions(+), 23 deletions(-)
>>
>> diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multiboot_elfxx.c
>> index 67daf59..6565b50 100644
>> --- a/grub-core/loader/multiboot_elfxx.c
>> +++ b/grub-core/loader/multiboot_elfxx.c
>> @@ -57,9 +57,9 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>>    char *phdr_base;
>>    grub_err_t err;
>>    grub_relocator_chunk_t ch;
>> -  grub_uint32_t load_offset, load_size;
>> +  grub_uint32_t load_offset = 0, load_size;
>>    int i;
>> -  void *source;
>> +  void *source = NULL;
>>
>>    if (ehdr->e_ident[EI_MAG0] != ELFMAG0
>>        || ehdr->e_ident[EI_MAG1] != ELFMAG1
>> @@ -83,6 +83,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>>  #define phdr(i)			((Elf_Phdr *) (phdr_base + (i) * ehdr->e_phentsize))
>>
>>    mld->link_base_addr = ~0;
>> +  mld->load_base_addr = ~0;
> 
> We do not need it. Please look below.
> 
>>    /* Calculate lowest and highest load address.  */
>>    for (i = 0; i < ehdr->e_phnum; i++)
>> @@ -97,10 +98,15 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>>      return grub_error (GRUB_ERR_BAD_OS, "segment crosses 4 GiB border");
>>  #endif
>>
>> -  load_size = highest_load - mld->link_base_addr;
>> +  grub_dprintf ("multiboot_loader", "link_base_addr=0x%x, relocatable=%d, "
>> +		"align=0x%lx, preference=0x%x, avoid_efi_boot_services=%d\n",
>> +		mld->link_base_addr, mld->relocatable, (long) mld->align,
>> +		mld->preference, mld->avoid_efi_boot_services);
> 
> I have just realized that it does not make sense to print align,
> preference and avoid_efi_boot_services if mld->relocatable is not
> set. Please take a look at grub-core/loader/multiboot_mbi2.c for
> more details. Sorry about that. In this case you can probably drop
> this grub_dprintf() and...
> 
>>    if (mld->relocatable)
>>      {
>> +      load_size = highest_load - mld->link_base_addr;
>> +
>>        if (load_size > mld->max_addr || mld->min_addr > mld->max_addr - load_size)
>>  	return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address and/or load size");
>>
>> @@ -108,27 +114,16 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>>  					      mld->min_addr, mld->max_addr - load_size,
>>  					      load_size, mld->align ? mld->align : 1,
>>  					      mld->preference, mld->avoid_efi_boot_services);
>> -    }
>> -  else
> 
> Please do not drop this else. You can put this here:
>   mld->load_base_addr = mld->link_base_addr;
> 
> load_base_addr == link_base_addr in non relocatable case.
> Am I right?
> 
>> -    err = grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (relocator), &ch,
>> -					   mld->link_base_addr, load_size);
>> -
>> -  if (err)
>> -    {
>> -      grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS image\n");
>> -      return err;
>> -    }
>>
>> -  mld->load_base_addr = get_physical_target_address (ch);
>> -  source = get_virtual_current_address (ch);
>> -
>> -  grub_dprintf ("multiboot_loader", "link_base_addr=0x%x, load_base_addr=0x%x, "
>> -		"load_size=0x%x, relocatable=%d\n", mld->link_base_addr,
>> -		mld->load_base_addr, load_size, mld->relocatable);
> 
> ...you can leave this excluding load_size and...
> 
>> +      if (err)
>> +        {
>> +          grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS image\n");
>> +          return err;
>> +        }
>>
>> -  if (mld->relocatable)
>> -    grub_dprintf ("multiboot_loader", "align=0x%lx, preference=0x%x, avoid_efi_boot_services=%d\n",
>> -		  (long) mld->align, mld->preference, mld->avoid_efi_boot_services);
> 
> ...you can leave this grub_dprintf() and move load_size from above.
> You can put it after preference.
> 
>> +      mld->load_base_addr = get_physical_target_address (ch);
>> +      source = get_virtual_current_address (ch);
>> +    }
>>
>>    /* Load every loadable segment in memory.  */
>>    for (i = 0; i < ehdr->e_phnum; i++)
>> @@ -139,7 +134,26 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>>  	  grub_dprintf ("multiboot_loader", "segment %d: paddr=0x%lx, memsz=0x%lx, vaddr=0x%lx\n",
>>  			i, (long) phdr(i)->p_paddr, (long) phdr(i)->p_memsz, (long) phdr(i)->p_vaddr);
>>
>> -	  load_offset = phdr(i)->p_paddr - mld->link_base_addr;
>> +	  if (mld->relocatable)
>> +	    load_offset = phdr(i)->p_paddr - mld->link_base_addr;
> 
> Please add this here:
>   grub_dprintf ("multiboot_loader", "segment %d: load_offset=0x%x\n", i, load_offset);
> 
>> +	  else
>> +	    {
>> +	      err = grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (relocator), &ch,
>> +	                                             phdr(i)->p_paddr, phdr(i)->p_memsz);
>> +
>> +	      if (err)
>> +		{
>> +		  grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS image\n");
>> +		  return err;
>> +		}
>> +
>> +	      mld->load_base_addr = grub_min (mld->load_base_addr, get_physical_target_address (ch));
> 
> You can drop this. Please look above.
> 
>> +
>> +	      source = get_virtual_current_address (ch);
>> +	    }
>> +
>> +	  grub_dprintf ("multiboot_loader", "segment %d: load_base_addr=0x%x, "
>> +			"load_offset=0x%x\n", i, mld->load_base_addr, load_offset);
> 
> Please drop this grub_dprintf().
> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 

-- 
Alexander Boettcher
Genode Labs

http://www.genode-labs.com - http://www.genode.org

Genode Labs GmbH - Amtsgericht Dresden - HRB 28424 - Sitz Dresden
Geschäftsführer: Dr.-Ing. Norman Feske, Christian Helmuth

