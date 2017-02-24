Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1chPBo-0001hV-41
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2017 18:22:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34932)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1chPBl-0001bu-DX
	for grub-devel@gnu.org; Fri, 24 Feb 2017 18:22:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1chPBk-00080F-9L
	for grub-devel@gnu.org; Fri, 24 Feb 2017 18:22:13 -0500
Received: from mail-vk0-x242.google.com ([2607:f8b0:400c:c05::242]:34521)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1chPBk-000804-4j
	for grub-devel@gnu.org; Fri, 24 Feb 2017 18:22:12 -0500
Received: by mail-vk0-x242.google.com with SMTP id r136so2511001vke.1
	for <grub-devel@gnu.org>; Fri, 24 Feb 2017 15:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=xH60QYW83C8Yz5C6BSDjvsTv4e5rPxFgkHwhcjQ2GO0=;
	b=h8O/6zuLICr+78xrx8ZqZdQfFnRuCQQ3Wir06eYRcyl4S62fr43VlGTuCBi+xuIJ8j
	FiA8GMduvljNRXfrrP+soHJF7rJLMj55N36HXPoXvdv0EmPb6yDzvJRS3Xb1jmHGiuYM
	PZXqmOvp1WaO55fMmjD/FWFrm0/LFnr2iPZQwAG1WERuPKVDt4vHtyNTkwlufWbLAmha
	eSE1qDTOWf6JkeQgAjh9NNds/OzdBZYdCP3PE/wxdiXuZK0eYFUT72RFe5qkqYpwbl0n
	qTZ4G/7aln1eZh5u4xwd32d5bcrSzSuhXaLXiAZOQOmR9088OHe2MfGelVgS4UogfRJ2
	7Inw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=xH60QYW83C8Yz5C6BSDjvsTv4e5rPxFgkHwhcjQ2GO0=;
	b=GEQMHDHEVi4roOt4lS8OitJDawFEi/MEdIqrveQ4qLIDqd4DjaA4xUPBlCmcy2zrWu
	lfE5x2I+LYtEgTS8rNmOq2RbOiM3emrBgBA7sgqfn3YsvWI2XNot335qsF2t8WSwW62d
	lddFgkJhLeaUJmHCb3VK3pI0TTvIDCS+62AWiTKckMOW4N3zYEvTBMwEO6tnnfV10H46
	SriRZZoA2P/IfY07mlcZXaEe3SkpXnVFaj/AI5cjKpGrdRgUpZmvxP87opjNrlPi7bmU
	FXhyEDj2AD+6mSt8Aae4Lo2eByJ5lWxikEUHx2iLz1DF5cmEjpAWyUvzdWufNlS7uK3i
	n7Wg==
X-Gm-Message-State: AMke39lxBYeLrY6Bj46pJHlVSXbOFkqroE0ToLT+ExLkLguvtldh4kZmYha/E0BgPytxuTZlOnjB36rDHlV9mQ==
X-Received: by 10.31.79.132 with SMTP id d126mr2211211vkb.24.1487978531345;
	Fri, 24 Feb 2017 15:22:11 -0800 (PST)
MIME-Version: 1.0
References: <20170211135314.GY21587@bitfolk.com>
	<ea0a82ac-4879-df9c-8f00-64901dd4dbd6@gmail.com>
	<20170211152643.GH1804@bitfolk.com> <20170211171934.GJ1804@bitfolk.com>
	<c2aac08e-3249-c97f-ea41-be13c8c63991@gmail.com>
	<CAEaD8JPFfFvRk8Vk9vYCqWd_aRYFS_BxwvVVbFi4oWGYGOYB1A@mail.gmail.com>
	<b4fbe398-a79c-49f7-4da4-bdb9a32821c5@gmail.com>
	<CAEaD8JOztgb3gHu5Y=LHieaSiPwKe45Mbjy6b29oNFq-rqTy1g@mail.gmail.com>
In-Reply-To: <CAEaD8JOztgb3gHu5Y=LHieaSiPwKe45Mbjy6b29oNFq-rqTy1g@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 24 Feb 2017 23:22:00 +0000
Message-ID: <CAEaD8JPLRvVroeDbt3skkF+Z1mMF+MpWi6=f+86srNaz4QJ5Xw@mail.gmail.com>
Subject: Re: pvgrub2 legacy_configfile issues: /sbin/init exec error -8
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andy Smith <andy@strugglers.net>
Content-Type: multipart/alternative; boundary=001a114dd4cccb5b6205494eff76
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::242
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 24 Feb 2017 23:22:15 -0000

--001a114dd4cccb5b6205494eff76
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, Feb 12, 2017, 11:52 Vladimir 'phcoder' Serbinenko <phcoder@gmail.co=
m>
wrote:

