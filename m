Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZxAyZ-0008T5-SO
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2015 04:48:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51831)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=7522a583b=Ian.Campbell@citrix.com>)
	id 1ZxAyW-0008Od-M2
	for grub-devel@gnu.org; Fri, 13 Nov 2015 04:48:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=7522a583b=Ian.Campbell@citrix.com>)
	id 1ZxAyS-0002wQ-Hy
	for grub-devel@gnu.org; Fri, 13 Nov 2015 04:48:56 -0500
Received: from smtp02.citrix.com ([66.165.176.63]:10235)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=7522a583b=Ian.Campbell@citrix.com>)
	id 1ZxAyS-0002vj-Ap
	for grub-devel@gnu.org; Fri, 13 Nov 2015 04:48:52 -0500
X-IronPort-AV: E=Sophos;i="5.20,286,1444694400"; d="scan'208";a="317886527"
Message-ID: <1447408110.18450.115.camel@citrix.com>
Subject: Re: [Xen-devel] Uniform commands for booting xen
From: Ian Campbell <ian.campbell@citrix.com>
To: Jan Beulich <JBeulich@suse.com>, <phcoder@gmail.com>
Date: Fri, 13 Nov 2015 09:48:30 +0000
In-Reply-To: <5645A3E802000078000B495A@prv-mh.provo.novell.com>
References: <56449726.8090707@gmail.com>
	<5644C1F502000078000B455F@prv-mh.provo.novell.com>
	<1447348140.18450.92.camel@citrix.com>
	<5645A3E802000078000B495A@prv-mh.provo.novell.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.18.1-1 
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Fri, 13 Nov 2015 09:48:58 -0000

On Fri, 2015-11-13 at 00:48 -0700, Jan Beulich wrote:
> > > > On 12.11.15 at 18:09, <ian.campbell@citrix.com> wrote:
> > On Thu, 2015-11-12 at 08:44 -0700, Jan Beulich wrote:
> > > > > > On 12.11.15 at 14:41, <phcoder@gmail.com> wrote:
> > > > Hello, all. I'd like to have set of commands that would boot xen on
> > > > all
> > > > platforms. I thought of following set:
> > > >=20
> > > > xen_hypervisor FILE XEN_OPTIONS
> > > > xen_kernel FILE KERNEL_OPTIONS
> > > > xen_initrd INITRD INITRD INITRD
> > > > all initrds are concatenated.
> > > > xen_xsm ???
> > >=20
> > > xen_ucode (and we might add more going forward). I don't see
> > > why the multiboot mechanism (kernel plus any number of modules)
> > > can't be used, without adding any Xen-specific directives.
> >=20
> > You likely aren't aware that on ARM Xen doesn't boot via multiboot, but
> > via
> > a protocol which involves passing modules in an fdt[0].
> >=20
> > I had originally hoped that this would use the same command names in
> > the
> > grub cfg, such that things would just work, however the grub
> > maintainers
> > didn't like that (and I appreciate why).
> >=20
> > Hence on grub/ARM we already have xen_{hypervisor,kernel,initrd,...}.
> >=20
> > The question then is what grub-mkconfig (or more precisely
> > /etc/grub.d/20_linux_xen) ought to emit so that things just work on all
> > architectures.
> >=20
> > The author of the grub/ARM/Xen patches initially made it generate the
> > xen_*
> > namas for arm and the multiboot names for x86, here is Vladimir's
> > feedback
> > on that: http://lists.gnu.org/archive/html/grub-devel/2015-10/msg00133.
> > html=20
> >=20
> > Which I think gets us to approximately today and Vladimir's question.
>=20
> Now that makes the situation really ugly (and supports my
> reservations regarding grub2 as a uniform solution for everything).
> How do you express modules other than kernel+initrd in that
> scheme, without grub needing to be aware of any new addition we
> may find necessary going forward?

When I initially designed[0] my intention was that grub.cfg would be
unchanged between x86 and arm and therefore that the usual "multiboot" and
"module" commands would be used, but would be backed by the FDT protocol
not actual multiboot (my logic was that multiboot1 would never be added to
ARM and multiboot2 uses different command names so there was no clash, grub
upstream had good reasons for objecting to that though).

However at that time Xen/ARM didn't do as Xen/x86 does and assume something
from the ordering of the modules (first=3D=3Ddom0 kernel, second=3D=3Ddom0 =
initrd,
mechanisms to scan for other types, etc). Which led to the stuff at [1]
which put the onus for this inference into the bootloader, in a rather
complex way.

I since got convinced that this was madness and implemented in Xen/ARM
similar logic to x86 (i.e. inference based on the module ordering) so that
the bootloader could just present the modules in the order the cfg has them
and Xen/ARM would DTRT for the same set of common cases as Xen/x86 would.

At this point I should have updated [0] to much simplify things, since now
a single module command would have been much simpler. But it looks like I
neglected to do so and so the complex module type inference described in
[1] morphed during review (i.e. objections to the complicated type handling
in [1]) into the current xen_{kernel,initrd,foo} stuff we have now. Sorry
for a) not updating that wiki page in a timely manner and b) not noticing
this discrepancy was occurring during review.

I think at this point for the ARM stuff we could now ditch all these
xen_{kernel,initrd,xsm} etc in favour of a single xen_module command which
doesn't automatically attempt to infer or specify the type, and just lets
Xen figure it out.

AFAICT on the grub side this would mean exposing=C2=A0grub_cmd_xen_module
directly as a command and dropping the uses of=C2=A0set_module_type and the
other aliases.

Aside: Ideally I'd like to see a simplified variant of the --type stuff
added, which just takes a raw fdt compat value to use for flexibility in
the future, but that's not critical and orthogonal to this discussion.

> I think any architecture following a well defined, cross-arch
> protocol (like multiboot) should not require any special xen_*
> directives. If ARM64 needs Xen to be treated specially, special
> directives are maybe warranted for this particular case, but I don't
> see why all architectures supporting Xen should then automatically
> have to use those too. But yes, it's not my call decide this...

So the above would IMHO make arm64 a) more rational and b) closer to how
multiboot/x86 behaves, but I don't really think it addresses your core
concern.

In [2] Vladimir proposed three options to avoid assumption about the
machine which runs grub-mkconfig not being the one which is going to
execute grub.cfg:
    - Check arch on boot time
    - Check that new xen commands are supported (define a new feature)

Both of which are alternatives to the proposal for uniform commands made
here. Both have the same downside which is that the grub.cfg then becomes
=C2=A0 =C2=A0if <some condition>; then
	xen_hypervisor AAAA
	xen_module BBB
	xen_module CCC
=C2=A0 =C2=A0else
	multiboot AAAA
	module BBB
	module CCC
    fi

Which is added complexity in grub.cfg and in 20_linux_xen (only the latter =
of which is really "user serviceable" though).

Ian.

[0]=C2=A0http://wiki.xen.org/wiki/Xen_ARM_with_Virtualization_Extensions/Mu=
ltiboot
[1]=C2=A0http://wiki.xen.org/wiki/Xen_ARM_with_Virtualization_Extensions/Mu=
ltiboot#Command:_module
[2]=C2=A0http://lists.gnu.org/archive/html/grub-devel/2015-10/msg00133.html


