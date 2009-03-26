Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LmvCa-0000aw-7E
	for mharc-grub-devel@gnu.org; Thu, 26 Mar 2009 15:25:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LmvCX-0000Z1-1O
	for grub-devel@gnu.org; Thu, 26 Mar 2009 15:25:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LmvCS-0000UL-8x
	for grub-devel@gnu.org; Thu, 26 Mar 2009 15:25:16 -0400
Received: from [199.232.76.173] (port=40308 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LmvCR-0000UD-NU
	for grub-devel@gnu.org; Thu, 26 Mar 2009 15:25:11 -0400
Received: from mail-fx0-f166.google.com ([209.85.220.166]:34673)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LmvCR-0002VT-2O
	for grub-devel@gnu.org; Thu, 26 Mar 2009 15:25:11 -0400
Received: by fxm10 with SMTP id 10so699682fxm.42
	for <grub-devel@gnu.org>; Thu, 26 Mar 2009 12:25:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=F8C39u2E8nlXaWtn6FQRQV0mlGmFZxsYmeB/nwHe8JM=;
	b=A5rkM3qk9bVvifsFXnaWXgz8Jp7BYimCQRdlp9DuoSHDekBJaoF3/p8QyhL8J7/uhA
	WJiCB2+QDkrK7zgMNLdzy551wMfFcbQZIISm95Jtpc5rpcSYiyYpHy7/aaHbphZbg0z1
	cEe29DJ7LhUuf7d1YcXhH38JSnLzYEK3uquNU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=pLHulPfgcUIRKpJLFa7Sgsex6M7+1acC+SGGIu4NMUI21mJTTLDfVEOKvLO1BWqxbt
	B14t/DD0E9bk8niMTaviWKu5KDKA8kAIudP+HuJWtDVMBdzC7J6UQ0KLLjmxCsyOldh0
	fAwTWoAcPXJ0g2M8CWOj5S5paUl1D6dP1HQN4=
MIME-Version: 1.0
Received: by 10.86.66.19 with SMTP id o19mr1537010fga.16.1238095509065; Thu, 
	26 Mar 2009 12:25:09 -0700 (PDT)
In-Reply-To: <fd8d61830903240358x3dedca6el378db2db776e2727@mail.gmail.com>
References: <49C780C3.4010403@gmail.com>
	<fd8d61830903231416m4f61e791vd8dc0add241113b0@mail.gmail.com>
	<49C809BB.2000006@gmail.com>
	<fd8d61830903240331q1d3901b2r41a2cece67713e32@mail.gmail.com>
	<49C8BC02.4090104@gmail.com>
	<fd8d61830903240358x3dedca6el378db2db776e2727@mail.gmail.com>
Date: Thu, 26 Mar 2009 20:25:09 +0100
Message-ID: <d7ead6de0903261225g488f57b1xf7a479200f989643@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd29824040fab04660a932f
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: multiboot on EFI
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
X-List-Received-Date: Thu, 26 Mar 2009 19:25:17 -0000

--000e0cd29824040fab04660a932f
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. Unfortunately my laptop broke down. I have a copy of all my data but
no system suitable for developement. So I'll take a break (about a week
probably) from grub2 developement.
BTW I have also some initial work on  i386/linux and i386/efi/linux
unification.

On Tue, Mar 24, 2009 at 11:58 AM, uzer cheg <usercheg@gmail.com> wrote:

