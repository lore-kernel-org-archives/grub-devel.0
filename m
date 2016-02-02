Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aQhc0-0005d0-BG
	for mharc-grub-devel@gnu.org; Tue, 02 Feb 2016 15:31:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44991)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aQhbx-0005ct-Cd
	for grub-devel@gnu.org; Tue, 02 Feb 2016 15:31:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aQhbt-0006eL-8a
	for grub-devel@gnu.org; Tue, 02 Feb 2016 15:31:41 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:50711
	helo=homiemail-a79.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aQhbs-0006cz-RW
	for grub-devel@gnu.org; Tue, 02 Feb 2016 15:31:37 -0500
Received: from homiemail-a79.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a79.g.dreamhost.com (Postfix) with ESMTP id E27FA7D406F;
	Tue,  2 Feb 2016 12:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=message-id
	:from:to:in-reply-to:subject:date:content-type:mime-version; s=
	shealevy.com; bh=r4EWr3FZNjk3wT5xlEvp6oEljtw=; b=F0a5CtEKBGFvMyf
	F4rGWlzMu3mU3OlO9F/2EH4ECXSNfkAD2hF37U33UWTHB/dd8CQjWOvYJyCSmvY7
	QzIPwAe1vo0DGogiXLK3qekNevFxyw2PBxE1kRqhW3fyOjeVnCppL4dal08/Hr7Y
	nNdmMYQeo90nwpKWsf6Dvk436WJ0=
Received: from localhost (alc-nat.dreamhost.com [66.33.206.8])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: shea@shealevy.com)
	by homiemail-a79.g.dreamhost.com (Postfix) with ESMTPSA id CF4BF7D406E; 
	Tue,  2 Feb 2016 12:31:32 -0800 (PST)
Message-Id: <4ba9efc70820aba0d5c631b27a8c9077cf799d62@atmail.dreamhost.com>
From: shea@shealevy.com
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
	"The development of GNU GRUB" <grub-devel@gnu.org>
X-Mailer: Atmail 7.5.3
X-Originating-IP: 73.186.74.217
in-reply-to: <1d602684447bf7f2833720c3ce0f269b741357e9@atmail.dreamhost.com>
Subject: Re: [PATCH v2] Initial support for the android bootimg filesystem.
Date: Tue, 02 Feb 2016 12:31:32 -0800
Content-Type: multipart/alternative;
	boundary="=_fecdb10cbd7f7eb203586c837529460a"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 208.113.200.129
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
X-List-Received-Date: Tue, 02 Feb 2016 20:31:43 -0000

--=_fecdb10cbd7f7eb203586c837529460a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Any advice on how to move forward with this patch?=0A=0AThanks,=0AShea=
=0A=0A----- Original Message -----=0AFrom: shea@shealevy.com=0ATo:"Vladi=
mir 'phcoder' Serbinenko" <phcoder@gmail.com>, "The=0Adevelopment of GNU=
 GRUB" <grub-devel@gnu.org>=0ACc:=0ASent:Fri, 29 Jan 2016 10:53:57 -0800=
=0ASubject:Re: [PATCH v2] Initial support for the android bootimg=0Afile=
system.=0A=0A The bootimg contains a kernel, optional initrd, optional s=
econdary=0Apayload (unused on x86 as far as I know), and kernel command=
 line, as=0Awell as recommended load addresses for the kernel, initrd, s=
econdary=0Apayload, and kernel tags (also unused on x86 as far as I know=
).=0A=0AMaking the linux command recognize it would be fine with me, if=
 that=0Ais the preferred approach. Would we want to have the linux comma=
nd=0Aload the kernel and the initrd load the ramdisk?=0A=0A~Shea=0A=0A--=
--- Original Message -----=0AFrom: "Vladimir 'phcoder' Serbinenko" <phco=
der@gmail.com>=0ATo:"The development of GNU GRUB" <grub-devel@gnu.org>=
=0ACc:=0ASent:Fri, 29 Jan 2016 17:37:52 +0000=0ASubject:Re: [PATCH v2] I=
nitial support for the android bootimg=0Afilesystem.=0A=0A I actually th=
ink that both approaches have pros and cons. Can we=0Asettle on a design=
 before plunging forward?=C2=A0=0AWe should have feature parity between=
 Android image and plain linux.=0AI.a. it should be possible to replace=
 or append initrd and command=0Aline. Doing this with a single command i=
