Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1lDq-00046r-J3
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 16:01:34 -0500
Received: from eggs.gnu.org ([208.118.235.92]:39694)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lDn-00045U-Q3
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:01:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lDm-0000Yy-B0
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:01:31 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:37542)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lDm-0000Yo-3l
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:01:30 -0500
Received: by obbta7 with SMTP id ta7so5602570obb.0
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 13:01:29 -0800 (PST)
Received-SPF: pass (google.com: domain of the.ridikulus.rat@gmail.com
	designates 10.182.231.97 as permitted sender)
	client-ip=10.182.231.97; 
Authentication-Results: mr.google.com; spf=pass (google.com: domain of
	the.ridikulus.rat@gmail.com designates 10.182.231.97 as
	permitted sender) smtp.mail=the.ridikulus.rat@gmail.com;
	dkim=pass header.i=the.ridikulus.rat@gmail.com
Received: from mr.google.com ([10.182.231.97])
	by 10.182.231.97 with SMTP id tf1mr4065020obc.32.1330290089029
	(num_hops = 1); Sun, 26 Feb 2012 13:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=bH2pChjEQPgFYRKYMREEHh2glACa4dFeNLvVIldyw+U=;
	b=QuDPuAV7Ik8UtmL20FpnlI20aYlFRudl0KqzqwqBfKbjqpekx+bjHUm1TO/TNrk9EZ
	7ipWoOb2k7Fl+88U1v599h0uJjk9/uBjALHYlthnLModS+0qQheByW24Z92TEVkGSyI5
	G8GZYqjDdzqKIBDVAdSNcI8cETB2nZPws59kQ=
MIME-Version: 1.0
Received: by 10.182.231.97 with SMTP id tf1mr3639256obc.32.1330290088977; Sun,
	26 Feb 2012 13:01:28 -0800 (PST)
Received: by 10.182.33.138 with HTTP; Sun, 26 Feb 2012 13:01:28 -0800 (PST)
In-Reply-To: <4F32CE6D.5090703@gmail.com>
References: <1328720102-4914-1-git-send-email-mjg@redhat.com>
	<4F32CE6D.5090703@gmail.com>
Date: Mon, 27 Feb 2012 02:31:28 +0530
Message-ID: <CAMPnHXy1ySARkN4pPWAkvD5zx3Gcj2V5CnrsiruPo0_rtVnjpg@mail.gmail.com>
Subject: Re: [PATCH V3 1/3] Update the Linux boot protocol
From: Keshav P R <the.ridikulus.rat@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
Cc: Matthew Garrett <mjg@redhat.com>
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
X-List-Received-Date: Sun, 26 Feb 2012 21:01:33 -0000

Status of this patch in grub2 v2.00 code freeze?

- Keshav

On 09/02/2012, Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m> wrote:
> Go ahead.
> On 08.02.2012 17:55, Matthew Garrett wrote:
>> The Linux boot header includes information on the kernel's desired load
>> address and alignment. Add support for that.
>> ---
>>   ChangeLog                 |    6 ++++++
>>   include/grub/i386/linux.h |   28 +++++++++++++++++++++++-----
>>   2 files changed, 29 insertions(+), 5 deletions(-)
>>
>> diff --git a/ChangeLog b/ChangeLog
>> index ede7f8e..2bdb3a0 100644
>> --- a/ChangeLog
>> +++ b/ChangeLog
>> @@ -1,3 +1,9 @@
>> +2012-02-08  Matthew Garrett<mjg@redhat.com>
>> +
>> +	* include/grub/i386/linux.h (linux_kernel_header): Update to
>> +	boot protocol 2.10.
>> +	(linux_kernel_params): Likewise
>> +
>>   2012-02-07  Vladimir Serbinenko<phcoder@gmail.com>
>>
>>   	* grub-core/lib/i386/relocator16.S: Revert moving A20 code into PM
>> diff --git a/include/grub/i386/linux.h b/include/grub/i386/linux.h
>> index 6aa2391..8e27b93 100644
>> --- a/include/grub/i386/linux.h
>> +++ b/include/grub/i386/linux.h
>> @@ -86,7 +86,7 @@ enum
>>       GRUB_VIDEO_LINUX_TYPE_SIMPLE =3D 0x70    /* Linear framebuffer wit=
hout
>> any additional functions.  */
>>     };
>>
>> -/* For the Linux/i386 boot protocol version 2.03.  */
>> +/* For the Linux/i386 boot protocol version 2.10.  */
>>   struct linux_kernel_header
>>   {
>>     grub_uint8_t code1[0x0020];
>> @@ -131,8 +131,16 @@ struct linux_kernel_header
>>     grub_uint32_t initrd_addr_max;        /* Highest address for initrd =
*/
>>     grub_uint32_t kernel_alignment;
>>     grub_uint8_t relocatable;
>> -  grub_uint8_t pad[3];
>> +  grub_uint8_t min_alignment;
>> +  grub_uint8_t pad[2];
>>     grub_uint32_t cmdline_size;
>> +  grub_uint32_t hardware_subarch;
>> +  grub_uint64_t hardware_subarch_data;
>> +  grub_uint32_t payload_offset;
>> +  grub_uint32_t payload_length;
>> +  grub_uint64_t setup_data;
>> +  grub_uint64_t pref_address;
>> +  grub_uint64_t init_size;
>>   } __attribute__ ((packed));
>>
>>   /* Boot parameters for Linux based on 2.6.12. This is used by the setu=
p
>> @@ -276,10 +284,20 @@ struct linux_kernel_params
>>     grub_uint32_t ramdisk_size;		/* initrd size */
>>     grub_uint32_t bootsect_kludge;	/* obsolete */
>>     grub_uint16_t heap_end_ptr;		/* Free memory after setup end */
>> -  grub_uint16_t pad1;			/* Unused */
>> +  grub_uint8_t ext_loader_ver;		/* Extended loader version */
>> +  grub_uint8_t ext_loader_type;		/* Extended loader type */
>>     grub_uint32_t cmd_line_ptr;		/* Points to the kernel command line */
>> -
>> -  grub_uint8_t pad2[164];		/* 22c */
>> +  grub_uint32_t initrd_addr_max;	/* Maximum initrd address */
>> +  grub_uint32_t kernel_alignment;	/* Alignment of the kernel */
>> +  grub_uint8_t relocatable_kernel;	/* Is the kernel relocatable */
>> +  grub_uint8_t pad1[3];
>> +  grub_uint32_t cmdline_size;		/* Size of the kernel command line */
>> +  grub_uint32_t hardware_subarch;
>> +  grub_uint64_t hardware_subarch_data;
>> +  grub_uint32_t payload_offset;
>> +  grub_uint32_t payload_length;
>> +  grub_uint64_t setup_data;
>> +  grub_uint8_t pad2[120];		/* 258 */
>>     struct grub_e820_mmap e820_map[GRUB_E820_MAX_ENTRY];	/* 2d0 */
>>
>>   } __attribute__ ((packed));
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

