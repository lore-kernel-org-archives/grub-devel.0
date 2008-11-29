Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L6DVh-000437-No
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2008 19:16:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L6DVf-00042j-Px
	for grub-devel@gnu.org; Fri, 28 Nov 2008 19:16:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L6DVe-00042P-BS
	for grub-devel@gnu.org; Fri, 28 Nov 2008 19:16:31 -0500
Received: from [199.232.76.173] (port=43799 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L6DVe-00042M-60
	for grub-devel@gnu.org; Fri, 28 Nov 2008 19:16:30 -0500
Received: from fk-out-0910.google.com ([209.85.128.184]:20800)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1L6DVd-0000sr-Jd
	for grub-devel@gnu.org; Fri, 28 Nov 2008 19:16:29 -0500
Received: by fk-out-0910.google.com with SMTP id 18so1628302fkq.10
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 16:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=PZHn2pErXAu/ZqbTM+KqKzDqP4RcGd/BQa5LApeXj48=;
	b=kyO6Dl1qvZDQSTl01Mno1fgsW02NB927NIZwLN/ACjjRcUu5RGA8PO5kx6EIk+WYR7
	kSSpzakD5MVrPof1lj58zXnnG+ZwnhBMZaitfblQ/c8rQz9QSXC0YkWUDiA7dn2g4Ew4
	66gJzF+X3fLIXQfhY5v1AoMFVyDee5Aal4Uss=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=SKRiutY070chZXQUivH6byZ0niaRCVfAoiFwBUsg+8MPihusbFwZ9SomRoPxW0u3iU
	j39A3wTWPV0Pkezg9r6Yvu6P3+km5vqxsT6qKM8BN7dFr68awAshJVSMkpbDCwbiTKIn
	ILoJU2749IEQCk+rqCNpXdkt61SRucnqweys0=
Received: by 10.181.134.12 with SMTP id l12mr2936657bkn.80.1227917787964;
	Fri, 28 Nov 2008 16:16:27 -0800 (PST)
Received: by 10.181.27.8 with HTTP; Fri, 28 Nov 2008 16:16:27 -0800 (PST)
Message-ID: <48f46e890811281616p7e8248f7l6429fae4c888acfc@mail.gmail.com>
Date: Sat, 29 Nov 2008 11:16:27 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1227880641.7095.8.camel@manoel-laptop>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48f46e890811280512h1dd25b0cicbc08bcacc549bd0@mail.gmail.com>
	<1227880641.7095.8.camel@manoel-laptop>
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
X-List-Received-Date: Sat, 29 Nov 2008 00:16:32 -0000

Yes, thanks, I already ran the patch and checked the files, but still
get the error. I will  recheck, I may be doing something wrong here,
but no compile problems before 1924 . I dont know if the machine could
affect this, it is Apple powermac G5.

On Sat, Nov 29, 2008 at 12:57 AM, Manoel Rebelo Abranches
<mrabran@linux.vnet.ibm.com> wrote:
> I have already sent a patch to correct this.
> look at the email with subject [PATCH] Compilation PowerPC64.
> It should work for you.
> On Sat, 2008-11-29 at 00:12 +1100, peter cros wrote:
>> After Revision 1924
>>         Harmonize ieee1275's grub_available_iterate() with the generic
>>         grub_machine_mmap_iterate()
>>
>> Attempting to make Rev 1928, configuration ieee1275 on G5 powerpc64 I
>> am stuck with this error:
>>
>> kernel_elf-kern_ieee1275_init.o: In function `grub_claim_heap':
>> /home/pxw/src/grub2/build/../kern/ieee1275/init.c:182: undefined
>> reference to `grub_machine_mmap_iterate'
>> kernel_elf-symlist.o:(.data+0x38c): undefined reference to
>> `grub_machine_mmap_iterate'
>> collect2: ld returned 1 exit status
>> make: *** [kernel.elf] Error 1
>>
>> I cant find it, would appreciate help.
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
> --
> Best Regards,
>
> Manoel Abranches <mrabran@linux.vnet.ibm.com>
> IBM Linux Technology Center Brazil
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

Peter Cros


