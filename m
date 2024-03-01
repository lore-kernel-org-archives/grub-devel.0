Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 839F7C5475B
	for <grub-devel@archiver.kernel.org>; Fri,  1 Mar 2024 15:36:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rg4wF-0002Gd-5F; Fri, 01 Mar 2024 10:36:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rg4wD-0002Fo-6q
 for grub-devel@gnu.org; Fri, 01 Mar 2024 10:36:41 -0500
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rg4w7-0003Ts-JC
 for grub-devel@gnu.org; Fri, 01 Mar 2024 10:36:40 -0500
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2d275e63590so30002861fa.2
 for <grub-devel@gnu.org>; Fri, 01 Mar 2024 07:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1709307392; x=1709912192; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=RzCbaCJrz9EMuFTrZJQatKHhTVi+3RTtE14YV1Kb4Q4=;
 b=WpAkxjRfZjOXLeY2v3erWoe4Fr3LxHXi91lXQ+kbbuN8hnOWM8d78PI+71k9WPtTt+
 RFgHfz8dElmsuC48u4F5uDXTcLj1zErBYTMKuOIBzuwKcO6DJkkt03sCqEGTbcpKcCKZ
 6B5LnVgxp0OpC5gyRyNQlErbHQBo1ngvjsPEo7xMP35MrW9sHVCqhSeMGhfypGVeWhrL
 Ux0sux+NY4WDLgB5q7OGbIA7wSsFxUNuBjHXQkAgtQjpTMZ/Dq7eRxGLtDaGsOxhjc2L
 9JiW32XF5kl33CEkPKCFul6ns+X3lg5FpcM+1Mwap6wkXOF7/26bzlgHA7cdFfyyUX2F
 YvqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1709307392; x=1709912192;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=RzCbaCJrz9EMuFTrZJQatKHhTVi+3RTtE14YV1Kb4Q4=;
 b=E4u4umWUJVgkzOBwShuf5x4Gxo7F6j8GsTiU+T/9g2sUPuslb/STknXxiXBEQttArU
 9+WlFasF4Xr9BfyQb+kHWiut1jrO+qH/Syn8pODqdjswe8+9Zz/XVTmP00YpmHg5jBgu
 n1NAYS5bgrOvl0Yf0+Hr4ctpfEHZaAspZYaSL1lALlH1f2RQXzlqry8w9j/fZwNu5EqG
 m3vYuzX+jb+opQXYnkfzz7VACmHdDOcV5izd3JAza2qwSK2z3t6kNxSFZg6X7e6l7XDz
 owsj4rPmtNDbGvTuBRYNjEIhigylvCWlhWaefg7KwX+5iF5TmrF+UJIZLb9jfx7+cjS8
 Uafw==
X-Gm-Message-State: AOJu0YzcNRevi4lZ+93zKflKSK0ExJDBjYqZy3San0d55gl8vNyC/T6c
 baCZHzdw6IDMb2wIeRhkxnTo8slqFo1GX4QvXWA+I5pwZA4mgDmMM/PYR8NBwIEurhcNt/rGMIM
 qWXjz7UwYaAdYTPN4wH4B7gDShb4=
X-Google-Smtp-Source: AGHT+IE0Jb8TMKL8Cfli0yN5WQjmU1Q+6G4zvDJMqSZmUoDonFvOaGdRBZnF2lyGqoN6ExW7pQnZucUojEEUwmvMq+I=
X-Received: by 2002:a2e:3c05:0:b0:2d2:b929:9388 with SMTP id
 j5-20020a2e3c05000000b002d2b9299388mr1433846lja.22.1709307391388; Fri, 01 Mar
 2024 07:36:31 -0800 (PST)
MIME-Version: 1.0
References: <cover.1692039025.git.development@efficientek.com>
 <CAEaD8JN-PTdtjYpFWQGvgcpykDEzSQTP2rO==xChq2gXzJQ8fQ@mail.gmail.com>
 <20230914150800.2d183b58@crass-HP-ZBook-15-G2>
 <20231006022544.10f897c6@crass-HP-ZBook-15-G2>
In-Reply-To: <20231006022544.10f897c6@crass-HP-ZBook-15-G2>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 1 Mar 2024 18:36:20 +0300
Message-ID: <CAEaD8JPeaq-2iPJ9Fc45dZFdK+LYSrjkbQry0XxigK091_9d7g@mail.gmail.com>
Subject: Re: [PATCH 0/4] More ls improvements
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============6851723846834074172=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6851723846834074172==
Content-Type: multipart/alternative; boundary="000000000000e032a606129b23b5"

