Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aV3l2-0000rx-ED
	for mharc-grub-devel@gnu.org; Sun, 14 Feb 2016 15:59:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42899)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1aV3ky-0000kr-LM
	for grub-devel@gnu.org; Sun, 14 Feb 2016 15:59:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1aV3kv-0002vl-Bh
	for grub-devel@gnu.org; Sun, 14 Feb 2016 15:59:00 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:27156)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1aV3ku-0002uf-VE
	for grub-devel@gnu.org; Sun, 14 Feb 2016 15:58:57 -0500
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1EKwnlO004662
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sun, 14 Feb 2016 20:58:49 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.13.8/8.13.8) with ESMTP id u1EKwm8P011306
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Sun, 14 Feb 2016 20:58:48 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u1EKwmY6027290
	for <grub-devel@gnu.org>; Sun, 14 Feb 2016 20:58:48 GMT
Received: from [192.168.2.109] (/73.189.216.229)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 14 Feb 2016 12:58:48 -0800
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: multipart/alternative;
	boundary=Apple-Mail-B954027D-D1D0-4325-9C5D-A223C634774F
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v3 2/3] i386: Add support for loading from android bootimg
Message-Id: <68B03F79-6B46-4AEA-A573-9782E56BADE3@oracle.com>
Date: Sun, 14 Feb 2016 12:58:47 -0800
References: <1454964459-28213-1-git-send-email-shea@shealevy.com>
	<1454964459-28213-3-git-send-email-shea@shealevy.com>
	<56BE1B60.5060900@gmail.com>
	<7384a36941a77cced1fde7e3d084280a@shealevy.com>
	<CAEaD8JM1y7soSVFw+Xz03Q=hoQGDf=3ghG7zw9L2CHzROHh_+Q@mail.gmail.com>
	<2b7ecf3a0dda2687029878e0e745bd73@shealevy.com>
	<56BE4BB7.6040203@gmail.com>
	<e312e41ddc851e948b66dcbeae9b9f40@shealevy.com>
	<CAEaD8JOx+sn91V-fdE9vD_jRxtuS3byb3nbbrA=ctwdFsnaUCw@mail.gmail.com>
