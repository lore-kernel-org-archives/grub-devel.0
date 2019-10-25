Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNtOd-0002Iw-Hu
	for mharc-grub-devel@gnu.org; Fri, 25 Oct 2019 02:48:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37233)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iNtOY-0002AU-To
 for grub-devel@gnu.org; Fri, 25 Oct 2019 02:48:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iNtOW-0003xC-V9
 for grub-devel@gnu.org; Fri, 25 Oct 2019 02:48:22 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:42327)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iNtOW-0003vx-Le
 for grub-devel@gnu.org; Fri, 25 Oct 2019 02:48:20 -0400
Received: by mail-ed1-x542.google.com with SMTP id s20so947544edq.9
 for <grub-devel@gnu.org>; Thu, 24 Oct 2019 23:48:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=HGQFjUvjoBRl3juS10EMyY/CkuWESYIp8KFaN5o+VYg=;
 b=nuRY7r8bSuvIMu9+xc2MWjJfloGqqMZfsFAvTcngeXe5TqQ/9Z5GeQX505XdsSojq3
 kO02nr+P2LHr4DlcCjg8zv3sNsgdRohOXs0W8kWF6vr1s0y19TRs6aJrRR2w4aaJ0gDW
 7PZ2Y25AM2585WV5DmEAr3j5qIwn4j3LVf3aVpNBB30pLBOjFy349gzY9OOTjUuXconM
 SNN3xeXCDDTeA913tz89rbPizyJdczJrxEs5qDYRs+0xIlg6nWh/r2SobPhCAdNNn5XE
 xb7ns626RQTHFK5DbRlv9U6L87EqzrXr50RxEdb1kOlwlbYxdG4aYKa28TJiriQw+ahx
 S5Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=HGQFjUvjoBRl3juS10EMyY/CkuWESYIp8KFaN5o+VYg=;
 b=K4JSxYQxU7ja6o9gBBCuuRjh8p0669e3o5Bu3nKqhx/fTmHshE9GDleOul/OxkfJYY
 eR10H5lSOAfh+F22dwIT2u6ITxqkeZTV10nkRcVRD7/HHR4rGLpeNwHBti3E3dQGAOo1
 ih/klkl1+UCvI5HLthiMUWGO+lHDxZYM/pA1Hp5QMBq/lJFhynOWNppMpqFeC5tXEcnV
 UJEbQs08XIq5bZgg62/NEkp44sPfRMrIdRPu9eI3L0Z5bzTQsAuz+K/Kp6AP9bVZngqV
 b8R7/C/jRyUYkWBdITInuJwNcJsDCeiTb1LelFviezrW8EwRZsf65fdWaWbmM4PgY+Rw
 OyRg==
X-Gm-Message-State: APjAAAUHakU9sOCzDtXPyYihqM5dzCIx1BwYeND4nhlBZbZ0FYd3Nrgk
 KpaMjMwE4g2TyNfIRdyR/lb/GQEbyxT8gQU4t7+bCJik
X-Google-Smtp-Source: APXvYqxoVxwOGvRLG7UtLcYbbjvU0ZFcAvmp/7/7eiTl7grAXYNJYcppbOPLEr14INTKDCrEEIEpeDC4fjS/Os7cyog=
X-Received: by 2002:a05:6402:1614:: with SMTP id
 f20mr2211405edv.202.1571986098797; 
 Thu, 24 Oct 2019 23:48:18 -0700 (PDT)
MIME-Version: 1.0
References: <20191018124318.16361-1-javierm@redhat.com>
 <20191021145619.gewxm5eys4qu2ahp@tomti.i.net-space.pl>
 <6569e1ee-36e9-b774-0332-b746d591843b@redhat.com>
 <20191022140428.ignbsxgngmq4bm6x@tomti.i.net-space.pl>
 <20191024065440.GB8270@mazu>
 <20191024143909.ebhal3kbt2nt43qg@tomti.i.net-space.pl>
 <20191025061632.GA16881@mazu>
