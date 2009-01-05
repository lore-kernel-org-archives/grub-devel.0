Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LJj6I-0000Wm-9O
	for mharc-grub-devel@gnu.org; Mon, 05 Jan 2009 01:38:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LJj6G-0000Wh-3W
	for grub-devel@gnu.org; Mon, 05 Jan 2009 01:38:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LJj6E-0000Vg-SQ
	for grub-devel@gnu.org; Mon, 05 Jan 2009 01:38:07 -0500
Received: from [199.232.76.173] (port=41018 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LJj6E-0000VY-N9
	for grub-devel@gnu.org; Mon, 05 Jan 2009 01:38:06 -0500
Received: from mail-fx0-f17.google.com ([209.85.220.17]:34787)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1LJj6E-0007la-3Z
	for grub-devel@gnu.org; Mon, 05 Jan 2009 01:38:06 -0500
Received: by fxm10 with SMTP id 10so1168810fxm.18
	for <grub-devel@gnu.org>; Sun, 04 Jan 2009 22:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=A2PCb/Cbof9uXKGlxNWc9b1FjjqmpimPGf2zIfyHb00=;
	b=B20mTinAY8z3ohbU2NwV0kaKDTX5HVwhmSTKLibIsqhqlVthfHz5nMTqNVeZY3oZv2
	ErFAeS/A4Z3PEMEzG17Ft3PcQCiAgquMwwZoX+ZpeJGu719hu46r2wEWE0t4jtnlS6UF
	z/4yFqLuu5UaNPFLrWgAF9yBNa0yV2fUL8Zq8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=cTjgUVbzlhHCTSbj+PnhlAps8MyPDmZD9KwSkLATeP2DkmbAvxdX+2XsuElnmnOOJL
	FFUKa3t9lBBjyErJD2aceBzs8EEkWYZBf5fig2QUSqJuqCfWboQfM28t9qHCbCcpp6M5
	Fs0WfdXqi3xCcbLFZnzoXLxM/oasrjCuKEdEk=
Received: by 10.103.175.8 with SMTP id c8mr7250464mup.117.1231137483856;
	Sun, 04 Jan 2009 22:38:03 -0800 (PST)
Received: by 10.103.167.20 with HTTP; Sun, 4 Jan 2009 22:38:03 -0800 (PST)
Message-ID: <9f50a7a00901042238o2a118b52p665b1ddf698b4da7@mail.gmail.com>
Date: Mon, 5 Jan 2009 00:38:03 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1228399716.7319.8.camel@manoel-laptop>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_149546_33220148.1231137483856"
References: <1228150293.7686.9.camel@manoel-laptop> <49341876.6070003@nic.fi>
	<1228152895.7686.18.camel@manoel-laptop> <49356D02.4060201@nic.fi>
	<1228242857.32248.16.camel@dv>
	<1228399716.7319.8.camel@manoel-laptop>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] --build-id= none in newer ld versions PowerPC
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
X-List-Received-Date: Mon, 05 Jan 2009 06:38:08 -0000

------=_Part_149546_33220148.1231137483856
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Did anyone have any objections to this patch. Not sure if anyone had any
craving to use --build-id. If not I'll check it in in the next week.

                                                          Jerone

On Thu, Dec 4, 2008 at 8:08 AM, Manoel Rebelo Abranches <
mrabran@linux.vnet.ibm.com> wrote:

> Hi made a patch to add --build-id=3Dnone to TARGET_LDFLAGS instead of
> MODULE_LDFLAGS. with this it is passed to ld when linking kernel.elf.
>
> without this kernel.elf creates a additional LOAD segment with a virtual
> address in PhysAddr witch causes problem with OF and causes
> grub-mkelfimage to not work correctly.
>
> On Tue, 2008-12-02 at 13:34 -0500, Pavel Roskin wrote:
> > On Tue, 2008-12-02 at 19:14 +0200, Vesa J=E4=E4skel=E4inen wrote:
> >
> > > No no. I mean just KERNEL_LDFLAGS like comparison to MODULE_LDFLAGS. =
No
> > > elf or nothing like that. Is there any problem if one provides this
> > > setting even on x86 if linker recognizes it? (what is being tested
> > > here). PPC_BUILD_ID_FLAG just sounds too specific.
> > >
> > > Isn't EFI also using ELF? I assume this would be beneficial also ther=
e.
> >
> > I agree, we should not be be multiplying hacks.  There is already code
> > adding -Wl,--build-id=3Dnone to TARGET_LDFLAGS.  It's a macro
> > grub_PROG_LD_BUILD_ID_NONE in aclocal.m4.  What's wrong with it?  Does
> > it fail to add -Wl,--build-id=3Dnone on PowerPC or is TARGET_LDFLAGS no=
t
> > used to link kernel.elf?
> >
> > What are the symptoms caused by not using -Wl,--build-id=3Dnone?
> >
> --
> Best Regards,
>
> Manoel Abranches <mrabran@linux.vnet.ibm.com>
> IBM Linux Technology Center Brazil
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

------=_Part_149546_33220148.1231137483856
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Did anyone have any objections to this patch. Not sure if anyone had any cr=
aving to use --build-id. If not I&#39;ll check it in in the next week.<br><=
br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Jerone<br><br>
<div class=3D"gmail_quote">On Thu, Dec 4, 2008 at 8:08 AM, Manoel Rebelo Ab=
ranches <span dir=3D"ltr">&lt;<a href=3D"mailto:mrabran@linux.vnet.ibm.com"=
>mrabran@linux.vnet.ibm.com</a>&gt;</span> wrote:<br><blockquote class=3D"g=
mail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt=
 0pt 0pt 0.8ex; padding-left: 1ex;">
Hi made a patch to add --build-id=3Dnone to TARGET_LDFLAGS instead of<br>
MODULE_LDFLAGS. with this it is passed to ld when linking kernel.elf.<br>
<br>
without this kernel.elf creates a additional LOAD segment with a virtual<br=
>
address in PhysAddr witch causes problem with OF and causes<br>
grub-mkelfimage to not work correctly.<br>
<div class=3D"Ih2E3d"><br>
On Tue, 2008-12-02 at 13:34 -0500, Pavel Roskin wrote:<br>
</div><div class=3D"Ih2E3d">&gt; On Tue, 2008-12-02 at 19:14 +0200, Vesa J=
=E4=E4skel=E4inen wrote:<br>
&gt;<br>
&gt; &gt; No no. I mean just KERNEL_LDFLAGS like comparison to MODULE_LDFLA=
GS. No<br>
&gt; &gt; elf or nothing like that. Is there any problem if one provides th=
is<br>
&gt; &gt; setting even on x86 if linker recognizes it? (what is being teste=
d<br>
&gt; &gt; here). PPC_BUILD_ID_FLAG just sounds too specific.<br>
&gt; &gt;<br>
&gt; &gt; Isn&#39;t EFI also using ELF? I assume this would be beneficial a=
lso there.<br>
&gt;<br>
&gt; I agree, we should not be be multiplying hacks. &nbsp;There is already=
 code<br>
&gt; adding -Wl,--build-id=3Dnone to TARGET_LDFLAGS. &nbsp;It&#39;s a macro=
<br>
&gt; grub_PROG_LD_BUILD_ID_NONE in aclocal.m4. &nbsp;What&#39;s wrong with =
it? &nbsp;Does<br>
&gt; it fail to add -Wl,--build-id=3Dnone on PowerPC or is TARGET_LDFLAGS n=
ot<br>
&gt; used to link kernel.elf?<br>
&gt;<br>
&gt; What are the symptoms caused by not using -Wl,--build-id=3Dnone?<br>
&gt;<br>
--<br>
</div><div><div></div><div class=3D"Wj3C7c">Best Regards,<br>
<br>
Manoel Abranches &lt;<a href=3D"mailto:mrabran@linux.vnet.ibm.com">mrabran@=
linux.vnet.ibm.com</a>&gt;<br>
IBM Linux Technology Center Brazil<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

------=_Part_149546_33220148.1231137483856--


