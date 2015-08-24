Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZTscp-0008Jr-FK
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2015 10:21:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55782)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZTq2F-0005mY-83
	for grub-devel@gnu.org; Mon, 24 Aug 2015 07:35:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZTq2C-0006LM-1m
	for grub-devel@gnu.org; Mon, 24 Aug 2015 07:35:31 -0400
Received: from prv-mh.provo.novell.com ([137.65.248.74]:53516)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZTq2B-0006L6-QS
	for grub-devel@gnu.org; Mon, 24 Aug 2015 07:35:27 -0400
Received: from INET-PRV-MTA by prv-mh.provo.novell.com
	with Novell_GroupWise; Mon, 24 Aug 2015 05:35:26 -0600
Message-Id: <55DB1D99020000780009CAAC@prv-mh.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Mon, 24 Aug 2015 05:35:21 -0600
From: "Jan Beulich" <JBeulich@suse.com>
To: "Daniel Kiper" <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 10/23] efi: build xen.gz with EFI code
References: <1437402558-7313-1-git-send-email-daniel.kiper@oracle.com>
	<1437402558-7313-11-git-send-email-daniel.kiper@oracle.com>
	<55D610DB020000780009C3F6@prv-mh.provo.novell.com>
	<20150822135919.GY7143@olila.local.net-space.pl>
In-Reply-To: <20150822135919.GY7143@olila.local.net-space.pl>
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
X-List-Received-Date: Mon, 24 Aug 2015 11:35:32 -0000

>>> On 22.08.15 at 15:59, <daniel.kiper@oracle.com> wrote:
> On Thu, Aug 20, 2015 at 09:39:39AM -0600, Jan Beulich wrote:
>> >>> On 20.07.15 at 16:29, <daniel.kiper@oracle.com> wrote:
>> > Build xen.gz with EFI code. We need this to support multiboot2
>> > protocol on EFI platforms.
>> >
>> > If we wish to load not ELF file using multiboot (v1) or multiboot2 =
then
>>
>> DYM "a non-ELF file"?
>>
>> > it must contain "linear" (or "flat") representation of code and data.
>>
>> Why? Please don't just put out statements, but also reasons (i.e.
>> at least which component is unable to deal with the current [valid
>> afaict] PE image we have).
>=20
> This is a requirement of multiboot (v1) or multiboot2 protocol. They =
both
> know nothing about PE image format.

And hence how specifically we arrange data inside the image should
be benign to them, as they won't be able to load the file _anyway_.

>> > Currently, PE file contains many sections which are not "linear" (one
>> > after another without any holes) or even do not have representation
>> > in a file (e.g. BSS). In theory there is a chance that we could build
>> > proper PE file using current build system. However, it means that
>>
>> What is "improper" about the currently built PE file? And if there is
>> anything improper, did you inform the binutils maintainers of the
>> problem?
>=20
> From PE loader point of view everything is OK. However, current Xen PE
> image (at least build on my machines) is not usable by multiboot (v1)
> or multiboot2 protocol compatible loader because it is not linear (one
> section does not live immediately after another without any voids).

Again - either I'm missing something (and then your explanation is
not good enough) or this is (as said above) a pointless adjustment.

>> > --- a/xen/arch/x86/efi/Makefile
>> > +++ b/xen/arch/x86/efi/Makefile
>> > @@ -1,14 +1,16 @@
>> >  CFLAGS +=3D -fshort-wchar
>> >
>> > -obj-y +=3D stub.o
>> > -
>> > -create =3D test -e $(1) || touch -t 199901010000 $(1)
>> > -
>> >  efi :=3D $(filter y,$(x86_64)$(shell rm -f disabled))
>> >  efi :=3D $(if $(efi),$(shell $(CC) $(filter-out $(CFLAGS-y) =
.%.d,$(CFLAGS)) -c check.c 2>disabled && echo y))
>> >  efi :=3D $(if $(efi),$(shell $(LD) -mi386pep --subsystem=3D10 -o =
check.efi check.o >disabled && echo y))
>> > -efi :=3D $(if $(efi),$(shell rm disabled)y,$(shell $(call create,boot=
.init.o); $(call create,runtime.o)))
>> > +efi :=3D $(if $(efi),$(shell rm disabled)y)
>> >
>> > -extra-$(efi) +=3D boot.init.o relocs-dummy.o runtime.o compat.o
>> > +extra-y +=3D relocs-dummy.o
>>
>> Why is this no longer extra-$(efi)?
>=20
> Because we need proper EFI code in xen.gz to support boot
> via multiboot2 on EFI platforms.

What would we need that for when not building an EFI-capable
binary anyway?

>> > -stub.o: $(extra-y)
>>
>> With this dependency removed (instead of perhaps replaced or
>> extended) - what will trigger relocs-dummy.o to be (re)built?
>=20
> It is triggered by prelink.o build rule in xen/arch/x86/Makefile.

No. Or better - if it is, then this is wrong. With the way our build
logic works, unless there are exceptional circumstances things in
a certain directory should be built _only_ when recursion reaches
that particular directory (i.e. not from any of its parents).

Jan