--000000000000e032a606129b23b5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 6 oct. 2023, 10:25, Glenn Washburn <development@efficientek.com> a
=C3=A9crit :

> On Thu, 14 Sep 2023 15:08:00 -0500
> Glenn Washburn <development@efficientek.com> wrote:
>
> > On Thu, 14 Sep 2023 17:37:10 +0200
> > "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> wrote:
> >
> > > Le lun. 14 ao=C3=BBt 2023, 20:58, Glenn Washburn <
> development@efficientek.com> a
> > > =C3=A9crit :
> > >
> > > > Currently when given a path to a file, ls will open the file to
> determine
> > > > if its is valid and then run the appropriate print function, in
> contrast to
> > > > directory arguments that use the directory iterator and callback on
> each
> > > > file. One issue with this is that opening a file does not allow
> access to
> > > > its modification time information, whereas the info object from the
> > > > callback
> > > > called by the directory iterator does and the longlist print
> function will
> > > > print the modification time if present. The result is that when
> longlisting
> > > > ls arguments, directory arguments show moditication times but file
> > > > arguments
> > > > do not. Patch 2 rectifies this an in the process simplifies the cod=
e
> path
> > > > by using the directory iterator for file arguments as well.
> > > >
> > > > The implementation of patch 2 exposed a bug in grub_disk_read()
> which is
> > > > fixed in patch 1.
> > > >
> > > > Patches 3 and 4 aim to make the output of GRUB's ls look more like
> GNU's
> > > > ls output. And patch 4 also fixes an issue where there are blank
> lines
> > > > between consecutive file arguments.
> > > >
> > > > Glenn
> > > >
> > > > Glenn Washburn (4):
> > > >   disk: Reset grub_errno upon entering grub_disk_read()
> > > >
> > > Where does the error come from? We generally prefer to have
> > > grub_print_error() (better) or resetting grib_errno after the error i=
s
> > > produced rather than blanketly reset grub_errno at the beginning
> >
> > Take a look at patch 2, you'll see that the changes add another
> > (fs->fs_dir)(...). This added line is in an "if" block that is only
> > entered when grub_errno is not GRUB_ERR_SUCCESS. So under normal and
> > expected conditions, grub_errno will be set (when there are
> > non-directory arguments). This error is more of a flag than a real
> > error that should be shown the user.
> >
> > The preferred usage policy of grub_errno that you suggest is aligned
> > with "man errno". So it has that going for it. I don't particularly
>
> Actually, I take that back. My reading of the man page leads me to
> conclude that library calls can do what they wish with errno, so I
> think clearing it as in this patch is perfectly reasonable. The man
> page states, if the errno needs to be used across another library call,
> then it must be saved. The same should be expected of grub calls. I'll
> admit its a bit of an apples and oranges comparison, but this makes
> sense to me.
>


While grub_errno is named after posix, it's not designed in the same way.
It's more in line with the design of exceptions. I agree that this
situation is unfortunate and ideally we need to change it centrally. Let me
start a separate thread with possible options for this.

>
> > like it because, for one, I've seen odd read failures in the past that
> > I suspect are due to read returning with an error, when it actually
> > succeed. So it can give false positives that doesn't make sense and are
> > hard to track down. I see a few options here:
> >
> > 1. Have read() return err, instead of grub_errno, but that has a couple
> > problems. First, it probably will then ignore error from the cache
> > code. And second, I've not checked for usages of read() where
> > grub_errno is checked instead of the return value for error, but those
> > might exist as well.
> >
> > 2. Set grub_errno before every call to read(). But then that's not
> > really different that doing that at the start of the function.
> >
> > 3. A compromise option could be to output to the debug log a message
> > saying that read was called with grub_errno set. But that can easily be
> > overflowed, so it might not be noticed. And even if it is seen, what yo=
u
> > really care about is the caller, but is there a good way to get that
> > without having a debugger already attached? When the backtrace
> > functionality works again (perhaps soon), that could be used, but only
> > on x86.
> >
> > 4. In this specific instance set grub_errno before calling fs->fs_dir,
> > but then we still have the potential for this issue to exist elsewhere.
> > I believe I saw this happening on ppc when running one of the tests (I
> > think the functional test). But couldn't get to the bottom of it and no=
w
> > I can't reproduce it (ie it probably got hidden rather than fixed).
> >
> > If the concern is breaking things that currently work, we could opt for
> > option (4) with an eye to using option (1) after the release, giving
> > more focused testing. FWIW, I ran the tests for nearly all supported
> > architectures (notably not MIP, Loongson, or IA64) and no tests fails
> > because of this change. Also, I've been using this on x86 and seen no
> > issues because of it.
> >
> > Glenn
> >
> > > >   commands/ls: Allow printing mtime for file arguments
> > > >   commands/ls: Add directory header for dir args and print full pat=
hs
> > > >     for file args
> > > >   commands/ls: Proper line breaks between arguments
> > > >
> > > >  grub-core/commands/ls.c | 117
> +++++++++++++++++++++++-----------------
> > > >  grub-core/kern/disk.c   |   2 +
> > > >  2 files changed, 71 insertions(+), 48 deletions(-)
> > > >
> > > > --
> > > > 2.34.1
> > > >
> > > >
> > > > _______________________________________________
> > > > Grub-devel mailing list
> > > > Grub-devel@gnu.org
> > > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > > >
>

