Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LyU85-0001xO-FP
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2009 12:56:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LyU7s-0001mO-GU
	for grub-devel@gnu.org; Mon, 27 Apr 2009 12:56:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LyU7h-0001dJ-96
	for grub-devel@gnu.org; Mon, 27 Apr 2009 12:56:12 -0400
Received: from [199.232.76.173] (port=39108 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LyU7h-0001ck-05
	for grub-devel@gnu.org; Mon, 27 Apr 2009 12:56:05 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:41018)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LyU7f-0002CR-OH
	for grub-devel@gnu.org; Mon, 27 Apr 2009 12:56:04 -0400
Received: by ewy6 with SMTP id 6so30912ewy.42
	for <grub-devel@gnu.org>; Mon, 27 Apr 2009 09:56:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=bvywJ0xutINKvCWW7rwPWQA6HRYT2c3HSpGocYiG2oE=;
	b=bR9PrdS3jfyTr/NKFeGgczN1cwwGU5adbN1ggbIm+YamQ03Y6eIZrG04PThQWe/QEB
	ZsN5ItspRKQ1rsoIsU4z1AvhzKi2D+OFJORIbIyeuTK+ROioPhNCndXCjx3KMIlKrgO4
	YsRNsBxLgRr29Wb51IXyLvHkcjVH3fVA7zHTU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=O513SB69HIRKeA1ITmmUopyICldMUP7Z08uJv9vvTaff1OxpQjnqew/iJP7GOYur3F
	qCFT0E0Ep/60CH6bC8ASEjF5wOO/AkdzbRYnEBgH6m+3Z19smNGpFIuf5HapOgTNgElu
	XMpBsrBqWsseRGOPkWdov2hKvYY9ei8w8JXdU=
MIME-Version: 1.0
Received: by 10.210.10.8 with SMTP id 8mr6134192ebj.20.1240851362267; Mon, 27 
	Apr 2009 09:56:02 -0700 (PDT)
In-Reply-To: <ca0f59980904270009h6bbeff76wc1b1d8fa2a13f3a@mail.gmail.com>
References: <ca0f59980904270009h6bbeff76wc1b1d8fa2a13f3a@mail.gmail.com>
Date: Mon, 27 Apr 2009 18:56:02 +0200
Message-ID: <d7ead6de0904270956w165b8ee9n81cd56a442a2ae44@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174bde46aac32b04688c38ef
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: idea: adjust conf file layout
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
X-List-Received-Date: Mon, 27 Apr 2009 16:56:17 -0000

--0015174bde46aac32b04688c38ef
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Mon, Apr 27, 2009 at 9:09 AM, Bean <bean123ch@gmail.com> wrote:

> Hi,
>
> Currently, the organization of conf files are not optimal. There are a
> lot of duplication in *.rmk files. For example, i386-efi.rmk and
> x86_64-efi.rmk are basically the same, and grub-emu appears in every
> rmk, but there is only minor difference between each one. Also,
> related item are scattered around, which make it more likely for
> casual mistakes, like forgeting to add files in grub_emu_SOURCES, etc.

Basically I agree that it should be reorganized but some remarks follow

>
> Here are some of my thoughts:
>
> 1, Fine tune rmk layout
> rmk are split into different blocks accordding to function, such as
> common, commands, fs and partmap. Each block consists of generic and
> platform dependent parts. For example, for i386-efi, the full set of
> makefiles to be included is:
>
> common-i386-efi.rmk
> common-efi.rmk
> common-i386.rmk
> common.rmk
> commands-i386-efi.rmk
> commands-efi.rmk
> commands-i386.rmk
> commands.rmk
> fs-i386-efi.rmk
> fs-efi.rmk
> fs-i386.rmk
> fs.rmk
> partmap-i386-efi.rmk
> partmap-efi.rmk
> partmap-i386.rmk
> partmap.rmk
>
> Of course, not all of them needs to be present, we can use -include to
> add them to the main makefile.
>
I'm not sure that fine-graining is really necessary. Basically the most
important point is to eliminate duplication and group related things
together
However it's a good thing to have a separate efi.rmk and perhaps same
applies to ieee1275.rmk

