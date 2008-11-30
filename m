Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L6bzw-0005tK-DE
	for mharc-grub-devel@gnu.org; Sat, 29 Nov 2008 21:25:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L6bzu-0005tD-DV
	for grub-devel@gnu.org; Sat, 29 Nov 2008 21:25:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L6bzs-0005sp-5j
	for grub-devel@gnu.org; Sat, 29 Nov 2008 21:25:21 -0500
Received: from [199.232.76.173] (port=46901 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L6bzr-0005sh-Sn
	for grub-devel@gnu.org; Sat, 29 Nov 2008 21:25:19 -0500
Received: from fg-out-1718.google.com ([72.14.220.159]:54496)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1L6bzr-0008Tn-Fr
	for grub-devel@gnu.org; Sat, 29 Nov 2008 21:25:19 -0500
Received: by fg-out-1718.google.com with SMTP id l26so1456583fgb.30
	for <grub-devel@gnu.org>; Sat, 29 Nov 2008 18:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=qegSfLk1pFCIbHUAh8s6pxDb54L+fNH//FVFGm4be2k=;
	b=fRNuQkhbMtuuVo8ldb2R7zZaNhjIzj8wicyaXXgC8RLZsw7zp30ZqbTRs7RabZJM/l
	mTUAnYDQSeJvETGSw6e/+ooY0nnL0R5P6GTolC2ZuWT0zIDWFfGl49wx4M7bPQa+V4s+
	fnrHzpqcaSUhcakpWaXuuunavqZl17g2i7DzA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=UDBenAP50u5l3GaE50tXrpitfaGK+xHZTHkusL8XUVMNmxerEli6Of8qcTghRaQubm
	9zwdE5OP6pUJ0VnsoPz4KOo34xn6SvWeZ+V6/iG+C+SXXSisLVp+NrQ71JoZHusb0Y6y
	pKSiBheMP/31qpXaWkAL9+41NGgJb7phELQJc=
Received: by 10.181.223.2 with SMTP id a2mr3359693bkr.184.1228011916623;
	Sat, 29 Nov 2008 18:25:16 -0800 (PST)
Received: by 10.181.27.8 with HTTP; Sat, 29 Nov 2008 18:25:16 -0800 (PST)
Message-ID: <48f46e890811291825n3487d671r976a3b45ef7395a0@mail.gmail.com>
Date: Sun, 30 Nov 2008 13:25:16 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48f46e890811281616p7e8248f7l6429fae4c888acfc@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48f46e890811280512h1dd25b0cicbc08bcacc549bd0@mail.gmail.com>
	<1227880641.7095.8.camel@manoel-laptop>
	<48f46e890811281616p7e8248f7l6429fae4c888acfc@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: G5 powerpc64 undefined reference to `grub_machine_mmap_iterate'
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 30 Nov 2008 02:25:23 -0000

all fixed now thanks.

On Sat, Nov 29, 2008 at 11:16 AM, peter cros <pxwpxw8@gmail.com> wrote:
> Yes, thanks, I already ran the patch and checked the files, but still
> get the error. I will  recheck, I may be doing something wrong here,
> but no compile problems before 1924 . I dont know if the machine could
> affect this, it is Apple powermac G5.
>
> On Sat, Nov 29, 2008 at 12:57 AM, Manoel Rebelo Abranches
> <mrabran@linux.vnet.ibm.com> wrote:
>> I have already sent a patch to correct this.
>> look at the email with subject [PATCH] Compilation PowerPC64.
>> It should work for you.
>> On Sat, 2008-11-29 at 00:12 +1100, peter cros wrote:
>>> After Revision 1924
>>>         Harmonize ieee1275's grub_available_iterate() with the generic
>>>         grub_machine_mmap_iterate()
>>>
>>> Attempting to make Rev 1928, configuration ieee1275 on G5 powerpc64 I
>>> am stuck with this error:
>>>
>>> kernel_elf-kern_ieee1275_init.o: In function `grub_claim_heap':
>>> /home/pxw/src/grub2/build/../kern/ieee1275/init.c:182: undefined
>>> reference to `grub_machine_mmap_iterate'
>>> kernel_elf-symlist.o:(.data+0x38c): undefined reference to
>>> `grub_machine_mmap_iterate'
>>> collect2: ld returned 1 exit status
>>> make: *** [kernel.elf] Error 1
>>>
>>> I cant find it, would appreciate help.
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>> --
>> Best Regards,
>>
>> Manoel Abranches <mrabran@linux.vnet.ibm.com>
>> IBM Linux Technology Center Brazil
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> Peter Cros
>


