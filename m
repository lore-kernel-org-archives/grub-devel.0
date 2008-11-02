Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kwa6D-0003AB-BH
	for mharc-grub-devel@gnu.org; Sun, 02 Nov 2008 05:22:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kwa6A-00038x-Ve
	for grub-devel@gnu.org; Sun, 02 Nov 2008 05:22:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kwa69-00038C-Ac
	for grub-devel@gnu.org; Sun, 02 Nov 2008 05:22:22 -0500
Received: from [199.232.76.173] (port=37667 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kwa68-00037t-Uf
	for grub-devel@gnu.org; Sun, 02 Nov 2008 05:22:21 -0500
Received: from fk-out-0910.google.com ([209.85.128.190]:7381)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1Kwa68-0000px-Kx
	for grub-devel@gnu.org; Sun, 02 Nov 2008 05:22:20 -0500
Received: by fk-out-0910.google.com with SMTP id 18so2288603fkq.10
	for <grub-devel@gnu.org>; Sun, 02 Nov 2008 02:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=uRh3TCaS1DQFUfQdHyTKpKbH1h2sfNnX+XRVbXy/JMo=;
	b=pw6GEvyFENLvL/2vMXRtHBjibvQxesDvfpRTVm0veVTu5qfTsWmJSWWocSMVc4V0SP
	pFrur/EBVOMYACf5sVo+YyLAgM5ozs1S6NN+Grb73gH8I/x9CzctLJ58dMPAe4uG93av
	5y4yiibSW8CJZ64ot53Uk7vMGQhbBARE0SF8U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=NoDsGyEe62fBFf/ubnX4WKVUv9RA2GuKzy7KS2at14HvWU5cCzpmSpsbaMI/mqM4CB
	ApbUHRhLpRsAPEXQdo70XpMtBz1vZbVvZivMpAXDzMK3F+UEvDNRpidZs/yL2qrVYKOV
	nK5sR1b+iDBlZaiV3j7GsUQPF9vsg+orgaCF8=
Received: by 10.181.229.12 with SMTP id g12mr1422266bkr.176.1225621338651;
	Sun, 02 Nov 2008 02:22:18 -0800 (PST)
Received: by 10.181.28.4 with HTTP; Sun, 2 Nov 2008 02:22:18 -0800 (PST)
Message-ID: <48f46e890811020222l33004d66sf31597b3a2aee568@mail.gmail.com>
Date: Sun, 2 Nov 2008 21:22:18 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980809300114u71ba41f6pd2b9bd1e8d153b5d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48f46e890809280742r5d30324ei4f5ce3f0b4de11b3@mail.gmail.com>
	<20080928144648.GB26133@thorin>
	<48f46e890809300026mc0b8febn9d1d349216c3f48a@mail.gmail.com>
	<ca0f59980809300114u71ba41f6pd2b9bd1e8d153b5d@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Bug-fix elf.c powerpc ieee1275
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
X-List-Received-Date: Sun, 02 Nov 2008 10:22:23 -0000

Thanks for the explanation, but the bug has been a show stopper for
powerpc GNU-linux users trying to evaluate grub-ieee1275 since 1509,
and is still there in rev 1891.

Please can someone apply the reversion now?

On Tue, Sep 30, 2008 at 7:14 PM, Bean <bean123ch@gmail.com> wrote:
> On Tue, Sep 30, 2008 at 3:26 PM, peter cros <pxwpxw8@gmail.com> wrote:
>> The change was between svn version 1421 and 1509 which had bugfixes,
>> in grub_elf32_load, and  grub_elf64_load.
>
> Hi,
>
> The patch is for bsd loader, but it seems it uses the wrong method to
> change load address. This is the right patch:
>
> 2008-09-30  Bean  <bean123ch@gmail.com>
>
>        * kern/elf.c (grub_elf32_load): Revert to previous code.
>        (grub_elf64_load): Likewise.

Yes confirmed that is the right patch for me running ubuntu linux on
an Apple G4 powerpc and G5 powerpc64, configuration using platform
=ieee1275, target=powerpc.

>
>        * loader/i386/bsd.c (grub_bsd_elf32_hook): Change return address.

I can't comment on i386/bsd, I had not considered how other
platforms/targets  might use different calls to
(grub_elf32_load)(grub_elf64_load).

>
> diff --git a/kern/elf.c b/kern/elf.c
> index 2b1e223..8ddf9e5 100644
> --- a/kern/elf.c
> +++ b/kern/elf.c
> @@ -232,9 +232,9 @@ grub_elf32_load (grub_elf_t _elf,
> grub_elf32_load_hook_t _load_hook,
>     if (phdr->p_type != PT_LOAD)
>       return 0;
>
> +    load_addr = phdr->p_paddr;
>     if (load_hook && load_hook (phdr, &load_addr))
>       return 1;
> -    load_addr = phdr->p_paddr;
>
>     if (load_addr < load_base)
>       load_base = load_addr;
> @@ -411,9 +411,9 @@ grub_elf64_load (grub_elf_t _elf,
> grub_elf64_load_hook_t _load_hook,
>     if (phdr->p_type != PT_LOAD)
>       return 0;
>
> +    load_addr = phdr->p_paddr;
>     if (load_hook && load_hook (phdr, &load_addr))
>       return 1;
> -    load_addr = phdr->p_paddr;
>
>     if (load_addr < load_base)
>       load_base = load_addr;
> diff --git a/loader/i386/bsd.c b/loader/i386/bsd.c
> index 4966afa..25d0f59 100644
> --- a/loader/i386/bsd.c
> +++ b/loader/i386/bsd.c
> @@ -454,7 +454,7 @@ grub_bsd_load_aout (grub_file_t file)
>  }
>
>  static grub_err_t
> -grub_bsd_elf32_hook (Elf32_Phdr * phdr, UNUSED grub_addr_t * addr)
> +grub_bsd_elf32_hook (Elf32_Phdr * phdr, grub_addr_t * addr)
>  {
>   Elf32_Addr paddr;
>
> @@ -472,6 +472,8 @@ grub_bsd_elf32_hook (Elf32_Phdr * phdr, UNUSED
> grub_addr_t * addr)
>   if (paddr + phdr->p_memsz > kern_end)
>     kern_end = paddr + phdr->p_memsz;
>
> +  *addr = paddr;
> +
>   return GRUB_ERR_NONE;
>  }
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

peter cros