s tricky. Does bootimg come=0Awith a command line or is it just a bundle=
 of Linux image and initrd?=0AHave you considered making linux recognize=
 androidimg and pull linux=0Aout of it? Adding androidimg: alongside new=
c: syntax to initrd?=0A=0ALe=C2=A0ven. 29 janv. 2016 15:13,=C2=A0Shea Le=
vy <shea@shealevy.com [1]> a=0A=C3=A9crit=C2=A0:=0AOn 2016-01-29 04:18,=
 Andrei Borzenkov wrote:=0A > On Fri, Jan 29, 2016 at 2:48 AM,=C2=A0 <sh=
ea@shealevy.com [2]> wrote:=0A >> Is it important that this go the "dedi=
cated loader" route? It=0Alooks=0A >> like=0A >> quite a bit of work to=
 abstract out the functionality of the=0A"linux"=0A >> and=0A >> "initrd=
" commands in a way that enables reuse from other commands.=0A >>=0A >=
=0A > "It needs work" is rather weak argument against doing something.=
=0A >=0A > Actually it is not that much work, at least for initial=0A >=
 implementation. You could use "anonymous" files that are=0Ainstantiated=
=0A > on the fly (see verify command for example how to do it); that=0An=
eeds=0A > minimal changes to linux/initrd to split out front end part th=
at=0A > opens=0A > files. All further processing would then be shared.=
=0A >=0A=0A OK, will take this approach.=0A=0A >=0A >>=0A >> The main re=
ason was that it wasn't clear how to easily reuse the=0A >> code in the=
=0A >> linux module to load the kernel and initrd; a secondary reason is=
=0Ato=0A >> allow=0A >> overriding the kernel command line or whatever p=
rovided in the=0A >> bootimg. If=0A >=0A > Dealing with stored command l=
ine on grub shell level is not simpler=0A > due to fun with word splitti=
ng and quoting. Working with it in C=0A > would=0A > be easier. But here=
 again is the question if we can treat Android=0Aas=0A > Linux. E.g. doe=
s Android support (or required to support) vga and=0Amem=0A > parameters=
? If not, this part is obviously redundant.=0A >=0A=0A At least for andr=
oid-x86 (the part I'm most familiar with), android=0Ais=0A just a normal=
 Linux as far as bootloading/command line is concerned.=0A=0A >=0A > Not=
hing prevents Android command from supporting extra kernel=0A > argument=
s that override stored command line.=0A >=0A >> there is a relatively st=
raightforward path to fix the first one,=0A >> though, I'm=0A >> happy t=
o do that and figure out ways to override later once the=0Aneed=0A >> ac=
tually arises, if ever.=0A >>=0A >> ~Shea=0A >>=0A >>=0A >>=0A >> -----=
 Original Message -----=0A >> From:=0A >> "The development of GNU GRUB"=
 <grub-devel@gnu.org [3]>=0A >>=0A >> To:=0A >> "The development of GNU=
 GRUB" <grub-devel@gnu.org [4]>=0A >> Cc:=0A >> "Shea Levy" <shea@sheale=
vy.com [5]>=0A >> Sent:=0A >> Wed, 27 Jan 2016 10:22:34 +0300=0A >> Subj=
ect:=0A >> Re: [PATCH v2] Initial support for the android bootimg filesy=
stem.=0A >>=0A >>=0A >> On Tue, Jan 26, 2016 at 10:42 PM, Shea Levy <she=
a@shealevy.com=0A[6]>=0A >> wrote:=0A >>> Currently, the kernel and, if=
 present, the ramdisk are made=0A >>> available as=0A >>> regular files.=
=0A >>=0A >> ...=0A >>> +=0A >>> +struct boot_img_hdr=0A >>> +{=0A >>> +=
 uint8_t magic[BOOT_MAGIC_SIZE];=0A >>> +=0A >>> + uint32_t kernel_size;=
=0A >>> + uint32_t kernel_addr;=0A >>> +=0A >>> + uint32_t ramdisk_size;=
=0A >>> + uint32_t ramdisk_addr;=0A >>> +=0A >>> + uint32_t second_size;=
=0A >>> + uint32_t second_addr;=0A >>> +=0A >>> + uint32_t tags_addr;=0A=
 >>> + uint32_t page_size;=0A >>> + uint32_t unused[2];=0A >>> +=0A >>>=
 + uint8_t name[BOOT_NAME_SIZE];=0A >>> +=0A >>> + uint8_t cmdline[BOOT_=
ARGS_SIZE];=0A >>> +=0A >>> + uint32_t id[8];=0A >>> +=0A >>> + uint8_t=
 extra_cmdline[BOOT_EXTRA_ARGS_SIZE];=0A >>> +} GRUB_PACKED;=0A >>> +=0A=
 >>=0A >> What is the use case for exposing it as filesystem in the firs=
t=0A >> place?=0A >> Dedicated android loader that reads them looks more=
 logical.=0A >>=0A >> Should this layout/content ever change in the futu=
re it will be=0Anear=0A >> to impossible to modify without breaking unkn=
own number of users=0A >> relying on it; while simple=0A >>=0A >> androi=
d hd1,msdos4=0A >>=0A >> can transparently handle any forward and backwa=
rd compatibility=0A >> without impacting existing grub.cfg.=0A >>=0A >>=
 _______________________________________________=0A >> Grub-devel mailin=
g list=0A >> Grub-devel@gnu.org [7]=0A >> https://lists.gnu.org/mailman/=
listinfo/grub-devel [8]=0A >=0A > ______________________________________=
_________=0A > Grub-devel mailing list=0A > Grub-devel@gnu.org [9]=0A >=
 https://lists.gnu.org/mailman/listinfo/grub-devel [10]=0A=0A __________=
_____________________________________=0A Grub-devel mailing list=0AGrub-=
devel@gnu.org [11]=0Ahttps://lists.gnu.org/mailman/listinfo/grub-devel [=
12]=0A =0A=0ALinks:=0A------=0A[1] mailto:shea@shealevy.com=0A[2] mailto=
:shea@shealevy.com=0A[3] mailto:grub-devel@gnu.org=0A[4] mailto:grub-dev=
el@gnu.org=0A[5] mailto:shea@shealevy.com=0A[6] mailto:shea@shealevy.com=
=0A[7] mailto:Grub-devel@gnu.org=0A[8] https://lists.gnu.org/mailman/lis=
tinfo/grub-devel=0A[9] mailto:Grub-devel@gnu.org=0A[10] https://lists.gn=
u.org/mailman/listinfo/grub-devel=0A[11] mailto:Grub-devel@gnu.org=0A[12=
] https://lists.gnu.org/mailman/listinfo/grub-devel=0A

