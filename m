Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Esjg6-0003vi-Tf
	for mharc-grub-devel@gnu.org; Sat, 31 Dec 2005 11:33:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Esjg4-0003vE-Io
	for grub-devel@gnu.org; Sat, 31 Dec 2005 11:33:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Esjg3-0003uc-3L
	for grub-devel@gnu.org; Sat, 31 Dec 2005 11:33:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Esjg2-0003uX-Nk
	for grub-devel@gnu.org; Sat, 31 Dec 2005 11:33:54 -0500
Received: from [64.233.184.201] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Esjgl-0005Mx-Dz
	for grub-devel@gnu.org; Sat, 31 Dec 2005 11:34:39 -0500
Received: by wproxy.gmail.com with SMTP id 69so1777378wra
	for <grub-devel@gnu.org>; Sat, 31 Dec 2005 08:32:21 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:cc:in-reply-to:mime-version:content-type:references;
	b=n/dSFT9c05vv3AZU2Dz1gB5rIqTiwSbnQbCyH7K7kx5uGtuNS2njUY9boDru932ETXcklhp7UVplAk/LGfyR1Am1o4817jnzGnQPmIaWiMRCGpZt2baUsnFUpSFeV/ggTnfHYSwqCbbKltVqFv+ptxr8LvGD//zRYHIdxf/88u0=
Received: by 10.64.196.11 with SMTP id t11mr1015269qbf;
	Sat, 31 Dec 2005 08:32:21 -0800 (PST)
Received: by 10.65.20.13 with HTTP; Sat, 31 Dec 2005 08:32:21 -0800 (PST)
Message-ID: <59521b110512310832p619a9d19w3f3e211ba1878c11@mail.gmail.com>
Date: Sat, 31 Dec 2005 10:32:21 -0600
From: Noah yan <noah.yan@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87k6dlbcnz.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_38297_4808565.1136046741606"
References: <59521b110512301020j3dd937afs5bd016bbbebb1b17@mail.gmail.com>
	<874q4qcm4i.fsf@xs4all.nl>
	<59521b110512302157u1547ebf5ud579802234811e18@mail.gmail.com>
	<87k6dlbcnz.fsf@xs4all.nl>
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
X-List-Received-Date: Sat, 31 Dec 2005 16:33:57 -0000

------=_Part_38297_4808565.1136046741606
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On 12/31/05, Marco Gerards <mgerards@xs4all.nl> wrote:
>
> Noah yan <noah.yan@gmail.com> writes:
>
> >> Cool, but I wonder if it can be applied.  Mainly because it is most
> >> likely not multiboot compliant because multiboot is x86 only, or am I
> >> misunderstanding something?
> >
> > Yes, you are right, multiboot for ppc is not exactly correct concerning
> > about the multiboot specification.
> > What I mean something-compliant is mainly an agreement between a loader
> and
> > the code being loaded(kernel in most cases). The patch is created mainl=
y
> > based on multiboot protocol, so we steal the term "multiboot compliant"=
.
>
> Right.  Have you considered just waiting for multiboot 2 instead of
> using a standard that is not a standard?  I assume multiboot 2 will be
> there in some months or so...


currently, it is enough that grub2 can load a kernel and jump to it (whethe=
r
multiboot or not), saving efforts for coding in low-level devices, fs and
open firmware. When grub2 and multiboot is ready, we definitely want
to make it multiboot compliant. we also hope that network support is
available in grub2 soon.

This is just my thoughts, and other guys from polaris developers may have
other comments.


> >> 1. should the multiboot strap trust the multiboot_info passed from
> grub?
> >> x86
> >> > multiboot only use the cmdline of it and multiboot is changing as
> from
> >> grub
> >> > developers.  If use it, it may save some coding efforts.
> >>
> >> Can you please elaborate?
> >
> >
> > As specified in the multiboot spec, os can use or ignore the
> multiboot_info
> > passed from the loader. So here should the Solaris/ppc use the
> > multiboot-info or not. In current Solaris x86 multiboot, as far as I
> check
> > out,  the kernel code only use the cmdline field, and collect other inf=
o
> > (such as mem region, etc) by itself. Use the loader info saves porting
> > efforts.
>
> Oh, right.  It is something we can think about for multiboot 2.  The
> main idea behind multiboot is providing information the kernel can not
> get in another sane way or do things otherwise not really possible.
> So that is what you have to keep in mind.


That is good, but to use them will make the kernel not to be loaded by othe=
r
non-multiboot loader (I am not 100% confident of this comment). So in
multiboot standard, it would be great that the mulitboot-compliant kernel
can be standardalone (if posibble).


> Concerning about the multiboot, I just have such a impression that
> multiboot
> > spec may be upgraded as I reading through the grub wiki and mailinglist
> as
> > the progress towards ppc and sparc of grub.
>
> The plan is to introduce a new multiboot.  This new standard should be
> better and portable.  It's something that is actively being worked on.