In-Reply-To: <CAEaD8JOx+sn91V-fdE9vD_jRxtuS3byb3nbbrA=ctwdFsnaUCw@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (13D15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Sun, 14 Feb 2016 20:59:03 -0000


--Apple-Mail-B954027D-D1D0-4325-9C5D-A223C634774F
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable



> On Feb 14, 2016, at 5:26 AM, Vladimir 'phcoder' Serbinenko <phcoder@gmail.=
com> wrote:
>=20
>=20
>=20
> Le dim. 14 f=C3=A9vr. 2016 14:21, Shea Levy <shea@shealevy.com> a =C3=A9cr=
it :
>> This patch uses grub_file_open, but the android bootimg is a disk, not
>> a file. You mentioned something about file_offset_open, but that also
>> expects an input file, not a disk. Should I modify your patch with my
>> code I wrote to create a grub_file_t from an android_bootimg disk
>> device, or is there another approach?
>=20
> We already have syntax (hd0,1)+<number of sectors> that we use for i.a. ch=
ainloader perhaps we should extend it to have (hd0,1)+ meaning whole disk as=
 file? Or even allow the disk to be opened with GRUB_file_open? I'd like a s=
econd opinion on this. Andrei, what do you think?

  I think syntax that allows a whole disk to be specified (e.g. To the multi=
boot module command so a disk image can be passed that way) is a great idea.=


  --S


>>=20
>> On 2016-02-12 16:16, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> > On 12.02.2016 20:34, Shea Levy wrote:
>> >> OK. Do you have any thoughts on how best to extract the "load the
>> >> kernel
>> >> and set the command line to a specific string" functionality out of
>> >> the
>> >> linux command, then?
>> >>
>> > At first I wanted to write a short skeleton patch to show what I
>> > meant
>> > but once skeleton is done, there is little actual code involved.
>> > Please
>> > try attached patch
>> >> On 2016-02-12 14:22, Vladimir 'phcoder' Serbinenko wrote:
>> >>> Separate command is better as it keeps interface tidy and
>> >>> unpoluted,
>> >>> decreasing maintenance cost. Correct me if I'm wrong but it should
>> >>> be
>> >>> clear from context of file is Android image or usual linux one?
>> >>>
>> >>> Le ven. 12 f=C3=A9vr. 2016 20:19, Shea Levy <shea@shealevy.com> a =C3=
=A9crit
>> >>> :
>> >>>
>> >>>> On 2016-02-12 12:50, Vladimir '=CF=86-coder/phcoder' Serbinenko wrot=
e:
>> >>>> > On 08.02.2016 21:47, Shea Levy wrote:
>> >>>> >> ---
>> >>>> >>  grub-core/loader/i386/linux.c | 27 +++++++++++++++++++++------
>> >>>> >>  1 file changed, 21 insertions(+), 6 deletions(-)
>> >>>> >>
>> >>>> >> diff --git a/grub-core/loader/i386/linux.c
>> >>>> >> b/grub-core/loader/i386/linux.c
>> >>>> >> index fddcc46..6ab8d3c 100644
>> >>>> >> --- a/grub-core/loader/i386/linux.c
>> >>>> >> +++ b/grub-core/loader/i386/linux.c
>> >>>> >> @@ -35,6 +35,7 @@
>> >>>> >>  #include <grub/i18n.h>
>> >>>> >>  #include <grub/lib/cmdline.h>
>> >>>> >>  #include <grub/linux.h>
>> >>>> >> +#include <grub/android_bootimg.h>
>> >>>> >>
>> >>>> >>  GRUB_MOD_LICENSE ("GPLv3+");
>> >>>> >>
>> >>>> >> @@ -695,7 +696,13 @@ grub_cmd_linux (grub_command_t cmd
>> >>>> >> __attribute__ ((unused)),
>> >>>> >>        goto fail;
>> >>>> >>      }
>> >>>> >>
>> >>>> >> -  file =3D grub_file_open (argv[0]);
>> >>>> >> +  char android_cmdline[BOOT_ARGS_SIZE];
>> >>>> >> +  android_cmdline[0] =3D '';
>> >>>> >> +  if (grub_memcmp (argv[0], "android_bootimg:", sizeof
>> >>>> >> "android_bootimg:" - 1) =3D=3D 0)
>> >>>> >> +    grub_android_bootimg_load_kernel (argv[0] + sizeof
>> >>>> >> "android_bootimg:" - 1,
>> >>>> >> +                                      &file, android_cmdline);
>> >>>> >> +  else
>> >>>> >> +      file =3D grub_file_open (argv[0]);
>> >>>> > I hoped more for autodetection. This gets a bit hairy and proper
>> >>>> > separation is better. Sorry for confusion. I think it's simpler
>> >>>> with
>> >>>> > commands like
>> >>>> > android_bootimg [--no-cmdline] [--no-initrd] IMAGE
>> >>>> [EXTRA_ARGUMENTS]
>> >>>> > by default it will load both IMAGE, with cmdline and initrd.
>> >>>> With
>> >>>> > --no-initrd you can use initrd for custom initrd.
>> >>>>
>> >>>> Autodetection would be possible actually, I didn't think of that.
>> >>>> If
>> >>>> grub_file_open fails, we can try grub_android_bootimg_load_kernel
>> >>>> on the
>> >>>> same file. Would that be preferable or do we still want a separate
>> >>>> command?
>> >>>>
>> >>>> >
>> >>>> >>    if (! file)
>> >>>> >>      goto fail;
>> >>>> >>
>> >>>> >> @@ -1008,12 +1015,20 @@ grub_cmd_linux (grub_command_t cmd
>> >>>> >> __attribute__ ((unused)),
>> >>>> >>    linux_cmdline =3D grub_zalloc (maximal_cmdline_size + 1);
>> >>>> >>    if (!linux_cmdline)
>> >>>> >>      goto fail;
>> >>>> >> -  grub_memcpy (linux_cmdline, LINUX_IMAGE, sizeof
>> >>>> (LINUX_IMAGE));
>> >>>> >> +  grub_size_t cmdline_offset =3D 0;
>> >>>> >> +  if (android_cmdline[0])
>> >>>> >> +    {
>> >>>> >> +      cmdline_offset =3D grub_strlen (android_cmdline) + 1;
>> >>>> >> +      grub_memcpy (linux_cmdline, android_cmdline,
>> >>>> cmdline_offset -
>> >>>> >> 1);
>> >>>> >> +      linux_cmdline[cmdline_offset - 1] =3D ' ';
>> >>>> >> +    }
>> >>>> >> +  grub_memcpy (linux_cmdline + cmdline_offset, LINUX_IMAGE,
>> >>>> sizeof
>> >>>> >> (LINUX_IMAGE));
>> >>>> >> +  cmdline_offset +=3D sizeof LINUX_IMAGE - 1;
>> >>>> > LINUX_IMAGE must be at the beginning. don't forget brackets
>> >>>> around
>> >>>> > sizeof.
>> >>>> >>    grub_create_loader_cmdline (argc, argv,
>> >>>> >> -                          linux_cmdline
>> >>>> >> -                          + sizeof (LINUX_IMAGE) - 1,
>> >>>> >> -                          maximal_cmdline_size
>> >>>> >> -                          - (sizeof (LINUX_IMAGE) - 1));
>> >>>> >> +                              linux_cmdline
>> >>>> >> +                              + cmdline_offset,
>> >>>> >> +                              maximal_cmdline_size
>> >>>> >> +                              - cmdline_offset);
>> >>>> >>
>> >>>> >>    len =3D prot_file_size;
>> >>>> >>    if (grub_file_read (file, prot_mode_mem, len) !=3D len &&
>> >>>> >> !grub_errno)
>> >>>> >>
>> >>>> >
>> >>>> >
>> >>>> >
>> >>>> > _______________________________________________
>> >>>> > Grub-devel mailing list
>> >>>> > Grub-devel@gnu.org
>> >>>> > https://lists.gnu.org/mailman/listinfo/grub-devel [1]
>> >>>>
>> >>>> _______________________________________________
>> >>>> Grub-devel mailing list
>> >>>> Grub-devel@gnu.org
>> >>>> https://lists.gnu.org/mailman/listinfo/grub-devel [1]
>> >>>
>> >>>
>> >>> Links:
>> >>> ------
>> >>> [1] https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>>
>> >>> _______________________________________________
>> >>> Grub-devel mailing list
>> >>> Grub-devel@gnu.org
>> >>> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >>
>> >>
>> >> _______________________________________________
>> >> Grub-devel mailing list
>> >> Grub-devel@gnu.org
>> >> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>>=20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--Apple-Mail-B954027D-D1D0-4325-9C5D-A223C634774F
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><meta http-equiv=3D"content-type" content=3D"text/html; charset=3D=
utf-8"></head><body dir=3D"auto"><div></div><div><br></div><div><br>On Feb 1=
4, 2016, at 5:26 AM, Vladimir 'phcoder' Serbinenko &lt;<a href=3D"mailto:phc=
oder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br><br></div><blockquote ty=
pe=3D"cite"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le&nbsp=
;dim. 14 f=C3=A9vr. 2016 14:21,&nbsp;Shea Levy &lt;<a href=3D"mailto:shea@sh=
ealevy.com">shea@shealevy.com</a>&gt; a =C3=A9crit&nbsp;:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">This patch uses grub_file_open, but the android bootimg=
 is a disk, not<br>
a file. You mentioned something about file_offset_open, but that also<br>
expects an input file, not a disk. Should I modify your patch with my<br>
code I wrote to create a grub_file_t from an android_bootimg disk<br>
device, or is there another approach?<br></blockquote></div><div>We already h=
ave syntax (hd0,1)+&lt;number of sectors&gt; that we use for i.a. chainloade=
r perhaps we should extend it to have (hd0,1)+ meaning whole disk as file? O=
r even allow the disk to be opened with GRUB_file_open? I'd like a second op=
inion on this. Andrei, what do you think?</div></div></blockquote><div><br><=
/div><div>&nbsp; I think syntax that allows a whole disk to be specified (e.=
g. To the multiboot module command so a disk image can be passed that way) i=
s a great idea.</div><div><br></div><div>&nbsp; --S</div><div><br></div><br>=
<blockquote type=3D"cite"><div><div class=3D"gmail_quote"><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex"><br>
On 2016-02-12 16:16, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:<br>
&gt; On 12.02.2016 20:34, Shea Levy wrote:<br>
&gt;&gt; OK. Do you have any thoughts on how best to extract the "load the<b=
r>
&gt;&gt; kernel<br>
&gt;&gt; and set the command line to a specific string" functionality out of=
<br>
&gt;&gt; the<br>
&gt;&gt; linux command, then?<br>
&gt;&gt;<br>
&gt; At first I wanted to write a short skeleton patch to show what I<br>
&gt; meant<br>
&gt; but once skeleton is done, there is little actual code involved.<br>
&gt; Please<br>
&gt; try attached patch<br>
&gt;&gt; On 2016-02-12 14:22, Vladimir 'phcoder' Serbinenko wrote:<br>
&gt;&gt;&gt; Separate command is better as it keeps interface tidy and<br>
&gt;&gt;&gt; unpoluted,<br>
&gt;&gt;&gt; decreasing maintenance cost. Correct me if I'm wrong but it sho=
uld<br>
&gt;&gt;&gt; be<br>
&gt;&gt;&gt; clear from context of file is Android image or usual linux one?=
<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Le ven. 12 f=C3=A9vr. 2016 20:19, Shea Levy &lt;<a href=3D"mail=
to:shea@shealevy.com" target=3D"_blank">shea@shealevy.com</a>&gt; a =C3=A9cr=
it<br>
&gt;&gt;&gt; :<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; On 2016-02-12 12:50, Vladimir '=CF=86-coder/phcoder' Serbin=
enko wrote:<br>
&gt;&gt;&gt;&gt; &gt; On 08.02.2016 21:47, Shea Levy wrote:<br>
&gt;&gt;&gt;&gt; &gt;&gt; ---<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; grub-core/loader/i386/linux.c | 27 +++++++++=
++++++++++++------<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; 1 file changed, 21 insertions(+), 6 deletion=
s(-)<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt; diff --git a/grub-core/loader/i386/linux.c<br>
&gt;&gt;&gt;&gt; &gt;&gt; b/grub-core/loader/i386/linux.c<br>
&gt;&gt;&gt;&gt; &gt;&gt; index fddcc46..6ab8d3c 100644<br>
&gt;&gt;&gt;&gt; &gt;&gt; --- a/grub-core/loader/i386/linux.c<br>
&gt;&gt;&gt;&gt; &gt;&gt; +++ b/grub-core/loader/i386/linux.c<br>
&gt;&gt;&gt;&gt; &gt;&gt; @@ -35,6 +35,7 @@<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; #include &lt;grub/i18n.h&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; #include &lt;grub/lib/cmdline.h&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; #include &lt;grub/linux.h&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt; +#include &lt;grub/android_bootimg.h&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; GRUB_MOD_LICENSE ("GPLv3+");<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt; @@ -695,7 +696,13 @@ grub_cmd_linux (grub_command_=
t cmd<br>
&gt;&gt;&gt;&gt; &gt;&gt; __attribute__ ((unused)),<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; goto fail;<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; &nbsp; &nbsp; }<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt; -&nbsp; file =3D grub_file_open (argv[0]);<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; char android_cmdline[BOOT_ARGS_SIZE];<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; android_cmdline[0] =3D '';<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; if (grub_memcmp (argv[0], "android_bootimg=
:", sizeof<br>
&gt;&gt;&gt;&gt; &gt;&gt; "android_bootimg:" - 1) =3D=3D 0)<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; grub_android_bootimg_load_kernel (a=
rgv[0] + sizeof<br>
&gt;&gt;&gt;&gt; &gt;&gt; "android_bootimg:" - 1,<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &amp;file, android_cmdline);<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; else<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; &nbsp; file =3D grub_file_open (arg=
v[0]);<br>
&gt;&gt;&gt;&gt; &gt; I hoped more for autodetection. This gets a bit hairy a=
nd proper<br>
&gt;&gt;&gt;&gt; &gt; separation is better. Sorry for confusion. I think it'=
s simpler<br>
&gt;&gt;&gt;&gt; with<br>
&gt;&gt;&gt;&gt; &gt; commands like<br>
&gt;&gt;&gt;&gt; &gt; android_bootimg [--no-cmdline] [--no-initrd] IMAGE<br>=

