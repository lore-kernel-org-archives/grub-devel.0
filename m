Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aPEBK-000276-Ty
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2016 13:54:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39610)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aPEBH-00023S-4f
	for grub-devel@gnu.org; Fri, 29 Jan 2016 13:54:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aPEBD-00033K-RE
	for grub-devel@gnu.org; Fri, 29 Jan 2016 13:54:03 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:48435
	helo=homiemail-a91.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aPEBD-00031C-BK
	for grub-devel@gnu.org; Fri, 29 Jan 2016 13:53:59 -0500
Received: from homiemail-a91.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a91.g.dreamhost.com (Postfix) with ESMTP id F1670AE072;
	Fri, 29 Jan 2016 10:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=message-id
	:from:to:in-reply-to:subject:date:content-type:mime-version; s=
	shealevy.com; bh=c0NXTLWgoHTq1YuuKbEJ0RbCc4Q=; b=hPwEVgqOF5fPEJW
	tZMMma7XiIsvtzkTTLHC5hso7RoRPnwVTDMeN5cq4kUeFOgSlcTzm51QstHoDCul
	6Pzsq9uTTr3sxU8qbUctPs9IdOd3Xur9O4rI+F7EyrqdoBXr6eoMdgI1eGejkKy4
	5nlijCfVga9qh6b7lUyisWc9q0Zc=
Received: from localhost (alc-nat.dreamhost.com [66.33.206.8])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: shea@shealevy.com)
	by homiemail-a91.g.dreamhost.com (Postfix) with ESMTPSA id EB5FFAE070; 
	Fri, 29 Jan 2016 10:53:57 -0800 (PST)
Message-Id: <1d602684447bf7f2833720c3ce0f269b741357e9@atmail.dreamhost.com>
From: shea@shealevy.com
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
	"The development of GNU GRUB" <grub-devel@gnu.org>
X-Mailer: Atmail 7.5.3
X-Originating-IP: 73.186.74.217
in-reply-to: <CAEaD8JMFncFu48F4yYA9a77cfya4EwJd1TafdS5mAsexxvq_dw@mail.gmail.com>
Subject: Re: [PATCH v2] Initial support for the android bootimg filesystem.
Date: Fri, 29 Jan 2016 10:53:57 -0800
Content-Type: multipart/alternative;
	boundary="=_244c3c3b43c188ced43dbba96cd17440"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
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
X-List-Received-Date: Fri, 29 Jan 2016 18:54:05 -0000

--=_244c3c3b43c188ced43dbba96cd17440
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The bootimg contains a kernel, optional initrd, optional secondary=0Apay=
load (unused on x86 as far as I know), and kernel command line, as=0Awel=
l as recommended load addresses for the kernel, initrd, secondary=0Apayl=
oad, and kernel tags (also unused on x86 as far as I know).=0A=0AMaking=
 the linux command recognize it would be fine with me, if that=0Ais the=
 preferred approach. Would we want to have the linux command=0Aload the=
 kernel and the initrd load the ramdisk?=0A=0A~Shea=0A=0A----- Original=
 Message -----=0AFrom: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.co=
m>=0ATo:"The development of GNU GRUB" <grub-devel@gnu.org>=0ACc:=0ASent:=
Fri, 29 Jan 2016 17:37:52 +0000=0ASubject:Re: [PATCH v2] Initial support=
 for the android bootimg=0Afilesystem.=0A=0A I actually think that both=
 approaches have pros and cons. Can we=0Asettle on a design before plung=
ing forward?=C2=A0=0AWe should have feature parity between Android image=
 and plain linux.=0AI.a. it should be possible to replace or append init=
rd and command=0Aline. Doing this with a single command is tricky. Does=
 bootimg come=0Awith a command line or is it just a bundle of Linux imag=
e and initrd?=0AHave you considered making linux recognize androidimg an=
d pull linux=0Aout of it? Adding androidimg: alongside newc: syntax to i=
nitrd?=0A=0ALe=C2=A0ven. 29 janv. 2016 15:13,=C2=A0Shea Levy <shea@sheal=
evy.com [1]> a=0A=C3=A9crit=C2=A0:=0AOn 2016-01-29 04:18, Andrei Borzenk=
ov wrote:=0A > On Fri, Jan 29, 2016 at 2:48 AM,=C2=A0 <shea@shealevy.com=
 [2]> wrote:=0A >> Is it important that this go the "dedicated loader" r=