>> 2. if multiboot strap collect system information by itself, should it us=
e
>> > GRUB ieee1275 functions or Solaris's own code(mainly in
>> psm/promif/ieee1275,
>> > but would have to port to ppc). Using Grub2's code saves efforts to
port
>> > Solaris code.
>>
>> Please explain what you mean with multiboot strap.  It certainly isn't
>> GRUB related terminology I have heard of.
>
> Hope that you already understand what I mean after Cyril's answer. It is =
a
> multiboot compliant code loaded by grub and it loads the real os kernel.
It
> is a solution to migrate some os to use grub. It is strange to me too(why
> not just chainloader), but it is used in this way in some cases.

Ok.

> Unfortunately I fail to understand a big part of your email.  Can you
>> please describe which project you are working on and what you are
>> trying to accomplish?  And please use the terminology we are used to,
>> otherwise it is hard to understand you.
>
> I am working on porting solaris to ppc, and the loader is grub. I am sorr=
y
> for any confusion and it is sometimes hard for me to find the right terms
> (my poor english). I wrote mainly for solaris-ppc port and CCed to grub
> mainly for people interested in ppc loader (the first part of the mail).

Don't worry about your English.  For most people on this list,
including myself, English is not the native language.

If you really have requirements for the new multiboot or problems with
GRUB 2, please tell us. :-)

Hum, I do have problems and questions currently. I tried to cross-compile
the grub2 on a solaris x86 for ppc architecture and cannot make it.
It seems that some codes use standard system and libc headers that cause th=
e
compilig fail. I clean some of them (such as stdint.h to types.h,
alloca.hto grub_alloca.h), but I cannot clean the code that is
generated by yacc on
normal.py, so is grub2 going to clean up those usage?

On my mahcine(PowerMac G4) that have two IDE disks, the grub ls command
lists some devices, such as ide@, (hd,0), ... (hd, 5), (ultra0,0), ...
(ultra0, 5), (ultra1, 0), (ultra1, 1), ....  and I can access the "hd"
device and fs (they are ext2), but I cannot access the second one, which ha=
s
a Solaris2 partiton with solaris disklabel, is the ultra1 the second disk i=
n
the list output? Is the solaris disk label supported currently so that I ca=
n
access via something like (hd1, 0, a)?

Thanks very much
Noah

--
Marco



_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel

------=_Part_38297_4808565.1136046741606
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<br><br>
<div><span class=3D"gmail_quote">On 12/31/05, <b class=3D"gmail_sendername"=
>Marco Gerards</b> &lt;<a href=3D"mailto:mgerards@xs4all.nl">mgerards@xs4al=
l.nl</a>&gt; wrote:</span>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">Noah yan &lt;<a href=3D"mailto:n=
oah.yan@gmail.com">noah.yan@gmail.com</a>&gt; writes:<br><br>&gt;&gt; Cool,=
 but I wonder if it can be applied.&nbsp;&nbsp;Mainly because it is most
<br>&gt;&gt; likely not multiboot compliant because multiboot is x86 only, =
or am I<br>&gt;&gt; misunderstanding something?<br>&gt;<br>&gt; Yes, you ar=
e right, multiboot for ppc is not exactly correct concerning<br>&gt; about =
the multiboot specification.
<br>&gt; What I mean something-compliant is mainly an agreement between a l=
oader and<br>&gt; the code being loaded(kernel in most cases). The patch is=
 created mainly<br>&gt; based on multiboot protocol, so we steal the term &=
quot;multiboot compliant&quot;.
<br><br>Right.&nbsp;&nbsp;Have you considered just waiting for multiboot 2 =
instead of<br>using a standard that is not a standard?&nbsp;&nbsp;I assume =
multiboot 2 will be<br>there in some months or so...</blockquote>
<div>&nbsp;</div>
<div>currently, it is enough that grub2 can load a kernel and jump to it (w=
hether multiboot or not), saving efforts for coding in low-level devices, f=
s and open firmware. When grub2 and multiboot is ready,&nbsp;we definitely&=
nbsp;want to&nbsp;make&nbsp;it&nbsp;multiboot compliant. we also hope that =
network support is available in grub2 soon.=20
</div>
<div>&nbsp;</div>
<div>This is just my thoughts, and other guys from polaris developers may&n=
bsp;have other comments. <br>&nbsp;</div>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">&gt;&gt; 1. should the multiboot=
 strap trust the multiboot_info passed from grub?<br>&gt;&gt; x86<br>&gt;&g=
t; &gt; multiboot only use the cmdline of it and multiboot is changing as f=
rom
<br>&gt;&gt; grub<br>&gt;&gt; &gt; developers.&nbsp;&nbsp;If use it, it may=
 save some coding efforts.<br>&gt;&gt;<br>&gt;&gt; Can you please elaborate=
?<br>&gt;<br>&gt;<br>&gt; As specified in the multiboot spec, os can use or=
 ignore the multiboot_info