--=_fecdb10cbd7f7eb203586c837529460a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><body style=3D"font-family: Helvetica,Arial,sans-serif; font-size:=
 12px;">Any advice on how to move forward with this patch?<div><br></div=
><div>Thanks,<br>Shea<br><blockquote><br>----- Original Message -----<br=
><div id=3D"origionalMessageFromField" style=3D"width:100%;background:rg=
b(228,228,228);"><div style=3D"font-weight:bold;">From:</div> shea@sheal=
evy.com</div><br><div id=3D"origionalMessageToField" style=3D"font-weigh=
t:bold;">To:</div>"Vladimir 'phcoder' Serbinenko" &lt;phcoder@gmail.com&=
gt;, "The development of GNU GRUB" &lt;grub-devel@gnu.org&gt;<br><div id=
=3D"origionalMessageSentField" style=3D"font-weight:bold;">Cc:</div><br>=
<div style=3D"font-weight:bold;">Sent:</div>Fri, 29 Jan 2016 10:53:57 -0=
800<br><div id=3D"origionalMessageSubjectField" style=3D"font-weight:bol=
d;">Subject:</div>Re: [PATCH v2] Initial support for the android bootimg=
 filesystem.<br><br><br>=0AThe bootimg contains a kernel, optional initr=
d, optional secondary payload (unused on x86 as far as I know), and kern=
el command line, as well as recommended load addresses for the kernel, i=
nitrd, secondary payload, and kernel tags (also unused on x86 as far as=
 I know).<div><br></div><div>Making the linux command recognize it would=
 be fine with me, if that is the preferred approach. Would we want to ha=
ve the linux command load the kernel and the initrd load the ramdisk?</d=
iv><div><br></div><div>~Shea<br><br><blockquote><br>----- Original Messa=
ge -----<br><div style=3D"width:100%;background:rgb(228,228,228);"><div=
 style=3D"font-weight:bold;">From:</div> "Vladimir 'phcoder' Serbinenko"=
 &lt;phcoder@gmail.com&gt;</div><br><div style=3D"font-weight:bold;">To:=