> Ok. I see.
>
> So I will wait for rediffed patches and number of revision.
>
> Thank you in advance.
>
> On Tue, Mar 24, 2009 at 12:54 PM, phcoder <phcoder@gmail.com> wrote:
> > Hello. I have to write rights to svn. And even if I had I would never
> commit
> > a code in such stage (not reviewed, tested only on qemu, still in
> > developement)
> > However I'll rediff the code against HEAD when I'll have time
> >
> > uzer cheg wrote:
> >>
> >> Dear Vladimir,
> >> I tried rev 2030 and 2037.
> >> And I also had few errors on patching stage.
> >>
> >> I think it is a good idea to commit your code to head branch.
> >> I will wait for it and try it asap.
> >>
> >> Thank you.
> >>
> >> On Tue, Mar 24, 2009 at 12:14 AM, phcoder <phcoder@gmail.com> wrote:
> >>>
> >>> Try with 2030. Actually it's diffed against 2030+some of my posted and
> >>> unposted patches. If it still doesn't apply please report I'll update
> and
> >>> rediff it against HEAD.
> >>> I'm interested in behaviour of this code on real EFI however doesn't
> >>> expect
> >>> this version to be able to work completely.
> >>> x86_64-efi isn't supported by this patch yet
> >>> Also if xen uses any bios interrupts it will probably triple fault. On
> >>> IRC
> >>> we discussed a possibility of loading seabios and it's probably
> feasible
> >>> but
> >>> will take more time
> >>> uzer cheg wrote:
> >>>>
> >>>> Vladimir,
> >>>>
> >>>> First of all I'd like to say thank you for a quick feedback and
> >>>> development.
> >>>>
> >>>> I  tried to apply your patches and test it on my Apple Xserve Intel 32
> >>>> bit.
> >>>> I've done following;
> >>>>
> >>>> # svn co svn://svn.sv.gnu.org/grub/trunk/grub2
> >>>> # cd ./grub2
> >>>> # patch -b -p1 < ./uppermem.diff
> >>>> patching file conf/i386.rmk
> >>>> patching file lib/i386/uppermem.c
> >>>>  --- it's Ok
> >>>>  --- Than
> >>>> #  patch -b -p1 < ./efiboot.diff
> >>>> patching file conf/common.rmk
> >>>> Hunk #1 succeeded at 503 (offset -4 lines).
> >>>> patching file conf/i386-coreboot.rmk
> >>>> Hunk #1 succeeded at 99 with fuzz 2 (offset -3 lines).
> >>>> Hunk #2 succeeded at 200 (offset -10 lines).
> >>>> patching file conf/i386-efi.rmk
> >>>> Hunk #1 FAILED at 80.
> >>>> Hunk #2 FAILED at 103.
> >>>> ...
> >>>> etc.
> >>>>
> >>>>
> >>>> I would like to ask you for what revision of grub2 this patches where
> >>>> done?
> >>>> Do I have to checkout any specific branch of grub2?
> >>>>
> >>>> Thank you in advance.
> >>>>
> >>>> 2009/3/23 phcoder <phcoder@gmail.com>:
> >>>>>
> >>>>> Hello. Here is an initial version of patch for booting multiboot
> >>>>> kernels
> >>>>> on
> >>>>> i386-efi. No Changelog yet because it's not for inclusion yet.
> >>>>> --
> >>>>>
> >>>>> Regards
> >>>>> Vladimir 'phcoder' Serbinenko
> >>>>>
> >>>>> _______________________________________________
> >>>>> Grub-devel mailing list
> >>>>> Grub-devel@gnu.org
> >>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>>
> >>>>>
> >>>>
> >>>> _______________________________________________
> >>>> Grub-devel mailing list
> >>>> Grub-devel@gnu.org
> >>>> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>>
> >>> --
> >>>
> >>> Regards
> >>> Vladimir 'phcoder' Serbinenko
> >>>
> >>>
> >>> _______________________________________________
> >>> Grub-devel mailing list
> >>> Grub-devel@gnu.org
> >>> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>>
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > --
> >
> > Regards
> > Vladimir 'phcoder' Serbinenko
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--000e0cd29824040fab04660a932f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello. Unfortunately my laptop broke down. I have a copy of all my data but=
 no system suitable for developement. So I&#39;ll take a break (about a wee=
