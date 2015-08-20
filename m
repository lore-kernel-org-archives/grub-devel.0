Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZSRwS-0007Wh-MP
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2015 11:39:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56406)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZSRwQ-0007Vg-0z
	for grub-devel@gnu.org; Thu, 20 Aug 2015 11:39:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZSRwL-0005R7-CS
	for grub-devel@gnu.org; Thu, 20 Aug 2015 11:39:45 -0400
Received: from prv-mh.provo.novell.com ([137.65.248.74]:42306)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZSRwL-0005Qs-4U
	for grub-devel@gnu.org; Thu, 20 Aug 2015 11:39:41 -0400
Received: from INET-PRV-MTA by prv-mh.provo.novell.com
	with Novell_GroupWise; Thu, 20 Aug 2015 09:39:39 -0600
Message-Id: <55D610DB020000780009C3F6@prv-mh.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Thu, 20 Aug 2015 09:39:39 -0600
From: "Jan Beulich" <JBeulich@suse.com>
To: "Daniel Kiper" <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 10/23] efi: build xen.gz with EFI code
References: <1437402558-7313-1-git-send-email-daniel.kiper@oracle.com>
	<1437402558-7313-11-git-send-email-daniel.kiper@oracle.com>
In-Reply-To: <1437402558-7313-11-git-send-email-daniel.kiper@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.248.74
Cc: Juergen Gross <JGross@suse.com>, grub-devel@gnu.org, wei.liu2@citrix.com,
	ian.campbell@citrix.com, stefano.stabellini@eu.citrix.com,
	andrew.cooper3@citrix.com, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com, phcoder@gmail.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	keir@xen.org, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Thu, 20 Aug 2015 15:39:47 -0000

>>> On 20.07.15 at 16:29, <daniel.kiper@oracle.com> wrote:
> Build xen.gz with EFI code. We need this to support multiboot2
> protocol on EFI platforms.
>=20
> If we wish to load not ELF file using multiboot (v1) or multiboot2 then

DYM "a non-ELF file"?

> it must contain "linear" (or "flat") representation of code and data.

Why? Please don't just put out statements, but also reasons (i.e.
at least which component is unable to deal with the current [valid
afaict] PE image we have).

> Currently, PE file contains many sections which are not "linear" (one
> after another without any holes) or even do not have representation
> in a file (e.g. BSS). In theory there is a chance that we could build
> proper PE file using current build system. However, it means that

What is "improper" about the currently built PE file? And if there is
anything improper, did you inform the binutils maintainers of the
problem?

> --- a/xen/arch/x86/efi/Makefile
> +++ b/xen/arch/x86/efi/Makefile
> @@ -1,14 +1,16 @@
>  CFLAGS +=3D -fshort-wchar
> =20
> -obj-y +=3D stub.o
> -
> -create =3D test -e $(1) || touch -t 199901010000 $(1)
> -
>  efi :=3D $(filter y,$(x86_64)$(shell rm -f disabled))
>  efi :=3D $(if $(efi),$(shell $(CC) $(filter-out $(CFLAGS-y) .%.d,$(CFLAG=
S)) -c check.c 2>disabled && echo y))
>  efi :=3D $(if $(efi),$(shell $(LD) -mi386pep --subsystem=3D10 -o =
check.efi check.o 2>disabled && echo y))
> -efi :=3D $(if $(efi),$(shell rm disabled)y,$(shell $(call create,boot.in=
it.o); $(call create,runtime.o)))
> +efi :=3D $(if $(efi),$(shell rm disabled)y)
> =20
> -extra-$(efi) +=3D boot.init.o relocs-dummy.o runtime.o compat.o
> +extra-y +=3D relocs-dummy.o

Why is this no longer extra-$(efi)?

> -stub.o: $(extra-y)

With this dependency removed (instead of perhaps replaced or
extended) - what will trigger relocs-dummy.o to be (re)built?

> +ifeq ($(efi),y)
> +obj-y +=3D boot.init.o
> +obj-y +=3D compat.o
> +obj-y +=3D runtime.o
> +else
> +obj-y +=3D stub.o
> +endif

obj-y :=3D stub.o
obj-$(efi) :=3D boot.init.o compat.o runtime.o

> --- a/xen/arch/x86/mm.c
> +++ b/xen/arch/x86/mm.c
> @@ -344,7 +344,8 @@ void __init arch_init_memory(void)
> =20
>      subarch_init_memory();
> =20
> -    efi_init_memory();
> +    if ( efi_enabled(EFI_PLATFORM) )
> +        efi_init_memory();

I think I'd prefer such checks to be constrained to EFI code where
possible, i.e. in this case do the check inside efi_init_memory().

Jan


