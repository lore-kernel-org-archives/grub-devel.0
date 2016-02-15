Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aVGox-00084D-Jc
	for mharc-grub-devel@gnu.org; Mon, 15 Feb 2016 05:55:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32866)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aVGov-00081O-0M
	for grub-devel@gnu.org; Mon, 15 Feb 2016 05:55:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aVGoq-0003xc-OS
	for grub-devel@gnu.org; Mon, 15 Feb 2016 05:55:56 -0500
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:34232)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aVGop-0003ww-Ro
	for grub-devel@gnu.org; Mon, 15 Feb 2016 05:55:52 -0500
Received: by mail-wm0-x234.google.com with SMTP id b205so62159132wmb.1
	for <grub-devel@gnu.org>; Mon, 15 Feb 2016 02:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-type; bh=AVR5KGU7iquZLQtlKfU+tffGinCte74SpsJk3Ne2etk=;
	b=BLsacppoxK7GsspzqqakKcvJr7JU7jml52G3doCtK1JfODC3Ce0NdV5nHoJmudXK33
	ZVPg32DrOyrj2nQGsntDnIt0V3y3NF97nX5i2Yj6fGfZHufSs/nOKmLhxDsIW4RQCsAN
	7iXF4b1Omz0tTYVedua3/PjoijG8LjeGy9QNyZ16AVsatOMBAdxT+jiXyiEHT2th3JJc
	M1XvTazZRgbSoLKEeX0Vlzrz3MCcBulqmsqo8iE8HCfE0AT4Q0rsyZTQ2b0lg1DYcPYl
	zQQcstAnxdR5DIW8pb90bKHYVj/fO3Pig3zom1shhK3va7TK5ld+WMaHtNAPq1lGUVzr
	6N8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:content-type;
	bh=AVR5KGU7iquZLQtlKfU+tffGinCte74SpsJk3Ne2etk=;
	b=c34CqqYg83i/7nVdE4i1l3lhA+ezmgVKM3QTgeQXYou81VIR8L53qRbniYysoPQpA2
	XdLQ7GAIlsGutWF270ncU95ZHziPK90c6bY/VagZGFIJkYgQ/hxb4ZL0IQ8PWdyTtb9w
	hinuw0PDkLuKwmj7AJ3+tr3T9qDzjcvok3FrjLIlstQT8wUjOiZ4mDjyrsAXiTTbhruj
	XDa8H8ykINXTtSaQ7q4O9A0Ak1lbBvlB8FYARUoZfal3rU7cf8R4KclNqA0xHE4U2L5d
	+hY/X8Sb9DGX1a9V/rUozVeZu7JFE57L3rAjcykiqnRGqaFoW2rGbJ9c3TGq+gXs6i64
	5LOQ==
X-Gm-Message-State: AG10YOQzD5NcDzphGmHfUyggPDybMZE1Oo5Ro+pm3gFg5jjA8fXKFWOu+9CGGSEZzYq3eg6hEMJjf28DpB6RSQ==
X-Received: by 10.28.224.87 with SMTP id x84mr12605805wmg.32.1455533750485;
	Mon, 15 Feb 2016 02:55:50 -0800 (PST)
MIME-Version: 1.0
References: <1454964459-28213-1-git-send-email-shea@shealevy.com>
	<1454964459-28213-3-git-send-email-shea@shealevy.com>
	<56BE1B60.5060900@gmail.com>
	<7384a36941a77cced1fde7e3d084280a@shealevy.com>
	<CAEaD8JM1y7soSVFw+Xz03Q=hoQGDf=3ghG7zw9L2CHzROHh_+Q@mail.gmail.com>
	<2b7ecf3a0dda2687029878e0e745bd73@shealevy.com>
	<56BE4BB7.6040203@gmail.com>
	<e312e41ddc851e948b66dcbeae9b9f40@shealevy.com>
	<CAEaD8JOx+sn91V-fdE9vD_jRxtuS3byb3nbbrA=ctwdFsnaUCw@mail.gmail.com>
	<68B03F79-6B46-4AEA-A573-9782E56BADE3@oracle.com>
	<56C148DC.8020305@gmail.com>
In-Reply-To: <56C148DC.8020305@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 15 Feb 2016 10:55:40 +0000
Message-ID: <CAEaD8JNZUStVn6dBS5qHLpw3jERo91Zu7d17_SKaCiLaQGUa3Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] i386: Add support for loading from android bootimg
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114af92a2807a6052bccdc5f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 15 Feb 2016 10:55:58 -0000

