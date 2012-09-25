Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGU5B-0002nc-JH
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2012 08:17:45 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42219)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1TGU54-0002nR-Vn
	for grub-devel@gnu.org; Tue, 25 Sep 2012 08:17:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1TGU50-0002YV-71
	for grub-devel@gnu.org; Tue, 25 Sep 2012 08:17:38 -0400
Received: from mail-ie0-f169.google.com ([209.85.223.169]:55483)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>)
	id 1TGU4n-0002Wr-NR; Tue, 25 Sep 2012 08:17:21 -0400
Received: by ied10 with SMTP id 10so15129899ied.0
	for <multiple recipients>; Tue, 25 Sep 2012 05:17:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=iBvSu1IbBcoyfHfCjkjXkIY4OIvQD5tgkJOxE+D4qOg=;
	b=gmazNM1+g0XG5CVdRWt/qBh0REXNd/EdRBEm4d6rVaBhwSngq8uiQbVJBpjhzvKARy
	KuSgbLL5W3iJXLFuAe/l6mAjAs5cCRxkj79+4ZkjD5JN7TtShMzFTduEk8ke2euTOkcx
	L5yqAM4TdMXrbBEG1nLvI+gzbknMPeBt/9mu6x/hRh0QMtdHDkEGh6Y8urARPMSEgT6o
	tYtmgCDXgLw6URXosAByMa2N3Kg5l4AXiCHVathzeg98WzIsWta0A09tBdObkV9vQMJ9
	g4s1e713ZER89TCxgUSOoNmIu5hFuFGPtO+QvgK3AXN4yG0awLab6cqdnjuG6xU7Iie9
	Ec1g==
MIME-Version: 1.0
Received: by 10.50.190.131 with SMTP id gq3mr4491739igc.68.1348575440976; Tue,
	25 Sep 2012 05:17:20 -0700 (PDT)
Received: by 10.64.129.132 with HTTP; Tue, 25 Sep 2012 05:17:20 -0700 (PDT)
In-Reply-To: <CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
References: <CAHCtW1j=H5WRXSvoCgst5mtYnAcXH_Pa-HWz==T5TCjoUXeTvQ@mail.gmail.com>
	<CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
Date: Tue, 25 Sep 2012 14:17:20 +0200
Message-ID: <CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
Subject: Re: [2.00] grub-install use on UEFI system?
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: help-grub@gnu.org, The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d04479f1b1cb9df04ca85b0df
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.223.169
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
X-List-Received-Date: Tue, 25 Sep 2012 12:17:44 -0000

--f46d04479f1b1cb9df04ca85b0df
Content-Type: text/plain; charset=ISO-8859-1

Try using the command:
> grub-install --target=x86_64-efi --efi-directory="<root efi directory,
> eg. /boot/efi>"
>

Thank you Aaron

With 1.99, i only had to use 'grub-install' (without any parameter, and not
necessarily booted in EFI mode).
It would be nice (for retrocompatibility) if 2.00 could do the same (eg it
could guess the 32/64 architecture, and set --efi-directory to /boot/efi by
default).



> You can also specify any modules you want with --modules. However this
> method does require you to already be booted via EFI grub-install can
> access the EFI vars.
>

ok thanks!

Regards
Yann



>
> Thanks,
> Aaron
>
>
> On Tue, Sep 25, 2012 at 6:12 PM, yannubuntu@gmail.com
> <yannubuntu@gmail.com> wrote:
> > Dear all,
> >
> > Take a system with grub-efi 2.00 package already installed.
> > How do you use 'grub-install' to create a new grub*.efi file in the ESP ?
> >
> > Regards
> > Yann
> >
> >
> >
> > _______________________________________________
> > Help-grub mailing list
> > Help-grub@gnu.org
> > https://lists.gnu.org/mailman/listinfo/help-grub
> >
>

--f46d04479f1b1cb9df04ca85b0df
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
Try using the command:<br>
grub-install --target=3Dx86_64-efi --efi-directory=3D&quot;&lt;root efi dir=
ectory,<br>
eg. /boot/efi&gt;&quot;<br></blockquote><div><br>Thank you Aaron<br><br>Wit=
h 1.99, i only had to use &#39;grub-install&#39; (without any parameter, an=
d not necessarily booted in EFI mode). <br>It would be nice (for retrocompa=
tibility) if 2.00 could do the same (eg it could guess the 32/64 architectu=
re, and set --efi-directory to /boot/efi by default).<br>
<br>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">

You can also specify any modules you want with --modules. However this<br>
method does require you to already be booted via EFI grub-install can<br>
access the EFI vars.<br></blockquote><div><br>ok thanks!<br><br>Regards<br>=
Yann<br><br>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Thanks,<br>
Aaron<br>
<div><div class=3D"h5"><br>
<br>
On Tue, Sep 25, 2012 at 6:12 PM, <a href=3D"mailto:yannubuntu@gmail.com">ya=
nnubuntu@gmail.com</a><br>
&lt;<a href=3D"mailto:yannubuntu@gmail.com">yannubuntu@gmail.com</a>&gt; wr=
ote:<br>
&gt; Dear all,<br>
&gt;<br>
&gt; Take a system with grub-efi 2.00 package already installed.<br>
&gt; How do you use &#39;grub-install&#39; to create a new grub*.efi file i=
n the ESP ?<br>
&gt;<br>
&gt; Regards<br>
&gt; Yann<br>
&gt;<br>
&gt;<br>
&gt;<br>
</div></div>&gt; _______________________________________________<br>
&gt; Help-grub mailing list<br>
&gt; <a href=3D"mailto:Help-grub@gnu.org">Help-grub@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/help-grub" target=3D=
"_blank">https://lists.gnu.org/mailman/listinfo/help-grub</a><br>
&gt;<br>
</blockquote></div><br>

--f46d04479f1b1cb9df04ca85b0df--