oute? It=0Alooks=0A >> like=0A >> quite a bit of work to abstract out th=
e functionality of the=0A"linux"=0A >> and=0A >> "initrd" commands in a=
 way that enables reuse from other commands.=0A >>=0A >=0A > "It needs w=
ork" is rather weak argument against doing something.=0A >=0A > Actually=
 it is not that much work, at least for initial=0A > implementation. You=
 could use "anonymous" files that are=0Ainstantiated=0A > on the fly (se=
e verify command for example how to do it); that=0Aneeds=0A > minimal ch=
anges to linux/initrd to split out front end part that=0A > opens=0A > f=
iles. All further processing would then be shared.=0A >=0A=0A OK, will t=
ake this approach.=0A=0A >=0A >>=0A >> The main reason was that it wasn'=
t clear how to easily reuse the=0A >> code in the=0A >> linux module to=
 load the kernel and initrd; a secondary reason is=0Ato=0A >> allow=0A >=
> overriding the kernel command line or whatever provided in the=0A >> b=
ootimg. If=0A >=0A > Dealing with stored command line on grub shell leve=
l is not simpler=0A > due to fun with word splitting and quoting. Workin=
g with it in C=0A > would=0A > be easier. But here again is the question=
 if we can treat Android=0Aas=0A > Linux. E.g. does Android support (or=
 required to support) vga and=0Amem=0A > parameters? If not, this part i=
s obviously redundant.=0A >=0A=0A At least for android-x86 (the part I'm=
 most familiar with), android=0Ais=0A just a normal Linux as far as boot=
loading/command line is concerned.=0A=0A >=0A > Nothing prevents Android=
 command from supporting extra kernel=0A > arguments that override store=
d command line.=0A >=0A >> there is a relatively straightforward path to=
 fix the first one,=0A >> though, I'm=0A >> happy to do that and figure=
 out ways to override later once the=0Aneed=0A >> actually arises, if ev=
er.=0A >>=0A >> ~Shea=0A >>=0A >>=0A >>=0A >> ----- Original Message ---=
--=0A >> From:=0A >> "The development of GNU GRUB" <grub-devel@gnu.org [=
3]>=0A >>=0A >> To:=0A >> "The development of GNU GRUB" <grub-devel@gnu.=
org [4]>=0A >> Cc:=0A >> "Shea Levy" <shea@shealevy.com [5]>=0A >> Sent:=
=0A >> Wed, 27 Jan 2016 10:22:34 +0300=0A >> Subject:=0A >> Re: [PATCH v=
2] Initial support for the android bootimg filesystem.=0A >>=0A >>=0A >>=
 On Tue, Jan 26, 2016 at 10:42 PM, Shea Levy <shea@shealevy.com=0A[6]>=
=0A >> wrote:=0A >>> Currently, the kernel and, if present, the ramdisk=
 are made=0A >>> available as=0A >>> regular files.=0A >>=0A >> ...=0A >=
>> +=0A >>> +struct boot_img_hdr=0A >>> +{=0A >>> + uint8_t magic[BOOT_M=
AGIC_SIZE];=0A >>> +=0A >>> + uint32_t kernel_size;=0A >>> + uint32_t ke=
rnel_addr;=0A >>> +=0A >>> + uint32_t ramdisk_size;=0A >>> + uint32_t ra=
mdisk_addr;=0A >>> +=0A >>> + uint32_t second_size;=0A >>> + uint32_t se=
cond_addr;=0A >>> +=0A >>> + uint32_t tags_addr;=0A >>> + uint32_t page_=
size;=0A >>> + uint32_t unused[2];=0A >>> +=0A >>> + uint8_t name[BOOT_N=
AME_SIZE];=0A >>> +=0A >>> + uint8_t cmdline[BOOT_ARGS_SIZE];=0A >>> +=
=0A >>> + uint32_t id[8];=0A >>> +=0A >>> + uint8_t extra_cmdline[BOOT_E=
XTRA_ARGS_SIZE];=0A >>> +} GRUB_PACKED;=0A >>> +=0A >>=0A >> What is the=
 use case for exposing it as filesystem in the first=0A >> place?=0A >>=
 Dedicated android loader that reads them looks more logical.=0A >>=0A >=
