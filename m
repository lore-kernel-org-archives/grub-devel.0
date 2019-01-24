Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gmfTC-0008SA-4p
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2019 08:55:02 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35052)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gmfT6-0008Oe-Ny
	for grub-devel@gnu.org; Thu, 24 Jan 2019 08:54:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gmfT5-0007l5-RA
	for grub-devel@gnu.org; Thu, 24 Jan 2019 08:54:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43423)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gmfT5-0007iG-Fz
	for grub-devel@gnu.org; Thu, 24 Jan 2019 08:54:55 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47442 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1001449AbfAXNyj convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Thu, 24 Jan 2019 14:54:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 24 Jan 2019 14:54:34 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Alexander Graf <agraf@suse.de>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	Andreas Schwab <schwab@suse.de>,
	greentime <greentime@andestech.com>, atish.patra@wdc.com,
	Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>, rickchen36@gmail.com,
	Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v4 06/10] RISC-V: Add Linux load logic
Message-ID: <20190124135434.dt6265tcl6rcsp3y@tomti.i.net-space.pl>
References: <20181125233815.56392-1-agraf@suse.de>
	<20181125233815.56392-7-agraf@suse.de>
	<20190117122429.ri2k6x7ydd6o3kp4@tomti.i.net-space.pl>
	<977f5e45-c3eb-087c-6bc3-c7f6bb84c0b2@suse.de>
	<20190123114725.oiyi6kjp5gsrgk3p@bivouac.eciton.net>
	<20190123165300.ngvxvpq7fbhjf5r4@tomti.i.net-space.pl>
	<20190123171558.6ghj4mjp3a5b4ape@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20190123171558.6ghj4mjp3a5b4ape@bivouac.eciton.net>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Jan 2019 13:54:57 -0000

On Wed, Jan 23, 2019 at 05:15:58PM +0000, Leif Lindholm wrote:
> On Wed, Jan 23, 2019 at 05:53:00PM +0100, Daniel Kiper wrote:
> > On Wed, Jan 23, 2019 at 11:47:25AM +0000, Leif Lindholm wrote:
> > > On Tue, Jan 22, 2019 at 05:09:18PM +0100, Alexander Graf wrote:
> > > > On 17.01.19 13:24, Daniel Kiper wrote:
> > > > > On Mon, Nov 26, 2018 at 12:38:11AM +0100, Alexander Graf wrot=
e:

[...]

> > > > >> +  /* Convert command line to UCS-2 */
> > > > >> +  loaded_image =3D grub_efi_get_loaded_image (image_handle)=
;
> > > > >> +  loaded_image->load_options_size =3D len =3D
> > > > >> +    (grub_strlen (args) + 1) * sizeof (grub_efi_char16_t);
> > > > >> +  loaded_image->load_options =3D
> > > > >> +    grub_efi_allocate_any_pages (GRUB_EFI_BYTES_TO_PAGES (l=
oaded_image->load_options_size));
> > > > >> +  if (!loaded_image->load_options)
> > > > >> +    return grub_errno;
> > > > >
> > > > > I am afraid that grub_errno may not be set by
> > > > > grub_efi_allocate_any_pages() to correct value.
> > > >
> > > > True. What is the intended fix? Have the efi helpers set errno =
or set
> > > > errno here? Leif?
> > >
> > > I mean, that would superficially seem like the right thing to do,=
 but
> > > I'd really be happy with either. I haven't really managed to find=
 a
> > > natural pattern to where grub_errno is supposed to be used/set an=
d not.
> >
> > Could you check what is the rule among several/all EFI GRUB functio=
ns?
> > If they do not set grub_errno then you should set it here. If more =
EFI
> > GRUB functions set grub_errno then these ones called here should be
> > updated accordingly.
>
> I'm afraid it doesn't look terribly consistent - some very core

Well, this does not help...

> functions, like grub_efi_set_virtual_address_map...
>
> "=A3$%$^!
>
> Why?
> Why???
> Why do we have a grub_efi_set_virtual_address_map()?
>
> Requesting permission to nuke.

I think that it can be safely dropped. So, go ahead.

> Anyway, back on topic.
> grub_efi_set_variable() sets it.
> grub_efi_finish_boot_services() sets it (not that we make use of that
> for arm*). To be honest, most calls to grub_error() are in this
> function.

Or let's go different way. If any called function sets grub_errno then
use it. If no then set it properly in your own function. And please if
possible take into account Colin's comment too.

> > [...]
> >
> > > > >> +  return (grub_arch_efi_linux_boot_image((grub_addr_t)kerne=
l_addr,
> > > > >> +                                         kernel_size, linux=
_args));
> > > > >> +}
> > > > >> +
> > > > >> +static grub_err_t
> > > > >> +grub_linux_unload (void)
> > > > >> +{
> > > > >> +  grub_dl_unref (my_mod);
> > > > >
> > > > > I think that would be safer if you call grub_dl_unref() just =
before return
> > > > > at the end of this function.
> > > >
> > > > Same.
> > >
> > > Now this bit I know _I_ cargo-culted :)
> >
> > Well, there is a chance that I do not get it because I am not nativ=
e speaker.
> > Could you enlighten me what does it mean?
>
> I copied existing code without particularly paying any attention to
> what it was doing.
> Based on https://en.wikipedia.org/wiki/Cargo_cult.
>
> I probably copied i386/pc/linux.c.

Ahhh... OK. I should be a bit smarter and look for it myself...
Anyway, thanks for the explanation.

Daniel

