Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1clJbo-0005eI-0c
	for mharc-grub-devel@gnu.org; Tue, 07 Mar 2017 13:13:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36883)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1clJbk-0005cK-86
	for grub-devel@gnu.org; Tue, 07 Mar 2017 13:13:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1clJbi-0001tB-Cm
	for grub-devel@gnu.org; Tue, 07 Mar 2017 13:13:12 -0500
Received: from mail-wr0-x229.google.com ([2a00:1450:400c:c0c::229]:34740)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <michel.hermier@gmail.com>)
	id 1clJbi-0001su-20
	for grub-devel@gnu.org; Tue, 07 Mar 2017 13:13:10 -0500
Received: by mail-wr0-x229.google.com with SMTP id l37so7300328wrc.1
	for <grub-devel@gnu.org>; Tue, 07 Mar 2017 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=QmlY6Z25svD6FVSIp96KPOxagwBrpzTocoZyeYC76kM=;
	b=u+o3AOwsgbkNpMIhATdI3GKtWmsFRuN9qpZkWBHsbKwwYsRZRIrS1bUDZI+QQwSjlU
	vbFgkDxYvjEyQyMivHdHncMJM+oOkG008IRIJFl11CKJW+M9KriIZ6Nnn3T4H1h6Ptpe
	MLROtshY9BhCLH5Qwa5j1Kix6Sgm6IlZVYBVqD5C6AQuNrFmnjFJxnPd1jmdD1gUBq5q
	PSrFOT7TLhzQBlpe8Da0y59T3fKyqJXm5/bhC1M60n9yBT8ItG/3pzRyonxvyfPnqSCr
	iNQpiQ+OR24P2QYBlEY/BL8uOKyM/hzeDfsrbk0SjOACC2lDlya7VAOYqEFWu2dSIXaq
	7gYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=QmlY6Z25svD6FVSIp96KPOxagwBrpzTocoZyeYC76kM=;
	b=OYKAQBsiSvLaRLDJKIM/vl1fFGExi3CD+wTdR87w8BI1657xQMr/mKYsyuVvQQkZqz
	BlOWIGb5qdHKqq0AfWfmlJJwwSP/VNeV2wWf1/9ARuDITNWYOvI6Mm/MGIhqtKMPX8Id
	GGrixj+z7FvYgrpknJS6Njjv0gww/kEj90fUK918M78SDyGbqlXxZtVuheY3p8i8ObLF
	X2ViHNJeYkVaSSy4z73y1A8OG8ni41WOfYRNzoUGpNQ+c2LrrnHOZJNjDqZRjxs0ag60
	3wKCt8G5EcNyR0ImZJt7X3YFAYEI+y5OYfbz4C+lLNjrpr47N47vGtRUolKJcH5nLLV8
	rBzw==
X-Gm-Message-State: AMke39kikexxIWnRgR2oFT5UdjAkGDT8gxEhPGgH6E1rRuvSQuuCpn9HBGmRszJj8gMRP3MUMCHQOozk3eyK5w==
X-Received: by 10.223.146.195 with SMTP id 61mr1389199wrn.91.1488910388944;
	Tue, 07 Mar 2017 10:13:08 -0800 (PST)
MIME-Version: 1.0
Received: by 10.223.174.226 with HTTP; Tue, 7 Mar 2017 10:13:08 -0800 (PST)
Received: by 10.223.174.226 with HTTP; Tue, 7 Mar 2017 10:13:08 -0800 (PST)
In-Reply-To: <CAEaD8JPa2yEpk3DKpXPjAX82jCuLqKUvROYap0R8Lkup-uGSRA@mail.gmail.com>
References: <E2038AA59DBA7C47A3E5F307432A734C3180A89E@DGGEMA505-MBS.china.huawei.com>
	<0F096E795C1FFC47A7AE6BB0F7A9C1764BDD05B1@nkgeml513-mbs.china.huawei.com>
	<20170307155811.GM16034@bivouac.eciton.net>
	<CAEaD8JN9Dw=fyu+DiHytv+Z_BZApdox9B7YiKKvZAEKdTCHnfA@mail.gmail.com>
	<CAAZ5spBiKUPXq1nQRW4nXi8AK-vVdE7fvpr0HethfGRm2ByeCg@mail.gmail.com>
	<CAEaD8JPa2yEpk3DKpXPjAX82jCuLqKUvROYap0R8Lkup-uGSRA@mail.gmail.com>