> Should this layout/content ever change in the future it will be=0Anear=
=0A >> to impossible to modify without breaking unknown number of users=
=0A >> relying on it; while simple=0A >>=0A >> android hd1,msdos4=0A >>=
=0A >> can transparently handle any forward and backward compatibility=
=0A >> without impacting existing grub.cfg.=0A >>=0A >> ________________=
_______________________________=0A >> Grub-devel mailing list=0A >> Grub=
-devel@gnu.org [7]=0A >> https://lists.gnu.org/mailman/listinfo/grub-dev=
el [8]=0A >=0A > _______________________________________________=0A > Gr=
ub-devel mailing list=0A > Grub-devel@gnu.org [9]=0A > https://lists.gnu=
.org/mailman/listinfo/grub-devel [10]=0A=0A ____________________________=
___________________=0A Grub-devel mailing list=0AGrub-devel@gnu.org [11]=
=0Ahttps://lists.gnu.org/mailman/listinfo/grub-devel [12]=0A =0A=0ALinks=
:=0A------=0A[1] mailto:shea@shealevy.com=0A[2] mailto:shea@shealevy.com=
=0A[3] mailto:grub-devel@gnu.org=0A[4] mailto:grub-devel@gnu.org=0A[5] m=
ailto:shea@shealevy.com=0A[6] mailto:shea@shealevy.com=0A[7] mailto:Grub=
-devel@gnu.org=0A[8] https://lists.gnu.org/mailman/listinfo/grub-devel=
=0A[9] mailto:Grub-devel@gnu.org=0A[10] https://lists.gnu.org/mailman/li=
stinfo/grub-devel=0A[11] mailto:Grub-devel@gnu.org=0A[12] https://lists.=
gnu.org/mailman/listinfo/grub-devel=0A

--=_244c3c3b43c188ced43dbba96cd17440
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><body style=3D"font-family: Helvetica,Arial,sans-serif; font-size:=
 12px;">The bootimg contains a kernel, optional initrd, optional seconda=
ry payload (unused on x86 as far as I know), and kernel command line, as=
 well as recommended load addresses for the kernel, initrd, secondary pa=
yload, and kernel tags (also unused on x86 as far as I know).<div><br></=
div><div>Making the linux command recognize it would be fine with me, if=
 that is the preferred approach. Would we want to have the linux command=
 load the kernel and the initrd load the ramdisk?</div><div><br></div><d=
iv>~Shea<br><br><blockquote><br>----- Original Message -----<br><div id=
=3D"origionalMessageFromField" style=3D"width:100%;background:rgb(228,22=
8,228);"><div style=3D"font-weight:bold;">From:</div> "Vladimir 'phcoder=
' Serbinenko" &lt;phcoder@gmail.com&gt;</div><br><div id=3D"origionalMes=
sageToField" style=3D"font-weight:bold;">To:</div>"The development of GN=
U GRUB" &lt;grub-devel@gnu.org&gt;<br><div id=3D"origionalMessageSentFie=
ld" style=3D"font-weight:bold;">Cc:</div><br><div style=3D"font-weight:b=
old;">Sent:</div>Fri, 29 Jan 2016 17:37:52 +0000<br><div id=3D"origional=
MessageSubjectField" style=3D"font-weight:bold;">Subject:</div>Re: [PATC=
H v2] Initial support for the android bootimg filesystem.<br><br><br>=0A=
I actually think that both approaches have pros and cons. Can we settle=
 on a design before plunging forward?=C2=A0<div>We should have feature p=
arity between Android image and plain linux. I.a. it should be possible=
 to replace or append initrd and command line. Doing this with a single=
 command is tricky. Does bootimg come with a command line or is it just=
 a bundle of Linux image and initrd? Have you considered making linux re=
