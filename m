Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aL72n-0007wM-Mj
	for mharc-grub-devel@gnu.org; Mon, 18 Jan 2016 05:28:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58578)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=818d0ce80=Ian.Campbell@citrix.com>)
	id 1aL72l-0007vT-EY
	for grub-devel@gnu.org; Mon, 18 Jan 2016 05:28:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=818d0ce80=Ian.Campbell@citrix.com>)
	id 1aL72h-00036v-DN
	for grub-devel@gnu.org; Mon, 18 Jan 2016 05:28:15 -0500
Received: from smtp.citrix.com ([66.165.176.89]:36191)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=818d0ce80=Ian.Campbell@citrix.com>)
	id 1aL72h-00036c-8m
	for grub-devel@gnu.org; Mon, 18 Jan 2016 05:28:11 -0500
X-IronPort-AV: E=Sophos;i="5.22,312,1449532800"; d="scan'208";a="325847954"
Message-ID: <1453112888.6020.109.camel@citrix.com>
Subject: Re: [Xen-devel] Uniform commands for booting xen
From: Ian Campbell <ian.campbell@citrix.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>, Andrei Borzenkov <arvidjaar@gmail.com>, "The
	development of GNU GRUB" <grub-devel@gnu.org>
Date: Mon, 18 Jan 2016 10:28:08 +0000
In-Reply-To: <5693B6E6.9030903@gmail.com>
References: <56449726.8090707@gmail.com>
	<5644C1F502000078000B455F@prv-mh.provo.novell.com>
	<1447348140.18450.92.camel@citrix.com>
	<5645A3E802000078000B495A@prv-mh.provo.novell.com>
	<CAA91j0Wz++uchzCDwDEPBSf+k2kYy7iMEuPJfWBSap-ZQq_X2A@mail.gmail.com>
	<1447408236.18450.117.camel@citrix.com> <5693B6E6.9030903@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.18.2-1 
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
Cc: Jan Beulich <JBeulich@suse.com>,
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
X-List-Received-Date: Mon, 18 Jan 2016 10:28:16 -0000

On Mon, 2016-01-11 at 15:06 +0100, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko
wrote:
> On 13.11.2015 10:50, Ian Campbell wrote:
> > On Fri, 2015-11-13 at 12:04 +0300, Andrei Borzenkov wrote:
> > > > How do you express modules other than kernel+initrd in that
> > > > scheme, without grub needing to be aware of any new addition we
> > > > may find necessary going forward?
> > > >=20
> > >=20
> > > Are modules used by Xen self-identifying? Is it enough to simply pass
> > > Xen kernel list of binary blobs or Xen kernel must be told what these
> > > binary blobs are? If they are self identifying, why arm needs to be
> > > passed module type in the first place?
> >=20
> > At first Xen/ARM required the bootloader to identify, but that was
> > since
> > identified as causing madness and fixed by having Xen/ARM do as Xen/x86
> > does and figure things out for itself, but I failed to communicate this
> > clearly and things got implemented on the grub side under the old
> > assumptions.
> >=20
> This changes a lot. This removes most of hurdles towards uniformity. Are
> you ok with replacing xen_kernel/xen_xsm/... with just xen_module and
> dropping type altogether?

So ending up with xen_hypervisor followed by one or more xen_module lines?
That's fine with me. This bit:

@@ -203,15 +155,11 @@ prepare_xen_module_params (struct xen_boot_binary *mo=
dule, void *xen_boot_fdt)
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0grub_fdt_add_subnode (xen_boot_fd=
t, chosen_node, module_name);
=C2=A0
=C2=A0=C2=A0=C2=A0retval =3D grub_fdt_set_prop (xen_boot_fdt, module_node, =
"compatible",
-=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0module->node_info.compat_string,
-=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0(grub_uint32_t) module->
-=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0node_info.compat_string_size);
+=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0"deprecated", sizeof("deprecated") - 1);

Seems to be changing the compatibility string of hte node to "deprecated",
which isn't right (or at least won't work). The nodes still need to be
identified as being modules per=C2=A0http://xenbits.xen.org/docs/unstable/m=
isc/a
rm/device-tree/booting.txt=C2=A0that means=C2=A0"multiboot,module" (or if y=
ou insist
"xen,multiboot-module").

> Do you think that it makes sense to have xen_initrd in order to have
> in-memory initrd concatenation like baremetal counterpart? In either
> case we can add it later. I'd rather not have a command than to change
> its meaning later.

If it is useful on baremetal (and I can see that it would be) then I think
it would be useful on Xen too.

Ian.