k probably) from grub2 developement. <br>BTW I have also some initial work =
on=A0 i386/linux and i386/efi/linux unification.<br>
<br><div class=3D"gmail_quote">On Tue, Mar 24, 2009 at 11:58 AM, uzer cheg =
<span dir=3D"ltr">&lt;<a href=3D"mailto:usercheg@gmail.com">usercheg@gmail.=
com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bor=
der-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-=
left: 1ex;">
Ok. I see.<br>
<br>
So I will wait for rediffed patches and number of revision.<br>
<br>
Thank you in advance.<br>
<div><div></div><div class=3D"h5"><br>
On Tue, Mar 24, 2009 at 12:54 PM, phcoder &lt;<a href=3D"mailto:phcoder@gma=
il.com">phcoder@gmail.com</a>&gt; wrote:<br>
&gt; Hello. I have to write rights to svn. And even if I had I would never =
commit<br>
&gt; a code in such stage (not reviewed, tested only on qemu, still in<br>
&gt; developement)<br>
&gt; However I&#39;ll rediff the code against HEAD when I&#39;ll have time<=
br>
&gt;<br>
&gt; uzer cheg wrote:<br>
&gt;&gt;<br>
&gt;&gt; Dear Vladimir,<br>
&gt;&gt; I tried rev 2030 and 2037.<br>
&gt;&gt; And I also had few errors on patching stage.<br>
&gt;&gt;<br>
&gt;&gt; I think it is a good idea to commit your code to head branch.<br>
&gt;&gt; I will wait for it and try it asap.<br>
&gt;&gt;<br>
&gt;&gt; Thank you.<br>
&gt;&gt;<br>
&gt;&gt; On Tue, Mar 24, 2009 at 12:14 AM, phcoder &lt;<a href=3D"mailto:ph=
coder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Try with 2030. Actually it&#39;s diffed against 2030+some of m=
y posted and<br>
&gt;&gt;&gt; unposted patches. If it still doesn&#39;t apply please report =
I&#39;ll update and<br>
&gt;&gt;&gt; rediff it against HEAD.<br>
&gt;&gt;&gt; I&#39;m interested in behaviour of this code on real EFI howev=
er doesn&#39;t<br>
&gt;&gt;&gt; expect<br>
&gt;&gt;&gt; this version to be able to work completely.<br>
&gt;&gt;&gt; x86_64-efi isn&#39;t supported by this patch yet<br>
&gt;&gt;&gt; Also if xen uses any bios interrupts it will probably triple f=
ault. On<br>
&gt;&gt;&gt; IRC<br>
&gt;&gt;&gt; we discussed a possibility of loading seabios and it&#39;s pro=
bably feasible<br>
&gt;&gt;&gt; but<br>
&gt;&gt;&gt; will take more time<br>
&gt;&gt;&gt; uzer cheg wrote:<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Vladimir,<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; First of all I&#39;d like to say thank you for a quick fee=
dback and<br>
&gt;&gt;&gt;&gt; development.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; I =A0tried to apply your patches and test it on my Apple X=
serve Intel 32<br>
&gt;&gt;&gt;&gt; bit.<br>
&gt;&gt;&gt;&gt; I&#39;ve done following;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; # svn co svn://<a href=3D"http://svn.sv.gnu.org/grub/trunk=
/grub2" target=3D"_blank">svn.sv.gnu.org/grub/trunk/grub2</a><br>
&gt;&gt;&gt;&gt; # cd ./grub2<br>
&gt;&gt;&gt;&gt; # patch -b -p1 &lt; ./uppermem.diff<br>
&gt;&gt;&gt;&gt; patching file conf/i386.rmk<br>
&gt;&gt;&gt;&gt; patching file lib/i386/uppermem.c<br>
&gt;&gt;&gt;&gt; =A0--- it&#39;s Ok<br>
&gt;&gt;&gt;&gt; =A0--- Than<br>
&gt;&gt;&gt;&gt; # =A0patch -b -p1 &lt; ./efiboot.diff<br>
&gt;&gt;&gt;&gt; patching file conf/common.rmk<br>
&gt;&gt;&gt;&gt; Hunk #1 succeeded at 503 (offset -4 lines).<br>
&gt;&gt;&gt;&gt; patching file conf/i386-coreboot.rmk<br>
&gt;&gt;&gt;&gt; Hunk #1 succeeded at 99 with fuzz 2 (offset -3 lines).<br>
&gt;&gt;&gt;&gt; Hunk #2 succeeded at 200 (offset -10 lines).<br>
&gt;&gt;&gt;&gt; patching file conf/i386-efi.rmk<br>
&gt;&gt;&gt;&gt; Hunk #1 FAILED at 80.<br>
&gt;&gt;&gt;&gt; Hunk #2 FAILED at 103.<br>
&gt;&gt;&gt;&gt; ...<br>
&gt;&gt;&gt;&gt; etc.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; I would like to ask you for what revision of grub2 this pa=
tches where<br>
&gt;&gt;&gt;&gt; done?<br>
&gt;&gt;&gt;&gt; Do I have to checkout any specific branch of grub2?<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Thank you in advance.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; 2009/3/23 phcoder &lt;<a href=3D"mailto:phcoder@gmail.com"=
>phcoder@gmail.com</a>&gt;:<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Hello. Here is an initial version of patch for booting=
 multiboot<br>
&gt;&gt;&gt;&gt;&gt; kernels<br>
&gt;&gt;&gt;&gt;&gt; on<br>
&gt;&gt;&gt;&gt;&gt; i386-efi. No Changelog yet because it&#39;s not for in=
clusion yet.<br>
&gt;&gt;&gt;&gt;&gt; --<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; Regards<br>
&gt;&gt;&gt;&gt;&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; _______________________________________________<br>
&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.o=
rg</a><br>
&gt;&gt;&gt;&gt;&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-=
devel" target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; _______________________________________________<br>
&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</=
a><br>
&gt;&gt;&gt;&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-deve=
l" target=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><b=
r>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; --<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Regards<br>
&gt;&gt;&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; _______________________________________________<br>
&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><b=
r>
&gt;&gt;&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" t=
arget=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" targe=
t=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
&gt; --<br>
&gt;<br>
&gt; Regards<br>
&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--000e0cd29824040fab04660a932f--


