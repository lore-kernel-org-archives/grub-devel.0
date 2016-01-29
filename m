Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aPCzr-0004zG-DI
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2016 12:38:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47596)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aPCzm-0004rp-3r
	for grub-devel@gnu.org; Fri, 29 Jan 2016 12:38:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aPCzk-0006Ze-8h
	for grub-devel@gnu.org; Fri, 29 Jan 2016 12:38:06 -0500
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:36796)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aPCzj-0006YU-Tm
	for grub-devel@gnu.org; Fri, 29 Jan 2016 12:38:04 -0500
Received: by mail-wm0-x22d.google.com with SMTP id p63so78474712wmp.1
	for <grub-devel@gnu.org>; Fri, 29 Jan 2016 09:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-type; bh=gz57FsbWxA8bbCAmF9yMq4JJU0V5avKWyKkuUUb+l7g=;
	b=vWpa8dVtxmud/OWoK0RmMvPn1NRJPnbbm3XPrrH7/ECVa4JBpW3rhQIESTLzF/m3In
	XG8AUc2DWTI80I9m0GGffJ+jKnw1nmpshV5d16PQQoM6Dw9x9ognMbMnveRDrNKTVbPt
	PLRJGEk9Owb1iL6HuTEhkxj1el5OtnwSJM6VdA63XkWv/XnabdRptJyXYIUVbMb3Fs9f
	jHYJcBOBGnlU0EHKed17YAhKoUCKjRNahq2EAIEzrmpgFRbz6z01CX7sZn0Uy8wIyrdp
	qdEreNoVmgJG47bOQWYx3H1XHRc3mJ/8lhddeYIjn3pG3RpDWEa7d97ThaVOkZUzR2Ly
	j2gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:content-type;
	bh=gz57FsbWxA8bbCAmF9yMq4JJU0V5avKWyKkuUUb+l7g=;
	b=KfJxEHJ0B9qz33YDOygMSuo8sQUTnWI6SCwAiwdBuo4ZgR86/kTdR+RGy+wD90YGk8
	KLd6ZynXYyTkh38TnoxfxnBkcx33nBpzwfnhBozAozxPgP6C76neu6eXA2KNrSvPZWV/
	/xOgOJXgiIiBnsNFFXwUNxZCKbCpr02l13d6bCbEuhS73CmHmW6XTOsKCZaL1TjiOCl3
	qnYo/0aKVxSyO69SnrlxHGc3vQNwE7QMWB+WhqMINR1mgflDe77zO1Bwu30MMu/SVWt8
	U11J3gcuhCT02sE0eMjm716xHEZB3c+Kks0ufIZSaIagmvtvrhXZWZ8titYrzCoRQ6RZ
	WmhQ==
X-Gm-Message-State: AG10YOSv/PaLFvi6K+1/NbSdxzzffr+I1SSwHAqd/KHmYK7WEyqGiwmEecIAY9dKhiE8qRP1PNA0gendXhhgUg==
X-Received: by 10.28.0.132 with SMTP id 126mr10992548wma.67.1454089082975;
	Fri, 29 Jan 2016 09:38:02 -0800 (PST)
MIME-Version: 1.0
References: <1cf383303135546a37c29c688f85327142ac55fc@atmail.dreamhost.com>
	<39de9fe252169e0cb83b1216667ea879e555a70c@atmail.dreamhost.com>
	<CAA91j0UzAEvBSdvThzX3PZmCTQjsH98udw3=4hLDr5weN-szfw@mail.gmail.com>
	<4e65ec6c24e6f28976d3458bdfcb9e15@shealevy.com>
In-Reply-To: <4e65ec6c24e6f28976d3458bdfcb9e15@shealevy.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 29 Jan 2016 17:37:52 +0000
Message-ID: <CAEaD8JMFncFu48F4yYA9a77cfya4EwJd1TafdS5mAsexxvq_dw@mail.gmail.com>
Subject: Re: [PATCH v2] Initial support for the android bootimg filesystem.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113c808c4345ae052a7c7fab
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22d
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
X-List-Received-Date: Fri, 29 Jan 2016 17:38:08 -0000