<br>&gt; passed from the loader. So here should the Solaris/ppc use the<br>=
&gt; multiboot-info or not. In current Solaris x86 multiboot, as far as I c=
heck<br>&gt; out,&nbsp;&nbsp;the kernel code only use the cmdline field, an=
d collect other info
<br>&gt; (such as mem region, etc) by itself. Use the loader info saves por=
ting<br>&gt; efforts.<br><br>Oh, right.&nbsp;&nbsp;It is something we can t=
hink about for multiboot 2.&nbsp;&nbsp;The<br>main idea behind multiboot is=
 providing information the kernel can not
<br>get in another sane way or do things otherwise not really possible.<br>=
So that is what you have to keep in mind.</blockquote>
<div>&nbsp;</div>
<div>That is good, but to use them will make the kernel not to be loaded by=
 other non-multiboot loader (I am not 100% confident of&nbsp;this comment).=
 So in multiboot standard, it would be great that&nbsp;the mulitboot-compli=
ant kernel can be standardalone (if posibble). &nbsp;
</div>
<div>&nbsp;</div><br>
<blockquote class=3D"gmail_quote" style=3D"PADDING-LEFT: 1ex; MARGIN: 0px 0=
px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">&gt; Concerning about the multib=
oot, I just have such a impression that multiboot<br>&gt; spec may be upgra=
ded as I reading through the grub wiki and mailinglist as
<br>&gt; the progress towards ppc and sparc of grub.<br><br>The plan is to =
introduce a new multiboot.&nbsp;&nbsp;This new standard should be<br>better=
 and portable.&nbsp;&nbsp;It's something that is actively being worked on.<=
/blockquote>
<div>&gt;&gt; 2. if multiboot strap collect system information by itself, s=
hould it use<br>&gt;&gt; &gt; GRUB ieee1275 functions or Solaris's own code=
(mainly in<br>&gt;&gt; psm/promif/ieee1275,<br>&gt;&gt; &gt; but would have=
 to port to ppc). Using Grub2's code saves efforts to port
<br>&gt;&gt; &gt; Solaris code.<br>&gt;&gt;<br>&gt;&gt; Please explain what=
 you mean with multiboot strap.&nbsp;&nbsp;It certainly isn't<br>&gt;&gt; G=
RUB related terminology I have heard of.<br>&gt;<br>&gt; Hope that you alre=
ady understand what I mean after Cyril's answer. It is a
<br>&gt; multiboot compliant code loaded by grub and it loads the real os k=
ernel. It<br>&gt; is a solution to migrate some os to use grub. It is stran=
ge to me too(why<br>&gt; not just chainloader), but it is used in this way =
in some cases.
<br><br>Ok.<br><br>&gt; Unfortunately I fail to understand a big part of yo=
ur email.&nbsp;&nbsp;Can you<br>&gt;&gt; please describe which project you =
are working on and what you are<br>&gt;&gt; trying to accomplish?&nbsp;&nbs=
p;And please use the terminology we are used to,
<br>&gt;&gt; otherwise it is hard to understand you.<br>&gt;<br>&gt; I am w=
orking on porting solaris to ppc, and the loader is grub. I am sorry<br>&gt=
; for any confusion and it is sometimes hard for me to find the right terms
<br>&gt; (my poor english). I wrote mainly for solaris-ppc port and CCed to=
 grub<br>&gt; mainly for people interested in ppc loader (the first part of=
 the mail).<br><br>Don't worry about your English.&nbsp;&nbsp;For most peop=
le on this list,
<br>including myself, English is not the native language.<br><br>If you rea=
lly have requirements for the new multiboot or problems with<br>GRUB 2, ple=
ase tell us. :-)</div>
<div>&nbsp;</div>
<div>Hum, I do have&nbsp;problems and questions currently. I tried to cross=
-compile the grub2 on a solaris x86 for ppc architecture and cannot make it=
. </div>
<div>It seems that some codes use standard system and libc headers that cau=
se the compilig fail. I clean some of them (such as stdint.h to types.h, al=
loca.h to grub_alloca.h), but I cannot clean&nbsp;the code that is generate=
d by yacc on=20
normal.py, so is grub2 going to clean up those usage? </div>
<div>&nbsp;</div>
<div>On my mahcine(PowerMac G4) that have two&nbsp;IDE disks, the grub ls c=
ommand lists some devices, such as ide@, (hd,0), ... (hd, 5), (ultra0,0), .=
.. (ultra0, 5), (ultra1, 0), (ultra1, 1), ....&nbsp; and I can access the &=
quot;hd&quot; device and fs (they are ext2), but I cannot access the second=
 one, which has a Solaris2 partiton with solaris disklabel, is the ultra1 t=
he second disk in the list output? Is the solaris disk label supported curr=
ently so that I can access via something like (hd1, 0, a)?
</div>
<div>&nbsp;</div>
<div>Thanks very much</div>
<div>Noah<br><br>--<br>Marco<br><br><br><br>_______________________________=
________________<br>Grub-devel mailing list<br><a href=3D"mailto:Grub-devel=
@gnu.org">Grub-devel@gnu.org</a><br><a href=3D"http://lists.gnu.org/mailman=
/listinfo/grub-devel">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>&nbsp;</div></div><=
br>

------=_Part_38297_4808565.1136046741606--


