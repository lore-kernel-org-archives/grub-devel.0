Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZUwX1-0003LT-Ef
	for mharc-grub-devel@gnu.org; Thu, 27 Aug 2015 08:43:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58113)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZUwWy-0003HV-CW
	for grub-devel@gnu.org; Thu, 27 Aug 2015 08:43:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZUwWt-0003iO-NZ
	for grub-devel@gnu.org; Thu, 27 Aug 2015 08:43:48 -0400
Received: from prv-mh.provo.novell.com ([137.65.248.74]:43663)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <JBeulich@suse.com>) id 1ZUwWt-0003hy-H6
	for grub-devel@gnu.org; Thu, 27 Aug 2015 08:43:43 -0400
Received: from INET-PRV-MTA by prv-mh.provo.novell.com
	with Novell_GroupWise; Thu, 27 Aug 2015 06:43:41 -0600
Message-Id: <55DF221B020000780009D6C6@prv-mh.provo.novell.com>
X-Mailer: Novell GroupWise Internet Agent 14.0.1 
Date: Thu, 27 Aug 2015 06:43:39 -0600
From: "Jan Beulich" <JBeulich@suse.com>
To: "Daniel Kiper" <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2 21/23] x86/boot: implement early command line
	parser in C
References: <1437402558-7313-1-git-send-email-daniel.kiper@oracle.com>
	<1437402558-7313-22-git-send-email-daniel.kiper@oracle.com>
In-Reply-To: <1437402558-7313-22-git-send-email-daniel.kiper@oracle.com>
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
X-List-Received-Date: Thu, 27 Aug 2015 12:43:49 -0000

>>> On 20.07.15 at 16:29, <daniel.kiper@oracle.com> wrote:
> Current early command line parser implementation in assembler
> is very difficult to change to relocatable stuff using segment
> registers. This requires a lot of changes in very weird and
> fragile code. So, reimplement this functionality in C. This
> way code will be relocatable out of the box and much easier
> to maintain.

All appreciated and nice, but the goal of making the code
relocatable by playing with segment registers sounds fragile:
This breaks assumptions the compiler may validly make.

>  xen/arch/x86/boot/cmdline.S    |  367 ----------------------------------=
---
>  xen/arch/x86/boot/cmdline.c    |  396 ++++++++++++++++++++++++++++++++++=
++++++

A fundamental expectation I would have had is for the C file to be
noticeably smaller than the assembly file.

> --- /dev/null
> +++ b/xen/arch/x86/boot/cmdline.c
>[...]
> +#define VESA_WIDTH	0
> +#define VESA_HEIGHT	1
> +#define VESA_DEPTH	2
> +
> +#define VESA_SIZE	3

These should go away in favor of using individual (sub)structure fields.

> +#define __cdecl		__attribute__((__cdecl__))

???

> +#define __packed	__attribute__((__packed__))
> +#define __text		__attribute__((__section__(".text")))
> +#define __used		__attribute__((__used__))

Likely better to include compiler.h instead.

> +#define max(x,y) ({ \
> +        const typeof(x) _x =3D (x);       \
> +        const typeof(y) _y =3D (y);       \
> +        (void) (&_x =3D=3D &_y);            \
> +        _x > _y ? _x : _y; })

I also wonder whether -imacros .../xen/kernel.h wouldn't be a better
approach here. Please really think hard on how to avoid duplications
like these.

> +#define strlen_static(s) (sizeof(s) - 1)

What is this good for? A decent compiler should be able to deal with
strlen("..."). Plus your macro is longer that what it tries to "abbreviate"=
.

> +static const char empty_chars[] __text =3D " \n\r\t";

What is empty about them? DYM blank or (white) space or separator
or delimiter? I also wonder whether \n and \r are actually usefully here,
as they should (if at all) only end the line.

> +/**
> + * strlen - Find the length of a string
> + * @s: The string to be sized
> + */
> +static size_t strlen(const char *s)

Comments are certainly nice, but in this special case I'd rather suggest
against bloating the code by commenting standard library functions.

