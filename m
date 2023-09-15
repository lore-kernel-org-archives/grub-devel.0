Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EAEB4EED619
	for <grub-devel@archiver.kernel.org>; Fri, 15 Sep 2023 17:16:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qhCQ0-0005sn-EE; Fri, 15 Sep 2023 13:15:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qhCPz-0005lh-71
 for grub-devel@gnu.org; Fri, 15 Sep 2023 13:15:47 -0400
Received: from mail-vk1-xa2a.google.com ([2607:f8b0:4864:20::a2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qhCPo-00038o-Nw
 for grub-devel@gnu.org; Fri, 15 Sep 2023 13:15:46 -0400
Received: by mail-vk1-xa2a.google.com with SMTP id
 71dfb90a1353d-493542a25dfso960246e0c.0
 for <grub-devel@gnu.org>; Fri, 15 Sep 2023 10:15:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1694798133; x=1695402933; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=5GzSB8PGm2p8FRjtL2AQJr+0gtyb3mBhVbGoYyISBOU=;
 b=EOeZ/yoQufQyVoe8fPVLqYY8ICTT3LdDcS6oUMkrkU3BaitOAt4RtiT7DqvaPCn/kI
 /4hhY14pjgwZOVEOf6zSc3oWDEMibvsJs3KUTZ5NMV9uZKkfEpkic8q4o8g96IncPjm9
 jkY9WhlBXu7QkxsXNG3yEv2lZbHMebRYxIyrG5rUt2YM8V6vOB16SnHNangXBxfqSGZV
 dtH1FMupnKw/pWYiX3w1hVpGqHqDljk5PttTB7FU6qjb0mZoKvI0h3oP+/FLtjn0FdQZ
 yEXnCIuL+OQBwRQ1rXwFinbhh2v2v2MMoLJHf+iiZnR+y7yGIFMBhjs/I9SbOckGH8Q8
 n1EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694798133; x=1695402933;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=5GzSB8PGm2p8FRjtL2AQJr+0gtyb3mBhVbGoYyISBOU=;
 b=eU7+KT4CfERT6F6DsXmc61goJBfNK/zE3e1zhK+7yMjVHJNx9CZDP20b8aSxXDKSyp
 YGPlJp6ziAeFyGE6U7M+jrQ45pllIqhuSVI931ubICmziMRfQWdMnQUMJTYr7rObzcCE
 JjzyrDuVGcAoZCpQMpovipMthicy/ca7dLyrE0dSnNd6juiQYhnSrGAlK6kpILtmEk/w
 s28FQZO2uRn/+2JA7cFjDuGbdyzRQqkv3HL2GAwjlU1b7G+kqcL/F0ZjBihjrgTuxZWG
 QSOqe41hMQEIh8mXiuMkxYZAVvdDSlVRSBJ2Rfe2aiQvY23XABfPy8PFi+9WKx/NZDu1
 7gqA==
X-Gm-Message-State: AOJu0Yym9d+sWXf4AXb11NZp+VHArTB86O+5IQQoa5lvfWuGAnqk/xVp
 a2QAz0+/+IwDvWDuqEQGUxNu3/zZZ/7fGu4udhUVgjs941Y=
X-Google-Smtp-Source: AGHT+IEUnn6s26f1buuT6btkChrxODjqQP9KzWRNy93OsywodqTDwOA1UGFW+rylrSJ/y8kGmAMzrNkDkQwYd86DTEo=
X-Received: by 2002:a1f:c806:0:b0:496:295a:84e with SMTP id
 y6-20020a1fc806000000b00496295a084emr2500611vkf.8.1694798132978; Fri, 15 Sep
 2023 10:15:32 -0700 (PDT)
MIME-Version: 1.0
References: <20230915041041.28315-1-nuxi@vault24.org>
 <CAEaD8JMn9f6_0YCh2DYTNOddi5rXYYNRV0iQM2ArpP27TVs5mA@mail.gmail.com>
 <ZQRjHEfFr-lKZAIp@feynman.vault24.org>
In-Reply-To: <ZQRjHEfFr-lKZAIp@feynman.vault24.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Sep 2023 19:15:23 +0200
Message-ID: <CAEaD8JOkZUq_rNOR_74CJSC6SYcwsBKv=WyJYZVO4jaM+DgK1Q@mail.gmail.com>
Subject: Re: [PATCH] Fix XFS directory extent parsing
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2a;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa2a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============3701098674673747403=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3701098674673747403==
Content-Type: multipart/alternative; boundary="000000000000aeab6a060568f0bc"

--000000000000aeab6a060568f0bc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 15 sept. 2023, 15:59, Jon DeVree <nuxi@vault24.org> a =C3=A9crit :

> On Fri, Sep 15, 2023 at 15:23:23 +0200, Vladimir 'phcoder' Serbinenko
> wrote:
> > > @@ -877,9 +883,8 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
> > >           {
> > >             struct grub_xfs_dir2_entry *direntry =3D
> > >                                         grub_xfs_first_de(dir->data,
> > > dirblock);
> > > -           int entries;
> > > -           struct grub_xfs_dirblock_tail *tail =3D
> > > -                                       grub_xfs_dir_tail(dir->data,
> > > dirblock);
> > > +           int entries =3D -1;
> > > +           char *end =3D dirblock + dirblk_size;
> > >
> >
> > Is grub_xfs_dir_tail still used? If not we can remove it
> >
>
> yeah, that is still used. This line of code just got moved down a few
> lines.
>
> > > +               /* the expected number of directory entries is only
> > > tracked for the
> > > +                * single extent case */
> > > +               if (grub_be_to_cpu32 (dir->inode.nextents) =3D=3D 1)
> > >
> > Small nit : byte-swap the const using grub_cpu_to_be32_compile_time
> rather
> > than the value.
> >
>
> You mean like this?
>
> if (dir->inode.nextents =3D=3D grub_cpu_to_be32_compile_time (1))
>
Yes

>
> --
> Jon
> Doge Wrangler
> X(7): A program for managing terminal windows. See also screen(1) and
> tmux(1).
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000aeab6a060568f0bc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 15 sept. 2023, 15:59, Jon DeVree &lt;<a href=
=3D"mailto:nuxi@vault24.org">nuxi@vault24.org</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">On Fri, Sep 15, 2023 at 15:23:23 +02=
00, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; &gt; @@ -877,9 +883,8 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,=
<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_xfs_di=
r2_entry *direntry =3D<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0grub_xfs_first_de(dir-&gt;data,<br>
&gt; &gt; dirblock);<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int entries;<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_xfs_dirbloc=
k_tail *tail =3D<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_xfs_dir_tail(dir-&gt;data,<br>
&gt; &gt; dirblock);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int entries =3D -1;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D dirblock =
+ dirblk_size;<br>
&gt; &gt;<br>
&gt; <br>
&gt; Is grub_xfs_dir_tail still used? If not we can remove it<br>
&gt; <br>
<br>
yeah, that is still used. This line of code just got moved down a few<br>
lines.<br>
<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* the ex=
pected number of directory entries is only<br>
&gt; &gt; tracked for the<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * single=
 extent case */<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_=
be_to_cpu32 (dir-&gt;inode.nextents) =3D=3D 1)<br>
&gt; &gt;<br>
&gt; Small nit : byte-swap the const using grub_cpu_to_be32_compile_time ra=
ther<br>
&gt; than the value.<br>
&gt; <br>
<br>
You mean like this?<br>
<br>
if (dir-&gt;inode.nextents =3D=3D grub_cpu_to_be32_compile_time (1))<br></b=
lockquote></div></div><div dir=3D"auto">Yes</div><div dir=3D"auto"><div cla=
ss=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
-- <br>
Jon<br>
Doge Wrangler<br>
X(7): A program for managing terminal windows. See also screen(1) and tmux(=
1).<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000aeab6a060568f0bc--


--===============3701098674673747403==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3701098674673747403==--