&gt;&gt;&gt;&gt; [EXTRA_ARGUMENTS]<br>
&gt;&gt;&gt;&gt; &gt; by default it will load both IMAGE, with cmdline and i=
nitrd.<br>
&gt;&gt;&gt;&gt; With<br>
&gt;&gt;&gt;&gt; &gt; --no-initrd you can use initrd for custom initrd.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; Autodetection would be possible actually, I didn't think of=
 that.<br>
&gt;&gt;&gt;&gt; If<br>
&gt;&gt;&gt;&gt; grub_file_open fails, we can try grub_android_bootimg_load_=
kernel<br>
&gt;&gt;&gt;&gt; on the<br>
&gt;&gt;&gt;&gt; same file. Would that be preferable or do we still want a s=
eparate<br>
&gt;&gt;&gt;&gt; command?<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; &nbsp; if (! file)<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; &nbsp; &nbsp; goto fail;<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt; @@ -1008,12 +1015,20 @@ grub_cmd_linux (grub_comma=
nd_t cmd<br>
&gt;&gt;&gt;&gt; &gt;&gt; __attribute__ ((unused)),<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; &nbsp; linux_cmdline =3D grub_zalloc (maxima=
l_cmdline_size + 1);<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; &nbsp; if (!linux_cmdline)<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; &nbsp; &nbsp; goto fail;<br>
&gt;&gt;&gt;&gt; &gt;&gt; -&nbsp; grub_memcpy (linux_cmdline, LINUX_IMAGE, s=
izeof<br>
&gt;&gt;&gt;&gt; (LINUX_IMAGE));<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; grub_size_t cmdline_offset =3D 0;<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; if (android_cmdline[0])<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; {<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; &nbsp; cmdline_offset =3D grub_strl=
en (android_cmdline) + 1;<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; &nbsp; grub_memcpy (linux_cmdline, a=
ndroid_cmdline,<br>
&gt;&gt;&gt;&gt; cmdline_offset -<br>
&gt;&gt;&gt;&gt; &gt;&gt; 1);<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; &nbsp; linux_cmdline[cmdline_offset=
 - 1] =3D ' ';<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; }<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; grub_memcpy (linux_cmdline + cmdline_offse=
t, LINUX_IMAGE,<br>
&gt;&gt;&gt;&gt; sizeof<br>
&gt;&gt;&gt;&gt; &gt;&gt; (LINUX_IMAGE));<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; cmdline_offset +=3D sizeof LINUX_IMAGE - 1=
;<br>
&gt;&gt;&gt;&gt; &gt; LINUX_IMAGE must be at the beginning. don't forget bra=
ckets<br>
&gt;&gt;&gt;&gt; around<br>
&gt;&gt;&gt;&gt; &gt; sizeof.<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; &nbsp; grub_create_loader_cmdline (argc, arg=
v,<br>
&gt;&gt;&gt;&gt; &gt;&gt; -&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; linux_cmdline<br>
&gt;&gt;&gt;&gt; &gt;&gt; -&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; + sizeof (LINUX_IMAGE) - 1,<br>
&gt;&gt;&gt;&gt; &gt;&gt; -&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; maximal_cmdline_size<br>
&gt;&gt;&gt;&gt; &gt;&gt; -&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - (sizeof (LINUX_IMAGE) - 1));<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; linux_cmdline<br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; + cmdline_offset,<br>=

&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; maximal_cmdline_size<=
br>
&gt;&gt;&gt;&gt; &gt;&gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; - cmdline_offset);<br=
>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; &nbsp; len =3D prot_file_size;<br>
&gt;&gt;&gt;&gt; &gt;&gt;&nbsp; &nbsp; if (grub_file_read (file, prot_mode_m=
em, len) !=3D len &amp;&amp;<br>
&gt;&gt;&gt;&gt; &gt;&gt; !grub_errno)<br>
&gt;&gt;&gt;&gt; &gt;&gt;<br>
&gt;&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;&gt; &gt;<br>
&gt;&gt;&gt;&gt; &gt; _______________________________________________<br>
&gt;&gt;&gt;&gt; &gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank=
">Grub-devel@gnu.org</a><br>
&gt;&gt;&gt;&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub=
-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a> [1]<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; _______________________________________________<br>
&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Gru=
b-devel@gnu.org</a><br>
&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-deve=
l" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listin=
fo/grub-devel</a> [1]<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Links:<br>
&gt;&gt;&gt; ------<br>
&gt;&gt;&gt; [1] <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-deve=
l" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listin=
fo/grub-devel</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; _______________________________________________<br>
&gt;&gt;&gt; Grub-devel mailing list<br>
&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-de=
vel@gnu.org</a><br>
&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" r=
el=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@=
gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D=
"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-d=
evel</a><br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.=
org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"no=
referrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-deve=
l</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org</=
a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefer=
rer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a>=
<br>
</blockquote></div>
</div></blockquote><blockquote type=3D"cite"><div><span>____________________=
___________________________</span><br><span>Grub-devel mailing list</span><b=
r><span><a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></span><=
br><span><a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https=
://lists.gnu.org/mailman/listinfo/grub-devel</a></span><br></div></blockquot=
e></body></html>=

--Apple-Mail-B954027D-D1D0-4325-9C5D-A223C634774F--

