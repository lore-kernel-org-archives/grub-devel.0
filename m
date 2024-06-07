Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7EDD2C27C53
	for <grub-devel@archiver.kernel.org>; Fri,  7 Jun 2024 09:35:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFVzy-00050r-Ig; Fri, 07 Jun 2024 05:35:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sFVzv-0004yZ-KU
 for grub-devel@gnu.org; Fri, 07 Jun 2024 05:35:00 -0400
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sFVzt-0008Gb-7K
 for grub-devel@gnu.org; Fri, 07 Jun 2024 05:34:59 -0400
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-52b9dda4906so2720434e87.2
 for <grub-devel@gnu.org>; Fri, 07 Jun 2024 02:34:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1717752895; x=1718357695; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=g7Bu6NzSPNvJ9QqmLpOHDXaj/gkRvH1La/KkX2hU70Y=;
 b=hyaxIfk+Dg5TLmCtCjCO7HQv7CxoMPiGiwjCxk97yOoxNQAde63fQZqL64GF8GEUVt
 09bLgQlqrx4XoztB04YeOGVWWYtu3LZLJOHUKrHf6DuILftsadm8leY/wq+Lq2LVoWeD
 QOFoP/cXiBlVsb4/R4FEseri/xN7lfQs1tuiazMh0b64H6OUT3J/9npKq+TQ3bm5ojM6
 4pfYPPzU/hZICGxGFNzpQUfFD2JTjy/xkTJI+4fEjxtYL06YDUgN1lZSl6cQjOgTZUnd
 zhYmaB6X82hp51G5Dr/LpA6X79ivydVaz1Y2ao12GWCjxG7N0TMb5BFPvVWfwzRbm91E
 ChLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717752895; x=1718357695;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=g7Bu6NzSPNvJ9QqmLpOHDXaj/gkRvH1La/KkX2hU70Y=;
 b=HjsJQnRlXjdXygVBaTUOSCShkkSYg7c6do7b/F/wpH8q7gbUemuOiUi7WV6+vJLSBn
 osqMlYDtdSSaJWVgGyEUrlKMCfHVFC7Ro6bpX6f3GVO3sSH12qLDvkFCoshkoDZdA0dU
 H5Sg77C2IRKJca0GH9Bi5bdLLmrefzTu3WEo0UJu9dEUjgmVKpjZJETgjlZJAEOKQ8zq
 u/GfY68IdK04aLpfUU/dcBAgzYS0tqhk6Qw2cb0WQLwJ24q+fTNyQYHo3ENRgLqfzHo6
 y4w8954Phdz4ocCd/F225jtKaP5z9alvLgfif1AGGW4Vb9OZYIYBrESuMFOj4x4jBJt5
 fs/g==
X-Gm-Message-State: AOJu0Yz+arzYf1sm5QcQtFvCbdV6U3d6HlqfeAADAVzLWdVynUYYIEm6
 SRJN+9v8hOd5CrDEBGeEuq4NnQQ8Yr6937fCKB0kgcGF5lmXEs1XaPxaiVVmHgb4KPTF5FHWAUZ
 0IQn1s3TVNdICMtrjs2KSYW8t3Hk=
X-Google-Smtp-Source: AGHT+IEZcL6omkZMkCCmgucl0lIqlY8c0zQvPU75aP/K2zF926iunkab1+uW4UvXmH3CCOWX6Czx6LQNHXy7q7p+YWY=
X-Received: by 2002:a2e:9613:0:b0:2ea:7603:af63 with SMTP id
 38308e7fff4ca-2eadce4c158mr16840941fa.26.1717752894907; Fri, 07 Jun 2024
 02:34:54 -0700 (PDT)
MIME-Version: 1.0
References: <20240606123727.38614-1-avnish@linux.ibm.com>
 <20240606123727.38614-3-avnish@linux.ibm.com>
 <CAEaD8JMaD7D-3mmMEqXLoZuat7mKd_nb3eakJeOcRdsV1RLY0w@mail.gmail.com>
 <4f339b9b38fed7ccfddfda6ec04e7bb2@imap.linux.ibm.com>