In-Reply-To: <20191025061632.GA16881@mazu>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 25 Oct 2019 08:48:05 +0200
Message-ID: <CAEaD8JMfb1mJ_d27b0ii5zXcWsb21TX7m4z9hGqR+jkxQb-acg@mail.gmail.com>
Subject: Re: [PATCH] Enable pager by default
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000002bf130595b6897b"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::542
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 25 Oct 2019 06:48:25 -0000

--00000000000002bf130595b6897b
Content-Type: text/plain; charset="UTF-8"

On Fri, 25 Oct 2019, 08:20 Michael Chang, <MChang@suse.com> wrote:

> On Thu, Oct 24, 2019 at 04:39:09PM +0200, Daniel Kiper wrote:
> > On Thu, Oct 24, 2019 at 06:54:53AM +0000, Michael Chang wrote:
> > > On Tue, Oct 22, 2019 at 04:04:28PM +0200, Daniel Kiper wrote:
> > > > On Tue, Oct 22, 2019 at 10:30:20AM +0200, Javier Martinez Canillas
> wrote:
> > > > > Hello Daniel,
> > > > >
> > > > > On 10/21/19 4:56 PM, Daniel Kiper wrote:
> > > > > > On Fri, Oct 18, 2019 at 02:43:18PM +0200, Javier Martinez
> Canillas wrote:
> > > > > >> From: Peter Jones <pjones@redhat.com>
> > > > > >>
> > > > > >> When user enters into the GRUB shell and tries to use help
> command, lot of
> > > > > >> information is scrolled out of screen and the user doesn't have
> chance to
> > > > > >> read it. Also, there isn't any information about 'set pager=1'
> at the end
> > > > > >> of the help output, to tell the user how scrolling could be
> enabled.
> > > > > >>
> > > > > >> So just enable pager by default which leads to a much better
> experience.
> > > > > >
> > > > > > Hmmm... What will happen if a command produce tons of output
> during boot
> > > > > > process? I am afraid that it will hang indefinitely waiting for
> an user
> > > > > > input. This should not happen. So, I tend to agree that current
> help
> > > > > > command behavior is annoying but I do not like the solution.
> > > > >
> > > > > Ok. I'll then explore having a paginated output only for the help
> command
> > > > > instead of globally enabling it by default.
> > > >
> > > > Great! Though I would think about something which can be used also in
> > > > other commands producing a lot of output. Maybe we should introduce
> "-p"
> > > > (pause) command line option for such commands. And I am not against
> > > > using existing code to do a pause. We just have to do it carefully.
> > >
> > > I'd like to add option to the list, which is grub could provide the
> > > information to have the commands able to tell they are executed in
> > > shell's interactive (aka command-line) or batch mode. After they could
> > > turn on/off paginated output according to the shell mode they are with.
> >
> > Sounds interesting. However, I would go further. If pager == 1 and we are
> > in batch mode then paging is inactive. If pager == 2 and we are in batch
> > mode then paging is active. If we are in interactive mode then if
> > pager != 0 then paging is active.
>
> I agree completely. In this way we no longer have to worry about setting
> page=1 would disrupt boot process as some command output could go overly
> log and at the same time setting page=2 could enforce paginated output
> everywhere, like what is working now. :)
>
This increases complexity. Like what is batch mode. Is running sourcefile
batch or no? There will be edge cases like this. More complexity is more
risk. Moreover in this case the risk is not contained unlike in e.g.
filesystem modules that are not even loaded unless needed. Also it fails at
informing the user. In fact it does the opposite by making it more
confusing at first glance. Informing the user on welcome message is better

