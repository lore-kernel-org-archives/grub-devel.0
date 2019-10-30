Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iPn9D-0002um-Kr
	for mharc-grub-devel@gnu.org; Wed, 30 Oct 2019 08:32:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36333)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <adrian15sgd@gmail.com>) id 1iPn9A-0002uf-5A
 for grub-devel@gnu.org; Wed, 30 Oct 2019 08:32:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <adrian15sgd@gmail.com>) id 1iPn98-0006il-5x
 for grub-devel@gnu.org; Wed, 30 Oct 2019 08:32:20 -0400
Received: from mail-io1-xd30.google.com ([2607:f8b0:4864:20::d30]:38036)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <adrian15sgd@gmail.com>)
 id 1iPn95-0006et-BQ
 for grub-devel@gnu.org; Wed, 30 Oct 2019 08:32:16 -0400
Received: by mail-io1-xd30.google.com with SMTP id u8so2311814iom.5
 for <grub-devel@gnu.org>; Wed, 30 Oct 2019 05:32:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=hbhSdZgho+SYbRCUMiPn3uN10eYZ90VaD8s6bVZv+Bo=;
 b=uYnzHbAsykdNcNVY7mKjOE812GaPuiWvW0QxsMlzorPYjU6lLcpHSUciMGs3FQGc8w
 9Mpk+A2XKsQJjeXmPo0OaSRdlXcikNhIQH4mq4qoAKaU3BtoYET0dNLyE2N+gdg8Pmob
 Nt50cqtIGC28Nq0FYhKNompuyBPx0QK7IMTuELfFSAg6fWccKhN+lSuaOaTQ7YTdXmSr
 J9H5HryedIlaU97ElGkbeMHblrFw6jQ4N5VOsRI+8ghORkwhK45mBg06phiBLkvb3BPt
 wR6Z/iTRTumdYe04/2AhnNdq3LZ5UVNurVdk0LkSviCd4Yj+SZ20vF8CXlHP5r+BAae+
 ORbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=hbhSdZgho+SYbRCUMiPn3uN10eYZ90VaD8s6bVZv+Bo=;
 b=WdgrduH6LJ7cuT2OfwCaMvUzzvpKvE12asnRBADz99bRHsJlWIT3V7pj0enAgP7df/
 I9Zuz0cXjQoqfRazd3MkVI9B+R88pwt05J2VLL11FqNVkrxVmjiCZkUr2Z1Fl+wVHRWi
 ApC7RvYVjIad9oheMbYMmdbig56cXh4qfjSe8s253Uraiqk2Wttt7d5QU73mS9DHCgZ7
 oh5RAZecu70owpvdXFRv8Nv2jhw0w9YHGDKsQajsM59RVP09SJE58//yJD9IpZtoLCgn
 UNC5dUUdeiLaT+bupeDKShx8bZsqllZRCBTENPpajKMPjRmd46nyUS2tAvEbSB0mmyDp
 jhKQ==
X-Gm-Message-State: APjAAAVtnzxhhb045PC0SBvra/Ix4VtJqaq9+2rfs+169Tca06SAcitd
 qejZzptTSl171gzdN9DPewqiDAJlTQZW4UMNFtgZ2iC/
X-Google-Smtp-Source: APXvYqwtmDRr5JJNmO98wTXO37UDy7F8y7qXjGOXqsWsXvzW0VU0VhSd0Pk5zGU7L62OGRkQVQkY2a8xD76jIrZusFo=
X-Received: by 2002:a5d:8910:: with SMTP id b16mr8816038ion.157.1572438733879; 
 Wed, 30 Oct 2019 05:32:13 -0700 (PDT)
MIME-Version: 1.0
References: <20191018124318.16361-1-javierm@redhat.com>
 <20191021145619.gewxm5eys4qu2ahp@tomti.i.net-space.pl>
 <6569e1ee-36e9-b774-0332-b746d591843b@redhat.com>
 <20191022140428.ignbsxgngmq4bm6x@tomti.i.net-space.pl>
 <59a34f9e-2fa2-2702-6896-b176e2b4ad79@redhat.com>
 <20191024145042.k3zybdll6cqiydz2@tomti.i.net-space.pl>
 <f8f4ab5f-e9be-9182-5dd0-ed2bc130f9b8@redhat.com>
 <20191030121201.uo3grz7v3tjevtok@tomti.i.net-space.pl>
