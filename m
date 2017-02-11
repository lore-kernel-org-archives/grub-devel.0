Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cchDG-0007XN-IC
	for mharc-grub-devel@gnu.org; Sat, 11 Feb 2017 18:36:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51937)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cchDD-0007Ww-Fv
	for grub-devel@gnu.org; Sat, 11 Feb 2017 18:36:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cchDB-0003LW-PY
	for grub-devel@gnu.org; Sat, 11 Feb 2017 18:36:15 -0500
Received: from mail-ua0-x232.google.com ([2607:f8b0:400c:c08::232]:34022)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cchDB-0003LL-Ka
	for grub-devel@gnu.org; Sat, 11 Feb 2017 18:36:13 -0500
Received: by mail-ua0-x232.google.com with SMTP id 35so48988348uak.1
	for <grub-devel@gnu.org>; Sat, 11 Feb 2017 15:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=SoIOINTyXdj9GI0Mi1PeFzXi1aLlIoqvyYtsdKbLRhg=;
	b=vNCG976mknKh4eRnp1K9CNfsqIQaavO87Cub5zLIrD22txfesCL0kPxll4Z2J1uNAN
	dBJIFWdE1dvYwpy8COpdN9G31qPcL4UlNtnbiEYVqGUczrbWXEl5tYFwXJi84Kialdmm
	T8bbcTjOiWwLNhPe52vDS1Et28VBuDzf9Az7pi35s7PL7MbiJNnJfn20a0TKTJjib62b
	BLJcoOzytFAgtVQKkSNHgeivqm/9apfA05RucIjXP2OPADLyY/jxHt8xrw4erFWjqS42
	eK+NflUpHGKodDUVMTlt6s8NW6tdlsDGZ+6SB1i+0CTP8LS1TKwwzHc3SOBzDAtxzHKX
	NiAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=SoIOINTyXdj9GI0Mi1PeFzXi1aLlIoqvyYtsdKbLRhg=;
	b=mjw5jp6oFfU0SQPMWNFJb+5RvAJG0hYKTkSTRZdPAxkYTAhnC79kKeVLhs4tPQfEjs
	r5OThxTBkqwvXm/mPaJ/2USG3yMJgSD+Yda1SwjrqAZfP5tI0gC1b1R+tz5yXIQ2N6YN
	e3mXHeIZkB0zkItCAJdXNLzUkbNKLV2wZBBLvOt7ZbKbx3VtfoP/7pjzHkaON3kq5wfQ
	z/828dsm3pzg7fe7hLb0+7nhPSG5TUR250jbIuF3ppIwwrt89FfjEkVObNtEi8RvlHjx
	S93unz8dIup7bBR8diX1Ndn7MEb0dw1f3EqArGSIIqcIn6YJqc6McphIBDgtPf6hfqcG
	Yh6A==
X-Gm-Message-State: AMke39lPl4Mi/Wvyk+iWBYeWTZmimQtZVWkimTKEY1HtMC/ud47wIutL5BFldryBhJYKnQiYkTYB9rCSEBqOBg==
X-Received: by 10.159.37.71 with SMTP id 65mr6627245uaz.134.1486856172920;
	Sat, 11 Feb 2017 15:36:12 -0800 (PST)
MIME-Version: 1.0
References: <20170211135314.GY21587@bitfolk.com>
	<ea0a82ac-4879-df9c-8f00-64901dd4dbd6@gmail.com>
	<20170211152643.GH1804@bitfolk.com> <20170211171934.GJ1804@bitfolk.com>
	<c2aac08e-3249-c97f-ea41-be13c8c63991@gmail.com>
	<CAEaD8JPFfFvRk8Vk9vYCqWd_aRYFS_BxwvVVbFi4oWGYGOYB1A@mail.gmail.com>
In-Reply-To: <CAEaD8JPFfFvRk8Vk9vYCqWd_aRYFS_BxwvVVbFi4oWGYGOYB1A@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 11 Feb 2017 23:36:02 +0000
Message-ID: <CAEaD8JP1==0DxbL4X779g=KsHiYM-5w0b7+sXx9SakuCwF2S-g@mail.gmail.com>
Subject: Re: pvgrub2 legacy_configfile issues: /sbin/init exec error -8
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andy Smith <andy@strugglers.net>
Content-Type: multipart/alternative; boundary=94eb2c12308a04e575054849ae9a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::232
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
X-List-Received-Date: Sat, 11 Feb 2017 23:36:17 -0000

--94eb2c12308a04e575054849ae9a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Actually patch is wrong, I'll correct and send improved version

On Sat, 11 Feb 2017, 22:07 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com=
>
wrote:

>
>
> On Sat, 11 Feb 2017, 19:45 Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>
> 11.02.2017 20:19, Andy Smith =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Hello,
> >
> > On Sat, Feb 11, 2017 at 03:26:43PM +0000, Andy Smith wrote:
> >> Here is what the config looks like if I interrupt the boot and go to
> >> edit it:
> >>
> >> set root=3D'(hd0,1)'; set legacy_hdbias=3D'0'
> >> legacy_kernel   '/boot/vmlinuz-3.16.0-4-amd64'
> '/boot/vmlinuz-3.16.0-4-amd64'
> 'root=3DUUID=3D38420e46-6123-477d-ba23-baeba8ac0d59' 'ro'
> >> legacy_initrd '/boot/initrd.img-3.16.0-4-amd64'
> '/boot/initrd.img-3.16.0-4-amd64'
> >
> > Over on the xen-users list, Sarah Newman pointed out that the
> > legacy_initrd line should not have a repeated argument:
> >
> >
> https://lists.xenproject.org/archives/html/xen-users/2017-02/msg00029.htm=
l
> >
> > If I edit away the repetition, so that the config line is:
> >
> > legacy_initrd '/boot/initrd.img-3.16.0-4-amd64'
> >
> > then this boots fine.
> >
>
> This was explicitly added in commit
> 9fb175ed9a48102543867f8006842628cc41217c. I do not understand the
> purpose of this (is there any requirement that multiboot kernel/module
> gets its name as the first parameter?)
>
> @Vladimir? Either we need to revert this, or add similar handling to
> legacy_initrd, but I miss why we need it in the first place.
>
> For multiboot module old grub was passing module file name on module
> command line, so legacy_configfile should replicate this behaviour. But i=
n
> Linux case it shouldn't have ended up loading twice. We need additional
> code in legacy_initrd. Please try the attached patch
>
>
> > Should I report this in grub's bugzilla?
> >
>
> Sure. Although I still wonder why it fails. I.e. kernel should simply
> extract the same initrd content twice, why it causes such effect?
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--94eb2c12308a04e575054849ae9a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Actually patch is wrong, I&#39;ll correct and send improved version<br><br>=
<div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, 11 Feb 2017, 22:07 Vlad=
imir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">=
phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><b=
r class=3D"gmail_msg"><br class=3D"gmail_msg"><div class=3D"gmail_quote gma=
il_msg"><div dir=3D"ltr" class=3D"gmail_msg">On Sat, 11 Feb 2017, 19:45 And=
rei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com" class=3D"gmail_msg=
" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br class=3D"gmail_ms=
g"></div><blockquote class=3D"gmail_quote gmail_msg" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">11.02.2017 20:19, Andy Sm=
ith =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br class=3D"gmail_msg">
&gt; Hello,<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; On Sat, Feb 11, 2017 at 03:26:43PM +0000, Andy Smith wrote:<br class=
=3D"gmail_msg">
&gt;&gt; Here is what the config looks like if I interrupt the boot and go =
to<br class=3D"gmail_msg">
&gt;&gt; edit it:<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; set root=3D&#39;(hd0,1)&#39;; set legacy_hdbias=3D&#39;0&#39;<br c=
lass=3D"gmail_msg">
&gt;&gt; legacy_kernel=C2=A0 =C2=A0&#39;/boot/vmlinuz-3.16.0-4-amd64&#39; &=
#39;/boot/vmlinuz-3.16.0-4-amd64&#39; &#39;root=3DUUID=3D38420e46-6123-477d=
-ba23-baeba8ac0d59&#39; &#39;ro&#39;<br class=3D"gmail_msg">
&gt;&gt; legacy_initrd &#39;/boot/initrd.img-3.16.0-4-amd64&#39; &#39;/boot=
/initrd.img-3.16.0-4-amd64&#39;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Over on the xen-users list, Sarah Newman pointed out that the<br class=
=3D"gmail_msg">
&gt; legacy_initrd line should not have a repeated argument:<br class=3D"gm=
ail_msg">
&gt;<br class=3D"gmail_msg">
&gt;=C2=A0 =C2=A0 =C2=A0<a href=3D"https://lists.xenproject.org/archives/ht=
ml/xen-users/2017-02/msg00029.html" rel=3D"noreferrer" class=3D"gmail_msg" =
target=3D"_blank">https://lists.xenproject.org/archives/html/xen-users/2017=
-02/msg00029.html</a><br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; If I edit away the repetition, so that the config line is:<br class=3D=
"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; legacy_initrd &#39;/boot/initrd.img-3.16.0-4-amd64&#39;<br class=3D"gm=
ail_msg">
&gt;<br class=3D"gmail_msg">
&gt; then this boots fine.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
This was explicitly added in commit<br class=3D"gmail_msg">
9fb175ed9a48102543867f8006842628cc41217c. I do not understand the<br class=
=3D"gmail_msg">
purpose of this (is there any requirement that multiboot kernel/module<br c=
lass=3D"gmail_msg">
gets its name as the first parameter?)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
@Vladimir? Either we need to revert this, or add similar handling to<br cla=
ss=3D"gmail_msg">
legacy_initrd, but I miss why we need it in the first place.<br class=3D"gm=
ail_msg"></blockquote></div><div class=3D"gmail_msg">For multiboot module o=
ld grub was passing module file name on module command line, so legacy_conf=
igfile should replicate this behaviour. But in Linux case it shouldn&#39;t =
have ended up loading twice. We need additional code in legacy_initrd. Plea=
se try the attached patch</div><div class=3D"gmail_quote gmail_msg"><blockq=
uote class=3D"gmail_quote gmail_msg" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
&gt; Should I report this in grub&#39;s bugzilla?<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Sure. Although I still wonder why it fails. I.e. kernel should simply<br cl=
ass=3D"gmail_msg">
extract the same initrd content twice, why it causes such effect?<br class=
=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div></blockquote></div>

--94eb2c12308a04e575054849ae9a--

