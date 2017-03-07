Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1clJih-0006ge-4w
	for mharc-grub-devel@gnu.org; Tue, 07 Mar 2017 13:20:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38412)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1clJid-0006g7-UH
	for grub-devel@gnu.org; Tue, 07 Mar 2017 13:20:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1clJib-0003iz-Oc
	for grub-devel@gnu.org; Tue, 07 Mar 2017 13:20:19 -0500
Received: from mail-ot0-x235.google.com ([2607:f8b0:4003:c0f::235]:33751)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1clJib-0003ii-Hw
	for grub-devel@gnu.org; Tue, 07 Mar 2017 13:20:17 -0500
Received: by mail-ot0-x235.google.com with SMTP id 19so12358216oti.0
	for <grub-devel@gnu.org>; Tue, 07 Mar 2017 10:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=5E7QmEMkukzJRn3McYSQ16779ffJRYFsNo3UfzAfCoE=;
	b=GjJUySL86KBzSawOeG865qhrnrwSqOsoVs+JudGd6YWhfTK1ougC6LxN1hfgJn+UlT
	qPlMcClDftZGItyKYgl/mSVC5aUamA5ow7fXRAnwianMvd/bTdz1lnIdRHszYjOcbX95
	JRd0EJjBMMPHvlZV2WhPqzcQPNlx+pIHZfOvHBltxFreRq5H3SSy9eSo1H+aSXRLgsyj
	WazzsFspeNioJqpk/9yv58sGH0GRuZJHDGKWmFIRpSLdRMV8YGm46laaOWjjdJaBwYOz
	/FLN+K3lK2oekhSp7W5mjw7sQts1LuEwqO7aTdI0vcJR559dfRJPeeIPmgm/W8iIDI4D
	TOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=5E7QmEMkukzJRn3McYSQ16779ffJRYFsNo3UfzAfCoE=;
	b=q3Ysgw3FiWy0P4cVr754dqc2smr3Cx2bq7w0fC2JD4I3+q9O3kZpg4i0KH3YACXxZ9
	gPxYzMj59p21gNtG4UlpK09NdLVxxl/ZqM2S8lIeFmcs+6kXhyhoDchB6ki8fQTUhzVQ
	7M3/PLFPrU8EujCPbGS5h7tZ5t6E/1gCR8mp9XLBvAzXnTSuL0YwipG32u/S+o/3AGES
	no1LuX4NW9EYleRqG28QVNjMoWDoLQequMZNor1kZ72/5e9iDnZBzAcD3MaXM0UXN0Dp
	PyswLZGkOMgdtKNUarHfCVCfGg/7+dujtBJJf16DnDQjyB0CdXXIpyMUovCG8O7lbL8c
	p8rQ==
X-Gm-Message-State: AMke39lcLIAqdgzXiZqVh7hBdVsRUxd1xCNDa+koOM11jZgsuNmzVI+FoPYTyJ92XBlCFHk0O6zY34uhFCEYlw==
X-Received: by 10.37.162.67 with SMTP id b61mr478995ybi.123.1488910816628;
	Tue, 07 Mar 2017 10:20:16 -0800 (PST)
MIME-Version: 1.0
References: <E2038AA59DBA7C47A3E5F307432A734C3180A89E@DGGEMA505-MBS.china.huawei.com>
	<0F096E795C1FFC47A7AE6BB0F7A9C1764BDD05B1@nkgeml513-mbs.china.huawei.com>
	<20170307155811.GM16034@bivouac.eciton.net>
	<CAEaD8JN9Dw=fyu+DiHytv+Z_BZApdox9B7YiKKvZAEKdTCHnfA@mail.gmail.com>
	<CAAZ5spBiKUPXq1nQRW4nXi8AK-vVdE7fvpr0HethfGRm2ByeCg@mail.gmail.com>
	<CAEaD8JPa2yEpk3DKpXPjAX82jCuLqKUvROYap0R8Lkup-uGSRA@mail.gmail.com>
	<CAAZ5spC+emFQuR9G860_EpOyjz1ZzXe0yMe3-nqTdCuVBSopFQ@mail.gmail.com>
In-Reply-To: <CAAZ5spC+emFQuR9G860_EpOyjz1ZzXe0yMe3-nqTdCuVBSopFQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 07 Mar 2017 18:20:05 +0000
Message-ID: <CAEaD8JN7KdmQU7y7S-EJivg9KWSG5+5LA90aRA5POmNRZ49VXw@mail.gmail.com>
Subject: Re: Grub2: add UEFI support for accessing memory address above 4GB.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: yanjianlong <yanjianlong@huawei.com>
Content-Type: multipart/alternative; boundary=94eb2c1a018654086c054a281067
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c0f::235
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
X-List-Received-Date: Tue, 07 Mar 2017 18:20:21 -0000