From: Michel Hermier <michel.hermier@gmail.com>
Date: Tue, 7 Mar 2017 19:13:08 +0100
Message-ID: <CAAZ5spC+emFQuR9G860_EpOyjz1ZzXe0yMe3-nqTdCuVBSopFQ@mail.gmail.com>
Subject: Re: Grub2: add UEFI support for accessing memory address above 4GB.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: yanjianlong <yanjianlong@huawei.com>
Content-Type: multipart/alternative; boundary=94eb2c0da032d5eba2054a27f634
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::229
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
X-List-Received-Date: Tue, 07 Mar 2017 18:13:14 -0000

--94eb2c0da032d5eba2054a27f634
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 7 mars 2017 18:22, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> a
=C3=A9crit :



On Tue, Mar 7, 2017, 09:09 Michel Hermier <michel.hermier@gmail.com> wrote:

>
>
> Le 7 mars 2017 17:24, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
> a =C3=A9crit :
>
>
>
> On Tue, Mar 7, 2017, 08:15 Leif Lindholm <leif.lindholm@linaro.org> wrote=
:
>
> On Tue, Mar 07, 2017 at 01:55:01AM +0000, Yufuping wrote:
> > Who can add the new feature for grub2:
> > Add UEFI support for accessing memory address above 4GB.
>
> Presumably you mean for x86_64?
> Since GRUB supports all 5 architectures currently supported by the
> UEFI specification, 3 of which are 64-bit, it is useful to be a bit
> more precise.
>
> > When using grub2 as PXE downloading engine, grub2 can get initrd
> > file from network and put it to memory above 4GB.
>
> I'd like to know more about the usecase. Generally you should avoid
> downloading or loading too large files in bootloader. I.a. TFTP protocol
> has problems with files over about 100MIB. Generally you should download
> only kernel + initrd and rest of the system should be on iSCSI or NFS.
>
>
> I can think of nothing particularly related to PXE here.
> The x86_64 port currently sets GRUB_EFI_MAX_USABLE_ADDRESS to
> 0xffffffff or 0x7fffffff, depending on toolchain configuration.
>
> ARM64 sets it to 0xffffffffffffULL, and that works fine.
>
> I seem to recall that the x86_64 port was being restricted due to
> known bad firmware encountered in the past. It could be that it would
> be worth adding an option to configure for enabling access to higher
> addresses, alternatively for retaining compatibility with the broken
> systems.
>
> I'm opposed to a config option for this. We don't want to have several
> variants of grub binaries for the same platform. If we want to support
> >4GiB memory we should detect the buggy firmware on runtime. It's pretty
> easy: buggy firmware didn't map memory above 4GiB. We can then either avo=
id
> memory above 4GiB or map it ourselves.
>
>
> What about a dynamic variable instead or at least accessible from script?
> So a user could redefine a value of any kind.
>
What if advantage compared to automatic detection. And still, I want to
know about usecase


Because I don't trust automatic detection. Even if one say it is 200% safe,
there is allways that machine that nobody heard of that will fail. So
having user being able to force some values is usually a good idea.