--000000000000e032a606129b23b5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 6 oct. 2023, 10:25, Glenn Washburn &lt;<a href=
=3D"mailto:development@efficientek.com">development@efficientek.com</a>&gt;=
 a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Thu, 14 Sep=
 2023 15:08:00 -0500<br>
Glenn Washburn &lt;<a href=3D"mailto:development@efficientek.com" target=3D=
"_blank" rel=3D"noreferrer">development@efficientek.com</a>&gt; wrote:<br>
<br>
&gt; On Thu, 14 Sep 2023 17:37:10 +0200<br>
&gt; &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mailt=
o:phcoder@gmail.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com=
</a>&gt; wrote:<br>
&gt; <br>
&gt; &gt; Le lun. 14 ao=C3=BBt 2023, 20:58, Glenn Washburn &lt;<a href=3D"m=
ailto:development@efficientek.com" target=3D"_blank" rel=3D"noreferrer">dev=
elopment@efficientek.com</a>&gt; a<br>
&gt; &gt; =C3=A9crit :<br>
&gt; &gt; <br>
&gt; &gt; &gt; Currently when given a path to a file, ls will open the file=
 to determine<br>
&gt; &gt; &gt; if its is valid and then run the appropriate print function,=
 in contrast to<br>
&gt; &gt; &gt; directory arguments that use the directory iterator and call=
back on each<br>
&gt; &gt; &gt; file. One issue with this is that opening a file does not al=
low access to<br>
&gt; &gt; &gt; its modification time information, whereas the info object f=
rom the<br>
&gt; &gt; &gt; callback<br>
&gt; &gt; &gt; called by the directory iterator does and the longlist print=
 function will<br>
&gt; &gt; &gt; print the modification time if present. The result is that w=
hen longlisting<br>
&gt; &gt; &gt; ls arguments, directory arguments show moditication times bu=
t file<br>
&gt; &gt; &gt; arguments<br>
&gt; &gt; &gt; do not. Patch 2 rectifies this an in the process simplifies =
the code path<br>
&gt; &gt; &gt; by using the directory iterator for file arguments as well.<=
br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; The implementation of patch 2 exposed a bug in grub_disk_rea=
d() which is<br>
&gt; &gt; &gt; fixed in patch 1.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Patches 3 and 4 aim to make the output of GRUB&#39;s ls look=
 more like GNU&#39;s<br>
&gt; &gt; &gt; ls output. And patch 4 also fixes an issue where there are b=
lank lines<br>
&gt; &gt; &gt; between consecutive file arguments.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Glenn<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Glenn Washburn (4):<br>
&gt; &gt; &gt;=C2=A0 =C2=A0disk: Reset grub_errno upon entering grub_disk_r=
ead()<br>
&gt; &gt; &gt;<br>
&gt; &gt; Where does the error come from? We generally prefer to have<br>
&gt; &gt; grub_print_error() (better) or resetting grib_errno after the err=
or is<br>
&gt; &gt; produced rather than blanketly reset grub_errno at the beginning<=
br>
&gt; <br>
&gt; Take a look at patch 2, you&#39;ll see that the changes add another<br=
>
&gt; (fs-&gt;fs_dir)(...). This added line is in an &quot;if&quot; block th=
at is only<br>
&gt; entered when grub_errno is not GRUB_ERR_SUCCESS. So under normal and<b=
r>
&gt; expected conditions, grub_errno will be set (when there are<br>
&gt; non-directory arguments). This error is more of a flag than a real<br>
&gt; error that should be shown the user.<br>
&gt; <br>
&gt; The preferred usage policy of grub_errno that you suggest is aligned<b=
r>
&gt; with &quot;man errno&quot;. So it has that going for it. I don&#39;t p=
articularly<br>
<br>
Actually, I take that back. My reading of the man page leads me to<br>
conclude that library calls can do what they wish with errno, so I<br>
think clearing it as in this patch is perfectly reasonable. The man<br>
page states, if the errno needs to be used across another library call,<br>
then it must be saved. The same should be expected of grub calls. I&#39;ll<=
br>
admit its a bit of an apples and oranges comparison, but this makes<br>
sense to me.<br></blockquote></div></div><div dir=3D"auto"><br></div><div d=
ir=3D"auto"><br></div><div dir=3D"auto">While grub_errno is named after pos=
ix, it&#39;s not designed in the same way. It&#39;s more in line with the d=
esign of exceptions. I agree that this situation is unfortunate and ideally=
 we need to change it centrally. Let me start a separate thread with possib=