--94eb2c1a018654086c054a281067
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, Mar 7, 2017, 10:13 Michel Hermier <michel.hermier@gmail.com> wrote:

>
>
> Le 7 mars 2017 18:22, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
> a =C3=A9crit :
>
>
>
> On Tue, Mar 7, 2017, 09:09 Michel Hermier <michel.hermier@gmail.com>
> wrote:
>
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
> What if advantage compared to automatic detection. And still, I want to
> know about usecase
>
>
> Because I don't trust automatic detection. Even if one say it is 200%
> safe, there is allways that machine that nobody heard of that will fail. =
So
> having user being able to force some values is usually a good idea.
>
This bug is well understood. There is no guesswork involved in detecting
unmapped ranges. And generally allowing overrides results in that everybody
uses overrides rather than reporting and fixing problems. Also exposing
this kind of details in higher levels is a whole different can of worms.
Allocatable ranges are determined before you reach any parser.

>
>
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

--94eb2c1a018654086c054a281067
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, Mar 7, 2017, 10=
:13 Michel Hermier &lt;<a href=3D"mailto:michel.hermier@gmail.com">michel.h=
ermier@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><di=
v dir=3D"auto" class=3D"gmail_msg"><div class=3D"gmail_msg"><br class=3D"gm=
ail_msg"><div class=3D"gmail_extra gmail_msg"><br class=3D"gmail_msg"><div =
class=3D"gmail_quote gmail_msg">Le=C2=A07 mars 2017 18:22, &quot;Vladimir &=
#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mailto:phcoder@gmail.com" =
class=3D"gmail_msg" target=3D"_blank">phcoder@gmail.com</a>&gt; a =C3=A9cri=
t=C2=A0:<br type=3D"attribution" class=3D"gmail_msg"><blockquote class=3D"m=
_2625220361138015872quote gmail_msg" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex"><div class=3D"m_2625220361138015872quoted=
-text gmail_msg"><br class=3D"gmail_msg"><br class=3D"gmail_msg"><div class=
=3D"gmail_quote gmail_msg"><div dir=3D"ltr" class=3D"gmail_msg">On Tue, Mar=
 7, 2017, 09:09 Michel Hermier &lt;<a href=3D"mailto:michel.hermier@gmail.c=
om" class=3D"gmail_msg" target=3D"_blank">michel.hermier@gmail.com</a>&gt; =
wrote:<br class=3D"gmail_msg"></div><blockquote class=3D"gmail_quote gmail_=
msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
"><div dir=3D"auto" class=3D"m_2625220361138015872m_3484573264226180382gmai=
l_msg gmail_msg"><div class=3D"m_2625220361138015872m_3484573264226180382gm=
ail_msg gmail_msg"><br class=3D"m_2625220361138015872m_3484573264226180382g=
mail_msg gmail_msg"><div class=3D"gmail_extra m_2625220361138015872m_348457=
3264226180382gmail_msg gmail_msg"><br class=3D"m_2625220361138015872m_34845=
73264226180382gmail_msg gmail_msg"><div class=3D"gmail_quote m_262522036113=
8015872m_3484573264226180382gmail_msg gmail_msg">Le=C2=A07 mars 2017 17:24,=
 &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mailto:ph=
coder@gmail.com" class=3D"m_2625220361138015872m_3484573264226180382gmail_m=
sg gmail_msg" target=3D"_blank">phcoder@gmail.com</a>&gt; a =C3=A9crit=C2=
=A0:<br type=3D"attribution" class=3D"m_2625220361138015872m_34845732642261=
80382gmail_msg gmail_msg"><blockquote class=3D"m_2625220361138015872m_34845=
73264226180382m_-4417564263042796321quote m_2625220361138015872m_3484573264=
226180382gmail_msg gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex"><div class=3D"m_2625220361138015872m_34845732642=
26180382m_-4417564263042796321quoted-text m_2625220361138015872m_3484573264=
226180382gmail_msg gmail_msg"><br class=3D"m_2625220361138015872m_348457326=
4226180382gmail_msg gmail_msg"><br class=3D"m_2625220361138015872m_34845732=
64226180382gmail_msg gmail_msg"><div class=3D"gmail_quote m_262522036113801=
5872m_3484573264226180382gmail_msg gmail_msg"><div dir=3D"ltr" class=3D"m_2=
625220361138015872m_3484573264226180382gmail_msg gmail_msg">On Tue, Mar 7, =
2017, 08:15 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org" c=
lass=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg" targ=
et=3D"_blank">leif.lindholm@linaro.org</a>&gt; wrote:<br class=3D"m_2625220=
361138015872m_3484573264226180382gmail_msg gmail_msg"></div><blockquote cla=
ss=3D"gmail_quote m_2625220361138015872m_3484573264226180382gmail_msg gmail=
_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">On Tue, Mar 07, 2017 at 01:55:01AM +0000, Yufuping wrote:<br class=3D"m_=
2625220361138015872m_3484573264226180382m_-4417564263042796321m_31164631107=
73228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_msg gmail=
_msg">
&gt; Who can add the new feature for grub2:<br class=3D"m_26252203611380158=
72m_3484573264226180382m_-4417564263042796321m_3116463110773228278gmail_msg=
 m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg">
