Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOYeE-0006Il-WD
	for mharc-grub-devel@gnu.org; Thu, 31 Jul 2008 09:56:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOYeD-0006HM-6J
	for grub-devel@gnu.org; Thu, 31 Jul 2008 09:56:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOYeB-0006FS-L4
	for grub-devel@gnu.org; Thu, 31 Jul 2008 09:56:52 -0400
Received: from [199.232.76.173] (port=52093 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOYeB-0006FB-8w
	for grub-devel@gnu.org; Thu, 31 Jul 2008 09:56:51 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:2572)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KOYeA-0002dz-EA
	for grub-devel@gnu.org; Thu, 31 Jul 2008 09:56:50 -0400
Received: by ti-out-0910.google.com with SMTP id u5so152881tia.10
	for <grub-devel@gnu.org>; Thu, 31 Jul 2008 06:56:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=nFLAUiaDYnzohW9YAETy08C4x3weMz1Lm+yoHl4mu3k=;
	b=WQan33ydW9VzAPqWYwxLjiR/cOvtwQK6+PkSiahq3XShC+BdBgr/jFU82rZz2FVmD/
	ep+N48l2UzLt2WarX9jNIU3bwaY9Ae9zX2w8xN1B1xHLHJ4cZ6HDsXwXNinmEgVm0xvy
	8D7wQ/VOhSsfI/vPaLsjTLUDv3IqJdUPK23W0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=JqzRlPu20Yv5eo3RnGJBdmUDrphl/aLXEufoxv/WSRwpY37mfx1Fo4RrdbK/Jp+NhN
	W3L/+pPHD1bL5Bbo/dXRVsWjrEHBtYMYE7Vswq8HdEZi+37kxAHjaMGtOaN2I/bCuzvT
	A0jZtfN86h/8S/dPVMk90OWW/S3v1CxoliDOk=
Received: by 10.110.15.9 with SMTP id 9mr8412172tio.50.1217512607899;
	Thu, 31 Jul 2008 06:56:47 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 31 Jul 2008 06:56:47 -0700 (PDT)
Message-ID: <ca0f59980807310656y2e4892d3q52a8576200823576@mail.gmail.com>
Date: Thu, 31 Jul 2008 21:56:47 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080731112249.GA27093@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807301420q683f8a1dh43bd3c06beb33ce5@mail.gmail.com>
	<ca0f59980807310046i1a9485fehcc1c32e6cffb970f@mail.gmail.com>
	<20080731112249.GA27093@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Move assembly code out of the kernel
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
X-List-Received-Date: Thu, 31 Jul 2008 13:56:53 -0000

On Thu, Jul 31, 2008 at 7:22 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, Jul 31, 2008 at 03:46:47PM +0800, Bean wrote:
>> diff --git a/include/grub/symbol.h b/include/grub/symbol.h
>> index e951490..eef966f 100644
>> --- a/include/grub/symbol.h
>> +++ b/include/grub/symbol.h
>> @@ -43,4 +43,13 @@
>>  # define EXPORT_VAR(x)       x
>>  #endif /* ! GRUB_SYMBOL_GENERATOR */
>>
>> +#define REAL_STUB_START(x)   x ## _stub: ; \
>> +     .long   x ## _start ; \
>> +     .long   x ## _end - x ## _start ; \
>> +x ## _start: ; \
>> +     .code16
>> +
>> +#define REAL_STUB_END(x)     .code32 ; \
>> +x ## _end:
>
> Shouldn't this be in an i386/pc/ subdir?

Oh, perhaps I can move them to include/i386/pc/kernel.h

>
>> + * On entry, %eax should points to a structure that specifies the code/data to
>> + * be copied:
>> + *
>> + *   offset 0: address of code/data
>> + *   offset 4: size of code/data
>> + *
>> + * grub_copy_real_stub fetches the address from offset 0, if it's not below 1M or
>> + * properly aligned, it copies it to a reserved area and updates the address at
>> + * offset 0, so that it don't need to do it again the next time.
>> + *
>> + * Currently, the reserved area for stub code/data is 0x80000 - 0x88000. It
>> + * should be big enough for assembly code.
>
> I wonder if this could be made simpler.  For example, by having a function
> that just calls "int" in real mode.  Then callers could use inline assembly
> to put parameters in appropiate registers and reading results from appropiate
> registers.  Would this be faster than copiing hooks?

INT sounds good, but it can't cover all cases. For example, it can't
pass parameter using stack, or call a far pointer. Besides, we still
need the stub area to store data.

-- 
Bean


