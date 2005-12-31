Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EsZlF-0001az-Bw
	for mharc-grub-devel@gnu.org; Sat, 31 Dec 2005 00:58:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EsZlC-0001Zq-Nn
	for grub-devel@gnu.org; Sat, 31 Dec 2005 00:58:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EsZlB-0001Z5-61
	for grub-devel@gnu.org; Sat, 31 Dec 2005 00:58:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EsZlB-0001Z1-37
	for grub-devel@gnu.org; Sat, 31 Dec 2005 00:58:33 -0500
Received: from [64.233.184.196] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EsZlp-000705-2F
	for grub-devel@gnu.org; Sat, 31 Dec 2005 00:59:13 -0500
Received: by wproxy.gmail.com with SMTP id i32so1739593wra
	for <grub-devel@gnu.org>; Fri, 30 Dec 2005 21:57:02 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:cc:in-reply-to:mime-version:content-type:references;
	b=W5fj1b7QWGMwQv9YqGDJ1ec4kiz1ckEItLFgIK0dsBZrYFYXUrumijZNrVsZ4M33gYLWTDdVczViINvAB855XSaNiJeUMN1UfnO+Puufif6HEZL79pxxEgESxGQ5jOSIe2BL5DBwxL6lRNH3ZYZ+rN0jHCYIQ7axme+ALw8bo2E=
Received: by 10.64.180.14 with SMTP id c14mr3632642qbf;
	Fri, 30 Dec 2005 21:57:01 -0800 (PST)
Received: by 10.65.20.13 with HTTP; Fri, 30 Dec 2005 21:57:01 -0800 (PST)
Message-ID: <59521b110512302157u1547ebf5ud579802234811e18@mail.gmail.com>
Date: Fri, 30 Dec 2005 23:57:01 -0600
From: Noah yan <noah.yan@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <874q4qcm4i.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_35282_20420574.1136008621770"
References: <59521b110512301020j3dd937afs5bd016bbbebb1b17@mail.gmail.com>
	<874q4qcm4i.fsf@xs4all.nl>
Cc: powerpc-discuss@opensolaris.org
Subject: Re: grub2 multiboot for ppc and system initalization
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 31 Dec 2005 05:58:35 -0000

------=_Part_35282_20420574.1136008621770
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi, Macro,

Sorry for some confusion, some clearification below.


On 12/30/05, Marco Gerards <mgerards@xs4all.nl> wrote:
>
> Noah yan <noah.yan@gmail.com> writes:
>
> Hi Noah,
>
> > I am glad that I have finally made the grub2 multiboot for ppc working.
> It
> > is based on Hollis' earlier work (
> > http://lists.gnu.org/archive/html/grub-devel/2005-06/msg00049.html) .
> > Hollis' hello world example works for my building environment and
> system,
> > which is Mandrake Linux (2.6.11) on Power Mac G4. A patch is attached
> for
> > grub 1.92 release. The patch also includes the
> util/powerpc/ieee1275/grub-
> > install.in file, which is missed in 1.92 release (but in cvs checkout).
> I
> > have trouble to create the patch by cvs diff, so to apply it, you may
> have
> > to use "patch -p1" under the grub2 folder.
>
> Cool, but I wonder if it can be applied.  Mainly because it is most
> likely not multiboot compliant because multiboot is x86 only, or am I
> misunderstanding something?

Yes, you are right, multiboot for ppc is not exactly correct concerning
about the multiboot specification.
What I mean something-compliant is mainly an agreement between a loader and
the code being loaded(kernel in most cases). The patch is created mainly
based on multiboot protocol, so we steal the term "multiboot compliant".

> As in x86 and sparc, the multiboot strap is basically not the real kernel=
,
> > but a loader to load ramdisk and initializer of system before exitto
> unix
> > module. Here comes several choices about the system initialization:
>
> Can you explain that?  Usually the kernel loaded by multiboot *is* a
> real kernel.  So I don't understand what you mean.  Perhaps you are
> confused by a single implementation.


I think Cyril explains this. I consider grub for solaris x86 is a (not good=
)
solution to migrate current x86 solaris to use grub (other than
chainloader). Thanks for providing the Hurd example.

> 1. should the multiboot strap trust the multiboot_info passed from grub?
> x86
> > multiboot only use the cmdline of it and multiboot is changing as from
> grub
> > developers.  If use it, it may save some coding efforts.
>
> Can you please elaborate?