>
> > The feature should support UEFI BIOS boot mode.
>
> I do not understand this statement.
>
> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--94eb2c0da032d5eba2054a27f634
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><div class=3D"gmail_extra"><br><div class=3D"gma=
il_quote">Le=C2=A07 mars 2017 18:22, &quot;Vladimir &#39;phcoder&#39; Serbi=
nenko&quot; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&=
gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><d=
iv class=3D"quoted-text"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr=
">On Tue, Mar 7, 2017, 09:09 Michel Hermier &lt;<a href=3D"mailto:michel.he=
rmier@gmail.com" target=3D"_blank">michel.hermier@gmail.com</a>&gt; wrote:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto" class=3D"m_348457=
3264226180382gmail_msg"><div class=3D"m_3484573264226180382gmail_msg"><br c=
lass=3D"m_3484573264226180382gmail_msg"><div class=3D"gmail_extra m_3484573=
264226180382gmail_msg"><br class=3D"m_3484573264226180382gmail_msg"><div cl=
ass=3D"gmail_quote m_3484573264226180382gmail_msg">Le=C2=A07 mars 2017 17:2=
4, &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mailto:=
phcoder@gmail.com" class=3D"m_3484573264226180382gmail_msg" target=3D"_blan=
k">phcoder@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution" cl=
ass=3D"m_3484573264226180382gmail_msg"><blockquote class=3D"m_3484573264226=
180382m_-4417564263042796321quote m_3484573264226180382gmail_msg" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div class=
=3D"m_3484573264226180382m_-4417564263042796321quoted-text m_34845732642261=
80382gmail_msg"><br class=3D"m_3484573264226180382gmail_msg"><br class=3D"m=
_3484573264226180382gmail_msg"><div class=3D"gmail_quote m_3484573264226180=
382gmail_msg"><div dir=3D"ltr" class=3D"m_3484573264226180382gmail_msg">On =
Tue, Mar 7, 2017, 08:15 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@l=
inaro.org" class=3D"m_3484573264226180382gmail_msg" target=3D"_blank">leif.=
lindholm@linaro.org</a>&gt; wrote:<br class=3D"m_3484573264226180382gmail_m=
sg"></div><blockquote class=3D"gmail_quote m_3484573264226180382gmail_msg" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On =
Tue, Mar 07, 2017 at 01:55:01AM +0000, Yufuping wrote:<br class=3D"m_348457=
3264226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_3484573=
264226180382gmail_msg">
&gt; Who can add the new feature for grub2:<br class=3D"m_34845732642261803=
82m_-4417564263042796321m_3116463110773228278gmail_msg m_348457326422618038=
2gmail_msg">
&gt; Add UEFI support for accessing memory address above 4GB.<br class=3D"m=
_3484573264226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_=
3484573264226180382gmail_msg">
<br class=3D"m_3484573264226180382m_-4417564263042796321m_31164631107732282=
78gmail_msg m_3484573264226180382gmail_msg">
Presumably you mean for x86_64?<br class=3D"m_3484573264226180382m_-4417564=
263042796321m_3116463110773228278gmail_msg m_3484573264226180382gmail_msg">
Since GRUB supports all 5 architectures currently supported by the<br class=
=3D"m_3484573264226180382m_-4417564263042796321m_3116463110773228278gmail_m=
sg m_3484573264226180382gmail_msg">
UEFI specification, 3 of which are 64-bit, it is useful to be a bit<br clas=
s=3D"m_3484573264226180382m_-4417564263042796321m_3116463110773228278gmail_=
msg m_3484573264226180382gmail_msg">
more precise.<br class=3D"m_3484573264226180382m_-4417564263042796321m_3116=
463110773228278gmail_msg m_3484573264226180382gmail_msg">
<br class=3D"m_3484573264226180382m_-4417564263042796321m_31164631107732282=
78gmail_msg m_3484573264226180382gmail_msg">
&gt; When using grub2 as PXE downloading engine, grub2 can get initrd<br cl=
ass=3D"m_3484573264226180382m_-4417564263042796321m_3116463110773228278gmai=
l_msg m_3484573264226180382gmail_msg">
&gt; file from network and put it to memory above 4GB.<br class=3D"m_348457=
3264226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_3484573=
264226180382gmail_msg"></blockquote></div></div><div class=3D"m_34845732642=
26180382gmail_msg">I&#39;d like to know more about the usecase. Generally y=
ou should avoid downloading or loading too large files in bootloader. I.a. =
TFTP protocol has problems with files over about 100MIB. Generally you shou=
ld download only kernel + initrd and rest of the system should be on iSCSI =
or NFS.</div><div class=3D"m_3484573264226180382m_-4417564263042796321quote=
d-text m_3484573264226180382gmail_msg"><div class=3D"gmail_quote m_34845732=
64226180382gmail_msg"><blockquote class=3D"gmail_quote m_348457326422618038=
2gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">
<br class=3D"m_3484573264226180382m_-4417564263042796321m_31164631107732282=
78gmail_msg m_3484573264226180382gmail_msg">
I can think of nothing particularly related to PXE here.<br class=3D"m_3484=
573264226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_34845=
73264226180382gmail_msg">
The x86_64 port currently sets GRUB_EFI_MAX_USABLE_ADDRESS to<br class=3D"m=
_3484573264226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_=
3484573264226180382gmail_msg">
0xffffffff or 0x7fffffff, depending on toolchain configuration.<br class=3D=
"m_3484573264226180382m_-4417564263042796321m_3116463110773228278gmail_msg =
m_3484573264226180382gmail_msg">
<br class=3D"m_3484573264226180382m_-4417564263042796321m_31164631107732282=
78gmail_msg m_3484573264226180382gmail_msg">
ARM64 sets it to 0xffffffffffffULL, and that works fine.<br class=3D"m_3484=
573264226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_34845=
73264226180382gmail_msg">
<br class=3D"m_3484573264226180382m_-4417564263042796321m_31164631107732282=
78gmail_msg m_3484573264226180382gmail_msg">
I seem to recall that the x86_64 port was being restricted due to<br class=
=3D"m_3484573264226180382m_-4417564263042796321m_3116463110773228278gmail_m=
sg m_3484573264226180382gmail_msg">
known bad firmware encountered in the past. It could be that it would<br cl=
ass=3D"m_3484573264226180382m_-4417564263042796321m_3116463110773228278gmai=
l_msg m_3484573264226180382gmail_msg">
be worth adding an option to configure for enabling access to higher<br cla=
ss=3D"m_3484573264226180382m_-4417564263042796321m_3116463110773228278gmail=
_msg m_3484573264226180382gmail_msg">
addresses, alternatively for retaining compatibility with the broken<br cla=
ss=3D"m_3484573264226180382m_-4417564263042796321m_3116463110773228278gmail=
_msg m_3484573264226180382gmail_msg">
systems.<br class=3D"m_3484573264226180382m_-4417564263042796321m_311646311=
0773228278gmail_msg m_3484573264226180382gmail_msg"></blockquote></div></di=
v><div class=3D"m_3484573264226180382gmail_msg">I&#39;m opposed to a config=
 option for this. We don&#39;t want to have several variants of grub binari=