&gt; Add UEFI support for accessing memory address above 4GB.<br class=3D"m=
_2625220361138015872m_3484573264226180382m_-4417564263042796321m_3116463110=
773228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_msg gmai=
l_msg">
<br class=3D"m_2625220361138015872m_3484573264226180382m_-44175642630427963=
21m_3116463110773228278gmail_msg m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg">
Presumably you mean for x86_64?<br class=3D"m_2625220361138015872m_34845732=
64226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_262522036=
1138015872m_3484573264226180382gmail_msg gmail_msg">
Since GRUB supports all 5 architectures currently supported by the<br class=
=3D"m_2625220361138015872m_3484573264226180382m_-4417564263042796321m_31164=
63110773228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_msg=
 gmail_msg">
UEFI specification, 3 of which are 64-bit, it is useful to be a bit<br clas=
s=3D"m_2625220361138015872m_3484573264226180382m_-4417564263042796321m_3116=
463110773228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_ms=
g gmail_msg">
more precise.<br class=3D"m_2625220361138015872m_3484573264226180382m_-4417=
564263042796321m_3116463110773228278gmail_msg m_2625220361138015872m_348457=
3264226180382gmail_msg gmail_msg">
<br class=3D"m_2625220361138015872m_3484573264226180382m_-44175642630427963=
21m_3116463110773228278gmail_msg m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg">
&gt; When using grub2 as PXE downloading engine, grub2 can get initrd<br cl=
ass=3D"m_2625220361138015872m_3484573264226180382m_-4417564263042796321m_31=
16463110773228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_=
msg gmail_msg">
&gt; file from network and put it to memory above 4GB.<br class=3D"m_262522=
0361138015872m_3484573264226180382m_-4417564263042796321m_31164631107732282=
78gmail_msg m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg">=
</blockquote></div></div><div class=3D"m_2625220361138015872m_3484573264226=
180382gmail_msg gmail_msg">I&#39;d like to know more about the usecase. Gen=
erally you should avoid downloading or loading too large files in bootloade=
r. I.a. TFTP protocol has problems with files over about 100MIB. Generally =
you should download only kernel + initrd and rest of the system should be o=
n iSCSI or NFS.</div><div class=3D"m_2625220361138015872m_34845732642261803=
82m_-4417564263042796321quoted-text m_2625220361138015872m_3484573264226180=
382gmail_msg gmail_msg"><div class=3D"gmail_quote m_2625220361138015872m_34=
84573264226180382gmail_msg gmail_msg"><blockquote class=3D"gmail_quote m_26=
25220361138015872m_3484573264226180382gmail_msg gmail_msg" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"m_2625220361138015872m_3484573264226180382m_-44175642630427963=
21m_3116463110773228278gmail_msg m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg">
I can think of nothing particularly related to PXE here.<br class=3D"m_2625=
220361138015872m_3484573264226180382m_-4417564263042796321m_311646311077322=
8278gmail_msg m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg=
">
The x86_64 port currently sets GRUB_EFI_MAX_USABLE_ADDRESS to<br class=3D"m=
_2625220361138015872m_3484573264226180382m_-4417564263042796321m_3116463110=
773228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_msg gmai=
l_msg">
0xffffffff or 0x7fffffff, depending on toolchain configuration.<br class=3D=
"m_2625220361138015872m_3484573264226180382m_-4417564263042796321m_31164631=
10773228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_msg gm=
ail_msg">
<br class=3D"m_2625220361138015872m_3484573264226180382m_-44175642630427963=
21m_3116463110773228278gmail_msg m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg">
ARM64 sets it to 0xffffffffffffULL, and that works fine.<br class=3D"m_2625=
220361138015872m_3484573264226180382m_-4417564263042796321m_311646311077322=
8278gmail_msg m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg=
">
<br class=3D"m_2625220361138015872m_3484573264226180382m_-44175642630427963=
21m_3116463110773228278gmail_msg m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg">
I seem to recall that the x86_64 port was being restricted due to<br class=
=3D"m_2625220361138015872m_3484573264226180382m_-4417564263042796321m_31164=
63110773228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_msg=
 gmail_msg">