</div>"The development of GNU GRUB" &lt;grub-devel@gnu.org&gt;<br><div s=
tyle=3D"font-weight:bold;">Cc:</div><br><div style=3D"font-weight:bold;"=
>Sent:</div>Fri, 29 Jan 2016 17:37:52 +0000<br><div style=3D"font-weight=
:bold;">Subject:</div>Re: [PATCH v2] Initial support for the android boo=
timg filesystem.<br><br><br>=0AI actually think that both approaches hav=
e pros and cons. Can we settle on a design before plunging forward?=C2=
=A0<div>We should have feature parity between Android image and plain li=
nux. I.a. it should be possible to replace or append initrd and command=
 line. Doing this with a single command is tricky. Does bootimg come wit=
h a command line or is it just a bundle of Linux image and initrd? Have=
 you considered making linux recognize androidimg and pull linux out of=
 it? Adding androidimg: alongside newc: syntax to initrd?<br><br><div cl=
ass=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0ven. 29 janv. 2016 15:13,=
=C2=A0Shea Levy &lt;<a href=3D"mailto:shea@shealevy.com">shea@shealevy.c=
om</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
;">On 2016-01-29 04:18, Andrei Borzenkov wrote:<br>=0A&gt; On Fri, Jan 2=
9, 2016 at 2:48 AM,=C2=A0 &lt;<a href=3D"mailto:shea@shealevy.com">shea@=
shealevy.com</a>&gt; wrote:<br>=0A&gt;&gt; Is it important that this go=
 the "dedicated loader" route? It looks<br>=0A&gt;&gt; like<br>=0A&gt;&g=
t; quite a bit of work to abstract out the functionality of the "linux"<=
br>=0A&gt;&gt; and<br>=0A&gt;&gt; "initrd" commands in a way that enable=
s reuse from other commands.<br>=0A&gt;&gt;<br>=0A&gt;<br>=0A&gt; "It ne=
eds work" is rather weak argument against doing something.<br>=0A&gt;<br=
>=0A&gt; Actually it is not that much work, at least for initial<br>=0A&=
gt; implementation. You could use "anonymous" files that are instantiate=
d<br>=0A&gt; on the fly (see verify command for example how to do it); t=
hat needs<br>=0A&gt; minimal changes to linux/initrd to split out front=
 end part that<br>=0A&gt; opens<br>=0A&gt; files. All further processing=
 would then be shared.<br>=0A&gt;<br><br>=0AOK, will take this approach.=
<br><br>=0A&gt;<br>=0A&gt;&gt;<br>=0A&gt;&gt; The main reason was that i=
t wasn't clear how to easily reuse the<br>=0A&gt;&gt; code in the<br>=0A=
&gt;&gt; linux module to load the kernel and initrd; a secondary reason=
 is to<br>=0A&gt;&gt; allow<br>=0A&gt;&gt; overriding the kernel command=
 line or whatever provided in the<br>=0A&gt;&gt; bootimg. If<br>=0A&gt;<=
br>=0A&gt; Dealing with stored command line on grub shell level is not s=
impler<br>=0A&gt; due to fun with word splitting and quoting. Working wi=
th it in C<br>=0A&gt; would<br>=0A&gt; be easier. But here again is the=
 question if we can treat Android as<br>=0A&gt; Linux. E.g. does Android=
 support (or required to support) vga and mem<br>=0A&gt; parameters? If=
 not, this part is obviously redundant.<br>=0A&gt;<br><br>=0AAt least fo=
