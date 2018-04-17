Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f8WZs-000080-P4
	for mharc-grub-devel@gnu.org; Tue, 17 Apr 2018 15:47:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52604)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1f8WZq-00006n-1p
	for grub-devel@gnu.org; Tue, 17 Apr 2018 15:47:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1f8WZl-0003cC-6M
	for grub-devel@gnu.org; Tue, 17 Apr 2018 15:47:42 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:52632)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <konrad.wilk@oracle.com>)
	id 1f8WZk-0003a6-SQ
	for grub-devel@gnu.org; Tue, 17 Apr 2018 15:47:37 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w3HJkKNx036266; Tue, 17 Apr 2018 19:47:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : in-reply-to :
	references : mime-version : content-type : content-transfer-encoding :
	subject : to : cc : from : message-id; s=corp-2017-10-26;
	bh=w0y1Ko41qJ4KGDV45kGVx29BrxJ89KbllkWFb3oNdFs=;
	b=F9uexkine1N7H0CPBjVOGimXH5nD9Awt62F9M9k2DtIfiNAK9cSSa9dzlAZNbhwiKVl3
	mhgktRhj3dPcLgjEU0YVVLMcyzXNhbkWUK1eBZM38yCSP6X3i/kQKbUjt1l5YiJZwzw6
	bSfGaIZUe5wJ1ptcPQhYtd5uahm7vQBIrF0qkBDchesFUf1RumEjwVMRglwNJ5Y8cBXN
	DRIA75j/0ix5FVxCmmll6Cpml/AfeAg9d02khjfHkZA1v/H1+0aUsm60rOkBzfW6kIWi
	yg9GEBlrKBtpM9zn4xbgCLU5vgwcSlCJcHKh+rGkQ8p5TkOchi9ZxxA2ZlL4KaOOqfjf
	HA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2hbamnurc5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 17 Apr 2018 19:47:30 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w3HJlUZm003518
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 17 Apr 2018 19:47:30 GMT
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w3HJlTir020342;
	Tue, 17 Apr 2018 19:47:29 GMT
Received: from [192.168.86.28] (/209.6.200.48)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 17 Apr 2018 12:47:29 -0700
Date: Tue, 17 Apr 2018 15:47:26 -0400
User-Agent: K-9 Mail for Android
In-Reply-To: <20180417194011.GI21283@router-fw-old.local.net-space.pl>
References: <bff37177-f1b5-d1b2-aef4-622634d9d7fc@genode-labs.com>
	<20180406122809.GA22814@router-fw-old.local.net-space.pl>
	<a2b0cff0-df48-20cc-7349-16e579f798b8@genode-labs.com>
	<20180417194011.GI21283@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: Multiboot ELF segment handling patch
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>, alexander.boettcher@genode-labs.com
CC: grub-devel@gnu.org
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Message-ID: <B384A99C-07A0-45D1-AA5D-9AF17F06D329@oracle.com>
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8866
	signatures=668698
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1804170172
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Tue, 17 Apr 2018 19:47:43 -0000