>
> 2, Group related items together
>
> For example, for the fat module, we could write it like this:
>
> # For fat.mod.
> fat_mod_SOURCES = fs/fat.c
> fat_mod_CFLAGS = $(COMMON_CFLAGS)
> fat_mod_LDFLAGS = $(COMMON_LDFLAGS)
> pkglib_MODULES += fat.mod
> grub_probe_SOURCES += fs/fat.c
> grub_fstest_SOURCES += fs/fat.c
> grub_emu_SOURCES += fs/fat.c

It's better to unify the last three into a variable FS_SOURCES which will be
added to tools sources in corresponding files. This is useful because
different platforms provide different set of tools

>
>
> --
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174bde46aac32b04688c38ef
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Mon, Apr 27, 2009 at 9:09 AM, Bean <s=
pan dir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.=
com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bor=
der-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-=
left: 1ex;">
Hi,<br>
<br>
Currently, the organization of conf files are not optimal. There are a<br>
lot of duplication in *.rmk files. For example, i386-efi.rmk and<br>
x86_64-efi.rmk are basically the same, and grub-emu appears in every<br>
rmk, but there is only minor difference between each one. Also,<br>
related item are scattered around, which make it more likely for<br>
casual mistakes, like forgeting to add files in grub_emu_SOURCES, etc.</blo=
ckquote><div>Basically I agree that it should be reorganized but some remar=
ks follow <br></div><blockquote class=3D"gmail_quote" style=3D"border-left:=
 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex=
;">
<br>
Here are some of my thoughts:<br>
<br>
1, Fine tune rmk layout<br>
rmk are split into different blocks accordding to function, such as<br>
common, commands, fs and partmap. Each block consists of generic and<br>
platform dependent parts. For example, for i386-efi, the full set of<br>
makefiles to be included is:<br>
<br>
common-i386-efi.rmk<br>
common-efi.rmk<br>
common-i386.rmk<br>
common.rmk<br>
commands-i386-efi.rmk<br>
commands-efi.rmk<br>
commands-i386.rmk<br>
commands.rmk<br>
fs-i386-efi.rmk<br>
fs-efi.rmk<br>
fs-i386.rmk<br>
fs.rmk<br>
partmap-i386-efi.rmk<br>
partmap-efi.rmk<br>
partmap-i386.rmk<br>
partmap.rmk<br>
<br>
Of course, not all of them needs to be present, we can use -include to<br>
add them to the main makefile.<br>
</blockquote><div>I&#39;m not sure that fine-graining is really necessary. =
Basically the most important point is to eliminate duplication and group re=
lated things together<br>However it&#39;s a good thing to have a separate e=
fi.rmk and perhaps same applies to ieee1275.rmk <br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
2, Group related items together<br>
<br>
For example, for the fat module, we could write it like this:<br>
<br>
# For fat.mod.<br>
fat_mod_SOURCES =3D fs/fat.c<br>
fat_mod_CFLAGS =3D $(COMMON_CFLAGS)<br>
fat_mod_LDFLAGS =3D $(COMMON_LDFLAGS)<br>
pkglib_MODULES +=3D fat.mod<br>
grub_probe_SOURCES +=3D fs/fat.c<br>
grub_fstest_SOURCES +=3D fs/fat.c<br>
grub_emu_SOURCES +=3D fs/fat.c</blockquote><div>It&#39;s better to unify th=
e last three into a variable FS_SOURCES which will be added to tools source=
s in corresponding files. This is useful because different platforms provid=
e different set of tools <br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
<font color=3D"#888888"><br>
--<br>
Bean<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladi=
mir &#39;phcoder&#39; Serbinenko<br>

--0015174bde46aac32b04688c38ef--


