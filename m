Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZUUTg-0000Rc-73
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2015 02:46:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57673)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZUUTd-0000QQ-BL
	for grub-devel@gnu.org; Wed, 26 Aug 2015 02:46:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZUUTZ-0004GM-Ao
	for grub-devel@gnu.org; Wed, 26 Aug 2015 02:46:29 -0400
Received: from prv-mh.provo.novell.com ([137.65.248.74]:51425)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZUUTZ-0004G0-3u
	for grub-devel@gnu.org; Wed, 26 Aug 2015 02:46:25 -0400
Received: from INET-PRV-MTA by prv-mh.provo.novell.com
	with Novell_GroupWise; Wed, 26 Aug 2015 00:46:23 -0600
Message-Id: <55DD7CDE020000780009D086@prv-mh.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Wed, 26 Aug 2015 00:46:22 -0600
From: "Jan Beulich" <JBeulich@suse.com>
To: "Daniel Kiper" <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 10/23] efi: build xen.gz with EFI code
References: <1437402558-7313-1-git-send-email-daniel.kiper@oracle.com>
	<1437402558-7313-11-git-send-email-daniel.kiper@oracle.com>
	<55D610DB020000780009C3F6@prv-mh.provo.novell.com>
	<20150822135919.GY7143@olila.local.net-space.pl>
	<55DB1D99020000780009CAAC@prv-mh.provo.novell.com>
	<20150824205445.GG7143@olila.local.net-space.pl>
	<55DC7705020000780009CE76@prv-mh.provo.novell.com>
	<20150825163141.GJ7143@olila.local.net-space.pl>
In-Reply-To: <20150825163141.GJ7143@olila.local.net-space.pl>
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
X-List-Received-Date: Wed, 26 Aug 2015 06:46:30 -0000

>>> On 25.08.15 at 18:31, <daniel.kiper@oracle.com> wrote:
> On Tue, Aug 25, 2015 at 06:09:09AM -0600, Jan Beulich wrote:
>> >>> On 24.08.15 at 22:54, <daniel.kiper@oracle.com> wrote:
>> > On Mon, Aug 24, 2015 at 05:35:21AM -0600, Jan Beulich wrote:
>> >> >>> On 22.08.15 at 15:59, <daniel.kiper@oracle.com> wrote:
>> >> > On Thu, Aug 20, 2015 at 09:39:39AM -0600, Jan Beulich wrote:
>> >> >> >>> On 20.07.15 at 16:29, <daniel.kiper@oracle.com> wrote:
>> >> >> > Currently, PE file contains many sections which are not =
"linear" (one
>> >> >> > after another without any holes) or even do not have representat=
ion
>> >> >> > in a file (e.g. BSS). In theory there is a chance that we could =
build
>> >> >> > proper PE file using current build system. However, it means =
that
>> >> >>
>> >> >> What is "improper" about the currently built PE file? And if =
there is
>> >> >> anything improper, did you inform the binutils maintainers of the
>> >> >> problem?
>> >> >
>> >> > From PE loader point of view everything is OK. However, current =
Xen PE
>> >> > image (at least build on my machines) is not usable by multiboot =
(v1)
>> >> > or multiboot2 protocol compatible loader because it is not linear =
(one
>> >> > section does not live immediately after another without any =
voids).
>> >>
>> >> Again - either I'm missing something (and then your explanation is
>> >> not good enough) or this is (as said above) a pointless adjustment.
>> >
>> > Let's focus on multiboot2 protocol (multiboot (v1) is similar to =
multiboot2
>> > in discussed case). In general multiboot2 is able to load any file =
which
>> > has:
>> >   1. proper multiboot2 header in first 32 KiB of a given file,
>> >   2. "the text and data segments must be consecutive in the OS image"
>> >      (The Multiboot Specification version 1.6).
>> >
>> > This implies that we can e.g. build valid ELF file which is also =
multiboot2
>> > protocol compatible image. And we does. However, we can go further.
>> > Potentially we can build valid PE image which is also valid multiboot2=