In-Reply-To: <20191030121201.uo3grz7v3tjevtok@tomti.i.net-space.pl>
From: adrian15 adrian15 <adrian15sgd@gmail.com>
Date: Wed, 30 Oct 2019 13:32:02 +0100
Message-ID: <CAGkQCM0R1nUzfDDCXyT58qk7izOozVc5GVyxtwtyqL417Vkjsg@mail.gmail.com>
Subject: Re: [PATCH] Enable pager by default
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Javier Martinez Canillas <javierm@redhat.com>, phcoder@gmail.com,
 Peter Jones <pjones@redhat.com>
Content-Type: multipart/alternative; boundary="00000000000029fee105961fecae"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::d30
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
X-List-Received-Date: Wed, 30 Oct 2019 12:32:22 -0000

--00000000000029fee105961fecae
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I agree.

One of the Super Grub2 Disk options consists on showing from its menu the
COPYRIGHT page... the pager variable is set to true so that the output is
paged when the cat command is run.
This usecase might not work anymore if something else than prompting a
message on the interactive screen was used.

El mi=C3=A9., 30 oct. 2019 a las 13:12, Daniel Kiper (<dkiper@net-space.pl>=
)
escribi=C3=B3:

> On Fri, Oct 25, 2019 at 11:02:04AM +0200, Javier Martinez Canillas wrote:
> > Hello Daniel,
> >
> > On 10/24/19 4:50 PM, Daniel Kiper wrote:
> >
> > [snip]
> >
> > >>
> > >> From 7c4da6295ebd3a034d1f7e32099eab33efa465d4 Mon Sep 17 00:00:00 20=
01
> > >> From: Javier Martinez Canillas <javierm@redhat.com>
> > >> Date: Tue, 22 Oct 2019 15:35:12 +0200
> > >> Subject: [PATCH v2] Add a GRUB_COMMAND_FLAG_PAGINATED to request
> paginated
> > >>  output for commands
> > >>
> > >> When user enters into the GRUB shell and tries to use help command,
> lot of
> > >> information is scrolled out of screen and the user doesn't have
> chance to
> > >> read it. Also, there isn't any information about 'set pager=3D1' at =
the
> end
> > >> of the help output, to tell the user how scrolling could be enabled.
> > >>
> > >> Since the out for some commands may not fit into a screen, add a new
> flag
> > >> GRUB_COMMAND_FLAG_PAGINATED that can be used when registering
> commands that
> > >> can be used to request the pager to be enabled while executing the
> handler.
> > >>
> > >> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> > >
> > > In general I like the idea but I think patch requires some polishing.=
..
> > >
> > > Hmmm... Still thinking about "-p" flag which allows user to choose
> > > between pager on/off. Or something which I proposed in the email to
> > > Michael...
> >
> > I'm OK with any of the other two approaches too. But it seems that
> Vladimir
> > is worried about the added complexity for these.
> >
> > I honestly think that the approach in this patch is the least bad optio=
n
> since
> > it doesn't require a special configuration or the user to do anything,
> just
> > execute the command printing a lot of stuff and get paginated output by
> default.
> >
> > Can't think why users would want to execute commands that print a lot o=
f
> messages
> > without the output being paginated, or why they would want to execute a
> command
> > like help in in batch mode. It's only useful in interactive mode.
> >
> > And also the patch is quite trivial, it already uses all the existing
> code for
> > the pager option.
> >
> > But I'll wait for the discussion to settle and a solution to be agreed
> upon,
> > before posting a new patch for this.
>
> After some thinking it seems to me that Valdimir is right and we should
> not over-complicate the solution. Let's print the message on interactive
> screen how to enable paging.
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Support free software. Donate to Super Grub Disk. Apoya el software libre.
Dona a Super Grub Disk. https://www.supergrubdisk.org/donate/