le options for this.</div><div dir=3D"auto"><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex">
<br>
&gt; like it because, for one, I&#39;ve seen odd read failures in the past =
that<br>
&gt; I suspect are due to read returning with an error, when it actually<br=
>
&gt; succeed. So it can give false positives that doesn&#39;t make sense an=
d are<br>
&gt; hard to track down. I see a few options here:<br>
&gt; <br>
&gt; 1. Have read() return err, instead of grub_errno, but that has a coupl=
e<br>
&gt; problems. First, it probably will then ignore error from the cache<br>
&gt; code. And second, I&#39;ve not checked for usages of read() where<br>
&gt; grub_errno is checked instead of the return value for error, but those=
<br>
&gt; might exist as well.<br>
&gt; <br>
&gt; 2. Set grub_errno before every call to read(). But then that&#39;s not=
<br>
&gt; really different that doing that at the start of the function.<br>
&gt; <br>
&gt; 3. A compromise option could be to output to the debug log a message<b=
r>
&gt; saying that read was called with grub_errno set. But that can easily b=
e<br>
&gt; overflowed, so it might not be noticed. And even if it is seen, what y=
ou<br>
&gt; really care about is the caller, but is there a good way to get that<b=
r>
&gt; without having a debugger already attached? When the backtrace<br>
&gt; functionality works again (perhaps soon), that could be used, but only=
<br>
&gt; on x86.<br>
&gt; <br>
&gt; 4. In this specific instance set grub_errno before calling fs-&gt;fs_d=
ir,<br>
&gt; but then we still have the potential for this issue to exist elsewhere=
.<br>
&gt; I believe I saw this happening on ppc when running one of the tests (I=
<br>
&gt; think the functional test). But couldn&#39;t get to the bottom of it a=
nd now<br>
&gt; I can&#39;t reproduce it (ie it probably got hidden rather than fixed)=
.<br>
&gt; <br>
&gt; If the concern is breaking things that currently work, we could opt fo=
r<br>
&gt; option (4) with an eye to using option (1) after the release, giving<b=
r>
&gt; more focused testing. FWIW, I ran the tests for nearly all supported<b=
r>
&gt; architectures (notably not MIP, Loongson, or IA64) and no tests fails<=
br>
&gt; because of this change. Also, I&#39;ve been using this on x86 and seen=
 no<br>
&gt; issues because of it.<br>
&gt; <br>
&gt; Glenn<br>
&gt; <br>
&gt; &gt; &gt;=C2=A0 =C2=A0commands/ls: Allow printing mtime for file argum=
ents<br>
&gt; &gt; &gt;=C2=A0 =C2=A0commands/ls: Add directory header for dir args a=
nd print full paths<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 =C2=A0for file args<br>
&gt; &gt; &gt;=C2=A0 =C2=A0commands/ls: Proper line breaks between argument=
s<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 grub-core/commands/ls.c | 117 +++++++++++++++++++++++-=
----------------<br>
&gt; &gt; &gt;=C2=A0 grub-core/kern/disk.c=C2=A0 =C2=A0|=C2=A0 =C2=A02 +<br=
>
&gt; &gt; &gt;=C2=A0 2 files changed, 71 insertions(+), 48 deletions(-)<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; --<br>
&gt; &gt; &gt; 2.34.1<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; _______________________________________________<br>
&gt; &gt; &gt; Grub-devel mailing list<br>
&gt; &gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=
=3D"noreferrer">Grub-devel@gnu.org</a><br>
&gt; &gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel=
" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mai=
lman/listinfo/grub-devel</a><br>
&gt; &gt; &gt;<br>
</blockquote></div></div></div>

--000000000000e032a606129b23b5--


--===============6851723846834074172==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6851723846834074172==--