--001a114af92a2807a6052bccdc5f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 15 Feb 2016 04:42 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 14.02.2016 23:58, Seth Goldberg =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >
> >
> >> On Feb 14, 2016, at 5:26 AM, Vladimir 'phcoder' Serbinenko
> >> <phcoder@gmail.com> wrote:
> >>
> >>
> >>
> >> Le dim. 14 f=C3=A9vr. 2016 14:21, Shea Levy <shea@shealevy.com> a =C3=
=A9crit
> >> :
> >>> This patch uses grub_file_open, but the android bootimg is a
> >>> disk, not a file. You mentioned something about file_offset_open,
> >>> but that also expects an input file, not a disk. Should I modify
> >>> your patch with my code I wrote to create a grub_file_t from an
> >>> android_bootimg disk device, or is there another approach?
> >>
> >> We already have syntax (hd0,1)+<number of sectors> that we use for
> >> i.a. chainloader perhaps we should extend it to have (hd0,1)+
> >> meaning whole disk as file? Or even allow the disk to be opened
> >> with GRUB_file_open? I'd like a second opinion on this. Andrei,
> >> what do you think?
> >
> > I think syntax that allows a whole disk to be specified (e.g. To the
> > multiboot module command so a disk image can be passed that way) is a
> > great idea.
> >
>
> The problem is that "whole" disk may not have define length which in
> turn means quite a lot of rewrite everywhere (most loaders assume that
> file they get has size and this size is what they load).
>
Actually we already have support for unsized files. It's marginal due to
issues you detailed. As long as we error or correctly, it's fine. I looked
thorough the code and there is some bad code around this issue which needs
to be fixed anyway like overflows. I'll prepare a patch

>
>
> I assume you do know in advance whether you have file or device. In
> which case what about extending probe to return size and do
>
> probe --set size --size $dev
> multiboot ($dev)+$size
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114af92a2807a6052bccdc5f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, 15 Feb 2016 04:=
42=C2=A0Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidja=
ar@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">14.02.2=
016 23:58, Seth Goldberg =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt;<br>
&gt;&gt; On Feb 14, 2016, at 5:26 AM, Vladimir &#39;phcoder&#39; Serbinenko=
<br>
&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder=
@gmail.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; Le dim. 14 f=C3=A9vr. 2016 14:21, Shea Levy &lt;<a href=3D"mailto:=
shea@shealevy.com" target=3D"_blank">shea@shealevy.com</a>&gt; a =C3=A9crit=
<br>
&gt;&gt; :<br>
&gt;&gt;&gt; This patch uses grub_file_open, but the android bootimg is a<b=
r>
&gt;&gt;&gt; disk, not a file. You mentioned something about file_offset_op=
en,<br>
&gt;&gt;&gt; but that also expects an input file, not a disk. Should I modi=
fy<br>
&gt;&gt;&gt; your patch with my code I wrote to create a grub_file_t from a=
n<br>
&gt;&gt;&gt; android_bootimg disk device, or is there another approach?<br>
&gt;&gt;<br>
&gt;&gt; We already have syntax (hd0,1)+&lt;number of sectors&gt; that we u=
se for<br>
&gt;&gt; i.a. chainloader perhaps we should extend it to have (hd0,1)+<br>
&gt;&gt; meaning whole disk as file? Or even allow the disk to be opened<br=
>
&gt;&gt; with GRUB_file_open? I&#39;d like a second opinion on this. Andrei=
,<br>
&gt;&gt; what do you think?<br>
&gt;<br>
&gt; I think syntax that allows a whole disk to be specified (e.g. To the<b=
r>
&gt; multiboot module command so a disk image can be passed that way) is a<=
br>
&gt; great idea.<br>
&gt;<br>
<br>
The problem is that &quot;whole&quot; disk may not have define length which=
 in<br>
turn means quite a lot of rewrite everywhere (most loaders assume that<br>
file they get has size and this size is what they load).<br></blockquote></=
div><div>Actually we already have support for unsized files. It&#39;s margi=
nal due to issues you detailed. As long as we error or correctly, it&#39;s =
fine. I looked thorough the code and there is some bad code around this iss=
ue which needs to be fixed anyway like overflows. I&#39;ll prepare a patch<=
/div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br><br>
I assume you do know in advance whether you have file or device. In<br>
which case what about extending probe to return size and do<br>
<br>
probe --set size --size $dev<br>
multiboot ($dev)+$size<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114af92a2807a6052bccdc5f--