As specified in the multiboot spec, os can use or ignore the multiboot_info
passed from the loader. So here should the Solaris/ppc use the
multiboot-info or not. In current Solaris x86 multiboot, as far as I check
out,  the kernel code only use the cmdline field, and collect other info
(such as mem region, etc) by itself. Use the loader info saves porting
efforts.

Concerning about the multiboot, I just have such a impression that multiboo=
t
spec may be upgraded as I reading through the grub wiki and mailinglist as
the progress towards ppc and sparc of grub.

> 2. if multiboot strap collect system information by itself, should it use
> > GRUB ieee1275 functions or Solaris's own code(mainly in
> psm/promif/ieee1275,
> > but would have to port to ppc). Using Grub2's code saves efforts to por=
t
> > Solaris code.
>
> Please explain what you mean with multiboot strap.  It certainly isn't
> GRUB related terminology I have heard of.

Hope that you already understand what I mean after Cyril's answer. It is a
multiboot compliant code loaded by grub and it loads the real os kernel. It
is a solution to migrate some os to use grub. It is strange to me too(why
not just chainloader), but it is used in this way in some cases.

> 3. grub2 network is not available (Marco planned to work on it on Feb as
> > posted from grub wiki), shall we port the solaris network stack
> > (src/stand/lib) for grub or wait?
>
> Please wait and who is we?


> In summary, what is the role the grub should play in booing and system
> > initialization, only as a loader, or a loader and system utilities that
> help
> > system booting and other purpose? In Solaris x86, I only found the
> cmdline
> > of multiboot_info is used by the multiboot strap.
>
> It's the loader.  I am not sure about what you are saying, but GRUB
> certainly does not provide run time services to kernels or so.


Unfortunately I fail to understand a big part of your email.  Can you
> please describe which project you are working on and what you are
> trying to accomplish?  And please use the terminology we are used to,
> otherwise it is hard to understand you.

I am working on porting solaris to ppc, and the loader is grub. I am sorry
for any confusion and it is sometimes hard for me to find the right terms
(my poor english). I wrote mainly for solaris-ppc port and CCed to grub
mainly for people interested in ppc loader (the first part of the mail).

Noah

--
Marco



_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel

------=_Part_35282_20420574.1136008621770
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<div>Hi, Macro, </div>
<div>&nbsp;</div>
<div>Sorry for some confusion, some clearification below.</div>
<div><br>&nbsp;</div>
<div><span class=3D"gmail_quote">On 12/30/05, <b class=3D"gmail_sendername"=
>Marco Gerards</b> &lt;<a href=3D"mailto:mgerards@xs4all.nl">mgerards@xs4al=
l.nl</a>&gt; wrote:</span>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">Noah yan &lt;<a href=3D"mailto:n=
oah.yan@gmail.com">noah.yan@gmail.com</a>&gt; writes:<br><br>Hi Noah,<br><b=
r>
&gt; I am glad that I have finally made the grub2 multiboot for ppc working=
. It<br>&gt; is based on Hollis' earlier work (<br>&gt; <a href=3D"http://l=
ists.gnu.org/archive/html/grub-devel/2005-06/msg00049.html)">http://lists.g=
nu.org/archive/html/grub-devel/2005-06/msg00049.html)
</a> .<br>&gt; Hollis' hello world example works for my building environmen=
t and system,<br>&gt; which is Mandrake Linux (2.6.11) on Power Mac G4. A p=
atch is attached for<br>&gt; grub 1.92 release. The patch also includes the=
 util/powerpc/ieee1275/grub-
<br>&gt; <a href=3D"http://install.in">install.in</a> file, which is missed=
 in 1.92 release (but in cvs checkout). I<br>&gt; have trouble to create th=
e patch by cvs diff, so to apply it, you may have<br>&gt; to use &quot;patc=
h -p1&quot; under the grub2 folder.
<br><br>Cool, but I wonder if it can be applied.&nbsp;&nbsp;Mainly because =
it is most<br>likely not multiboot compliant because multiboot is x86 only,=
 or am I<br>misunderstanding something?</blockquote>
