Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B77ABCFC279
	for <grub-devel@archiver.kernel.org>; Tue, 15 Oct 2024 09:02:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0dQn-0004yI-4o; Tue, 15 Oct 2024 05:01:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t0dQk-0004xl-Ee
 for grub-devel@gnu.org; Tue, 15 Oct 2024 05:01:26 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1t0dQh-0000mb-B9
 for grub-devel@gnu.org; Tue, 15 Oct 2024 05:01:26 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2fb5be4381dso5582041fa.2
 for <grub-devel@gnu.org>; Tue, 15 Oct 2024 02:01:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728982880; x=1729587680; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=AyKrybXx5xnuCQ9Qa/T0V7tdQDJ4SOsmzHdq+Y3f7XU=;
 b=Zf5NWeJWy9CbJJrh5Xjt6kMC06sL8/Im5K8YHi+k61CRtWRqA2ei5m6feXdncs3O8p
 DR1X1ZDxutpdahD2kphpVUSrfiiQ9WH4nyA0zhiGOX241zjzfrgW7Mu3pOqE0jD+/I+o
 xVeZADxNlOSfjWtMHMAd+uw/zgoJ0b87YxlMs5S7v+901dCVIQvSFm4Zpll8zkMgFqFY
 452nDS6ORtianFK0ncTOQWmLunrU09tAimd3oFvLgjWGs7hF3g11gFRpV8ohWo/unIiv
 czFUaZKD25zUnPG5+5PilhgBolfe7hJ0YJrCsjyzq2QfVl7vDj7JFQEmOmwrWhrNZNQX
 UZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728982880; x=1729587680;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=AyKrybXx5xnuCQ9Qa/T0V7tdQDJ4SOsmzHdq+Y3f7XU=;
 b=Kt3vnXeN2aGMsrt27lxBe1pwAPfo9nFfBqq7xv6jIYUqwnBH3QVxz472febHG++3tf
 J86fP4D0etkpOazVuDwgHVn3MtYcKLNIas04v/1UJNIx/SxIdub7n026i3vM3izmujPX
 BiauWu7BaxW+q42dJbACk2USJ1eKbYjs/tF1yXfmbkJZcs4clyAxdm7M932wvseRAWTi
 9995l2n1VkmDv/DqN5f0mrfYGNtEczthv3GkoodQARzBG/isucBPOrdKzeO7Y8ys8OOY
 yEyqIoVwptm6pPrL6f36RG+QNltiqf46LEhDkWpDx2E9GLFHQ0JLIYfSpn6biyq2Pgfy
 /J4A==
X-Gm-Message-State: AOJu0YzX6SHvtNunbPU7nPKMDgkkkqv7pWl5hkCfrhVL+r7e/iyOuuiW
 4NPwRBvIdFJ4sXQvL5RrJccef4IOiJ3uACt5Oe+EnlpJLCPGjJk0OhCZgWLLQLwyLkrm31ebZfM
 jACYPCmEF+/23I5qDZlmHqeNk6fH+1A==
X-Google-Smtp-Source: AGHT+IHO/f6UMkBRWWSEmHExXThDgVfldRFXlcPTdRYRiqBVVEYfYyfmdplz+myY58mAYUwRdzACj0QVSaj2vvYPm4M=
X-Received: by 2002:a05:651c:2220:b0:2fb:3e27:cbef with SMTP id
 38308e7fff4ca-2fb3e27cd88mr47905591fa.23.1728982880117; Tue, 15 Oct 2024
 02:01:20 -0700 (PDT)
MIME-Version: 1.0
References: <20241010214334.1749167-1-lsandova@redhat.com>
 <20241010214334.1749167-9-lsandova@redhat.com>
 <5f6i6yz3izeai6jeznpe3n35s2tcale2sgg25zrrfctdjb3ndu@p6pbhieyzgby>
In-Reply-To: <5f6i6yz3izeai6jeznpe3n35s2tcale2sgg25zrrfctdjb3ndu@p6pbhieyzgby>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 15 Oct 2024 12:01:08 +0300
Message-ID: <CAEaD8JNtA_gBOg-WsyK+rF7K20LGZaiQY+Gj9yBmfRM58-RDow@mail.gmail.com>
Subject: Re: [PATCH v3 08/16] normal: Add fw_path variable (revised)
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============5533917802873169578=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5533917802873169578==
Content-Type: multipart/alternative; boundary="000000000000646d6a06248032d0"