known bad firmware encountered in the past. It could be that it would<br cl=
ass=3D"m_2625220361138015872m_3484573264226180382m_-4417564263042796321m_31=
16463110773228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_=
msg gmail_msg">
be worth adding an option to configure for enabling access to higher<br cla=
ss=3D"m_2625220361138015872m_3484573264226180382m_-4417564263042796321m_311=
6463110773228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_m=
sg gmail_msg">
addresses, alternatively for retaining compatibility with the broken<br cla=
ss=3D"m_2625220361138015872m_3484573264226180382m_-4417564263042796321m_311=
6463110773228278gmail_msg m_2625220361138015872m_3484573264226180382gmail_m=
sg gmail_msg">
systems.<br class=3D"m_2625220361138015872m_3484573264226180382m_-441756426=
3042796321m_3116463110773228278gmail_msg m_2625220361138015872m_34845732642=
26180382gmail_msg gmail_msg"></blockquote></div></div><div class=3D"m_26252=
20361138015872m_3484573264226180382gmail_msg gmail_msg">I&#39;m opposed to =
a config option for this. We don&#39;t want to have several variants of gru=
b binaries for the same platform. If we want to support &gt;4GiB memory we =
should detect the buggy firmware on runtime. It&#39;s pretty easy: buggy fi=
rmware didn&#39;t map memory above 4GiB. We can then either avoid memory ab=
ove 4GiB or map it ourselves.</div></blockquote></div></div></div><div dir=
=3D"auto" class=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmai=
l_msg"><br class=3D"m_2625220361138015872m_3484573264226180382gmail_msg gma=
il_msg"></div></div><div dir=3D"auto" class=3D"m_2625220361138015872m_34845=
73264226180382gmail_msg gmail_msg"><div dir=3D"auto" class=3D"m_26252203611=
38015872m_3484573264226180382gmail_msg gmail_msg">What about a dynamic vari=
able instead or at least accessible from script? So a user could redefine a=
 value of any kind.</div></div></blockquote></div></div><div class=3D"gmail=
_msg">What if advantage compared to automatic detection. And still, I want =
to know about usecase</div></blockquote></div></div></div><div dir=3D"auto"=
 class=3D"gmail_msg"><br class=3D"gmail_msg"></div></div><div dir=3D"auto" =
class=3D"gmail_msg"><div dir=3D"auto" class=3D"gmail_msg">Because I don&#39=
;t trust automatic detection. Even if one say it is 200% safe, there is all=
ways that machine that nobody heard of that will fail. So having user being=
 able to force some values is usually a good idea.</div></div></blockquote>=
</div><div>This bug is well understood. There is no guesswork involved in d=
etecting unmapped ranges. And generally allowing overrides results in that =
everybody uses overrides rather than reporting and fixing problems. Also ex=
posing this kind of details in higher levels is a whole different can of wo=
rms. Allocatable ranges are determined before you reach any parser.</div><d=
iv class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto" c=
lass=3D"gmail_msg"><div dir=3D"auto" class=3D"gmail_msg"><br class=3D"gmail=
_msg"></div><div dir=3D"auto" class=3D"gmail_msg"><div class=3D"gmail_extra=
 gmail_msg"><div class=3D"gmail_quote gmail_msg"><blockquote class=3D"m_262=