cognize androidimg and pull linux out of it? Adding androidimg: alongsid=
e newc: syntax to initrd?<br><br><div class=3D"gmail_quote"><div dir=3D"=
ltr">Le=C2=A0ven. 29 janv. 2016 15:13,=C2=A0Shea Levy &lt;<a href=3D"mai=
lto:shea@shealevy.com">shea@shealevy.com</a>&gt; a =C3=A9crit=C2=A0:<br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex;">On 2016-01-29 04:18, Andrei Bor=
zenkov wrote:<br>=0A&gt; On Fri, Jan 29, 2016 at 2:48 AM,=C2=A0 &lt;<a h=
ref=3D"mailto:shea@shealevy.com">shea@shealevy.com</a>&gt; wrote:<br>=0A=
&gt;&gt; Is it important that this go the "dedicated loader" route? It l=
ooks<br>=0A&gt;&gt; like<br>=0A&gt;&gt; quite a bit of work to abstract=
 out the functionality of the "linux"<br>=0A&gt;&gt; and<br>=0A&gt;&gt;=
 "initrd" commands in a way that enables reuse from other commands.<br>=
=0A&gt;&gt;<br>=0A&gt;<br>=0A&gt; "It needs work" is rather weak argumen=
t against doing something.<br>=0A&gt;<br>=0A&gt; Actually it is not that=
 much work, at least for initial<br>=0A&gt; implementation. You could us=
e "anonymous" files that are instantiated<br>=0A&gt; on the fly (see ver=
ify command for example how to do it); that needs<br>=0A&gt; minimal cha=
nges to linux/initrd to split out front end part that<br>=0A&gt; opens<b=
r>=0A&gt; files. All further processing would then be shared.<br>=0A&gt;=
<br><br>=0AOK, will take this approach.<br><br>=0A&gt;<br>=0A&gt;&gt;<br=
>=0A&gt;&gt; The main reason was that it wasn't clear how to easily reus=
e the<br>=0A&gt;&gt; code in the<br>=0A&gt;&gt; linux module to load the=
 kernel and initrd; a secondary reason is to<br>=0A&gt;&gt; allow<br>=0A=
&gt;&gt; overriding the kernel command line or whatever provided in the<=
br>=0A&gt;&gt; bootimg. If<br>=0A&gt;<br>=0A&gt; Dealing with stored com=
mand line on grub shell level is not simpler<br>=0A&gt; due to fun with=
 word splitting and quoting. Working with it in C<br>=0A&gt; would<br>=
=0A&gt; be easier. But here again is the question if we can treat Androi=
d as<br>=0A&gt; Linux. E.g. does Android support (or required to support=
) vga and mem<br>=0A&gt; parameters? If not, this part is obviously redu=
ndant.<br>=0A&gt;<br><br>=0AAt least for android-x86 (the part I'm most=
 familiar with), android is<br>=0Ajust a normal Linux as far as bootload=
ing/command line is concerned.<br><br>=0A&gt;<br>=0A&gt; Nothing prevent=
s Android command from supporting extra kernel<br>=0A&gt; arguments that=
 override stored command line.<br>=0A&gt;<br>=0A&gt;&gt; there is a rela=
tively straightforward path to fix the first one,<br>=0A&gt;&gt; though,=
 I'm<br>=0A&gt;&gt; happy to do that and figure out ways to override lat=