--000000000000646d6a06248032d0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 15 oct. 2024, 08:24, Michael Chang via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> On Thu, Oct 10, 2024 at 03:43:26PM GMT, Leo Sandoval wrote:
> > From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
> >
> > This patch makes grub look for its config file on efi where the app was
> > found. It was originally written by Matthew Garrett, and adapted to fix
> the
> > "No modules are loaded on grub2 network boot" issue:
> >
> > https://bugzilla.redhat.com/show_bug.cgi?id=3D857936
> >
> > Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
> > Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> > ---
> >  grub-core/kern/main.c   | 13 ++++++-------
> >  grub-core/normal/main.c | 25 ++++++++++++++++++++++++-
> >  2 files changed, 30 insertions(+), 8 deletions(-)
> >
> > diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c
> > index 731c07c29..463dafdba 100644
> > --- a/grub-core/kern/main.c
> > +++ b/grub-core/kern/main.c
> > @@ -128,16 +128,15 @@ grub_set_prefix_and_root (void)
> >
> >    grub_machine_get_bootlocation (&fwdevice, &fwpath);
> >
> > -  if (fwdevice)
> > +  if (fwdevice && fwpath)
> >      {
> > -      char *cmdpath;
> > +      char *fw_path;
> >
> > -      cmdpath =3D grub_xasprintf ("(%s)%s", fwdevice, fwpath ? : "");
> > -      if (cmdpath)
> > +      fw_path =3D grub_xasprintf ("(%s)/%s", fwdevice, fwpath);
> > +      if (fw_path)
> >       {
> > -       grub_env_set ("cmdpath", cmdpath);
> > -       grub_env_export ("cmdpath");
> > -       grub_free (cmdpath);
> > +       grub_env_set ("fw_path", fw_path);
> > +       grub_free (fw_path);
>
>
> I believe $cmdpath is an important and well-known public variable. It is
> officially documented [1], and therefore, it shouldn't be removed or
> renamed without formal notice.
>
> A quick google search [2] shows many references to $cmdpath, and many
> custom grub scripts would rely on it to function properly.
>
My thoughts exactly. I totally agree.

>
> IMHO removing or renaming it would introduce a breaking change. Adding
> $fw_path would be fine, but it's unclear to me why that would be
> necessary either.
>
> [1]
> https://www.gnu.org/software/grub/manual/grub/html_node/cmdpath.html
>
> [2]
> https://wiki.archlinux.org/title/GRUB/Tips_and_tricks
>
> https://superuser.com/questions/1757526/get-device-part-of-a-file-path-wi=
thin-grub-cfg
>
> https://github.com/opencomputeproject/onie/blob/master/build-config/scrip=
ts/mk-grub-efi-image
>
> https://stackoverflow.com/questions/35269943/how-does-the-grub-2-uefi-loa=
der-know-where-to-look-for-the-configuration-file-o
>
> Thanks,
> Michael
>
> >       }
> >      }
> >
> > diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> > index d3f53d93d..08f48c71d 100644
> > --- a/grub-core/normal/main.c
> > +++ b/grub-core/normal/main.c
> > @@ -339,7 +339,30 @@ grub_cmd_normal (struct grub_command *cmd
> __attribute__ ((unused)),
> >        /* Guess the config filename. It is necessary to make CONFIG
> static,
> >        so that it won't get broken by longjmp.  */
> >        char *config;
> > -      const char *prefix;
> > +      const char *prefix, *fw_path;
> > +
> > +      fw_path =3D grub_env_get ("fw_path");
> > +      if (fw_path)
> > +     {
> > +       config =3D grub_xasprintf ("%s/grub.cfg", fw_path);
> > +       if (config)
> > +         {
> > +           grub_file_t file;
> > +
> > +           file =3D grub_file_open (config, GRUB_FILE_TYPE_CONFIG);
> > +           if (file)
> > +             {
> > +               grub_file_close (file);
> > +               grub_enter_normal_mode (config);
> > +             }
> > +              else
> > +                {
> > +                  /*  Ignore all errors.  */
> > +                  grub_errno =3D 0;
> > +                }
> > +           grub_free (config);
> > +         }
> > +     }
> >
> >        prefix =3D grub_env_get ("prefix");
> >        if (prefix)
> > --
> > 2.46.2
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000646d6a06248032d0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mar. 15 oct. 2024, 08:24, Michael Chang via Grub-de=
vel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Thu, Oct 10, 2=
024 at 03:43:26PM GMT, Leo Sandoval wrote:<br>
&gt; From: Paulo Flabiano Smorigo &lt;<a href=3D"mailto:pfsmorigo@br.ibm.co=
m" target=3D"_blank" rel=3D"noreferrer">pfsmorigo@br.ibm.com</a>&gt;<br>
&gt; <br>
&gt; This patch makes grub look for its config file on efi where the app wa=
s<br>
&gt; found. It was originally written by Matthew Garrett, and adapted to fi=
x the<br>
&gt; &quot;No modules are loaded on grub2 network boot&quot; issue:<br>
&gt; <br>
&gt; <a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D857936" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://bugzilla.redhat.com/sh=
ow_bug.cgi?id=3D857936</a><br>
&gt; <br>
&gt; Signed-off-by: Paulo Flabiano Smorigo &lt;<a href=3D"mailto:pfsmorigo@=
br.ibm.com" target=3D"_blank" rel=3D"noreferrer">pfsmorigo@br.ibm.com</a>&g=
t;<br>
&gt; Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redhat.co=
m" target=3D"_blank" rel=3D"noreferrer">rharwood@redhat.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/kern/main.c=C2=A0 =C2=A0| 13 ++++++-------<br>
&gt;=C2=A0 grub-core/normal/main.c | 25 ++++++++++++++++++++++++-<br>
&gt;=C2=A0 2 files changed, 30 insertions(+), 8 deletions(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c<br>
&gt; index 731c07c29..463dafdba 100644<br>
&gt; --- a/grub-core/kern/main.c<br>
&gt; +++ b/grub-core/kern/main.c<br>
&gt; @@ -128,16 +128,15 @@ grub_set_prefix_and_root (void)<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 grub_machine_get_bootlocation (&amp;fwdevice, &amp;fwpath=
);<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 if (fwdevice)<br>
&gt; +=C2=A0 if (fwdevice &amp;&amp; fwpath)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 char *cmdpath;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 char *fw_path;<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0 cmdpath =3D grub_xasprintf (&quot;(%s)%s&quot;, =
fwdevice, fwpath ? : &quot;&quot;);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (cmdpath)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 fw_path =3D grub_xasprintf (&quot;(%s)/%s&quot;,=
 fwdevice, fwpath);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (fw_path)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set (&quot;cmdpath&quot;, cmdpath=
);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_export (&quot;cmdpath&quot;);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (cmdpath);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set (&quot;fw_path&quot;, fw_path=
);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (fw_path);<br>
<br>
<br>
I believe $cmdpath is an important and well-known public variable. It is<br=
>
officially documented [1], and therefore, it shouldn&#39;t be removed or<br=
>
renamed without formal notice.<br>
<br>
A quick google search [2] shows many references to $cmdpath, and many<br>
custom grub scripts would rely on it to function properly.<br></blockquote>=
</div></div><div dir=3D"auto">My thoughts exactly. I totally agree.=C2=A0</=
div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
<br>
IMHO removing or renaming it would introduce a breaking change. Adding<br>
$fw_path would be fine, but it&#39;s unclear to me why that would be<br>
necessary either.<br>
<br>
[1]<br>
<a href=3D"https://www.gnu.org/software/grub/manual/grub/html_node/cmdpath.=
html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://www.gnu.org/s=
oftware/grub/manual/grub/html_node/cmdpath.html</a><br>
<br>
[2]<br>
<a href=3D"https://wiki.archlinux.org/title/GRUB/Tips_and_tricks" rel=3D"no=
referrer noreferrer" target=3D"_blank">https://wiki.archlinux.org/title/GRU=
B/Tips_and_tricks</a><br>
<a href=3D"https://superuser.com/questions/1757526/get-device-part-of-a-fil=
e-path-within-grub-cfg" rel=3D"noreferrer noreferrer" target=3D"_blank">htt=
ps://superuser.com/questions/1757526/get-device-part-of-a-file-path-within-=
grub-cfg</a><br>
<a href=3D"https://github.com/opencomputeproject/onie/blob/master/build-con=
fig/scripts/mk-grub-efi-image" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">https://github.com/opencomputeproject/onie/blob/master/build-config/scr=
ipts/mk-grub-efi-image</a><br>
<a href=3D"https://stackoverflow.com/questions/35269943/how-does-the-grub-2=
-uefi-loader-know-where-to-look-for-the-configuration-file-o" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://stackoverflow.com/questions/3526=
9943/how-does-the-grub-2-uefi-loader-know-where-to-look-for-the-configurati=
on-file-o</a><br>
<br>
Thanks,<br>
Michael<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c<br>
&gt; index d3f53d93d..08f48c71d 100644<br>
&gt; --- a/grub-core/normal/main.c<br>
&gt; +++ b/grub-core/normal/main.c<br>
&gt; @@ -339,7 +339,30 @@ grub_cmd_normal (struct grub_command *cmd __attri=
bute__ ((unused)),<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Guess the config filename. It is necessa=
ry to make CONFIG static,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 so that it won&#39;t get broken by longjmp.=
=C2=A0 */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 char *config;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 const char *prefix;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 const char *prefix, *fw_path;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 fw_path =3D grub_env_get (&quot;fw_path&quot;);<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (fw_path)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0config =3D grub_xasprintf (&quot;%s/grub.c=
fg&quot;, fw_path);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (config)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_file_t file;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file =3D grub_file_open (con=
fig, GRUB_FILE_TYPE_CONFIG);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (file)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_file_clos=
e (file);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_enter_nor=
mal_mode (config);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /*=C2=
=A0 Ignore all errors.=C2=A0 */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_e=
rrno =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (config);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 prefix =3D grub_env_get (&quot;prefix&quot;=
);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (prefix)<br>
&gt; -- <br>
&gt; 2.46.2<br>
&gt; <br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000646d6a06248032d0--


--===============5533917802873169578==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5533917802873169578==--