--001a113c808c4345ae052a7c7fab
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I actually think that both approaches have pros and cons. Can we settle on
a design before plunging forward?
We should have feature parity between Android image and plain linux. I.a.
it should be possible to replace or append initrd and command line. Doing
this with a single command is tricky. Does bootimg come with a command line
or is it just a bundle of Linux image and initrd? Have you considered
making linux recognize androidimg and pull linux out of it? Adding
androidimg: alongside newc: syntax to initrd?

Le ven. 29 janv. 2016 15:13, Shea Levy <shea@shealevy.com> a =C3=A9crit :

> On 2016-01-29 04:18, Andrei Borzenkov wrote:
> > On Fri, Jan 29, 2016 at 2:48 AM,  <shea@shealevy.com> wrote:
> >> Is it important that this go the "dedicated loader" route? It looks
> >> like
> >> quite a bit of work to abstract out the functionality of the "linux"
> >> and
> >> "initrd" commands in a way that enables reuse from other commands.
> >>
> >
> > "It needs work" is rather weak argument against doing something.
> >
> > Actually it is not that much work, at least for initial
> > implementation. You could use "anonymous" files that are instantiated
> > on the fly (see verify command for example how to do it); that needs
> > minimal changes to linux/initrd to split out front end part that
> > opens
> > files. All further processing would then be shared.
> >
>
> OK, will take this approach.
>
> >
> >>
> >> The main reason was that it wasn't clear how to easily reuse the
> >> code in the
> >> linux module to load the kernel and initrd; a secondary reason is to
> >> allow
> >> overriding the kernel command line or whatever provided in the
> >> bootimg. If
> >
> > Dealing with stored command line on grub shell level is not simpler
> > due to fun with word splitting and quoting. Working with it in C
> > would
> > be easier. But here again is the question if we can treat Android as
> > Linux. E.g. does Android support (or required to support) vga and mem
> > parameters? If not, this part is obviously redundant.
> >
>
> At least for android-x86 (the part I'm most familiar with), android is
> just a normal Linux as far as bootloading/command line is concerned.
>
> >
> > Nothing prevents Android command from supporting extra kernel
> > arguments that override stored command line.
> >
> >> there is a relatively straightforward path to fix the first one,
> >> though, I'm
> >> happy to do that and figure out ways to override later once the need
> >> actually arises, if ever.
> >>
> >> ~Shea
> >>
> >>
> >>
> >> ----- Original Message -----
> >> From:
> >> "The development of GNU GRUB" <grub-devel@gnu.org>
> >>
> >> To:
> >> "The development of GNU GRUB" <grub-devel@gnu.org>
> >> Cc:
> >> "Shea Levy" <shea@shealevy.com>
> >> Sent:
> >> Wed, 27 Jan 2016 10:22:34 +0300
> >> Subject:
> >> Re: [PATCH v2] Initial support for the android bootimg filesystem.
> >>
> >>
> >> On Tue, Jan 26, 2016 at 10:42 PM, Shea Levy <shea@shealevy.com>
> >> wrote:
> >>> Currently, the kernel and, if present, the ramdisk are made
> >>> available as
> >>> regular files.
> >>
> >> ...
> >>> +
> >>> +struct boot_img_hdr
> >>> +{
> >>> + uint8_t magic[BOOT_MAGIC_SIZE];
> >>> +
> >>> + uint32_t kernel_size;
> >>> + uint32_t kernel_addr;
> >>> +
> >>> + uint32_t ramdisk_size;
> >>> + uint32_t ramdisk_addr;
> >>> +
> >>> + uint32_t second_size;
> >>> + uint32_t second_addr;
> >>> +
> >>> + uint32_t tags_addr;
> >>> + uint32_t page_size;
> >>> + uint32_t unused[2];
> >>> +
> >>> + uint8_t name[BOOT_NAME_SIZE];
> >>> +
> >>> + uint8_t cmdline[BOOT_ARGS_SIZE];
> >>> +
> >>> + uint32_t id[8];
> >>> +
> >>> + uint8_t extra_cmdline[BOOT_EXTRA_ARGS_SIZE];
> >>> +} GRUB_PACKED;
> >>> +
> >>
> >> What is the use case for exposing it as filesystem in the first
> >> place?
> >> Dedicated android loader that reads them looks more logical.
> >>
> >> Should this layout/content ever change in the future it will be near
> >> to impossible to modify without breaking unknown number of users
> >> relying on it; while simple
> >>
> >> android hd1,msdos4
> >>
> >> can transparently handle any forward and backward compatibility
> >> without impacting existing grub.cfg.
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113c808c4345ae052a7c7fab
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I actually think that both approaches have pros and cons. Can we settle on =
a design before plunging forward?=C2=A0<div>We should have feature parity b=
etween Android image and plain linux. I.a. it should be possible to replace=
 or append initrd and command line. Doing this with a single command is tri=
cky. Does bootimg come with a command line or is it just a bundle of Linux =
image and initrd? Have you considered making linux recognize androidimg and=
 pull linux out of it? Adding androidimg: alongside newc: syntax to initrd?=
<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0ven. 29 janv. 2=
016 15:13,=C2=A0Shea Levy &lt;<a href=3D"mailto:shea@shealevy.com">shea@she=
alevy.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">On 2016-01-29 04:18, Andrei Borzenkov wrote:<br>
&gt; On Fri, Jan 29, 2016 at 2:48 AM,=C2=A0 &lt;<a href=3D"mailto:shea@shea=
levy.com" target=3D"_blank">shea@shealevy.com</a>&gt; wrote:<br>
&gt;&gt; Is it important that this go the &quot;dedicated loader&quot; rout=
e? It looks<br>
&gt;&gt; like<br>
&gt;&gt; quite a bit of work to abstract out the functionality of the &quot=
;linux&quot;<br>
&gt;&gt; and<br>
&gt;&gt; &quot;initrd&quot; commands in a way that enables reuse from other=
 commands.<br>
&gt;&gt;<br>
&gt;<br>
&gt; &quot;It needs work&quot; is rather weak argument against doing someth=
ing.<br>
&gt;<br>
&gt; Actually it is not that much work, at least for initial<br>
&gt; implementation. You could use &quot;anonymous&quot; files that are ins=
tantiated<br>
&gt; on the fly (see verify command for example how to do it); that needs<b=
r>
&gt; minimal changes to linux/initrd to split out front end part that<br>
&gt; opens<br>
&gt; files. All further processing would then be shared.<br>
&gt;<br>
<br>
OK, will take this approach.<br>
<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt; The main reason was that it wasn&#39;t clear how to easily reuse t=
he<br>
&gt;&gt; code in the<br>
&gt;&gt; linux module to load the kernel and initrd; a secondary reason is =
to<br>
&gt;&gt; allow<br>
&gt;&gt; overriding the kernel command line or whatever provided in the<br>
&gt;&gt; bootimg. If<br>
&gt;<br>
&gt; Dealing with stored command line on grub shell level is not simpler<br=
>
&gt; due to fun with word splitting and quoting. Working with it in C<br>
&gt; would<br>
&gt; be easier. But here again is the question if we can treat Android as<b=
r>
&gt; Linux. E.g. does Android support (or required to support) vga and mem<=
br>
&gt; parameters? If not, this part is obviously redundant.<br>
&gt;<br>
<br>
At least for android-x86 (the part I&#39;m most familiar with), android is<=
br>
just a normal Linux as far as bootloading/command line is concerned.<br>
<br>
&gt;<br>
&gt; Nothing prevents Android command from supporting extra kernel<br>
&gt; arguments that override stored command line.<br>
&gt;<br>
&gt;&gt; there is a relatively straightforward path to fix the first one,<b=
r>
&gt;&gt; though, I&#39;m<br>
&gt;&gt; happy to do that and figure out ways to override later once the ne=
ed<br>
&gt;&gt; actually arises, if ever.<br>
&gt;&gt;<br>
&gt;&gt; ~Shea<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; ----- Original Message -----<br>
&gt;&gt; From:<br>
&gt;&gt; &quot;The development of GNU GRUB&quot; &lt;<a href=3D"mailto:grub=
-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt;<br>
&gt;&gt;<br>
&gt;&gt; To:<br>
&gt;&gt; &quot;The development of GNU GRUB&quot; &lt;<a href=3D"mailto:grub=
-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt;<br>
&gt;&gt; Cc:<br>
&gt;&gt; &quot;Shea Levy&quot; &lt;<a href=3D"mailto:shea@shealevy.com" tar=
get=3D"_blank">shea@shealevy.com</a>&gt;<br>
&gt;&gt; Sent:<br>
&gt;&gt; Wed, 27 Jan 2016 10:22:34 +0300<br>
&gt;&gt; Subject:<br>
&gt;&gt; Re: [PATCH v2] Initial support for the android bootimg filesystem.=
<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; On Tue, Jan 26, 2016 at 10:42 PM, Shea Levy &lt;<a href=3D"mailto:=
shea@shealevy.com" target=3D"_blank">shea@shealevy.com</a>&gt;<br>
&gt;&gt; wrote:<br>
&gt;&gt;&gt; Currently, the kernel and, if present, the ramdisk are made<br=
>
&gt;&gt;&gt; available as<br>
&gt;&gt;&gt; regular files.<br>
&gt;&gt;<br>
&gt;&gt; ...<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; +struct boot_img_hdr<br>
&gt;&gt;&gt; +{<br>
&gt;&gt;&gt; + uint8_t magic[BOOT_MAGIC_SIZE];<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; + uint32_t kernel_size;<br>
&gt;&gt;&gt; + uint32_t kernel_addr;<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; + uint32_t ramdisk_size;<br>
&gt;&gt;&gt; + uint32_t ramdisk_addr;<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; + uint32_t second_size;<br>
&gt;&gt;&gt; + uint32_t second_addr;<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; + uint32_t tags_addr;<br>
&gt;&gt;&gt; + uint32_t page_size;<br>
&gt;&gt;&gt; + uint32_t unused[2];<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; + uint8_t name[BOOT_NAME_SIZE];<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; + uint8_t cmdline[BOOT_ARGS_SIZE];<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; + uint32_t id[8];<br>
&gt;&gt;&gt; +<br>
&gt;&gt;&gt; + uint8_t extra_cmdline[BOOT_EXTRA_ARGS_SIZE];<br>
&gt;&gt;&gt; +} GRUB_PACKED;<br>
&gt;&gt;&gt; +<br>
&gt;&gt;<br>
&gt;&gt; What is the use case for exposing it as filesystem in the first<br=
>
&gt;&gt; place?<br>
&gt;&gt; Dedicated android loader that reads them looks more logical.<br>
&gt;&gt;<br>
&gt;&gt; Should this layout/content ever change in the future it will be ne=
ar<br>
&gt;&gt; to impossible to modify without breaking unknown number of users<b=
r>
&gt;&gt; relying on it; while simple<br>
&gt;&gt;<br>
&gt;&gt; android hd1,msdos4<br>
&gt;&gt;<br>
&gt;&gt; can transparently handle any forward and backward compatibility<br=
>
&gt;&gt; without impacting existing grub.cfg.<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel=
@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a113c808c4345ae052a7c7fab--