In-Reply-To: <4f339b9b38fed7ccfddfda6ec04e7bb2@imap.linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 7 Jun 2024 11:34:45 +0200
Message-ID: <CAEaD8JN1BuOYCxSEP0dQTv7VML6vyCNFg3tSUrLigbrN9uY7AQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/6] ieee1275/powerpc: enables device mapper discovery
To: avnish <avnish@imap.linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, brking@linux.ibm.com, 
 meghanaprakash@in.ibm.com, Diego Domingos <diegodo@br.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::132;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x132.google.com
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
Content-Type: multipart/mixed; boundary="===============5203534093360677498=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5203534093360677498==
Content-Type: multipart/alternative; boundary="0000000000001ce994061a49838e"

--0000000000001ce994061a49838e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 7 juin 2024, 10:34, avnish <avnish@imap.linux.ibm.com> a =C3=A9crit=
 :

> On 2024-06-06 21:04, Vladimir 'phcoder' Serbinenko wrote:
> > 2 problems: * How does dm device ends up on ofpathname? It should be
> > handled by grub internal logic in most cases and not end up in
> > of-specific paths * Why not use existing devmapper functions already
> > present in codebase? Le jeu. 6 juin 2024,
> > ZjQcmQRYFpfptBannerStart
> >
> >  This Message Is From an External Sender
> >  This message came from outside your organization.
> >
> >  Report Suspicious
> >
> > ZjQcmQRYFpfptBannerEnd
> > 2 problems:
> > * How does dm device ends up on ofpathname? It should be handled by
> > grub internal logic in most cases and not end up in of-specific paths
> > * Why not use existing devmapper functions already present in
> > codebase?
> >
>
> Hi Vladimir,
> Thank you so much for your response!
>
> We have observed that whenever we are dealing with the devices like
> "/dev/dm-*", the ofpath returns null.
>
It's expected behavior

> To resolve this, as no such required functions has been implemented to
> handle this kind of case. We have done changes based on the requirement
> that will look into /sys/block/dm-* devices and search slave
> devices recursively inside slaves directory to find the root disk.

Installing on e.g. LVM is invalid. Only 3 cases can your approach work:
1) multipath
2) maybe RAID1 as well in some cases
3) if ofw assembles raid somehow
Which one do you have? We need more details.
This patch enables invalid configs like installing on LVM