> +static int strtoi(const char *s, const char *stop, const char **next)
> +{
> +    int base =3D 10, i, ores =3D 0, res =3D 0;
> +
> +    if ( *s =3D=3D '0' )
> +      base =3D (tolower(*++s) =3D=3D 'x') ? (++s, 16) : 8;
> +
> +    for ( ; *s !=3D '\0'; ++s )
> +    {
> +        for ( i =3D 0; stop && stop[i] !=3D '\0'; ++i )
> +            if ( *s =3D=3D stop[i] )
> +                goto out;
> +
> +        if ( *s < '0' || (*s > '7' && base =3D=3D 8) )
> +        {
> +            res =3D -1;
> +            goto out;
> +        }
> +
> +        if ( *s > '9' && (base !=3D 16 || tolower(*s) < 'a' || =
tolower(*s) > 'f') )
> +        {
> +            res =3D -1;
> +            goto out;
> +        }
> +
> +        res *=3D base;
> +        res +=3D (tolower(*s) >=3D 'a') ? (tolower(*s) - 'a' + 10) : =
(*s - '0');
> +
> +        if ( ores > res )
> +        {
> +            res =3D -1;
> +            goto out;
> +        }
> +
> +        ores =3D res;
> +    }
> +
> +out:

C labels intended by at least one space please.

> +static const char *find_opt(const char *cmdline, const char *opt, int =
arg)
> +{
> +    size_t lc, lo;
> +    static const char mm[] __text =3D "--";

I'd be surprised if there weren't compiler/assembler versions
complaining about a section type conflict here. I can see why you
want everything in one section, but I'd rather suggest achieving
this at the linking step (which I would suppose to already be taking
care of this).

> +static u8 skip_realmode(const char *cmdline)
> +{
> +    static const char nrm[] __text =3D "no-real-mode";
> +    static const char tboot[] __text =3D "tboot=3D";
> +
> +    if ( find_opt(cmdline, nrm, 0) || find_opt(cmdline, tboot, 1) )
> +        return 1;
> +
> +    return 0;

return find_opt(cmdline, nrm, 0) || find_opt(cmdline, tboot, 1);

> +static u8 edd_parse(const char *cmdline)
> +{
> +    const char *c;
> +    size_t la;
> +    static const char edd[] __text =3D "edd=3D";
> +    static const char edd_off[] __text =3D "off";
> +    static const char edd_skipmbr[] __text =3D "skipmbr";
> +
> +    c =3D find_opt(cmdline, edd, 1);
> +
> +    if ( !c )
> +        return 0;
> +
> +    c +=3D strlen_static(edd);
> +    la =3D strcspn(c, empty_chars);
> +
> +    if ( !strncmp(c, edd_off, max(la, strlen_static(edd_off))) )
> +        return 2;
> +    else if ( !strncmp(c, edd_skipmbr, max(la, strlen_static(edd_skipmbr=
))) )

Pointless else.

> +        return 1;
> +
> +    return 0;

And the last two returns can be folded again anyway.

> +static void __cdecl __used cmdline_parse_early(const char *cmdline, =
early_boot_opts_t *ebo)

I don't see the point of the __cdecl, and (as said before) dislike the
static __used pair.

> --- a/xen/arch/x86/boot/head.S
> +++ b/xen/arch/x86/boot/head.S
> @@ -429,8 +429,24 @@ trampoline_setup:
>          cmp     $sym_phys(__trampoline_seg_stop),%edi
>          jb      1b
> =20
> +        /* Do not parse command line on EFI platform here. */
> +        cmpb    $1,sym_phys(skip_realmode)

Is there a reason you can't look at efi.flags instead here (and in
the other case you abuse skip_realmode as meaning EFI)?

> --- a/xen/arch/x86/boot/trampoline.S
> +++ b/xen/arch/x86/boot/trampoline.S
> @@ -1,3 +1,5 @@
> +#include "video.h"

Please move this farther down, making invisible all its definitions to
code not supposed to use them.

Jan