--00000000000029fee105961fecae
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div>I agree.</div><div><br></div><div>On=
e of the Super Grub2 Disk options consists on showing from its menu the COP=
YRIGHT page... the pager variable is set to true so that the output is page=
d when the cat command is run.</div><div>This usecase might not work anymor=
e if something else than prompting a message on the interactive screen was =
used.<br></div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">El mi=C3=A9., 30 oct. 2019 a las 13:12, Daniel Kiper (&lt;<=
a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt;) escribi=
=C3=B3:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Fri, =
Oct 25, 2019 at 11:02:04AM +0200, Javier Martinez Canillas wrote:<br>
&gt; Hello Daniel,<br>
&gt;<br>
&gt; On 10/24/19 4:50 PM, Daniel Kiper wrote:<br>
&gt;<br>
&gt; [snip]<br>
&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; From 7c4da6295ebd3a034d1f7e32099eab33efa465d4 Mon Sep 17 00:0=
0:00 2001<br>
&gt; &gt;&gt; From: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@=
redhat.com" target=3D"_blank">javierm@redhat.com</a>&gt;<br>
&gt; &gt;&gt; Date: Tue, 22 Oct 2019 15:35:12 +0200<br>
&gt; &gt;&gt; Subject: [PATCH v2] Add a GRUB_COMMAND_FLAG_PAGINATED to requ=
est paginated<br>
&gt; &gt;&gt;=C2=A0 output for commands<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; When user enters into the GRUB shell and tries to use help co=
mmand, lot of<br>
&gt; &gt;&gt; information is scrolled out of screen and the user doesn&#39;=
t have chance to<br>
&gt; &gt;&gt; read it. Also, there isn&#39;t any information about &#39;set=
 pager=3D1&#39; at the end<br>
&gt; &gt;&gt; of the help output, to tell the user how scrolling could be e=
nabled.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Since the out for some commands may not fit into a screen, ad=
d a new flag<br>
&gt; &gt;&gt; GRUB_COMMAND_FLAG_PAGINATED that can be used when registering=
 commands that<br>
&gt; &gt;&gt; can be used to request the pager to be enabled while executin=
g the handler.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto=
:javierm@redhat.com" target=3D"_blank">javierm@redhat.com</a>&gt;<br>
&gt; &gt;<br>
&gt; &gt; In general I like the idea but I think patch requires some polish=
ing...<br>
&gt; &gt;<br>
&gt; &gt; Hmmm... Still thinking about &quot;-p&quot; flag which allows use=
r to choose<br>
&gt; &gt; between pager on/off. Or something which I proposed in the email =
to<br>
&gt; &gt; Michael...<br>
&gt;<br>
&gt; I&#39;m OK with any of the other two approaches too. But it seems that=
 Vladimir<br>
&gt; is worried about the added complexity for these.<br>
&gt;<br>
&gt; I honestly think that the approach in this patch is the least bad opti=
on since<br>
&gt; it doesn&#39;t require a special configuration or the user to do anyth=
ing, just<br>
&gt; execute the command printing a lot of stuff and get paginated output b=
y default.<br>
&gt;<br>
&gt; Can&#39;t think why users would want to execute commands that print a =
lot of messages<br>
&gt; without the output being paginated, or why they would want to execute =
a command<br>
&gt; like help in in batch mode. It&#39;s only useful in interactive mode.<=
br>
&gt;<br>
&gt; And also the patch is quite trivial, it already uses all the existing =
code for<br>
&gt; the pager option.<br>
&gt;<br>
&gt; But I&#39;ll wait for the discussion to settle and a solution to be ag=
reed upon,<br>
&gt; before posting a new patch for this.<br>
<br>
After some thinking it seems to me that Valdimir is right and we should<br>
not over-complicate the solution. Let&#39;s print the message on interactiv=
e<br>
screen how to enable paging.<br>
<br>
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div><br clear=3D"all"><br>-- <br><div dir=3D"ltr" class=3D"g=
mail_signature"><div dir=3D"ltr"><div>Support free software. Donate to Supe=
r Grub Disk. Apoya el software libre. Dona a Super Grub Disk. <a href=3D"ht=
tps://www.supergrubdisk.org/donate/" target=3D"_blank">https://www.supergru=
bdisk.org/donate/</a></div></div></div></div>

--00000000000029fee105961fecae--

