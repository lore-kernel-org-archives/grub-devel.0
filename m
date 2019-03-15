Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h4o12-0008TM-E2
	for mharc-grub-devel@gnu.org; Fri, 15 Mar 2019 10:40:56 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50615)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h4o10-0008R9-3S
	for grub-devel@gnu.org; Fri, 15 Mar 2019 10:40:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h4o0y-0007yP-Sj
	for grub-devel@gnu.org; Fri, 15 Mar 2019 10:40:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37896)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h4o0y-0007vh-DC
	for grub-devel@gnu.org; Fri, 15 Mar 2019 10:40:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41832 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000201AbfCOOkr convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Fri, 15 Mar 2019 15:40:47 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 15 Mar 2019 15:40:45 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Marek =?iso-8859-1?Q?Marczykowski-G=F3recki?= 
	<marmarek@invisiblethingslab.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] xen: look for Xen notes in section headers too
Message-ID: <20190315144045.i5ebyw4u2sspysjl@tomti.i.net-space.pl>
References: <20190314015708.6744-1-marmarek@invisiblethingslab.com>
	<20190314123943.7ckvvexhyd2ryvwb@tomti.i.net-space.pl>
	<20190314195245.GL1208@mail-itl>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <20190314195245.GL1208@mail-itl>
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
X-List-Received-Date: Fri, 15 Mar 2019 14:40:55 -0000

On Thu, Mar 14, 2019 at 08:52:45PM +0100, Marek Marczykowski-G=F3recki =
wrote:
> On Thu, Mar 14, 2019 at 01:39:43PM +0100, Daniel Kiper wrote:
> > On Thu, Mar 14, 2019 at 02:57:08AM +0100, Marek Marczykowski-G=F3re=
cki wrote:
> > > Mirror behaviour of elf loader in libxc: first look for Xen notes=
 in
> > > PT_NOTE segment, then in SHT_NOTE section and only then fallback =
to
> > > a section with __xen_guest name.
> > > This fixes loading PV kernels that Xen note have outside of PT_NO=
TE.
> > > While this may be result of a buggy linker script, loading such k=
ernel
> > > directly works fine, so make it work with grub too.
> > > Specifically, this applies to binaries built from Unikraft.
> > >
> > > Signed-off-by: Marek Marczykowski-G=F3recki <marmarek@invisibleth=
ingslab.com>
> >
> > I treat this as a fix, so, Reviewed-by: Daniel Kiper <daniel.kiper@=
oracle.com>
> >
> > However, ...
> >
> > > ---
> > >  grub-core/loader/i386/xen_fileXX.c | 15 +++++++++++++++
> > >  1 file changed, 15 insertions(+)
> > >
> > > diff --git a/grub-core/loader/i386/xen_fileXX.c b/grub-core/loade=
r/i386/xen_fileXX.c
> > > index fb66e66fe..6af6cc0da 100644
> > > --- a/grub-core/loader/i386/xen_fileXX.c
> > > +++ b/grub-core/loader/i386/xen_fileXX.c
> > > @@ -344,6 +344,21 @@ grub_xen_get_infoXX (grub_elf_t elf, struct =
grub_xen_file_info *xi)
> > >    s =3D (Elf_Shdr *) ((char *) s0 + elf->ehdr.ehdrXX.e_shstrndx =
* shentsize);
> > >    stroff =3D s->sh_offset;
> > >
> > > +  for (s =3D s0; s < (Elf_Shdr *) ((char *) s0 + shnum * shentsi=
ze);
> > > +       s =3D (Elf_Shdr *) ((char *) s + shentsize))
> > > +    {
> > > +      if (s->sh_type =3D=3D SHT_NOTE) {
> >
> > Curly bracket is in wrong place...
> >
> > > +	err =3D parse_note (elf, xi, s->sh_offset, s->sh_size);
> > > +	if (err)
> > > +	  goto cleanup;
> > > +      }
> >
> > ... and this is also in wrong place.
> >
> > > +    }
> > > +
> > > +  if (xi->has_note) {
> > > +    err =3D GRUB_ERR_NONE;
> > > +    goto cleanup;
> > > +  }
> >
> > Ditto. Next time please double check that you have correct formatti=
ng.
> > Now I will fix it before the push. If there are no objections then =
it
> > will happen at the beginning of next week.
>
> Thanks. This code style is very different than any other project I
> contribute to...

Yeah, I know how it works.

> Anyway, there is a comment earlier in this function:
>
>     /* FIXME: check note.  */
>
> Is it about this very issue and now can be removed?

Hmmm... I am not sure. I am not the author of this comment.
I think that I would leave it as is if we are not sure.

Daniel

