Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ic6kP-0007X5-00
	for mharc-grub-devel@gnu.org; Tue, 03 Dec 2019 06:53:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54603)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1ic6kK-0007WD-9v
 for grub-devel@gnu.org; Tue, 03 Dec 2019 06:53:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1ic6kE-0003aY-6B
 for grub-devel@gnu.org; Tue, 03 Dec 2019 06:53:32 -0500
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a]:37542)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ic6kA-0003SA-6z
 for grub-devel@gnu.org; Tue, 03 Dec 2019 06:53:26 -0500
Received: by mail-ed1-x52a.google.com with SMTP id cy15so2890631edb.4
 for <grub-devel@gnu.org>; Tue, 03 Dec 2019 03:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=luT7RwwJTV7PXh4Pu3KQqGihP7zaKXT/8DL+/SgaLNc=;
 b=dtf9y0HsIJ7XOULXhAVws9T28dOU/tmNCRHACsrPpNtQyFq2or/vBm2cfZfG+jC6+G
 DoL9h4ksY01lOSLPGcCU7/yWwAeViJETPIrzEDtO7YhVQd02tGMxbhgUlnpRwj6WXFZF
 VtwGuaJos8DB9DNsgbnBvtFbuPtPkSztRVu5b2vWEEDixPCFlBZLe/34/GdofSrKcnPF
 2E+8OZSu/hwpGa78juZP8wOWDEvjgVecu5J3UQcYutAHWyxMJeJ0j+uk8uGNJBL9+tOk
 168sz852MWInmmvC3TKVgQmB4mYdeCuC92DcqeP87cTdPRKOg8XjIU0nvhARO52bKW9a
 RGnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=luT7RwwJTV7PXh4Pu3KQqGihP7zaKXT/8DL+/SgaLNc=;
 b=pGK05Gclo9Hb/3uf4g0LDNhfZCL4z3MospJSmk1PqBckjVBqJ5Io2wtB3CgVmjvFcc
 kpQxfR9yRb2BMqsS4C83+cFjS0GIs5gPzOR9F1Qcey4/t8EDU7bKhxuE3clm1pG/a98t
 0LX7wU5DincrVGrTtJeI3WNSwYvmuaW7buZ7V9d2mwluhvKflpe2XGgxrqjnirY87nHb
 YKkX9cH35mwngoBKOaOi4Iqjny6I/4UlnFJGDabWkPKMYo1v7DGM7DjgMiHBf5iMj3sI
 QrZKQr2S4XGB1cVkw3LU6f8wMyR7fdkZdXjrN1LPfnE12E7c9jqh46YpSnnA1O7bMHkx
 1H8w==
X-Gm-Message-State: APjAAAVas9feHalEE9eXuZxKoKMVCQWPbp39UmuVk4CWn8baQqRjwK62
 Wrb3vpP54MIj4urbMcdrvHXJfCdo9ppeGORaEWevd+6O
X-Google-Smtp-Source: APXvYqxbC7vyXs2n8xixyYolVYaYs4mkkxgOy7znvFcSoGACLgQseAYpXSPbnIjhHjThad+Zm9hgU0TpFMNHmpmDYzI=
X-Received: by 2002:a17:906:6a43:: with SMTP id
 n3mr5467170ejs.31.1575373998581; 
 Tue, 03 Dec 2019 03:53:18 -0800 (PST)
MIME-Version: 1.0
References: <1c446f0e-cdc1-090e-7288-63ce16c70337@molgen.mpg.de>
 <CAEaD8JNZZb2Ujc=2CCLPii0h_KW_5BDcFOA3g7S_E8yo3xYSCQ@mail.gmail.com>
 <93be7935-a255-72c8-209a-b1e37a05e045@molgen.mpg.de>
In-Reply-To: <93be7935-a255-72c8-209a-b1e37a05e045@molgen.mpg.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 3 Dec 2019 12:53:05 +0100
Message-ID: <CAEaD8JOaKHEQ-XkWRRHhZ8B5GHZnqHA0JLMCF4czXqz=tzUG=A@mail.gmail.com>
Subject: Re: Disable CLI in submenu but allow users to access it
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000092edae0598cb5740"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::52a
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
X-List-Received-Date: Tue, 03 Dec 2019 11:53:38 -0000

--00000000000092edae0598cb5740
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Can you update the documentation?

On Tue, 3 Dec 2019, 12:32 Paul Menzel, <pmenzel@molgen.mpg.de> wrote:

> Dear Vladimir,
>
>
> On 2019-11-29 16:34, Vladimir 'phcoder' Serbinenko wrote:
> > On Fri, 29 Nov 2019, 15:17 Paul Menzel, <pmenzel@molgen.mpg.de> wrote:
>
> >> Is it possible to allow unprivileged users to access a submenu but
> >> not enter the command-line interface?
> >>
> >> Reading the documentation [1] it=E2=80=99s not clear to me how to do t=
hat,
> >> and my tests to do that also failed.
> >>
> >> The warning in [2] also hints that it=E2=80=99s not possible.
>
> [=E2=80=A6]
>
> > You need to export variables related to security
>
> Thank you. The line
>
>     export superusers
>
> helped indeed.
>
>
> Kind regards,
>
> Paul
>
>
> >> [1]: https://www.gnu.org/software/grub/manual/grub/grub.html#Security
> >> [2]:
> https://philosophos.github.io/articles/20170304~Password-Protection-of-GR=
UB-Menu/
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000092edae0598cb5740
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Can you update the documentation?</div><br><div class=3D"=
gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, 3 Dec 2019, 12:3=
2 Paul Menzel, &lt;<a href=3D"mailto:pmenzel@molgen.mpg.de">pmenzel@molgen.=
mpg.de</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Dear Vladimir=
,<br>
<br>
<br>
On 2019-11-29 16:34, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; On Fri, 29 Nov 2019, 15:17 Paul Menzel, &lt;<a href=3D"mailto:pmenzel@=
molgen.mpg.de" target=3D"_blank" rel=3D"noreferrer">pmenzel@molgen.mpg.de</=
a>&gt; wrote:<br>
<br>
&gt;&gt; Is it possible to allow unprivileged users to access a submenu but=
<br>
&gt;&gt; not enter the command-line interface?<br>
&gt;&gt;<br>
&gt;&gt; Reading the documentation [1] it=E2=80=99s not clear to me how to =
do that,<br>
&gt;&gt; and my tests to do that also failed.<br>
&gt;&gt;<br>
&gt;&gt; The warning in [2] also hints that it=E2=80=99s not possible.<br>
<br>
[=E2=80=A6]<br>
<br>
&gt; You need to export variables related to security<br>
<br>
Thank you. The line<br>
<br>
=C2=A0 =C2=A0 export superusers<br>
<br>
helped indeed.<br>
<br>
<br>
Kind regards,<br>
<br>
Paul<br>
<br>
<br>
&gt;&gt; [1]: <a href=3D"https://www.gnu.org/software/grub/manual/grub/grub=
.html#Security" rel=3D"noreferrer noreferrer" target=3D"_blank">https://www=
.gnu.org/software/grub/manual/grub/grub.html#Security</a><br>
&gt;&gt; [2]: <a href=3D"https://philosophos.github.io/articles/20170304~Pa=
ssword-Protection-of-GRUB-Menu/" rel=3D"noreferrer noreferrer" target=3D"_b=
lank">https://philosophos.github.io/articles/20170304~Password-Protection-o=
f-GRUB-Menu/</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000092edae0598cb5740--

