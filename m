Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iaiIA-0008Ir-SA
	for mharc-grub-devel@gnu.org; Fri, 29 Nov 2019 10:34:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46215)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iaiI7-0008Go-S5
 for grub-devel@gnu.org; Fri, 29 Nov 2019 10:34:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iaiI5-0008JJ-Gq
 for grub-devel@gnu.org; Fri, 29 Nov 2019 10:34:42 -0500
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c]:42514)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iaiI5-0008Bs-8J
 for grub-devel@gnu.org; Fri, 29 Nov 2019 10:34:41 -0500
Received: by mail-ed1-x52c.google.com with SMTP id e10so5959469edv.9
 for <grub-devel@gnu.org>; Fri, 29 Nov 2019 07:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=cLrJV464PJLzgOxS+wtAOO7zVBUSU5BURCzerhQx8mE=;
 b=UmEZ9yAYRLfUC82qr3IX83IRTNgygozhNdrYGNgP4nZnQiw2zv1wtoTkM/+Fwy2+cZ
 y6L93gWpiy7KYMFFt6G+ClK0OFfsHiZ07yHGUx7NkBXfZAxd3sN1lCdb8SKGg573jR8F
 KBXJV+mnqpd/RiHSED65OqZWN922Y17ehfswt41cvlirpxUfAp81dzvmJ+ebDCSG7hIu
 CJKJPtgSVcgthBoqQZ9hiNd558UozzD/hqT9aGVC/43ycU/TKY3tOD0PEeyYK43qlTef
 uSpSJe2zTPSqwvTS3ngY0/y7He9TE3PsBbIVrz7MVJ0cRDhsIeziEl1Cw3TPgsY2sp4N
 cwVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=cLrJV464PJLzgOxS+wtAOO7zVBUSU5BURCzerhQx8mE=;
 b=njFoglyjx7xK5Lzp4qS8N0uXwguEWzbJhti5BmpsepSaOSu/ANy0CpIzZ7abA1ywsr
 wRTbGx+XwUeXxu3hR43Mfp8x+nHKK3I+FWglbvh3QQA6kMqmmULn9me/dfZ/rku/pirE
 c5nCTVMqt9jhq5YTVAwQiqX0EnsbbLzSUl5drKVHyhYKGe4VflPY0jMZUSJTs3TJpaGG
 NNrr9lGIovoJvEPYVTu4sHjwHugEa8PUya4B/fEVBfJA/UaZA8qlW2CQdHWrux42sLl+
 YQAjiXrpPwZ5xnrX8vKIFcarDypEQMMyEpxPRtR5FHN7XLvtH86Yxu7H6b+6ddDXjrL4
 9CPw==
X-Gm-Message-State: APjAAAXk7eRM6ms4Ou/lpve9W54VVWPF/OFpS8NQqwagR9axsdZGV72A
 8N01KLhGFFABeZE2/+cKSNz/DAxE1IyQ0VE26Cl/aKuRm94=
X-Google-Smtp-Source: APXvYqyxitpD/eRSEfjmiayyKyq9sYcjUcnCS1yIe+n5zLpQKa2MbOAMKJtrlLknDDZm8BC/a8Zq8xzIG0/gmkMLtUw=
X-Received: by 2002:a17:906:3ec2:: with SMTP id
 d2mr63108896ejj.251.1575041672243; 
 Fri, 29 Nov 2019 07:34:32 -0800 (PST)
MIME-Version: 1.0
References: <1c446f0e-cdc1-090e-7288-63ce16c70337@molgen.mpg.de>
In-Reply-To: <1c446f0e-cdc1-090e-7288-63ce16c70337@molgen.mpg.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 29 Nov 2019 16:34:19 +0100
Message-ID: <CAEaD8JNZZb2Ujc=2CCLPii0h_KW_5BDcFOA3g7S_E8yo3xYSCQ@mail.gmail.com>
Subject: Re: Disable CLI in submenu but allow users to access it
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000006170ab05987df7bf"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::52c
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
X-List-Received-Date: Fri, 29 Nov 2019 15:34:45 -0000

--0000000000006170ab05987df7bf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 29 Nov 2019, 15:17 Paul Menzel, <pmenzel@molgen.mpg.de> wrote:

> Dear GRUB folks,
>
>
> Is it possible to allow unprivileged users to access a submenu but
> not enter the command-line interface?
>
> Reading the documentation [1] it=E2=80=99s not clear to me how to do that=
,
> and my tests to do that also failed.
>
> The warning in [2] also hints that it=E2=80=99s not possible.
>
You need to export variables related to security

>
> > Warning =E2=80=94 Adding --unrestricted to a menu entry with submenuent=
ry
> > will allow ANYONE gain superuser authority in the submenuentry ! So
> > make sure the --unrestricted option is not used for a menu entry with
> > submenuentry, Or add GRUB_DISABLE_SUBMENU=3Dy to /etc/default/grub /
> > /etc/sysconfig/grub to disable submenu.
>
>
> Kind regards,
>
> Paul
>
>
> [1]: https://www.gnu.org/software/grub/manual/grub/grub.html#Security
> [2]:
> https://philosophos.github.io/articles/20170304~Password-Protection-of-GR=
UB-Menu/
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000006170ab05987df7bf
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Fri, 29 Nov 2019, 15:17 Paul Menzel, &lt;<a href=3D=
"mailto:pmenzel@molgen.mpg.de">pmenzel@molgen.mpg.de</a>&gt; wrote:<br></di=
v><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:=
1px #ccc solid;padding-left:1ex">Dear GRUB folks,<br>
<br>
<br>
Is it possible to allow unprivileged users to access a submenu but<br>
not enter the command-line interface?<br>
<br>
Reading the documentation [1] it=E2=80=99s not clear to me how to do that,<=
br>
and my tests to do that also failed.<br>
<br>
The warning in [2] also hints that it=E2=80=99s not possible.<br></blockquo=
te></div></div><div dir=3D"auto">You need to export variables related to se=
curity</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br>
&gt; Warning =E2=80=94 Adding --unrestricted to a menu entry with submenuen=
try<br>
&gt; will allow ANYONE gain superuser authority in the submenuentry ! So<br=
>
&gt; make sure the --unrestricted option is not used for a menu entry with<=
br>
&gt; submenuentry, Or add GRUB_DISABLE_SUBMENU=3Dy to /etc/default/grub /<b=
r>
&gt; /etc/sysconfig/grub to disable submenu.<br>
<br>
<br>
Kind regards,<br>
<br>
Paul<br>
<br>
<br>
[1]: <a href=3D"https://www.gnu.org/software/grub/manual/grub/grub.html#Sec=
urity" rel=3D"noreferrer noreferrer" target=3D"_blank">https://www.gnu.org/=
software/grub/manual/grub/grub.html#Security</a><br>
[2]: <a href=3D"https://philosophos.github.io/articles/20170304~Password-Pr=
otection-of-GRUB-Menu/" rel=3D"noreferrer noreferrer" target=3D"_blank">htt=
ps://philosophos.github.io/articles/20170304~Password-Protection-of-GRUB-Me=
nu/</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000006170ab05987df7bf--