>
> Regards,
> Avnish Chouhan
>
> > Le jeu. 6 juin 2024, 14:40, Avnish Chouhan <avnish@linux.ibm.com> a
> > =C3=A9crit :
> >
> >> This patch enables the device mapper discovery on ofpath.c.
> >> Currently,
> >> when we are dealing with a device like /dev/dm-* the ofpath returns
> >> null
> >> since there is no function implemented to handle this case.
> >>
> >> This patch implements a function that will look into /sys/block/dm-*
> >> devices and search recursively inside slaves directory to find the
> >> root
> >> disk.
> >>
> >> Signed-off-by: Diego Domingos <diegodo@br.ibm.com>
> >> Signed-off-by: Avnish Chouhan <avnish@linux.ibm.com>
> >> ---
> >> grub-core/osdep/linux/ofpath.c | 64
> >> +++++++++++++++++++++++++++++++++++++++++-
> >> 1 file changed, 63 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/grub-core/osdep/linux/ofpath.c
> >> b/grub-core/osdep/linux/ofpath.c
> >> index 0f5d54e9f2d..cc849d9c94c 100644
> >> --- a/grub-core/osdep/linux/ofpath.c
> >> +++ b/grub-core/osdep/linux/ofpath.c
> >> @@ -37,6 +37,7 @@
> >> #include <fcntl.h>
> >> #include <errno.h>
> >> #include <ctype.h>
> >> +#include <dirent.h>
> >>
> >> #ifdef __sparc__
> >> typedef enum
> >> @@ -755,13 +756,74 @@ strip_trailing_digits (const char *p)
> >> return new;
> >> }
> >>
> >> +static char *
> >> +get_slave_from_dm (const char * device)
> >> +{
> >> +  char *curr_device, *tmp;
> >> +  char *directory;
> >> +  char *ret =3D NULL;
> >> +  directory =3D grub_strdup (device);
> >> +  tmp =3D get_basename (directory);
> >> +  curr_device =3D grub_strdup (tmp);
> >> +  *tmp =3D '\0';
> >> +
> >> +  /* Recursively check for slaves devices so we can find the root
> >> device */
> >> +  while ((curr_device[0] =3D=3D 'd') && (curr_device[1] =3D=3D 'm') &=
&
> >> (curr_device[2] =3D=3D '-'))
> >> +    {
> >> +      DIR *dp;
> >> +      struct dirent *ep;
> >> +      char* device_path;
> >> +      device_path =3D grub_xasprintf ("/sys/block/%s/slaves",
> >> curr_device);
> >> +      dp =3D opendir (device_path);
> >> +
> >> +      if (dp !=3D NULL)
> >> +        {
> >> +          ep =3D readdir (dp);
> >> +
> >> +          while (ep !=3D NULL)
> >> +            {
> >> +              /* avoid some system directories */
> >> +              if (!strcmp(ep->d_name,"."))
> >> +                goto next_dir;
> >> +              if (!strcmp(ep->d_name,".."))
> >> +                goto next_dir;
> >> +
> >> +              free (curr_device);
> >> +              free (ret);
> >> +              curr_device =3D grub_strdup (ep->d_name);
> >> +              ret =3D grub_xasprintf ("%s%s", directory,
> >> curr_device);
> >> +              break;
> >> +
> >> +              next_dir:
> >> +              ep =3D readdir (dp);
> >> +              continue;
> >> +            }
> >> +          closedir (dp);
> >> +        }
> >> +      else
> >> +        grub_util_warn (_("cannot open directory `%s'"),
> >> device_path);
> >> +      free (device_path);
> >> +    }
> >> +  free (directory);
> >> +  free (curr_device);
> >> +
> >> +  return ret;
> >> +}
> >> +
> >> char *
> >> grub_util_devname_to_ofpath (const char *sys_devname)
> >> {
> >> -  char *name_buf, *device, *devnode, *devicenode, *ofpath;
> >> +  char *name_buf, *device, *devnode, *devicenode, *ofpath,
> >> *realname;
> >>
> >> name_buf =3D xrealpath (sys_devname);
> >>
> >> +  realname =3D get_slave_from_dm (name_buf);
> >> +  if (realname)
> >> +    {
> >> +      free (name_buf);
> >> +      name_buf =3D realname;
> >> +    }
> >> +
> >> device =3D get_basename (name_buf);
> >> devnode =3D strip_trailing_digits (name_buf);
> >> devicenode =3D strip_trailing_digits (device);
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > Links:
> > ------
> > [1]
> >
> https://us-phishalarm-ewt.proofpoint.com/EWT/v1/AdhS1Rd-!-XFVHHiYfI50ul9X=
DgoDMf5HTGn83xsPPR4XT9wPzmu8earnN0GgLmGjgJ1wrY0OEeVCDtYQvZuy51BEuwbJ2Q36rjg=
qhgETNXQL18Hn2QOfpE6f2H9XOn8Mici5$
>

--0000000000001ce994061a49838e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 7 juin 2024, 10:34, avnish &lt;<a href=3D"mail=
to:avnish@imap.linux.ibm.com">avnish@imap.linux.ibm.com</a>&gt; a =C3=A9cri=
t=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">On 2024-06-06 21:04, Vladi=
mir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; 2 problems: * How does dm device ends up on ofpathname? It should be<b=
r>
&gt; handled by grub internal logic in most cases and not end up in<br>
&gt; of-specific paths * Why not use existing devmapper functions already<b=
r>
&gt; present in codebase? Le jeu. 6 juin 2024,<br>
&gt; ZjQcmQRYFpfptBannerStart<br>
&gt; <br>
&gt;=C2=A0 This Message Is From an External Sender<br>
&gt;=C2=A0 This message came from outside your organization.<br>
&gt; <br>
&gt;=C2=A0 Report Suspicious<br>
&gt; <br>
&gt; ZjQcmQRYFpfptBannerEnd<br>
&gt; 2 problems:<br>
&gt; * How does dm device ends up on ofpathname? It should be handled by<br=
>
&gt; grub internal logic in most cases and not end up in of-specific paths<=
br>
&gt; * Why not use existing devmapper functions already present in<br>
&gt; codebase?<br>
&gt; <br>
<br>
Hi Vladimir,<br>
Thank you so much for your response!<br>
<br>
We have observed that whenever we are dealing with the devices like <br>
&quot;/dev/dm-*&quot;, the ofpath returns null.<br></blockquote></div></div=
><div dir=3D"auto">It&#39;s expected behavior</div><div dir=3D"auto"><div c=
lass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
To resolve this, as no such required functions has been implemented to <br>
handle this kind of case. We have done changes based on the requirement<br>
that will look into /sys/block/dm-* devices and search slave<br>
devices recursively inside slaves directory to find the root disk.</blockqu=
ote></div></div><div dir=3D"auto">Installing on e.g. LVM is invalid. Only 3=
 cases can your approach work:</div><div dir=3D"auto">1) multipath</div><di=
