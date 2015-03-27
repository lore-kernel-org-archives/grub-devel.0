Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YbSJI-0004HN-Ts
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2015 07:20:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51819)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YbSJG-0004Fs-1O
	for grub-devel@gnu.org; Fri, 27 Mar 2015 07:20:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YbSJB-0007MK-Vx
	for grub-devel@gnu.org; Fri, 27 Mar 2015 07:20:17 -0400
Received: from mail.emea.novell.com ([130.57.118.101]:42785)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1YbSJB-0007Kg-L9
	for grub-devel@gnu.org; Fri, 27 Mar 2015 07:20:13 -0400
Received: from EMEA1-MTA by mail.emea.novell.com
	with Novell_GroupWise; Fri, 27 Mar 2015 11:20:11 +0000
Message-Id: <55154AFA020000780006E771@mail.emea.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Fri, 27 Mar 2015 11:20:10 +0000
From: "Jan Beulich" <JBeulich@suse.com>
To: "Daniel Kiper" <daniel.kiper@oracle.com>
Subject: Re: [PATCH 04/18] xen/x86: add multiboot2 protocol support
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
	<1422640462-28103-5-git-send-email-daniel.kiper@oracle.com>
	<54E76992020000780006222F@mail.emea.novell.com>
	<20150327105636.GE8294@olila.local.net-space.pl>
In-Reply-To: <20150327105636.GE8294@olila.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 130.57.118.101
Cc: Juergen Gross <JGross@suse.com>, grub-devel@gnu.org, keir@xen.org,
	ian.campbell@citrix.com, stefano.stabellini@eu.citrix.com,
	andrew.cooper3@citrix.com, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com, phcoder@gmail.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Fri, 27 Mar 2015 11:20:19 -0000

>>> On 27.03.15 at 11:56, <daniel.kiper@oracle.com> wrote:
> On Fri, Feb 20, 2015 at 04:06:26PM +0000, Jan Beulich wrote:
>> >>> On 30.01.15 at 18:54, <daniel.kiper@oracle.com> wrote:
>> > --- a/xen/arch/x86/boot/Makefile
>> > +++ b/xen/arch/x86/boot/Makefile
>> > @@ -1,6 +1,7 @@
>> >  obj-bin-y +=3D head.o
>> >
>> > -RELOC_DEPS =3D $(BASEDIR)/include/asm-x86/config.h $(BASEDIR)/include=
/xen/multiboot.h
>> > +RELOC_DEPS =3D $(BASEDIR)/include/asm-x86/config.h $(BASEDIR)/include=
/xen/compiler.h \
>> > +	     $(BASEDIR)/include/xen/multiboot.h $(BASEDIR)/include/xen/mult=
iboot2.h
>>
>> Perhaps we should rather have the compiler generate the
>> dependencies for us when compiling reloc.o?
>=20
> Hmmm... I am a bit confused. Here=20
> http://lists.xen.org/archives/html/xen-devel/2014-10/msg02094.html=20
> you told a bit different thing and relevant patch was accepted as =
commit=20
> c42070df66c9fcedf477959b8371b85aa4ac4933
> (x86/boot: fix reloc.S build dependencies). I can try to do what you=20
> suggest, this is not a problem
> for me, however, I would like to be sure what is your final decision in =
that=20
> case.

First of all I wasn't anticipating that this list of dependencies would
further grow. And then I didn't say "don't do this", I only pointed
out (albeit maybe a little too implicitly) that this would be a more
complex patch.

>> > +        .long   MULTIBOOT2_TAG_TYPE_BASIC_MEMINFO
>> > +        .long   MULTIBOOT2_TAG_TYPE_MMAP
>> > +.Lmultiboot2_info_req_end:
>> > +
>> > +        .align  MULTIBOOT2_TAG_ALIGN
>> > +        .short  MULTIBOOT2_HEADER_TAG_MODULE_ALIGN
>> > +        .short  MULTIBOOT2_HEADER_TAG_REQUIRED
>> > +        .long   8 /* Tag size. */
>>
>> ... here and further down you hard-code it. Please be consistent
>> (and if you go the calculation route, perhaps introduce some
>> redundancy reducing macro).
>=20
> I did this deliberately. I calculate size using labels when it is really
> needed, e.g. in tags which size depends on number of elements. However,
> most tags have strictly defined sizes. So, that is why I dropped labels
> and entered simple numbers. Though I agree that it can be improved.
> I think that we can define relevant tag structures in multiboot2.h and
> generate relevant constants using asm-offsets.c. Is it OK for you?

That would mean exposing stuff to other parts of the tree which
doesn't need to be exposed. I don't see why you can't just do
proper size calculations here.

>> > @@ -81,10 +135,51 @@ __start:
>> >          mov     %ecx,%es
>> >          mov     %ecx,%ss
>> >
>> > +        /* Bootloaders may set multiboot[12].mem_lower to a nonzero =
value */
>>
>> Above you meet coding style requirements, but here you stop to do
>> so (ongoing below)? Even if pre-existing neighboring comments aren't
>> well formed, please don't make the situation worse.
>=20
> Do you ask about ending fullstops? Am I right?

Yes.

>> > @@ -31,7 +38,16 @@ asm (
>> >      );
>> >
>> >  typedef unsigned int u32;
>> > +typedef unsigned long long u64;
>> > +
>> > +#include "../../../include/xen/compiler.h"
>>
>> Why?
>=20
> static multiboot_info_t __used *reloc(void *mbi_in, u32 mb_magic)
> Because of this ------> ^^^^^^

And what keeps you from leaving out the "static", making the
__used unnecessary?

>> > +
>> > +typedef struct {
>> > +    u32 type;
>> > +    u32 size;
>> > +    u32 mem_lower;
>> > +    u32 mem_upper;
>> > +} multiboot2_tag_basic_meminfo_t;
>> > +
>> > +typedef struct __packed {
>>
>> Why __packed when all the others aren't?
>=20
> Ha! This thing was taken from GRUB2 source.
> I was asking this question myself many times.
> I have not found real explanation for this
> but if you wish I can dive into code and
> try to find one (if it exists).

Or even better just drop the __packed.

Jan


