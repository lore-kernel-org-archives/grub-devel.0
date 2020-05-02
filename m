Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jUgKu-0008Gk-Lt
	for mharc-grub-devel@gnu.org; Fri, 01 May 2020 20:48:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44214)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <joonas.kylmala@iki.fi>)
 id 1jUgKo-0008F8-5E
 for grub-devel@gnu.org; Fri, 01 May 2020 20:48:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <joonas.kylmala@iki.fi>) id 1jUgJ5-0004jG-Ka
 for grub-devel@gnu.org; Fri, 01 May 2020 20:48:49 -0400
Received: from mx1.riseup.net ([198.252.153.129]:50332)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <joonas.kylmala@iki.fi>)
 id 1jUgJ5-0004UC-3I
 for grub-devel@gnu.org; Fri, 01 May 2020 20:47:03 -0400
Received: from bell.riseup.net (unknown [10.0.1.178])
 (using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
 (Client CN "*.riseup.net",
 Issuer "Sectigo RSA Domain Validation Secure Server CA" (not verified))
 by mx1.riseup.net (Postfix) with ESMTPS id 49DVnB5j1GzFcmw;
 Fri,  1 May 2020 17:46:54 -0700 (PDT)
X-Riseup-User-ID: 3C0D77F93838B5178E98D2CBD44BC4E21EB941B0BC86B159A55A4F3EACB5A9F7
Received: from [127.0.0.1] (localhost [127.0.0.1])
 by bell.riseup.net (Postfix) with ESMTPSA id 49DVn941b0zJqZ9;
 Fri,  1 May 2020 17:46:53 -0700 (PDT)
From: =?UTF-8?Q?Joonas_Kylm=c3=a4l=c3=a4?= <joonas.kylmala@iki.fi>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20200430183651.535-1-joonas.kylmala@iki.fi>
 <e43010ae-191c-1922-4d02-c5a8773da6dd@iki.fi>
Autocrypt: addr=joonas.kylmala@iki.fi; prefer-encrypt=mutual; keydata=
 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
 gKPkEg==
Subject: Re: [PATCH] coreboot: Remove GRUB_PACKED from
 grub_linuxbios_mem_region struct
Message-ID: <77535312-69a9-92d3-fdab-278a55c75ed8@iki.fi>
Date: Sat, 2 May 2020 03:46:50 +0300
MIME-Version: 1.0
In-Reply-To: <e43010ae-191c-1922-4d02-c5a8773da6dd@iki.fi>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: neutral client-ip=198.252.153.129;
 envelope-from=joonas.kylmala@iki.fi; helo=mx1.riseup.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/01 20:46:55
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Received-From: 198.252.153.129
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 02 May 2020 00:48:55 -0000

Hi,

I will be sending a v2 for this, so please don't merge this. I studied
more the coreboot table ABI and although this now fixes the unaligned
access in coreboot table ABI for mem regions there is still another
thing missing for proper 64 bit support: the coreboot table mem region
struct constructs 64 bit unsigned integers from two 32 bit unsigned
integers which places are then swapped (for compatibility reasons). So
reconstructing the original 64 unsigned integer value needs to happen in
code.

Joonas

Joonas Kylmälä:
> Hi,
> 
> I continued discussion about this patch on #coreboot IRC channel. As was
> brought up on that discussion there is still a theoretical possibility
> that the user compiled coreboot and grub with different compiler
> settings for alignment. In those probably rare cases (as I understood
> from the #coreboot discussion) the grub code would fail. As far as I
> know there is currently nothing we can do in grub code about that case
> of having different compiler settings. One solution proposed to the
> coreboot table ABI was to use some other data structure in coreboot
> instead of structs for conveying this information. There was more
> details but it was beyond my understanding so please join the IRC
> channel or be in contact some other way with the coreboot developers if
> you are interested in making the coreboot table ABI more reliable.
> 
> So just to be clear: I would still like the patch to be applied to grub
> since there is no fix yet in coreboot and no plans to my knowledge for
> changing the coreboot table ABI. Also I'm working on the
> aarch64+coreboot port of grub so for that we will need this patch. I
> will slowly start sending those other patches too as I progress with the
> port.
> 
> Joonas
> 
> Joonas Kylmälä:
>> GRUB_PACKED allowed only using this struct with architectures
>> that use 4 byte or less aligned memory pointers. Coreboot doesn't use
>> the packed attribute when writing this to the coreboot table meaning
>> it is safe to remove GRUB_PACKED here.
>>
>> This change makes it now possible to support 64 bit architectures that
>> expect 8 byte aligned pointers.
>>
>> Signed-off-by: Joonas Kylmälä <joonas.kylmala@iki.fi>
>> ---
>>  include/grub/coreboot/lbio.h | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/include/grub/coreboot/lbio.h b/include/grub/coreboot/lbio.h
>> index 5076d36c7..3a640fcae 100644
>> --- a/include/grub/coreboot/lbio.h
>> +++ b/include/grub/coreboot/lbio.h
>> @@ -97,7 +97,7 @@ struct grub_linuxbios_mem_region
>>    grub_uint64_t size;
>>  #define GRUB_MACHINE_MEMORY_AVAILABLE		1
>>    grub_uint32_t type;
>> -} GRUB_PACKED;
>> +};
>>  typedef struct grub_linuxbios_mem_region *mem_region_t;
>>  
>>  grub_err_t
>>
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 