v dir=3D"auto">2) maybe RAID1 as well in some cases</div><div dir=3D"auto">=
3) if ofw assembles raid somehow</div><div dir=3D"auto">Which one do you ha=
ve? We need more details.=C2=A0</div><div dir=3D"auto">This patch enables i=
nvalid configs like installing on LVM</div><div dir=3D"auto"></div><div dir=
=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Regards,<br>
Avnish Chouhan<br>
<br>
&gt; Le jeu. 6 juin 2024, 14:40, Avnish Chouhan &lt;<a href=3D"mailto:avnis=
h@linux.ibm.com" target=3D"_blank" rel=3D"noreferrer">avnish@linux.ibm.com<=
/a>&gt; a<br>
&gt; =C3=A9crit :<br>
&gt; <br>
&gt;&gt; This patch enables the device mapper discovery on ofpath.c.<br>
&gt;&gt; Currently,<br>
&gt;&gt; when we are dealing with a device like /dev/dm-* the ofpath return=
s<br>
&gt;&gt; null<br>
&gt;&gt; since there is no function implemented to handle this case.<br>
&gt;&gt; <br>
&gt;&gt; This patch implements a function that will look into /sys/block/dm=
-*<br>
&gt;&gt; devices and search recursively inside slaves directory to find the=
<br>
&gt;&gt; root<br>
&gt;&gt; disk.<br>
&gt;&gt; <br>
&gt;&gt; Signed-off-by: Diego Domingos &lt;<a href=3D"mailto:diegodo@br.ibm=
.com" target=3D"_blank" rel=3D"noreferrer">diegodo@br.ibm.com</a>&gt;<br>
&gt;&gt; Signed-off-by: Avnish Chouhan &lt;<a href=3D"mailto:avnish@linux.i=
bm.com" target=3D"_blank" rel=3D"noreferrer">avnish@linux.ibm.com</a>&gt;<b=
r>
&gt;&gt; ---<br>
&gt;&gt; grub-core/osdep/linux/ofpath.c | 64<br>
&gt;&gt; +++++++++++++++++++++++++++++++++++++++++-<br>
&gt;&gt; 1 file changed, 63 insertions(+), 1 deletion(-)<br>
&gt;&gt; <br>
&gt;&gt; diff --git a/grub-core/osdep/linux/ofpath.c<br>
&gt;&gt; b/grub-core/osdep/linux/ofpath.c<br>
&gt;&gt; index 0f5d54e9f2d..cc849d9c94c 100644<br>
&gt;&gt; --- a/grub-core/osdep/linux/ofpath.c<br>
&gt;&gt; +++ b/grub-core/osdep/linux/ofpath.c<br>
&gt;&gt; @@ -37,6 +37,7 @@<br>
&gt;&gt; #include &lt;fcntl.h&gt;<br>
&gt;&gt; #include &lt;errno.h&gt;<br>
&gt;&gt; #include &lt;ctype.h&gt;<br>
&gt;&gt; +#include &lt;dirent.h&gt;<br>
&gt;&gt; <br>
&gt;&gt; #ifdef __sparc__<br>
&gt;&gt; typedef enum<br>
&gt;&gt; @@ -755,13 +756,74 @@ strip_trailing_digits (const char *p)<br>
&gt;&gt; return new;<br>
&gt;&gt; }<br>
&gt;&gt; <br>
&gt;&gt; +static char *<br>
&gt;&gt; +get_slave_from_dm (const char * device)<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 char *curr_device, *tmp;<br>
&gt;&gt; +=C2=A0 char *directory;<br>
&gt;&gt; +=C2=A0 char *ret =3D NULL;<br>
&gt;&gt; +=C2=A0 directory =3D grub_strdup (device);<br>
&gt;&gt; +=C2=A0 tmp =3D get_basename (directory);<br>
&gt;&gt; +=C2=A0 curr_device =3D grub_strdup (tmp);<br>
&gt;&gt; +=C2=A0 *tmp =3D &#39;\0&#39;;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 /* Recursively check for slaves devices so we can find the=
 root<br>