er once the need<br>=0A&gt;&gt; actually arises, if ever.<br>=0A&gt;&gt;=
<br>=0A&gt;&gt; ~Shea<br>=0A&gt;&gt;<br>=0A&gt;&gt;<br>=0A&gt;&gt;<br>=
=0A&gt;&gt; ----- Original Message -----<br>=0A&gt;&gt; From:<br>=0A&gt;=
&gt; "The development of GNU GRUB" &lt;<a href=3D"mailto:grub-devel@gnu.=
org">grub-devel@gnu.org</a>&gt;<br>=0A&gt;&gt;<br>=0A&gt;&gt; To:<br>=0A=
&gt;&gt; "The development of GNU GRUB" &lt;<a href=3D"mailto:grub-devel@=
gnu.org">grub-devel@gnu.org</a>&gt;<br>=0A&gt;&gt; Cc:<br>=0A&gt;&gt; "S=
hea Levy" &lt;<a href=3D"mailto:shea@shealevy.com">shea@shealevy.com</a>=
&gt;<br>=0A&gt;&gt; Sent:<br>=0A&gt;&gt; Wed, 27 Jan 2016 10:22:34 +0300=
<br>=0A&gt;&gt; Subject:<br>=0A&gt;&gt; Re: [PATCH v2] Initial support f=
or the android bootimg filesystem.<br>=0A&gt;&gt;<br>=0A&gt;&gt;<br>=0A&=
gt;&gt; On Tue, Jan 26, 2016 at 10:42 PM, Shea Levy &lt;<a href=3D"mailt=
o:shea@shealevy.com">shea@shealevy.com</a>&gt;<br>=0A&gt;&gt; wrote:<br>=
=0A&gt;&gt;&gt; Currently, the kernel and, if present, the ramdisk are m=
ade<br>=0A&gt;&gt;&gt; available as<br>=0A&gt;&gt;&gt; regular files.<br=
>=0A&gt;&gt;<br>=0A&gt;&gt; ...<br>=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt;=
 +struct boot_img_hdr<br>=0A&gt;&gt;&gt; +{<br>=0A&gt;&gt;&gt; + uint8_t=
 magic[BOOT_MAGIC_SIZE];<br>=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint3=
2_t kernel_size;<br>=0A&gt;&gt;&gt; + uint32_t kernel_addr;<br>=0A&gt;&g=
t;&gt; +<br>=0A&gt;&gt;&gt; + uint32_t ramdisk_size;<br>=0A&gt;&gt;&gt;=
 + uint32_t ramdisk_addr;<br>=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint=
32_t second_size;<br>=0A&gt;&gt;&gt; + uint32_t second_addr;<br>=0A&gt;&=
gt;&gt; +<br>=0A&gt;&gt;&gt; + uint32_t tags_addr;<br>=0A&gt;&gt;&gt; +=
 uint32_t page_size;<br>=0A&gt;&gt;&gt; + uint32_t unused[2];<br>=0A&gt;=
&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint8_t name[BOOT_NAME_SIZE];<br>=0A&gt;=
&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint8_t cmdline[BOOT_ARGS_SIZE];<br>=0A&=
gt;&gt;&gt; +<br>=0A&gt;&gt;&gt; + uint32_t id[8];<br>=0A&gt;&gt;&gt; +<=
br>=0A&gt;&gt;&gt; + uint8_t extra_cmdline[BOOT_EXTRA_ARGS_SIZE];<br>=0A=
&gt;&gt;&gt; +} GRUB_PACKED;<br>=0A&gt;&gt;&gt; +<br>=0A&gt;&gt;<br>=0A&=
gt;&gt; What is the use case for exposing it as filesystem in the first<=
br>=0A&gt;&gt; place?<br>=0A&gt;&gt; Dedicated android loader that reads=
 them looks more logical.<br>=0A&gt;&gt;<br>=0A&gt;&gt; Should this layo=
ut/content ever change in the future it will be near<br>=0A&gt;&gt; to i=
mpossible to modify without breaking unknown number of users<br>=0A&gt;&=
gt; relying on it; while simple<br>=0A&gt;&gt;<br>=0A&gt;&gt; android hd=
1,msdos4<br>=0A&gt;&gt;<br>=0A&gt;&gt; can transparently handle any forw=
ard and backward compatibility<br>=0A&gt;&gt; without impacting existing=
 grub.cfg.<br>=0A&gt;&gt;<br>=0A&gt;&gt; _______________________________=
________________<br>=0A&gt;&gt; Grub-devel mailing list<br>=0A&gt;&gt; <=
a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>=0A&gt;&g=
t; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https:/=
/lists.gnu.org/mailman/listinfo/grub-devel</a><br>=0A&gt;<br>=0A&gt; ___=
____________________________________________<br>=0A&gt; Grub-devel maili=
ng list<br>=0A&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.=
org</a><br>=0A&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/gru=
b-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br><br><b=
r>=0A_______________________________________________<br>=0AGrub-devel ma=
iling list<br><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</=
a><br><a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">http=
s://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote></div>=
</div>=0A=0A</blockquote></div></body></html>

--=_244c3c3b43c188ced43dbba96cd17440--


