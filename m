Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h40Vt-0004tz-Pk
	for mharc-grub-devel@gnu.org; Wed, 13 Mar 2019 05:49:29 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56591)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h40Vp-0004sW-8z
	for grub-devel@gnu.org; Wed, 13 Mar 2019 05:49:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h40Vm-0006Rc-U6
	for grub-devel@gnu.org; Wed, 13 Mar 2019 05:49:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33511)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h40Vl-0006QZ-C3
	for grub-devel@gnu.org; Wed, 13 Mar 2019 05:49:22 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36852 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000496AbfCMJtQ convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Wed, 13 Mar 2019 10:49:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 13 Mar 2019 10:49:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/2] Add new MSR modules (rdmsr/wrmsr)
Message-ID: <20190313094914.5okjmwcvbayhv7rq@tomti.i.net-space.pl>
References: <20190308002637.31530-1-jesusdf@gmail.com>
	<20190308002637.31530-3-jesusdf@gmail.com>
	<20190308111415.mjmtt3qthoxswpuy@tomti.i.net-space.pl>
	<20190312191259.rzcrsknbqpwk7hj7@tomti.i.net-space.pl>
	<c0e68d75-f100-a3d9-9d18-fc2820a1af69@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <c0e68d75-f100-a3d9-9d18-fc2820a1af69@gmail.com>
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
X-List-Received-Date: Wed, 13 Mar 2019 09:49:29 -0000

On Wed, Mar 13, 2019 at 12:35:48AM +0100, Jes=FAs Di=E9guez Fern=E1ndez=
 wrote:
> El 12/3/19 a las 20:12, Daniel Kiper escribi=F3:
> > On Fri, Mar 08, 2019 at 12:14:15PM +0100, Daniel Kiper wrote:
> >> On Fri, Mar 08, 2019 at 01:26:37AM +0100, Jes=FAs Di=E9guez Fern=E1=
ndez wrote:
> >>> In order to be able to read from and write to model-specific regi=
sters,
> >>> two new modules are added. They are i386 specific, as the cpuid m=
odule.
> >>>
> >>> rdmsr module registers the command rdmsr that allows reading from=
 a MSR.
> >>> wrmsr module registers the command wrmsr that allows writing to a=
 MSR.
> >>>
> >>> wrmsr module is disabled if UEFI secure boot is enabled.
> >>>
> >>> Please note that on SMP systems, interacting with a MSR that has =
a
> >>> scope per hardware thread, implies that the value only applies to
> >>> the particular cpu/core/thread that ran the command.
> >>>
> >>> Also, if you specify a reserved or unimplemented MSR address, it =
will
> >>> cause a general protection exception (which is not currently bein=
g handled)
> >>> and the system will reboot.
> >>>
> >>> Signed-off-by: Jes=FAs Di=E9guez Fern=E1ndez <jesusdf@gmail.com>
> >>
> >> LGTM. Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >>
> >> There are a few comments nitpicks which I fix before committing th=
e patches.
> >>
> >> If there are no objections I will commit the patches next week.
> >>
> >> Thank you for doing the work.
> >
> > I had to tweak your patches because they broke build at least for c=
oreboot
> > and x86-64 UEFI. Now they are in.
> >
> > Daniel
> >
>
> Sorry to hear that. I'm fine with the changes, specially with the err=
or
> fixes.

Great!

> To prevent repeating the same mistakes, I've compared the patches and
> I've spot the following differences:
>
> 	+ Two missing casts to unsigned long long.
> 	+ An unused parameter in wrmsr command.

Yep! These were the main culprits.

> 	- The includes should be sorted alphabetically.

This is a matter of taste. I just like this if possible.
I have changed the order because I had to change path
for cpuid.h file too. However, I am not going to insist
alphabetic order too much here.

> 	- Phrases in comments should end with a dot.

Again I like this but there is no strict requirement for that.

> 	- Some spacing and line adjustment changes.
> 	- Indent with two spaces.

Yes, I have missed that during review. In general two spaces of
TABs plus spaces if there are more than 8 spaces.

> 	- Multi-line comments reformatted with asterisks.

Yes, please.

> Did I miss anything else?

I think that the only change in cpuid.h path.

> About the formatting issues, before the v2 I found the GNU Indent
> program. I tested it but it didn't quite follow up the final desired
> format, so I didn't use it at all.
> Do you use it or do you normally adjust everything manually?

Right now manually but I would like to get it automated at some point.
This is getting boring...

> I'm used to work in different environments with different coding styl=
es
> and rules (although all of them are less restrictive than GRUB), so I
> tried to mimic the style of other preexisting files. Next time I need
> more time and care before submitting the patch.

Do not worry. This is a nightmare in the GRUB code because it is
a mixture of various styles. I think that the problem is that the
style was not enforced much earlier. I am going to change that and
automate most of the task if time allows.

> About the multi-line comments, I think that maybe they were ok? (at
> least by the grub-dev docs specific rules):
>
> Comments spanning multiple lines shall be formatted with all lines af=
ter
> the first aligned with the first line.
>
> Asterisk characters should not be repeated a the start of each
> subsequent line.
>
> Acceptable:
>
> /* This is a comment
>    which spans multiple lines.
>    It is long.  */
>
> Unacceptable:
>
> /*
>  * This is a comment
>  * which spans multiple lines.
>  * It is long. */

Yeah, I had to fix it. In general I do not like the former because in
long comments with code snippets sometimes it is not easy to catch the
difference between the real code and comment. So, I prefer the latter
with the last "*/" put alone in last comment line. However, you are
right that I had to update the docs. I will update it.

> Thank you for your time and patience.

You are welcome.

Daniel

