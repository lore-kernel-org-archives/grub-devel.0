Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EtTr3-0001Bo-D4
	for mharc-grub-devel@gnu.org; Mon, 02 Jan 2006 12:52:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EtTr2-0001BH-1q
	for grub-devel@gnu.org; Mon, 02 Jan 2006 12:52:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EtTqy-00019d-Jh
	for grub-devel@gnu.org; Mon, 02 Jan 2006 12:52:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EtTqu-00018z-Og
	for grub-devel@gnu.org; Mon, 02 Jan 2006 12:52:14 -0500
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EtTrz-0000mf-Rz
	for grub-devel@gnu.org; Mon, 02 Jan 2006 12:53:20 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EtTpH-0005WX-FZ
	for grub-devel@gnu.org; Mon, 02 Jan 2006 12:50:31 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87fyo65yip.fsf@xs4all.nl>
References: <154544dd1923da83d45950b5eeda53e3@penguinppc.org>
	<87fyo65yip.fsf@xs4all.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <5a9811b68c26fe828d35b0de819dc6a7@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 2 Jan 2006 11:50:31 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79db74fe1297348457c1a4b198e40a9ae2350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [patch] rough Mac OS X loader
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
X-List-Received-Date: Mon, 02 Jan 2006 17:52:20 -0000

Thanks for your comments.

On Jan 2, 2006, at 11:29 AM, Marco Gerards wrote:
>
>> Index: include/grub/xcoff.h
>> ===================================================================
>
> Is it possible to use the grub_ namespace in this file?  In elf.h this
> is not done because it should be possible to update it from glibc,
> AFAIK.

Ok, that should be fine.

>> Index: include/grub/powerpc/ieee1275/kernel.h
>> ===================================================================
>> RCS file: /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/kernel.h,v
>> retrieving revision 1.3
>> diff -u -p -r1.3 kernel.h
>> --- include/grub/powerpc/ieee1275/kernel.h	3 Aug 2005 22:53:50 
>> -0000	1.3
>> +++ include/grub/powerpc/ieee1275/kernel.h	2 Jan 2006 00:34:11 -0000
>> @@ -26,6 +26,9 @@ void EXPORT_FUNC (abort) (void);
>>  void EXPORT_FUNC (grub_reboot) (void);
>>  void EXPORT_FUNC (grub_halt) (void);
>>
>> +void EXPORT_FUNC (grub_jump) (unsigned long text, unsigned long 
>> stack,
>> +			      unsigned long arg1, unsigned long arg2);
>
> Shouldn't a pointer be used here?

Used where?

>> +/* BootX, the Mac OS X bootloader, is an XCOFF executable with a 
>> CHRP script
>> + * prepended to it.  We skip the script and load the XCOFF file.  */
>
> What is in this script?  Are you completely sure it can be skipped?

It loads the XCOFF into memory. Yes.

> Can you please remove the `*' on the second line so the comment
> matches the style of the other sourcecode?

Yes.

>> +static grub_err_t
>> +grub_macosx_release_mem (void)
>> +{
>> +  /* XXX write me */
>
> I assume you encountered a bug in the firmware while writing this
> function? :-)

No, just haven't written it yet. :) I think the XCOFF sections in BootX 
are contiguous though, so if that's true it should not be difficult.

>> +  /* Load all section headers.  */
>> +  scnhdr_bytes = filehdr->f_nscns * sizeof (struct xcoff_scnhdr);
>> +  scnhdrs = grub_malloc (scnhdr_bytes);
>> +  if (! scnhdrs)
>> +    return grub_errno;
>> +
>> +  if (grub_file_read (file, (void *)scnhdrs, scnhdr_bytes) != 
>> scnhdr_bytes)
>> +    return grub_error (GRUB_ERR_READ_ERROR,
>> +		       "could not read XCOFF section headers");
>
> You don't free scnhdrs here, is that intentional?

Accidental, thanks.

>> +/* Find NULL-terminated `needle' in non-terminated `haystack'.  */
>> +static void *
>> +grub_memstr (void *haystack, int len, char *needle)
>
> Perhaps it is better to move this to kern/misc.c?

I had that thought, but "memstr" is not a standard POSIX function so I 
wasn't sure.

>> +/* grub_chain_trampoline is copied somewhere other than its link 
>> address
>> + * and executes after all other code has been blown away. In order 
>> to call
>> + * other functions from here, they must have been copied into a safe 
>> place and
>> + * their addresses passed as parameters. */
>
> Same as above.
>
>> +typedef void (*kernel_entry_t) (unsigned long, unsigned long, int 
>> (void *));
>> +typedef int (*release_t) (grub_addr_t addr, grub_size_t size);
>> +static void
>> +grub_chain_trampoline (kernel_entry_t entry, release_t release)
>> +{
>> +  release (0x00003000, 0x06000000 - 0x3000);
>> +  entry (0, 0, grub_ieee1275_entry_fn);
>> +}
>> +
>> +static int
>> +grub_macosx_install_trampoline (void)
>> +{
>> +  int rc;
>> +
>> +  /* XXX don't use magic numbers here */
>> +  rc = grub_claimmap (GRUB_MACOSX_CHAIN_AREA, 0x200);
>> +  rc |= grub_claimmap (GRUB_MACOSX_RELEASE_AREA, 0x200);
>> +  rc |= grub_claimmap (GRUB_MACOSX_STACK_AREA, 0x200);
>> +  if (rc)
>> +    return rc;
>> +
>> +  grub_memcpy ((void *) GRUB_MACOSX_CHAIN_AREA, 
>> grub_chain_trampoline, 0x200);
>> +  grub_arch_sync_caches ((void *) GRUB_MACOSX_CHAIN_AREA, 0x200);
>> +  grub_memcpy ((void *) GRUB_MACOSX_RELEASE_AREA, 
>> grub_ieee1275_release, 0x200);
>> +  grub_arch_sync_caches ((void *) GRUB_MACOSX_RELEASE_AREA, 0x200);
>
> What is 0x200?  The maximum size of grub_chain_trampoline?  Perhaps
> you can do something like: `grub_macosx_release_area -
> grub_chain_trampoline', or do you think that is too unpredictable and
> too ugly?

We're copying several functions elsewhere. The problem is this: how big 
is that function? In other words, how many bytes do we need to copy? I 
don't have an answer.

-Hollis



