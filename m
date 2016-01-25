Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aNmbc-0006pI-Nu
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2016 14:15:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45256)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aNmbZ-0006li-Pf
	for grub-devel@gnu.org; Mon, 25 Jan 2016 14:15:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aNmbY-0003ap-JB
	for grub-devel@gnu.org; Mon, 25 Jan 2016 14:15:13 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:36615)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aNmbY-0003ae-8h
	for grub-devel@gnu.org; Mon, 25 Jan 2016 14:15:12 -0500
Received: by mail-wm0-x235.google.com with SMTP id l65so77014712wmf.1
	for <grub-devel@gnu.org>; Mon, 25 Jan 2016 11:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-type; bh=Tb30JoMbspFXayZDTqwn+5AsEhC/hyZfd1IDp878D8Q=;
	b=HO8OVmvT5yt433bxy9BjMTdxaGGDmLmO11sGKHIyN5anvQK9HQ7LOBkl/x7GLk9Vt6
	fwF47l3ydF+Lnzh+gSOXwcla48mS3Vg6Cre1lRDA88pFIpbVmmWkY0l098RS44S3swTG
	VCZon/ueXS8SF1DIN221H8Q7jJxyXf9E14RJbmLqamlj2AH+b1+eOR4X/sISk1uYVZ4K
	XMU0Pq5FUe3uMk00PtrxVEjN9QOPdwgP+goKZPPgkwuhsbJOuB2xT4Eu3V5RHmyMtV4p
	gn3HUct7QbmugX1JGcPtdpuMyQzrHQs1Meh1SuJjCyzvNS6KW0nF3EyxDJ7ueFZQ/dws
	ytBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:content-type;
	bh=Tb30JoMbspFXayZDTqwn+5AsEhC/hyZfd1IDp878D8Q=;
	b=mW4gPp67VjEHF5bCizS/2HCr5pLYLteGYe+lbjWUkhAxs6iQlEUk3FbYakQdiAesY+
	9hzvtnJ129ud2y9haytpe03ribYTq1sB4m5CJLJ4jkDNGzR9UMItqYl0BsELtf/fbC8+
	kohWKjqXiPazMi0kqWvxtSPb/Lr3jCeD8/9xxN2IIG5mGjvV1J4kicr+4HMeAgH5Ml4D
	LYfSXsp9HDBPZ5mofFpKEqiOzJSozzw7aErLLi4gyvScIS7qUPUFrIpKiySrpwFdKHTc
	xiQVH+VNRlZrJb10ue3JtbpWj7MDl8NLBLXDSmvBZx5zFcajiqTQU5+xNJrxr5oMJr9H
	yhLw==
X-Gm-Message-State: AG10YOT2keJwGgp9jVQdGZprx/+Lr2wekXCy3vb5H+UZxLhZ8e3o0U+EzEAWoXEvcLT6xRcoYT+YorKSmhLgNA==
X-Received: by 10.194.172.228 with SMTP id bf4mr22223408wjc.109.1453749311175; 
	Mon, 25 Jan 2016 11:15:11 -0800 (PST)
MIME-Version: 1.0
References: <20150818173044.GA2020@fluid.dannf>
	<CAKcyEGoSBs1=Ze7Oe0f5ciQFcSCadM4Ta6ABzyG_xOO8ieQ-LA@mail.gmail.com>
	<CALdTtnv-uhEKm9Jd1aN=roUXfvye02F6nNed=ByXYg2y3MF4DA@mail.gmail.com>
	<CAKcyEGoN1dfbpVH=xWPKCXGT11NYWGWdpJLdgHDCB-WRcFQEhQ@mail.gmail.com>
	<56A27D9F.7040403@gmail.com> <56A3392B.5070008@gmail.com>
In-Reply-To: <56A3392B.5070008@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 25 Jan 2016 19:15:01 +0000
Message-ID: <CAEaD8JPJB=VPFQXiTQaNM0BaLTOjD8-iUya7f_5Xoh2t_7VpeQ@mail.gmail.com>
Subject: Re: [PATCH] [RFC] Add exitcode support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b6246e8490195052a2d637b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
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
X-List-Received-Date: Mon, 25 Jan 2016 19:15:15 -0000

--047d7b6246e8490195052a2d637b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Agreed

=D1=81=D0=B1, 23 =D1=8F=D0=BD=D0=B2. 2016, 9:26, Andrei Borzenkov <arvidjaa=
r@gmail.com>:

> 22.01.2016 22:06, Vladimir '=CF=86-coder/phcoder' Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:
> > On 18.08.2015 21:17, Ben Hildred wrote:
> >> Let's assume for a minute that I have compiled grub as a multiboot ima=
ge
> >> and have called it from another bootloader, say iPXE.Now iPXE assumes
> >> that any false return is an error. What happens when grub returns with
> >> exit next, does iPXE get a true or false? What about exit fred where
> >> fred is not defined by any platform? What if I do an exit config which
> >> is only defined for coreboot?
> > Neither multiboot nor coreboot have any return semantics. The situation
> > with current platforms is as follows:
> > No return/exit semantics at all or machine shutdown:
> > i386_coreboot, i386_qemu, i386_multiboot, mips_qemu_mips, mips_loongson
> > no-args exit:
> > *-ieee1275, i386-pc, mips-arc
> > Xen semantics (crash vs poweroff):
> > *-xen
> > EFI semantics:
> > *-efi
> > Unix-like semantics:
> > arm-uboot, emu
> >
> > Emu is of no real interest and I have no idea what Uboot does with
> > return code but I suppose nothing.
> >
> > This leaves us only with xen and EFI semantics. Xen is enough of outlie=
r
> > to handle it separately. So only EFI is remaining.
> >
> > On i386-pc the default behaviour of exit is to try next boot entry. EFI
> > should probably do the same. What is the current behaviour of grub_exit
> > and what is the value in returning EFI_SUCCESS ?
>
> Currently it returns EFI_SUCCESS that tells firmware boot manager to
> return to menu and stop attempting to load further boot options. I.e.
> this is directly opposite to what i386-pc.
>
> OTOH I still find it useful to be able to explicitly return to boot menu
> from GRUB (or EFI Shell for that matter).
>
> > Can we have returncode-aware command to be EFI-specific?
> >
>
> I'm fine with changing default EFI exit code to be not EFI_SUCCESS (but
> this should be commented in sources) and to have fwmenu (similar to
> fwsetup) that explicitly returns EFI_SUCCESS.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b6246e8490195052a2d637b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Agreed</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">=D1=81=D0=B1, 23 =D1=8F=D0=
=BD=D0=B2. 2016, 9:26,=C2=A0Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaa=
r@gmail.com">arvidjaar@gmail.com</a>&gt;:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">22.01.2016 22:06, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko=
 =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; On 18.08.2015 21:17, Ben Hildred wrote:<br>
&gt;&gt; Let&#39;s assume for a minute that I have compiled grub as a multi=
boot image<br>
&gt;&gt; and have called it from another bootloader, say iPXE.Now iPXE assu=
mes<br>
&gt;&gt; that any false return is an error. What happens when grub returns =
with<br>
&gt;&gt; exit next, does iPXE get a true or false? What about exit fred whe=
re<br>
&gt;&gt; fred is not defined by any platform? What if I do an exit config w=
hich<br>
&gt;&gt; is only defined for coreboot?<br>
&gt; Neither multiboot nor coreboot have any return semantics. The situatio=
n<br>
&gt; with current platforms is as follows:<br>
&gt; No return/exit semantics at all or machine shutdown:<br>
&gt; i386_coreboot, i386_qemu, i386_multiboot, mips_qemu_mips, mips_loongso=
n<br>
&gt; no-args exit:<br>
&gt; *-ieee1275, i386-pc, mips-arc<br>
&gt; Xen semantics (crash vs poweroff):<br>
&gt; *-xen<br>
&gt; EFI semantics:<br>
&gt; *-efi<br>
&gt; Unix-like semantics:<br>
&gt; arm-uboot, emu<br>
&gt;<br>
&gt; Emu is of no real interest and I have no idea what Uboot does with<br>
&gt; return code but I suppose nothing.<br>
&gt;<br>
&gt; This leaves us only with xen and EFI semantics. Xen is enough of outli=
er<br>
&gt; to handle it separately. So only EFI is remaining.<br>
&gt;<br>
&gt; On i386-pc the default behaviour of exit is to try next boot entry. EF=
I<br>
&gt; should probably do the same. What is the current behaviour of grub_exi=
t<br>
&gt; and what is the value in returning EFI_SUCCESS ?<br>
<br>
Currently it returns EFI_SUCCESS that tells firmware boot manager to<br>
return to menu and stop attempting to load further boot options. I.e.<br>
this is directly opposite to what i386-pc.<br>
<br>
OTOH I still find it useful to be able to explicitly return to boot menu<br=
>
from GRUB (or EFI Shell for that matter).<br>
<br>
&gt; Can we have returncode-aware command to be EFI-specific?<br>
&gt;<br>
<br>
I&#39;m fine with changing default EFI exit code to be not EFI_SUCCESS (but=
<br>
this should be commented in sources) and to have fwmenu (similar to<br>
fwsetup) that explicitly returns EFI_SUCCESS.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--047d7b6246e8490195052a2d637b--

