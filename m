Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jABMN-0002ac-6T
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 06:41:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38543)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1jABMK-0002Zz-0E
 for grub-devel@gnu.org; Fri, 06 Mar 2020 06:41:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1jABMI-0004La-U3
 for grub-devel@gnu.org; Fri, 06 Mar 2020 06:41:39 -0500
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:39008)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1jABMI-0004JF-L5
 for grub-devel@gnu.org; Fri, 06 Mar 2020 06:41:38 -0500
Received: by mail-ed1-x544.google.com with SMTP id m13so2135794edb.6
 for <grub-devel@gnu.org>; Fri, 06 Mar 2020 03:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=61ZrFwKNZW2W0/otNPeJ3ATH8N/7GmMPah3yebciuEs=;
 b=cFdG9nIuqJZ8KtneG2OSpR5OhEbyy0ktUaqtx73+brZntFqeQK50n/ASHVoNdKUcIV
 479vEJHBlQz/bIizasKxoJ9m4cLwdr1re8ovkGj1waccC1yV9E40XZ/ku5OB7HDKGx6h
 wvWABeIePwIgGueDFm7A3A5EhxzX4gpnh0byGiPQdZ3/6PEnEV++v508Fgx/XBWrjkYB
 rKUqSueH6N//UnOW81lLQtZ9js+3Yziq5ZyRbyd6Misc03BcCg7yMUuN2pwZJaGOSNZE
 1EVdP7257O9HqwY97E6SWU/lt9w3UnaBhYll3KwU09/wAQgZCW+vTAurSKtIFRx/U2ZX
 urmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=61ZrFwKNZW2W0/otNPeJ3ATH8N/7GmMPah3yebciuEs=;
 b=L+UaSKA+G4P63HNXaXdpk+lX2ujKk0RFoqEHp4vIj8cFfKxfANTPvAj/Lhizdv8Vsr
 1cXHuugaA63nL2c7YAv1cMyOqssvXNjhMxsl1l0V3Saz6V0K5mq5kZVvF3dSJijuuVs+
 oqUfzpWl3Jqx5CKvUTUOB6CscRTmqDqJ8kvq5C9qxM004UZd3/MQwOQisHvUjCz1KfN4
 cDDVdvRopZ1i54a3ip59z1QtKFpgeFjiWcZbTGGJCnU5ChtDf/ZcDUpKBIJZvtI+6u20
 rPyGFx6YumfwwbO2v+07ZS+5/Q2kwyv5H/evB9ARBvqxp+wGTDyrck23NEsXGUanNm+N
 +tNw==
X-Gm-Message-State: ANhLgQ0u/hUGy88T27cyETZQ6hTqxVOvKmV6wWvVZSZ7PXXJ/wBKyhFU
 pE/eHtaEGbZW4EBXfZlEJgAOfPafnQwqKxAJGGE=
X-Google-Smtp-Source: ADFU+vsvEIOsrLURIWBZQX07DHZdnJKyZN2xha1mki+XiaT2/7yAa61GCHz+h3l2lSp0fgtXg3qgs8Z/bLPGeL+PUWo=
X-Received: by 2002:a17:906:bb04:: with SMTP id
 jz4mr2508291ejb.183.1583494897074; 
 Fri, 06 Mar 2020 03:41:37 -0800 (PST)
MIME-Version: 1.0
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
 <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
 <a5a76848-8bce-ebb4-31cd-409bc7a170e3@redhat.com>
In-Reply-To: <a5a76848-8bce-ebb4-31cd-409bc7a170e3@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 6 Mar 2020 12:41:25 +0100
Message-ID: <CAEaD8JO+P00NE04v9aKuV=2vxVgqNXTc+EJnUN27Ng4_fkJnMQ@mail.gmail.com>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000d809d105a02e22f6"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::544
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
X-List-Received-Date: Fri, 06 Mar 2020 11:41:41 -0000

--000000000000d809d105a02e22f6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 6 mars 2020 =C3=A0 12:38, Javier Martinez Canillas <javierm@redhat.=
com>
a =C3=A9crit :

> Hello Vladimir,
>
> Thanks a lot for your feedback.
>
> On 3/5/20 3:22 PM, Vladimir 'phcoder' Serbinenko wrote:
> > Please evaluate size increase for this. In the past passing file and li=
ne
> > number to grub_dprintf was a huge source of increased Kern and core siz=
e
> >
> > Le mer. 4 mars 2020 =C3=A0 13:01, Javier Martinez Canillas <
> javierm@redhat.com>
> > a =C3=A9crit :
> >
>
> For a x86_64-pc build with platform=3Dpc on master with and without the
> patch:
>
> $ find -regex '.*\(mod\|img\|exec\)$' -exec du -c {} + | grep total$
> 2740    total
>
> $ find -regex '.*\(mod\|img\|exec\)$' -exec du -c {} + | grep total$
> 2756    total
>
> so in this case the increase is a 0.6% in size.
>
This is not the comparison we care about. We care about kernel.img size and
core.img size for several common configs. And in bytes.
We have only 31K in mbr gap and every byte counts

--000000000000d809d105a02e22f6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 6 mars 2020 =C3=A0 12:38, Javier Martinez Cani=
llas &lt;<a href=3D"mailto:javierm@redhat.com">javierm@redhat.com</a>&gt; a=
 =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hello Vladimir,<=
br>
<br>
Thanks a lot for your feedback.<br>
<br>
On 3/5/20 3:22 PM, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; Please evaluate size increase for this. In the past passing file and l=
ine<br>
&gt; number to grub_dprintf was a huge source of increased Kern and core si=
ze<br>
&gt; <br>
&gt; Le mer. 4 mars 2020 =C3=A0 13:01, Javier Martinez Canillas &lt;<a href=
=3D"mailto:javierm@redhat.com" target=3D"_blank" rel=3D"noreferrer">javierm=
@redhat.com</a>&gt;<br>
&gt; a =C3=A9crit :<br>
&gt; <br>
<br>
For a x86_64-pc build with platform=3Dpc on master with and without the pat=
ch:<br>
<br>
$ find -regex &#39;.*\(mod\|img\|exec\)$&#39; -exec du -c {} + | grep total=
$<br>
2740=C2=A0 =C2=A0 total<br>
<br>
$ find -regex &#39;.*\(mod\|img\|exec\)$&#39; -exec du -c {} + | grep total=
$<br>
2756=C2=A0 =C2=A0 total<br>
<br>
so in this case the increase is a 0.6% in size.<br></blockquote></div></div=
><div dir=3D"auto">This is not the comparison we care about. We care about =
kernel.img size and core.img size for several common configs. And in bytes.=
</div><div dir=3D"auto">We have only 31K in mbr gap and every byte counts</=
div></div>

--000000000000d809d105a02e22f6--

