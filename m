Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h1TrD-0003uW-0F
	for mharc-grub-devel@gnu.org; Wed, 06 Mar 2019 05:33:03 -0500
Received: from eggs.gnu.org ([209.51.188.92]:56048)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h1TrA-0003sx-D0
	for grub-devel@gnu.org; Wed, 06 Mar 2019 05:33:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h1Tr8-0006iZ-Al
	for grub-devel@gnu.org; Wed, 06 Mar 2019 05:33:00 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:48870)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h1Tr4-0006Pe-H7
	for grub-devel@gnu.org; Wed, 06 Mar 2019 05:32:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53520 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1898380AbfCFKcs convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Wed, 6 Mar 2019 11:32:48 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 6 Mar 2019 11:32:46 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/2] Add new MSR modules (rdmsr/wrmsr)
Message-ID: <20190306103246.pkamttlk5gbsqcxv@tomti.i.net-space.pl>
References: <20190301171742.17396-1-jesusdf@gmail.com>
	<20190301171742.17396-2-jesusdf@gmail.com>
	<20190305110950.pnyso3klj2tkyrph@tomti.i.net-space.pl>
	<5d8f9309-5ea6-4cdc-5105-ea3aedbc348b@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <5d8f9309-5ea6-4cdc-5105-ea3aedbc348b@gmail.com>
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
X-List-Received-Date: Wed, 06 Mar 2019 10:33:01 -0000

On Tue, Mar 05, 2019 at 11:17:01PM +0100, Jes=FAs Di=E9guez Fern=E1ndez=
 wrote:
> Hi,
>    I have some doubts that I comment below.
>
> El 5/3/19 a las 12:09, Daniel Kiper escribi=F3:
> > On Fri, Mar 01, 2019 at 06:17:42PM +0100, Jes=FAs Di=E9guez Fern=E1=
ndez wrote:
> >> In order to be able to read and write from/to model-specific regis=
ters,
> >> two new modules are added. They are i386 specific, as the cpuid mo=
dule.
> >>
> >> rdmsr module registers the command rdmsr that allows reading from =
a MSR.
> >> wrmsr module registers the command wrmsr that allows writing to a =
MSR.
> >>
> >> wrmsr module is disabled if UEFI secure boot is enabled.
> >>
> >> Please note that on SMP systems, interacting with a MSR that has a
> >> scope per hardware thread, implies that the value only applies to
> >> the particular cpu/core/thread that ran the command.
> >>
> >> Changelog v1 -> v2:
> >>
> >>     - Patch all source code files with s/__asm__ __volatile__/asm =
volatile/g.
> >>     - Split the module in two (rdmsr/wrmsr).
> >>     - Include the wrmsr module in the forbidden modules efi list.
> >>     - Code indentation and cleanup.
> >>     - Copyright year update.
> >>     - Implicit casting mask removed.
> >>     - Use the same assembly code for x86 and x86_64.
> >>     - Add missing documentation.
> >>     - Patch submited with Signed-off-by.
> >>
> >> Signed-off-by: Jes=FAs Di=E9guez Fern=E1ndez <jesusdf@gmail.com>
> >
> > In general it looks much better but I still have some concerns...
> >
> > First of all, two patches and more should have mail introducing the=
m.
> > Good example you can find here
> >   http://lists.gnu.org/archive/html/grub-devel/2018-10/msg00201.htm=
l
> > or here
> >   http://lists.gnu.org/archive/html/grub-devel/2018-11/msg00282.htm=
l
> >
> > git send-email --compose ... is your friend...
> >
> > [...]
>
> I thought about it before sending the e-mail, but I chose the wrong
> option. :-\

Not big deal...

> For the v3, now that the patch [1/2] has already been reviewed, shoul=
d I
> send it again, or should I skip it?

Please add my Reviewed-by under your Signed-off-by (SOB) and resend it.

