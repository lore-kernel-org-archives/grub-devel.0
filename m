Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zx96E-0008Jq-AP
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2015 02:48:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52905)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1Zx96C-0008JG-6m
	for grub-devel@gnu.org; Fri, 13 Nov 2015 02:48:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1Zx968-0004Nq-RR
	for grub-devel@gnu.org; Fri, 13 Nov 2015 02:48:44 -0500
Received: from prv-mh.provo.novell.com ([137.65.248.74]:59624)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1Zx968-0004Nk-KY
	for grub-devel@gnu.org; Fri, 13 Nov 2015 02:48:40 -0500
Received: from INET-PRV-MTA by prv-mh.provo.novell.com
	with Novell_GroupWise; Fri, 13 Nov 2015 00:48:38 -0700
Message-Id: <5645A3E802000078000B495A@prv-mh.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Fri, 13 Nov 2015 00:48:40 -0700
From: "Jan Beulich" <JBeulich@suse.com>
To: "Ian Campbell" <ian.campbell@citrix.com>,<phcoder@gmail.com>
Subject: Re: [Xen-devel] Uniform commands for booting xen
References: <56449726.8090707@gmail.com>
	<5644C1F502000078000B455F@prv-mh.provo.novell.com>
	<1447348140.18450.92.camel@citrix.com>
In-Reply-To: <1447348140.18450.92.camel@citrix.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.248.74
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
X-List-Received-Date: Fri, 13 Nov 2015 07:48:45 -0000

>>> On 12.11.15 at 18:09, <ian.campbell@citrix.com> wrote:
> On Thu, 2015-11-12 at 08:44 -0700, Jan Beulich wrote:
>> > > > On 12.11.15 at 14:41, <phcoder@gmail.com> wrote:
>> > Hello, all. I'd like to have set of commands that would boot xen on =
all
>> > platforms. I thought of following set:
>> >=20
>> > xen_hypervisor FILE XEN_OPTIONS
>> > xen_kernel FILE KERNEL_OPTIONS
>> > xen_initrd INITRD INITRD INITRD
>> > all initrds are concatenated.
>> > xen_xsm ???
>>=20
>> xen_ucode (and we might add more going forward). I don't see
>> why the multiboot mechanism (kernel plus any number of modules)
>> can't be used, without adding any Xen-specific directives.
>=20
> You likely aren't aware that on ARM Xen doesn't boot via multiboot, but =
via
> a protocol which involves passing modules in an fdt[0].
>=20
> I had originally hoped that this would use the same command names in the
> grub cfg, such that things would just work, however the grub maintainers
> didn't like that (and I appreciate why).
>=20
> Hence on grub/ARM we already have xen_{hypervisor,kernel,initrd,...}.
>=20
> The question then is what grub-mkconfig (or more precisely
> /etc/grub.d/20_linux_xen) ought to emit so that things just work on all
> architectures.
>=20
> The author of the grub/ARM/Xen patches initially made it generate the =
xen_*
> namas for arm and the multiboot names for x86, here is Vladimir's =
feedback
> on that: http://lists.gnu.org/archive/html/grub-devel/2015-10/msg00133.ht=
ml=20
>=20
> Which I think gets us to approximately today and Vladimir's question.

Now that makes the situation really ugly (and supports my
reservations regarding grub2 as a uniform solution for everything).
How do you express modules other than kernel+initrd in that
scheme, without grub needing to be aware of any new addition we
may find necessary going forward?

I think any architecture following a well defined, cross-arch
protocol (like multiboot) should not require any special xen_*
directives. If ARM64 needs Xen to be treated specially, special
directives are maybe warranted for this particular case, but I don't
see why all architectures supporting Xen should then automatically
have to use those too. But yes, it's not my call decide this...

Jan