es for the same platform. If we want to support &gt;4GiB memory we should d=
etect the buggy firmware on runtime. It&#39;s pretty easy: buggy firmware d=
idn&#39;t map memory above 4GiB. We can then either avoid memory above 4GiB=
 or map it ourselves.</div></blockquote></div></div></div><div dir=3D"auto"=
 class=3D"m_3484573264226180382gmail_msg"><br class=3D"m_348457326422618038=
2gmail_msg"></div></div><div dir=3D"auto" class=3D"m_3484573264226180382gma=
il_msg"><div dir=3D"auto" class=3D"m_3484573264226180382gmail_msg">What abo=
ut a dynamic variable instead or at least accessible from script? So a user=
 could redefine a value of any kind.</div></div></blockquote></div></div><d=
iv>What if advantage compared to automatic detection. And still, I want to =
know about usecase</div></blockquote></div></div></div><div dir=3D"auto"><b=
r></div><div dir=3D"auto">Because I don&#39;t trust automatic detection. Ev=
en if one say it is 200% safe, there is allways that machine that nobody he=
ard of that will fail. So having user being able to force some values is us=
ually a good idea.</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div =
class=3D"gmail_extra"><div class=3D"gmail_quote"><blockquote class=3D"quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><=
div class=3D"elided-text"><div class=3D"gmail_quote"><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex"><div dir=3D"auto" class=3D"m_3484573264226180382gmail_msg"><div di=
r=3D"auto" class=3D"m_3484573264226180382gmail_msg"><br class=3D"m_34845732=
64226180382gmail_msg"></div><div dir=3D"auto" class=3D"m_348457326422618038=
2gmail_msg"><div class=3D"gmail_extra m_3484573264226180382gmail_msg"><div =
class=3D"gmail_quote m_3484573264226180382gmail_msg"><blockquote class=3D"m=
_3484573264226180382m_-4417564263042796321quote m_3484573264226180382gmail_=
msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
"><div class=3D"m_3484573264226180382m_-4417564263042796321elided-text m_34=
84573264226180382gmail_msg"><div class=3D"gmail_quote m_3484573264226180382=
gmail_msg"><blockquote class=3D"gmail_quote m_3484573264226180382gmail_msg"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"m_3484573264226180382m_-4417564263042796321m_31164631107732282=
78gmail_msg m_3484573264226180382gmail_msg">
&gt; The feature should support UEFI BIOS boot mode.<br class=3D"m_34845732=
64226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_348457326=
4226180382gmail_msg">
<br class=3D"m_3484573264226180382m_-4417564263042796321m_31164631107732282=
78gmail_msg m_3484573264226180382gmail_msg">
I do not understand this statement.<br class=3D"m_3484573264226180382m_-441=
7564263042796321m_3116463110773228278gmail_msg m_3484573264226180382gmail_m=
sg">
<br class=3D"m_3484573264226180382m_-4417564263042796321m_31164631107732282=
78gmail_msg m_3484573264226180382gmail_msg">
/<br class=3D"m_3484573264226180382m_-4417564263042796321m_3116463110773228=
278gmail_msg m_3484573264226180382gmail_msg">
=C2=A0 =C2=A0 Leif<br class=3D"m_3484573264226180382m_-4417564263042796321m=
_3116463110773228278gmail_msg m_3484573264226180382gmail_msg">
<br class=3D"m_3484573264226180382m_-4417564263042796321m_31164631107732282=
78gmail_msg m_3484573264226180382gmail_msg">
______________________________<wbr>_________________<br class=3D"m_34845732=
64226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_348457326=
4226180382gmail_msg">
Grub-devel mailing list<br class=3D"m_3484573264226180382m_-441756426304279=
6321m_3116463110773228278gmail_msg m_3484573264226180382gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_3484573264226180382m_-4417=
564263042796321m_3116463110773228278gmail_msg m_3484573264226180382gmail_ms=
g" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_34845732642261803=
82m_-4417564263042796321m_3116463110773228278gmail_msg m_348457326422618038=
2gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_3484573264226180382m_-4417564263042796321m_311646311077322=
8278gmail_msg m_3484573264226180382gmail_msg" target=3D"_blank">https://lis=
ts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_3484573264226=
180382m_-4417564263042796321m_3116463110773228278gmail_msg m_34845732642261=
80382gmail_msg">
</blockquote></div>
</div><br class=3D"m_3484573264226180382gmail_msg">________________________=
______<wbr>_________________<br class=3D"m_3484573264226180382gmail_msg">
Grub-devel mailing list<br class=3D"m_3484573264226180382gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_3484573264226180382gmail_m=
sg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_3484573264226180=
382gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_3484573264226180382gmail_msg" target=3D"_blank">https://li=
sts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_348457326422=
6180382gmail_msg">
<br class=3D"m_3484573264226180382gmail_msg"></blockquote></div><br class=
=3D"m_3484573264226180382gmail_msg"></div></div></div>
______________________________<wbr>_________________<br class=3D"m_34845732=
64226180382gmail_msg">
Grub-devel mailing list<br class=3D"m_3484573264226180382gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_3484573264226180382gmail_m=
sg" target=3D"_blank">Grub-devel@gnu.org</a><br class=3D"m_3484573264226180=
382gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_3484573264226180382gmail_msg" target=3D"_blank">https://li=
sts.gnu.org/mailman/<wbr>listinfo/grub-devel</a><br class=3D"m_348457326422=
6180382gmail_msg">
</blockquote></div>
</div><br>______________________________<wbr>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/grub-de=
vel</a><br>
<br></blockquote></div><br></div></div></div>

--94eb2c0da032d5eba2054a27f634--