&gt;&gt; device */<br>
&gt;&gt; +=C2=A0 while ((curr_device[0] =3D=3D &#39;d&#39;) &amp;&amp; (cur=
r_device[1] =3D=3D &#39;m&#39;) &amp;&amp;<br>
&gt;&gt; (curr_device[2] =3D=3D &#39;-&#39;))<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 DIR *dp;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 struct dirent *ep;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 char* device_path;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 device_path =3D grub_xasprintf (&quot;/sys/b=
lock/%s/slaves&quot;,<br>
&gt;&gt; curr_device);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 dp =3D opendir (device_path);<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (dp !=3D NULL)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ep =3D readdir (dp);<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 while (ep !=3D NULL)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* avoid some sy=
stem directories */<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!strcmp(ep-&=
gt;d_name,&quot;.&quot;))<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto next=
_dir;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!strcmp(ep-&=
gt;d_name,&quot;..&quot;))<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto next=
_dir;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 free (curr_devic=
e);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 free (ret);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 curr_device =3D =
grub_strdup (ep-&gt;d_name);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D grub_xas=
printf (&quot;%s%s&quot;, directory,<br>
&gt;&gt; curr_device);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 next_dir:<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ep =3D readdir (=
dp);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 closedir (dp);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_warn (_(&quot;cannot open d=
irectory `%s&#39;&quot;),<br>
&gt;&gt; device_path);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 free (device_path);<br>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt; +=C2=A0 free (directory);<br>
&gt;&gt; +=C2=A0 free (curr_device);<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 return ret;<br>
&gt;&gt; +}<br>
&gt;&gt; +<br>
&gt;&gt; char *<br>
&gt;&gt; grub_util_devname_to_ofpath (const char *sys_devname)<br>
&gt;&gt; {<br>
&gt;&gt; -=C2=A0 char *name_buf, *device, *devnode, *devicenode, *ofpath;<b=
r>
&gt;&gt; +=C2=A0 char *name_buf, *device, *devnode, *devicenode, *ofpath,<b=
r>
&gt;&gt; *realname;<br>
&gt;&gt; <br>
&gt;&gt; name_buf =3D xrealpath (sys_devname);<br>
&gt;&gt; <br>
&gt;&gt; +=C2=A0 realname =3D get_slave_from_dm (name_buf);<br>
&gt;&gt; +=C2=A0 if (realname)<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 free (name_buf);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 name_buf =3D realname;<br>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt; +<br>
&gt;&gt; device =3D get_basename (name_buf);<br>
&gt;&gt; devnode =3D strip_trailing_digits (name_buf);<br>
&gt;&gt; devicenode =3D strip_trailing_digits (device);<br>
&gt;&gt; <br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"nor=
eferrer">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/=
listinfo/grub-devel</a><br>
&gt; <br>
&gt; <br>
&gt; Links:<br>
&gt; ------<br>
&gt; [1] <br>
&gt; <a href=3D"https://us-phishalarm-ewt.proofpoint.com/EWT/v1/AdhS1Rd-!-X=
FVHHiYfI50ul9XDgoDMf5HTGn83xsPPR4XT9wPzmu8earnN0GgLmGjgJ1wrY0OEeVCDtYQvZuy5=
1BEuwbJ2Q36rjgqhgETNXQL18Hn2QOfpE6f2H9XOn8Mici5$" rel=3D"noreferrer norefer=
rer" target=3D"_blank">https://us-phishalarm-ewt.proofpoint.com/EWT/v1/AdhS=
1Rd-!-XFVHHiYfI50ul9XDgoDMf5HTGn83xsPPR4XT9wPzmu8earnN0GgLmGjgJ1wrY0OEeVCDt=
YQvZuy51BEuwbJ2Q36rjgqhgETNXQL18Hn2QOfpE6f2H9XOn8Mici5$</a><br>
</blockquote></div></div></div>

--0000000000001ce994061a49838e--


--===============5203534093360677498==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5203534093360677498==--

