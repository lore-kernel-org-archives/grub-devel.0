Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOWGO-0002wV-1Y
	for mharc-grub-devel@gnu.org; Thu, 31 Jul 2008 07:24:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOWGL-0002ua-SF
	for grub-devel@gnu.org; Thu, 31 Jul 2008 07:24:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOWGJ-0002tO-Un
	for grub-devel@gnu.org; Thu, 31 Jul 2008 07:24:05 -0400
Received: from [199.232.76.173] (port=53057 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOWGJ-0002tJ-Pg
	for grub-devel@gnu.org; Thu, 31 Jul 2008 07:24:03 -0400
Received: from aybabtu.com ([69.60.117.155]:36199)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KOWGJ-0004Vv-Ah
	for grub-devel@gnu.org; Thu, 31 Jul 2008 07:24:03 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KOW9P-0003xt-N4
	for grub-devel@gnu.org; Thu, 31 Jul 2008 13:16:58 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KOWF7-00075M-W2
	for grub-devel@gnu.org; Thu, 31 Jul 2008 13:22:50 +0200
Date: Thu, 31 Jul 2008 13:22:49 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080731112249.GA27093@thorin>
References: <ca0f59980807301420q683f8a1dh43bd3c06beb33ce5@mail.gmail.com>
	<ca0f59980807310046i1a9485fehcc1c32e6cffb970f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980807310046i1a9485fehcc1c32e6cffb970f@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Thu, 31 Jul 2008 11:24:06 -0000

On Thu, Jul 31, 2008 at 03:46:47PM +0800, Bean wrote:
> diff --git a/include/grub/symbol.h b/include/grub/symbol.h
> index e951490..eef966f 100644
> --- a/include/grub/symbol.h
> +++ b/include/grub/symbol.h
> @@ -43,4 +43,13 @@
>  # define EXPORT_VAR(x)	x
>  #endif /* ! GRUB_SYMBOL_GENERATOR */
>  
> +#define REAL_STUB_START(x)	x ## _stub: ; \
> +	.long	x ## _start ; \
> +	.long	x ## _end - x ## _start ; \
> +x ## _start: ; \
> +	.code16
> +
> +#define REAL_STUB_END(x)	.code32 ; \
> +x ## _end:

Shouldn't this be in an i386/pc/ subdir?

> + * On entry, %eax should points to a structure that specifies the code/data to
> + * be copied:
> + *
> + *   offset 0: address of code/data
> + *   offset 4: size of code/data
> + *
> + * grub_copy_real_stub fetches the address from offset 0, if it's not below 1M or
> + * properly aligned, it copies it to a reserved area and updates the address at
> + * offset 0, so that it don't need to do it again the next time.
> + *
> + * Currently, the reserved area for stub code/data is 0x80000 - 0x88000. It
> + * should be big enough for assembly code.

I wonder if this could be made simpler.  For example, by having a function
that just calls "int" in real mode.  Then callers could use inline assembly
to put parameters in appropiate registers and reading results from appropiate
registers.  Would this be faster than copiing hooks?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