>
> Thanks,
> Michael
>
> >
> > Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000002bf130595b6897b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Fri, 25 Oct 2019, 08:20 Michael Chang, &lt;<a href=
=3D"mailto:MChang@suse.com">MChang@suse.com</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">On Thu, Oct 24, 2019 at 04:39:09PM +0200, Daniel Ki=
per wrote:<br>
&gt; On Thu, Oct 24, 2019 at 06:54:53AM +0000, Michael Chang wrote:<br>
&gt; &gt; On Tue, Oct 22, 2019 at 04:04:28PM +0200, Daniel Kiper wrote:<br>
&gt; &gt; &gt; On Tue, Oct 22, 2019 at 10:30:20AM +0200, Javier Martinez Ca=
nillas wrote:<br>
&gt; &gt; &gt; &gt; Hello Daniel,<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; On 10/21/19 4:56 PM, Daniel Kiper wrote:<br>
&gt; &gt; &gt; &gt; &gt; On Fri, Oct 18, 2019 at 02:43:18PM +0200, Javier M=
artinez Canillas wrote:<br>
&gt; &gt; &gt; &gt; &gt;&gt; From: Peter Jones &lt;<a href=3D"mailto:pjones=
@redhat.com" target=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;=
<br>
&gt; &gt; &gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt; &gt; &gt;&gt; When user enters into the GRUB shell and tries=
 to use help command, lot of<br>
&gt; &gt; &gt; &gt; &gt;&gt; information is scrolled out of screen and the =
user doesn&#39;t have chance to<br>
&gt; &gt; &gt; &gt; &gt;&gt; read it. Also, there isn&#39;t any information=
 about &#39;set pager=3D1&#39; at the end<br>
&gt; &gt; &gt; &gt; &gt;&gt; of the help output, to tell the user how scrol=
ling could be enabled.<br>
&gt; &gt; &gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt; &gt; &gt;&gt; So just enable pager by default which leads to=
 a much better experience.<br>
&gt; &gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; Hmmm... What will happen if a command produce tons=
 of output during boot<br>
&gt; &gt; &gt; &gt; &gt; process? I am afraid that it will hang indefinitel=
y waiting for an user<br>
&gt; &gt; &gt; &gt; &gt; input. This should not happen. So, I tend to agree=
 that current help<br>
&gt; &gt; &gt; &gt; &gt; command behavior is annoying but I do not like the=
 solution.<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Ok. I&#39;ll then explore having a paginated output onl=
y for the help command<br>
&gt; &gt; &gt; &gt; instead of globally enabling it by default.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Great! Though I would think about something which can be use=
d also in<br>
&gt; &gt; &gt; other commands producing a lot of output. Maybe we should in=
troduce &quot;-p&quot;<br>
&gt; &gt; &gt; (pause) command line option for such commands. And I am not =
against<br>
&gt; &gt; &gt; using existing code to do a pause. We just have to do it car=
efully.<br>
&gt; &gt;<br>
&gt; &gt; I&#39;d like to add option to the list, which is grub could provi=
de the<br>
&gt; &gt; information to have the commands able to tell they are executed i=
n<br>
&gt; &gt; shell&#39;s interactive (aka command-line) or batch mode. After t=
hey could<br>
&gt; &gt; turn on/off paginated output according to the shell mode they are=
 with.<br>
&gt; <br>
&gt; Sounds interesting. However, I would go further. If pager =3D=3D 1 and=
 we are<br>
&gt; in batch mode then paging is inactive. If pager =3D=3D 2 and we are in=
 batch<br>
&gt; mode then paging is active. If we are in interactive mode then if<br>
&gt; pager !=3D 0 then paging is active.<br>
<br>
I agree completely. In this way we no longer have to worry about setting<br=
>
page=3D1 would disrupt boot process as some command output could go overly<=
br>
log and at the same time setting page=3D2 could enforce paginated output<br=
>
everywhere, like what is working now. :)<br></blockquote></div></div><div d=
ir=3D"auto">This increases complexity. Like what is batch mode. Is running =
sourcefile batch or no? There will be edge cases like this. More complexity=
 is more risk. Moreover in this case the risk is not contained unlike in e.=
g. filesystem modules that are not even loaded unless needed. Also it fails=
 at informing the user. In fact it does the opposite by making it more conf=
using at first glance. Informing the user on welcome message is better</div=
><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">
<br>
Thanks,<br>
Michael<br>
<br>
&gt; <br>
&gt; Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000002bf130595b6897b--