On April 17, 2018 3:40:11 PM EDT, Daniel Kiper <dkiper@net-space=2Epl> wrot=
e:
>Hi Alexander,
>
>On Sat, Apr 14, 2018 at 12:07:29AM +0200, Alexander Boettcher wrote:
>> Hello,
>>
>> On 06=2E04=2E2018 14:28, Daniel Kiper wrote:
>> > On Thu, Mar 29, 2018 at 11:20:37AM +0200, Alexander Boettcher
>wrote:
>> >
>> >> Can you please have a look and check regarding what should/could
>be
>> >> changed to get it upstream? We did not test the dynamic relocation
>part,
>> >
>> > Sure thing, please take a look below=2E=2E=2E
>> >
>> >> since we have no such (kernel) setup=2E Thanks in advance=2E
>> >
>> > You can use Xen (git://xenbits=2Exen=2Eorg/xen=2Egit) for tests=2E
>> > Just compile hypervisor without any tools and use xen=2Egz=2E
>> > It produces nice output and you can see it is relocated or not=2E
>> > Of course you have to use Multiboot2 protocol=2E
>>
>> Thanks, I managed to setup it=2E Based on your comments and on the Xen
>> test case I had to re-work the patch, so that it now works for
>> relocation and non-relocation kernels=2E
>>
>> Please review again=2E
>> > However, this does not mean that I will not take this patch=2E Though
>> > it requires some tweaking=2E
>> >
>> > First of all, lack of SOB=2E
>>
>> What is a SOB ?
>
>Signed-off-by: Alexander Boettcher
><alexander=2Eboettcher@genode-labs=2Ecom>

There is more to it then that=2E Doing an SoB means you abide by the devel=
oper certificate=2E

See https://developercertificate=2Eorg/
>
>Next time please use git format-patch/send-email to send the patches=2E
>
>> From c37727840be8aeb81ea4bbc95ac09a1b1e3d3658 Mon Sep 17 00:00:00
>2001
>> From: Alexander Boettcher <alexander=2Eboettcher@genode-labs=2Ecom>
>> Date: Fri, 13 Apr 2018 23:37:01 +0200
>> Subject: [PATCH] mbi: use per segment a separate relocator chunk
>>
>> if elf is non relocatable=2E
>>
>> If the segments are not dense packed, the original code set up a huge
>> relocator chunk comprising all segments=2E
>>
>> During the final relocation in grub_relocator_prepare_relocs, the
>chunk
>> is moved to its desired place and overrides memory which are actually
>not
>> covered/touched by the specified segments=2E
>>
>> The overriden memory may contain device memory (vga text mode e=2Eg=2E)=
,
>which
>> leads to strange boot behaviour=2E
>
>Have you been able to take a look at memory allocator/relocator code
>why
>this happened?
>
>> ---
>>  grub-core/loader/multiboot_elfxx=2Ec | 56
>++++++++++++++++++++++++--------------
>>  1 file changed, 35 insertions(+), 21 deletions(-)
>>
>> diff --git a/grub-core/loader/multiboot_elfxx=2Ec
>b/grub-core/loader/multiboot_elfxx=2Ec
>> index 67daf59=2E=2Ed936223 100644
>> --- a/grub-core/loader/multiboot_elfxx=2Ec
>> +++ b/grub-core/loader/multiboot_elfxx=2Ec
>> @@ -57,9 +57,9 @@ CONCAT(grub_multiboot_load_elf, XX)
>(mbi_load_data_t *mld)
>>    char *phdr_base;
>>    grub_err_t err;
>>    grub_relocator_chunk_t ch;
>> -  grub_uint32_t load_offset, load_size;
>> +  grub_uint32_t load_offset =3D 0, load_size;
>>    int i;
>> -  void *source;
>> +  void *source =3D NULL;
>>
>>    if (ehdr->e_ident[EI_MAG0] !=3D ELFMAG0
>>        || ehdr->e_ident[EI_MAG1] !=3D ELFMAG1
>> @@ -83,6 +83,7 @@ CONCAT(grub_multiboot_load_elf, XX)
>(mbi_load_data_t *mld)
>>  #define phdr(i)			((Elf_Phdr *) (phdr_base + (i) *
>ehdr->e_phentsize))
>>
>>    mld->link_base_addr =3D ~0;
>> +  mld->load_base_addr =3D ~0;
>>
>>    /* Calculate lowest and highest load address=2E  */
>>    for (i =3D 0; i < ehdr->e_phnum; i++)
>> @@ -108,27 +109,19 @@ CONCAT(grub_multiboot_load_elf, XX)
>(mbi_load_data_t *mld)
>>  					      mld->min_addr, mld->max_addr - load_size,
>>  					      load_size, mld->align ? mld->align : 1,
>>  					      mld->preference, mld->avoid_efi_boot_services);
>> -    }
>> -  else
>> -    err =3D grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT
>(relocator), &ch,
>> -					   mld->link_base_addr, load_size);
>>
>> -  if (err)
>> -    {
>> -      grub_dprintf ("multiboot_loader", "Cannot allocate memory for
>OS image\n");
>> -      return err;
>> -    }
>> +      if (err)
>> +        {
>> +          grub_dprintf ("multiboot_loader", "Cannot allocate memory
>for OS image\n");
>> +          return err;
>> +        }
>>
>> -  mld->load_base_addr =3D get_physical_target_address (ch);
>> -  source =3D get_virtual_current_address (ch);
>> +      mld->load_base_addr =3D get_physical_target_address (ch);
>> +      source =3D get_virtual_current_address (ch);
>>
>> -  grub_dprintf ("multiboot_loader", "link_base_addr=3D0x%x,
>load_base_addr=3D0x%x, "
>> -		"load_size=3D0x%x, relocatable=3D%d\n", mld->link_base_addr,
>> -		mld->load_base_addr, load_size, mld->relocatable);
>
>I would not drop it completely from ~here=2E I think that you can display
>link_base_addr and relocatable just before current line 102=2E And you
>can
>put "load_size =3D highest_load - mld->link_base_addr;" just before
>current
>line 104=2E Additionally, load_size does not have a real meaning for non
>relocatable images right now=2E Hence, I think that it should not be
>displayed
>for them=2E Especially if there are more than one PT_LOAD segment=2E
>
>> -  if (mld->relocatable)
>> -    grub_dprintf ("multiboot_loader", "align=3D0x%lx, preference=3D0x%=
x,
>avoid_efi_boot_services=3D%d\n",
>> -		  (long) mld->align, mld->preference,
>mld->avoid_efi_boot_services);
>> +      grub_dprintf ("multiboot_loader", "align=3D0x%lx,
>preference=3D0x%x, avoid_efi_boot_services=3D%d\n",
>> +		     (long) mld->align, mld->preference,
>mld->avoid_efi_boot_services);
>> +    }
>>
>>    /* Load every loadable segment in memory=2E  */
>>    for (i =3D 0; i < ehdr->e_phnum; i++)
>> @@ -139,7 +132,24 @@ CONCAT(grub_multiboot_load_elf, XX)
>(mbi_load_data_t *mld)
>>  	  grub_dprintf ("multiboot_loader", "segment %d: paddr=3D0x%lx,
>memsz=3D0x%lx, vaddr=3D0x%lx\n",
>>  			i, (long) phdr(i)->p_paddr, (long) phdr(i)->p_memsz, (long)
>phdr(i)->p_vaddr);
>>
>> -	  load_offset =3D phdr(i)->p_paddr - mld->link_base_addr;
>> +	  if (mld->relocatable)
>> +	    load_offset =3D phdr(i)->p_paddr - mld->link_base_addr;
>> +	  else
>> +	    {
>> +	      err =3D grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT
>(relocator), &ch,
>> +	                                             phdr(i)->p_paddr,
>phdr(i)->p_memsz);
>> +
>> +	      if (err)
>> +		{
>> +		  grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS
>image\n");
>> +		  return err;
>> +		}
>> +
>> +	      if (mld->load_base_addr > get_physical_target_address (ch))
>> +	        mld->load_base_addr =3D get_physical_target_address (ch);
>
>mld->load_base_addr =3D grub_min (mld->load_base_addr,
>get_physical_target_address (ch));
>
>> +
>> +	      source =3D get_virtual_current_address (ch);
>> +	    }
>>
>>  	  if (phdr(i)->p_filesz !=3D 0)
>>  	    {
>> @@ -163,6 +173,10 @@ CONCAT(grub_multiboot_load_elf, XX)
>(mbi_load_data_t *mld)
>>          }
>>      }
>>
>> +  grub_dprintf ("multiboot_loader", "link_base_addr=3D0x%x,
>load_base_addr=3D0x%x, "
>> +		"load_size=3D0x%x, relocatable=3D%d\n", mld->link_base_addr,
>
>Well load_size is not meaningful for non relocatable images=2E Hmmm=2E=2E=
=2E
>You can make it more meaningful by summing up all phdr(i)->p_memsz=2E
>
>Anyway, patch looks much better right now=2E
>
>Daniel
>
>_______________________________________________
>Grub-devel mailing list
>Grub-devel@gnu=2Eorg
>https://lists=2Egnu=2Eorg/mailman/listinfo/grub-devel