r android-x86 (the part I'm most familiar with), android is<br>=0Ajust a=
 normal Linux as far as bootloading/command line is concerned.<br><br>=
=0A&gt;<br>=0A&gt; Nothing prevents Android command from supporting extr=
a kernel<br>=0A&gt; arguments that override stored command line.<br>=0A&=
gt;<br>=0A&gt;&gt; there is a relatively straightforward path to fix the=
 first one,<br>=0A&gt;&gt; though, I'm<br>=0A&gt;&gt; happy to do that a=
nd figure out ways to override later once the need<br>=0A&gt;&gt; actual=
ly arises, if ever.<br>=0A&gt;&gt;<br>=0A&gt;&gt; ~Shea<br>=0A&gt;&gt;<b=
r>=0A&gt;&gt;<br>=0A&gt;&gt;<br>=0A&gt;&gt; ----- Original Message -----=
<br>=0A&gt;&gt; From:<br>=0A&gt;&gt; "The development of GNU GRUB" &lt;<=
a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt;<br>=0A&g=
t;&gt;<br>=0A&gt;&gt; To:<br>=0A&gt;&gt; "The development of GNU GRUB" &=
lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt;<br>=
=0A&gt;&gt; Cc:<br>=0A&gt;&gt; "Shea Levy" &lt;<a href=3D"mailto:shea@sh=
ealevy.com">shea@shealevy.com</a>&gt;<br>=0A&gt;&gt; Sent:<br>=0A&gt;&gt=
; Wed, 27 Jan 2016 10:22:34 +0300<br>=0A&gt;&gt; Subject:<br>=0A&gt;&gt;=
 Re: [PATCH v2] Initial support for the android bootimg filesystem.<br>=
=0A&gt;&gt;<br>=0A&gt;&gt;<br>=0A&gt;&gt; On Tue, Jan 26, 2016 at 10:42=
 PM, Shea Levy &lt;<a href=3D"mailto:shea@shealevy.com">shea@shealevy.co=
m</a>&gt;<br>=0A&gt;&gt; wrote:<br>=0A&gt;&gt;&gt; Currently, the kernel=
 and, if present, the ramdisk are made<br>=0A&gt;&gt;&gt; available as<b=
r>=0A&gt;&gt;&gt; regular files.<br>=0A&gt;&gt;<br>=0A&gt;&gt; ...<br>=
=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt; +struct boot_img_hdr<br>=0A&gt;&gt;=
&gt; +{<br>=0A&gt;&gt;&gt; + uint8_t magic[BOOT_MAGIC_SIZE];<br>=0A&gt;&=
gt;&gt; +<br>=0A&gt;&gt;&gt; + uint32_t kernel_size;<br>=0A&gt;&gt;&gt;=
 + uint32_t kernel_addr;<br>=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint3=
2_t ramdisk_size;<br>=0A&gt;&gt;&gt; + uint32_t ramdisk_addr;<br>=0A&gt;=
&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint32_t second_size;<br>=0A&gt;&gt;&gt;=
 + uint32_t second_addr;<br>=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint3=
2_t tags_addr;<br>=0A&gt;&gt;&gt; + uint32_t page_size;<br>=0A&gt;&gt;&g=
t; + uint32_t unused[2];<br>=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint8=
_t name[BOOT_NAME_SIZE];<br>=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint8=
_t cmdline[BOOT_ARGS_SIZE];<br>=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt; + ui=
nt32_t id[8];<br>=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint8_t extra_cm=
dline[BOOT_EXTRA_ARGS_SIZE];<br>=0A&gt;&gt;&gt; +} GRUB_PACKED;<br>=0A&g=
t;&gt;&gt; +<br>=0A&gt;&gt;<br>=0A&gt;&gt; What is the use case for expo=
sing it as filesystem in the first<br>=0A&gt;&gt; place?<br>=0A&gt;&gt;=
 Dedicated android loader that reads them looks more logical.<br>=0A&gt;=
&gt;<br>=0A&gt;&gt; Should this layout/content ever change in the future=
 it will be near<br>=0A&gt;&gt; to impossible to modify without breaking=
 unknown number of users<br>=0A&gt;&gt; relying on it; while simple<br>=
=0A&gt;&gt;<br>=0A&gt;&gt; android hd1,msdos4<br>=0A&gt;&gt;<br>=0A&gt;&=
gt; can transparently handle any forward and backward compatibility<br>=
=0A&gt;&gt; without impacting existing grub.cfg.<br>=0A&gt;&gt;<br>=0A&g=
t;&gt; _______________________________________________<br>=0A&gt;&gt; Gr=
ub-devel mailing list<br>=0A&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.or=
g">Grub-devel@gnu.org</a><br>=0A&gt;&gt; <a href=3D"https://lists.gnu.or=
g/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>=0A&gt;<br>=0A&gt; _____________________________________=
__________<br>=0A&gt; Grub-devel mailing list<br>=0A&gt; <a href=3D"mail=
to:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>=0A&gt; <a href=3D"http=
s://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mai=
lman/listinfo/grub-devel</a><br><br><br>=0A_____________________________=
__________________<br>=0AGrub-devel mailing list<br><a href=3D"mailto:Gr=
ub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href=3D"https://lists.gnu=
.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo=
/grub-devel</a><br></blockquote></div></div>=0A=0A</blockquote></div></b=
lockquote></div></body></html>

--=_fecdb10cbd7f7eb203586c837529460a--