> >> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core=
=2Edef
> >> index 2346bd291..a966a8f28 100644
> >> --- a/grub-core/Makefile.core.def
> >> +++ b/grub-core/Makefile.core.def
> >> @@ -2484,3 +2484,19 @@ module =3D {
> >>    common =3D loader/i386/xen_file64.c;
> >>    extra_dist =3D loader/i386/xen_fileXX.c;
> >>  };
> >> +module =3D {
> >> +  name =3D rdmsr;
> >> +  common =3D commands/i386/rdmsr.c;
> >> +  enable =3D x86;
> >> +  enable =3D i386_xen_pvh;
> >> +  enable =3D i386_xen;
> >> +  enable =3D x86_64_xen;
> >
> > I think that x86 should suffice? Does not it?
>
> I used the cpuid module as an example since it has many similarities.
> Even so, I thought that accessing MSR from a Xen guest could be inter=
esting:
>
> http://www.brendangregg.com/blog/2014-09-15/the-msrs-of-ec2.html
>
> For my use case, leaving alone x86 is enough. I'll modify it as you t=
ell
> me to.

I am not saying that MSR access is not interesting on Xen. I am saying
that I have a feeling that all "enable ..." except "enable =3D x86;" ar=
e
redundant. So, I think that "enable =3D x86;" will cover Xen too. Pleas=
e
double check it. If it does not cover leave xen stuff as is.

> >> +};
> >> +module =3D {
> >> +  name =3D wrmsr;
> >> +  common =3D commands/i386/wrmsr.c;
> >> +  enable =3D x86;
> >> +  enable =3D i386_xen_pvh;
> >> +  enable =3D i386_xen;
> >> +  enable =3D x86_64_xen;
> >
> > Ditto.
> >
>
> [...]
>
> >> +static grub_err_t
> >> +grub_cmd_msr_read (grub_extcmd_context_t ctxt, int argc, char **a=
rgv)
> >> +{
> >> +    grub_uint64_t addr, value;
> >> +    char *ptr;
> >> +    char buf[sizeof("XXXXXXXX")];
> >> +
> >> +    if (argc !=3D 1)
> >> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("one argumen=
t expected"));
> >> +
> >> +    grub_errno =3D GRUB_ERR_NONE;
> >> +    ptr =3D argv[0];
> >> +    addr =3D grub_strtoul (ptr, &ptr, 0);
> >> +
> >> +    if (grub_errno !=3D GRUB_ERR_NONE)
> >> +        return grub_errno;
> >
> > Should not you display a blurb to the user what happened here?
> > Like you do below...
>
> I used the same method that is used in grub-core/term/terminfo.c
>
> static grub_err_t
> grub_cmd_terminfo (grub_extcmd_context_t ctxt, int argc, char **args)
> {
> ...
>
>       char *ptr =3D state[OPTION_GEOMETRY].arg;
>       w =3D grub_strtoul (ptr, &ptr, 0);
>       if (grub_errno)
>         return grub_errno;
>       if (*ptr !=3D 'x')
>         return grub_error (GRUB_ERR_BAD_ARGUMENT,
>                            N_("incorrect terminal dimensions
> specification"));
>
> I tested this with:
>
> rdmsr z =3D> shows "unrecognized number"
> rdmsr 0x1122334455667788991100 =3D> shows "overflow detected"
>
> I can change it to:
>
> if (grub_errno !=3D GRUB_ERR_NONE)
>         return grub_error (grub_errno, N_("invalid argument"));
>
> If that is any better.

If your/terminfo version works correctly then I am fine with it.
You do not need to change it.

> >> +    if (*ptr !=3D '\0')
> >> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid arg=
ument"));
> >> +
> >> +    value =3D grub_msr_read (addr);
> >> +
> >> +    if (ctxt->state[0].set)
> >> +    {
> >> +        grub_snprintf (buf, sizeof(buf), "%llx", value);
> >> +        grub_env_set (ctxt->state[0].arg, buf);
> >> +    }
> >> +    else
> >> +        grub_printf ("0x%llx\n", value);
> >> +
> >> +    return GRUB_ERR_NONE;
> >> +}
>
> [...]
>
> >> +
> >> +GRUB_MOD_LICENSE("GPLv3+");
> >> +
> >> +static grub_command_t cmd_write;
> >> +
> >> +static grub_err_t
> >> +grub_cmd_msr_write (grub_command_t cmd, int argc, char **argv)
> >> +{
> >> +    grub_uint64_t addr, value;
> >> +    char *ptr;
> >> +
> >> +    if (argc !=3D 2)
> >> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("two argumen=
ts expected"));
> >> +
> >> +    grub_errno =3D GRUB_ERR_NONE;
> >> +    ptr =3D argv[0];
> >> +    addr =3D grub_strtoul (ptr, &ptr, 0);
> >> +
> >> +    if (grub_errno !=3D GRUB_ERR_NONE)
> >> +        return grub_errno;
> >
> > Ditto.
> >
> >> +    if (*ptr !=3D '\0')
> >> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid arg=
ument"));
> >> +
> >> +    ptr =3D argv[1];
> >> +    value =3D grub_strtoul (ptr, &ptr, 0);
> >> +
> >> +    if (grub_errno !=3D GRUB_ERR_NONE)
> >> +        return grub_errno;
> >
> > Ditto.
> >
> >> +    if (*ptr !=3D '\0')
> >> +        return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid arg=
ument"));
> >> +
>
> I found a bug in this function, it is possible to write 64 bit values=
 to
> the MSR, so I should have used grub_strtoull when reading the value.
> It will be fixed in the v3.
>
> >> +    grub_msr_write (addr, value);

There are other issues. IMO addr should be 32-bit type instead of 64-bi=
t.

And Intel spec says:
  The CPUID instruction should be used to determine whether MSRs are
  supported (CPUID.01H:EDX[5] =3D 1) before using this instruction.

  Specifying a reserved or unimplemented MSR address in ECX will also
  cause a general protection exception.

What will happen if somebody specifies invalid MSR? Does GRUB crashes?

Daniel