5220361138015872quote gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex"><div class=3D"m_2625220361138015872elided-tex=
t gmail_msg"><div class=3D"gmail_quote gmail_msg"><blockquote class=3D"gmai=
l_quote gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex"><div dir=3D"auto" class=3D"m_2625220361138015872m_348457326=
4226180382gmail_msg gmail_msg"><div dir=3D"auto" class=3D"m_262522036113801=
5872m_3484573264226180382gmail_msg gmail_msg"><br class=3D"m_26252203611380=
15872m_3484573264226180382gmail_msg gmail_msg"></div><div dir=3D"auto" clas=
s=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg"><div cl=
ass=3D"gmail_extra m_2625220361138015872m_3484573264226180382gmail_msg gmai=
l_msg"><div class=3D"gmail_quote m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg"><blockquote class=3D"m_2625220361138015872m_3484573264=
226180382m_-4417564263042796321quote m_2625220361138015872m_348457326422618=
0382gmail_msg gmail_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex"><div class=3D"m_2625220361138015872m_3484573264226180=
382m_-4417564263042796321elided-text m_2625220361138015872m_348457326422618=
0382gmail_msg gmail_msg"><div class=3D"gmail_quote m_2625220361138015872m_3=
484573264226180382gmail_msg gmail_msg"><blockquote class=3D"gmail_quote m_2=
625220361138015872m_3484573264226180382gmail_msg gmail_msg" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"m_2625220361138015872m_3484573264226180382m_-44175642630427963=
21m_3116463110773228278gmail_msg m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg">
&gt; The feature should support UEFI BIOS boot mode.<br class=3D"m_26252203=
61138015872m_3484573264226180382m_-4417564263042796321m_3116463110773228278=
gmail_msg m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg">
<br class=3D"m_2625220361138015872m_3484573264226180382m_-44175642630427963=
21m_3116463110773228278gmail_msg m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg">
I do not understand this statement.<br class=3D"m_2625220361138015872m_3484=
573264226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_26252=
20361138015872m_3484573264226180382gmail_msg gmail_msg">
<br class=3D"m_2625220361138015872m_3484573264226180382m_-44175642630427963=
21m_3116463110773228278gmail_msg m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg">
/<br class=3D"m_2625220361138015872m_3484573264226180382m_-4417564263042796=
321m_3116463110773228278gmail_msg m_2625220361138015872m_348457326422618038=
2gmail_msg gmail_msg">
=C2=A0 =C2=A0 Leif<br class=3D"m_2625220361138015872m_3484573264226180382m_=
-4417564263042796321m_3116463110773228278gmail_msg m_2625220361138015872m_3=
484573264226180382gmail_msg gmail_msg">
<br class=3D"m_2625220361138015872m_3484573264226180382m_-44175642630427963=
21m_3116463110773228278gmail_msg m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg">
_______________________________________________<br class=3D"m_2625220361138=
015872m_3484573264226180382m_-4417564263042796321m_3116463110773228278gmail=
_msg m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg">
Grub-devel mailing list<br class=3D"m_2625220361138015872m_3484573264226180=
382m_-4417564263042796321m_3116463110773228278gmail_msg m_26252203611380158=
72m_3484573264226180382gmail_msg gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_2625220361138015872m_34845=
73264226180382m_-4417564263042796321m_3116463110773228278gmail_msg m_262522=
0361138015872m_3484573264226180382gmail_msg gmail_msg" target=3D"_blank">Gr=
ub-devel@gnu.org</a><br class=3D"m_2625220361138015872m_3484573264226180382=
m_-4417564263042796321m_3116463110773228278gmail_msg m_2625220361138015872m=
_3484573264226180382gmail_msg gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_2625220361138015872m_3484573264226180382m_-441756426304279=
6321m_3116463110773228278gmail_msg m_2625220361138015872m_34845732642261803=
82gmail_msg gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/list=
info/grub-devel</a><br class=3D"m_2625220361138015872m_3484573264226180382m=
_-4417564263042796321m_3116463110773228278gmail_msg m_2625220361138015872m_=
3484573264226180382gmail_msg gmail_msg">
</blockquote></div>
</div><br class=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmai=
l_msg">_______________________________________________<br class=3D"m_262522=
0361138015872m_3484573264226180382gmail_msg gmail_msg">
Grub-devel mailing list<br class=3D"m_2625220361138015872m_3484573264226180=
382gmail_msg gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_2625220361138015872m_34845=
73264226180382gmail_msg gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a>=
<br class=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg"=
>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmail_ms=
g" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><=
br class=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg">
<br class=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg"=
></blockquote></div><br class=3D"m_2625220361138015872m_3484573264226180382=
gmail_msg gmail_msg"></div></div></div>
_______________________________________________<br class=3D"m_2625220361138=
015872m_3484573264226180382gmail_msg gmail_msg">
Grub-devel mailing list<br class=3D"m_2625220361138015872m_3484573264226180=
382gmail_msg gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"m_2625220361138015872m_34845=
73264226180382gmail_msg gmail_msg" target=3D"_blank">Grub-devel@gnu.org</a>=
<br class=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg"=
>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmail_ms=
g" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><=
br class=3D"m_2625220361138015872m_3484573264226180382gmail_msg gmail_msg">
</blockquote></div>
</div><br class=3D"gmail_msg">_____________________________________________=
__<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg"></blockquote></div><br class=3D"gmail_msg"></div></=
div></div>
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c1a018654086c054a281067--