>
>
> On Sun, 12 Feb 2017, 08:06 Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>
> 12.02.2017 00:07, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> ...
> >>
> > For multiboot module old grub was passing module file name on module
> > command line, so legacy_configfile should replicate this behaviour. But
> in
> > Linux case it shouldn't have ended up loading twice. We need additional
> > code in legacy_initrd. Please try the attached patch
> >
> ...
> >
> >
> > diff --git a/grub-core/commands/legacycfg.c
> b/grub-core/commands/legacycfg.c
> > index dd9d9f1..24546bf 100644
> > --- a/grub-core/commands/legacycfg.c
> > +++ b/grub-core/commands/legacycfg.c
> > @@ -517,7 +517,7 @@ grub_cmd_legacy_initrd (struct grub_command *mycmd
> __attribute__ ((unused)),
> >  #endif
> >                          );
> >
> > -      return cmd->func (cmd, argc, args);
> > +      return cmd->func (cmd, argc ? argc - 1 : 0, args + 1);
>
> If the goal is to be compatible with legacy grub, it is not compatible
> (nor was) - legacy grub "initrd" ignored all extra arguments to "initrd"
> command while we attempt to load them as additional initrd components.
>
> Nor did legacy grub attempt to quote command line for multiboot kernel
> or modules.
>
> Agreed on both. That's why I said that previous patch is wrong and I'm
> working on new one
>
For first point, see attached patch.
Second point isn't a problem as legacycfg will already split along spaces
and hence quoting code will not be triggered.


diff --git a/grub-core/commands/legacycfg.c b/grub-core/commands/legacycfg.=
c
index dd9d9f1..b32f3c7 100644
--- a/grub-core/commands/legacycfg.c
+++ b/grub-core/commands/legacycfg.c
@@ -517,7 +517,7 @@ grub_cmd_legacy_initrd (struct grub_command *mycmd
__attribute__ ((unused)),
#endif
);

- return cmd->func (cmd, argc, args);
+ return cmd->func (cmd, argc ? 1 : 0, args);
}
if (kernel_type =3D=3D MULTIBOOT)
{

--001a114dd4cccb5b6205494eff76
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sun, Feb 12, 2017, 1=
1:52 Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gm=
ail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex"><br class=3D"gmail_msg"><br class=3D"gmail_msg"><div class=3D"gmail_=
quote gmail_msg"><div dir=3D"ltr" class=3D"gmail_msg">On Sun, 12 Feb 2017, =
08:06 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com" class=3D"=
gmail_msg" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br class=3D=
"gmail_msg"></div><blockquote class=3D"gmail_quote gmail_msg" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">12.02.2017 00:07=
, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br =
class=3D"gmail_msg">
...<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt; For multiboot module old grub was passing module file name on module<b=
r class=3D"gmail_msg">
&gt; command line, so legacy_configfile should replicate this behaviour. Bu=
t in<br class=3D"gmail_msg">
&gt; Linux case it shouldn&#39;t have ended up loading twice. We need addit=
ional<br class=3D"gmail_msg">
&gt; code in legacy_initrd. Please try the attached patch<br class=3D"gmail=
_msg">
&gt;<br class=3D"gmail_msg">
...<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; diff --git a/grub-core/commands/legacycfg.c b/grub-core/commands/legac=
ycfg.c<br class=3D"gmail_msg">
&gt; index dd9d9f1..24546bf 100644<br class=3D"gmail_msg">
&gt; --- a/grub-core/commands/legacycfg.c<br class=3D"gmail_msg">
&gt; +++ b/grub-core/commands/legacycfg.c<br class=3D"gmail_msg">
&gt; @@ -517,7 +517,7 @@ grub_cmd_legacy_initrd (struct grub_command *mycmd=
 __attribute__ ((unused)),<br class=3D"gmail_msg">
&gt;=C2=A0 #endif<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 );<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; -=C2=A0 =C2=A0 =C2=A0 return cmd-&gt;func (cmd, argc, args);<br class=
=3D"gmail_msg">
&gt; +=C2=A0 =C2=A0 =C2=A0 return cmd-&gt;func (cmd, argc ? argc - 1 : 0, a=
rgs + 1);<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
If the goal is to be compatible with legacy grub, it is not compatible<br c=
lass=3D"gmail_msg">
(nor was) - legacy grub &quot;initrd&quot; ignored all extra arguments to &=
quot;initrd&quot;<br class=3D"gmail_msg">
command while we attempt to load them as additional initrd components.<br c=
lass=3D"gmail_msg">
<br class=3D"gmail_msg">
Nor did legacy grub attempt to quote command line for multiboot kernel<br c=
lass=3D"gmail_msg">
or modules.<br class=3D"gmail_msg"></blockquote></div><div class=3D"gmail_m=
sg">Agreed on both. That&#39;s why I said that previous patch is wrong and =
I&#39;m working on new one</div></blockquote></div><div>For first point, se=
e attached patch.</div><div class=3D"gmail_quote"></div><div>Second point i=
sn&#39;t a problem as legacycfg will already split along spaces and hence q=
uoting code will not be triggered.</div><div><br></div><div><br></div><div>=
diff --git a/grub-core/commands/legacycfg.c b/grub-core/commands/legacycfg.=
c<br>index dd9d9f1..b32f3c7 100644<br>--- a/grub-core/commands/legacycfg.c<=
br>+++ b/grub-core/commands/legacycfg.c<br>@@ -517,7 +517,7 @@ grub_cmd_leg=
acy_initrd (struct grub_command *mycmd __attribute__ ((unused)),<br> #endif=
<br> 			   );<br> <br>-      return cmd-&gt;func (cmd, argc, args);<br>+   =
   return cmd-&gt;func (cmd, argc ? 1 : 0, args);<br>     }<br>   if (kerne=
l_type =3D=3D MULTIBOOT)<br>     {<br></div>

--001a114dd4cccb5b6205494eff76--