<div>Yes, you are right, multiboot for ppc is not exactly correct concernin=
g about the multiboot specification. </div>
<div>What I mean something-compliant is mainly an agreement between a loade=
r and the code being loaded(kernel in most cases). The patch is created mai=
nly based on multiboot protocol, so we&nbsp;steal the term&nbsp;&quot;multi=
boot compliant&quot;.
</div><br>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">&gt; As in x86 and sparc, the mu=
ltiboot strap is basically not the real kernel,<br>&gt; but a loader to loa=
d ramdisk and initializer of system before exitto unix
<br>&gt; module. Here comes several choices about the system initialization=
:<br><br>Can you explain that?&nbsp;&nbsp;Usually the kernel loaded by mult=
iboot *is* a<br>real kernel.&nbsp;&nbsp;So I don't understand what you mean=
.&nbsp;&nbsp;Perhaps you are
<br>confused by a single implementation.</blockquote>
<div>&nbsp;</div>
<div>I think Cyril explains this. I consider&nbsp;grub for solaris x86 is&n=
bsp;a (not good) solution to migrate current x86 solaris to use grub (other=
 than chainloader). Thanks for providing the Hurd example. </div><br>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">&gt; 1. should the multiboot str=
ap trust the multiboot_info passed from grub? x86<br>&gt; multiboot only us=
e the cmdline of it and multiboot is changing as from grub
<br>&gt; developers.&nbsp;&nbsp;If use it, it may save some coding efforts.=
<br><br>Can you please elaborate?</blockquote>
<div>&nbsp;</div>
<div>As specified in the multiboot spec, os can use or ignore the multiboot=
_info passed from the loader. So here should the Solaris/ppc use the multib=
oot-info or not. In current Solaris x86 multiboot, as far as I&nbsp;check o=
ut, &nbsp;the kernel code only use the cmdline field, and collect other inf=
o (such as mem region, etc) by itself. Use the loader info saves porting ef=
forts.=20
</div>
<div>&nbsp;</div>
<div>Concerning about the&nbsp;multiboot, I just have such a impression tha=
t multiboot spec may be upgraded as I reading through the grub wiki and mai=
linglist as the progress towards ppc and sparc of grub. </div><br>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">&gt; 2. if multiboot strap colle=
ct system information by itself, should it use<br>&gt; GRUB ieee1275 functi=
ons or Solaris's own code(mainly in psm/promif/ieee1275,
<br>&gt; but would have to port to ppc). Using Grub2's code saves efforts t=
o port<br>&gt; Solaris code.<br><br>Please explain what you mean with multi=
boot strap.&nbsp;&nbsp;It certainly isn't<br>GRUB related terminology I hav=
e heard of.
</blockquote>
<div>Hope that you already understand what I mean after Cyril's answer. It =
is a multiboot compliant code loaded by grub and it loads the real os kerne=
l. It is a solution to migrate some os to use grub. It is strange to me too=
(why not just chainloader), but it is used in this way in some cases.
</div><br>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">&gt; 3. grub2 network is not ava=
ilable (Marco planned to work on it on Feb as<br>&gt; posted from grub wiki=
), shall we port the solaris network stack
<br>&gt; (src/stand/lib) for grub or wait?<br><br>Please wait and who is we=
? </blockquote><br>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">&gt; In summary, what is the rol=
e the grub should play in booing and system<br>&gt; initialization, only as=
 a loader, or a loader and system utilities that help
<br>&gt; system booting and other purpose? In Solaris x86, I only found the=
 cmdline<br>&gt; of multiboot_info is used by the multiboot strap.<br><br>I=
t's the loader.&nbsp;&nbsp;I am not sure about what you are saying, but GRU=
B<br>certainly does not provide run time services to kernels or so.
</blockquote><br>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">Unfortunately I fail to understa=
nd a big part of your email.&nbsp;&nbsp;Can you<br>please describe which pr=
oject you are working on and what you are
<br>trying to accomplish?&nbsp;&nbsp;And please use the terminology we are =
used to,<br>otherwise it is hard to understand you.</blockquote>
<div>I am working on porting solaris to ppc, and the loader is grub. I am s=
orry for any confusion and it is sometimes hard for me to find the right te=
rms (my poor english). I wrote mainly for solaris-ppc port&nbsp;and CCed to=
 grub mainly for&nbsp;people interested in ppc loader (the first part of th=
e mail).=20
</div>
<div>&nbsp;</div>
<div>Noah</div>
<div>&nbsp;</div>
<div>--<br>Marco<br><br><br><br>___________________________________________=
____<br>Grub-devel mailing list<br><a href=3D"mailto:Grub-devel@gnu.org">Gr=
ub-devel@gnu.org</a><br><a href=3D"http://lists.gnu.org/mailman/listinfo/gr=
ub-devel">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>&nbsp;</div></div><=
br>

------=_Part_35282_20420574.1136008621770--