>> > protocol image. Although current build method does not satisfy =
requirement
>> > number 2 because, e.g.:
>> >
>> > Sections:
>> > Idx Name          Size      VMA               LMA               File =
off
>> > Algn
>> >   0 .text         001513d0  ffff82d080200000  ffff82d080200000  =
00001000
>> > 2**12
>> >                                       ^^^^^^                    =
^^^^^^^^
>> >                   CONTENTS, ALLOC, LOAD, CODE
>> >   1 .rodata       0004de12  ffff82d0803513e0  ffff82d0803513e0  =
00153000
>> > 2**5
>> >                                       ^^^^^^                    =
^^^^^^^^
>> >                   CONTENTS, ALLOC, LOAD, READONLY, DATA
>> >
>> > Hence, we must use special method to build PE image (I discussed that =
in
>> > my earlier email in that topic) to do it compatible with multiboot2
>> > protocol.
>>
>> And you realize that we use a "special method" for building the
>> current "flat" ELF image too?
>=20
> Yes, I know about that.

And with that I wonder ...

>> > This way one file could be loaded by native PE loader, mulitboot (v1)
>> > protocol
>> > (it requires relevant header but it does not interfere with PE and
>> > multiboot2
>> > protocol stuff) and mutliboot2 protocol compatible loaders. Additional=
ly,
>> > if it is signed with Secure Boot signature then potentially signature =
could
>> > be verified by UEFI itself and e.g. GRUB2. However, as I said earlier =
this
>> > requires more work and this is next step which I am going to do after
>> > applying
>> > this series. Currently I am going to embed EFI support into ELF file =
because
>> > it is easy (less changes; currently used ELF file has required =
properties
>> > because multiboot (v1) which we use has similar requirements like =
multiboot2
>> > protocol) to make it compatible with multiboot2 protocol.
>>
>> I think whether what you do now makes sense depends on the
>> ultimate goal: If we want a single binary usable for all three cases,
>> then while yes, having EFI code available in the ELF image makes
>> sense, using an ELF Image won't work. And we can't have an
>> image being both ELF and PE. Hence the goal ought to be to have
>> a single PE image, and with that the direction you move seems
>> wrong.
>=20
> It depends how we want to generate proper PE file. There are two =
options.
>=20
> We can put manually proper PE header into xen/arch/x86/boot/head.S =
(maybe
> with some additional needed stuff). Then after build we will have ELF =
file
> which is loadable by multiboot protocols and has extra PE header. Of =
course
> it is unusable directly by EFI loader. However, using simple objcopy we =
can
> extract all interesting stuff from ELF file. This way we get proper PE =
file
> which is usable by three different boot protocols. Going that way we can
> also remove strict dependency on exact version of binutils which must =
have
> enabled i386pep support if we wish to build PE image.
>=20
> Potentially we can choose second way and build proper PE image using ld =
and
> objcopy/objdump tools with proper options. However, this require more =
work
> (maybe we will be forced to build something similar to mkelf32) and we =
bind
> Xen build machinery more tightly with exact version of binutils which is
> not nice.
>=20
> So, I decided to choose option #1.

... why there's no option #3 here: Build a suitable PE image using a
tool similar to mkelf32 _without_ involving ld/objcopy (i.e. straight
from the full ELF binary that mkelf32 today uses as its input).

> It looks simpler because we have a lot of
> needed stuff in place (e.g. Xen ELF image is currently in format usable =
by
> multiboot protocols). However, I think that in first step we should add =
EFI
> code to xen.gz because we want to load Xen using GRUB2 on EFI =
platforms=20
> ASAP.
> This patch allows us to do that. Later after getting this feature =
into=20
> upstream
> we can focus on building proper PE image with multiboot protocols =
support
> embedded in it.

But for whatever we do now we should keep in mind what the end
goal is, and at least avoid making it more cumbersome to reach that
end goal. And in the end I'm not sure not going the full way at once
will actually turn out to be the easier route.

Jan

