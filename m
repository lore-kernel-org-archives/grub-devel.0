Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mNEr2-0008Md-1l
	for mharc-grub-devel@gnu.org; Mon, 06 Sep 2021 09:40:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35186)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mNEqz-0008Kc-Vv
 for grub-devel@gnu.org; Mon, 06 Sep 2021 09:40:06 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b]:41603)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mNEqy-0006J5-BR
 for grub-devel@gnu.org; Mon, 06 Sep 2021 09:40:05 -0400
Received: by mail-ed1-x52b.google.com with SMTP id eb14so9567589edb.8
 for <grub-devel@gnu.org>; Mon, 06 Sep 2021 06:40:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=d4eNCcFnz8XFz7iNPdV6TCmBtsu7ZjzxBrRmm7amt0U=;
 b=DPI4+AuGGvVUdXn4aPabzqs5yjOK/MaNVhqX2oG18FHAQFkZC0SDitUdq50+mlJw7V
 2+8e+MEFxzFspyH7YQuN4n+3YD4RH7sOK/JC5pCnf6dkNpdRXQgTWb4XdskF4JOJ84R/
 6dMcF6dOwMYt6uIP7bcXivUgjFM56dYijFCv9/+D/uloCl4VQiEsI1WA718xvIvv8mxQ
 gSmjto/3ScH7bWH2ue1IoSlH86+evyhO8NLBBC11q5V4aW5TSMjWXtKv564Cbv7zFZQf
 28Yy2aGFO04oEL6VpVBsNLyLZ0+ABMlgdUp5VrlbFzwKMaV643bdWZqcbw9fszrWt/Ao
 mVLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=d4eNCcFnz8XFz7iNPdV6TCmBtsu7ZjzxBrRmm7amt0U=;
 b=lSAowUXla0Ls6dmY5DWjvYRi6FidEdmvOEZ3uLGroSSReRkpD94eOGccQN4DIMtB/5
 t9QFPHDrw0W1o3Mm8oSYo7+PsxL6D7QpwzaRg/uZDR6SrEZ+0wBNXG4S0r2EiPNF9QgG
 lDJvzJSmSclbgqZtFa/ojneRt7YC4wUquns5ty5bFGO8JM4YK8+Bp9Vp1xR82zPxrikN
 MvmrWpHOZkSsL7yFG0DUNho092z5cw0jX9xJF8vR/H3DU6e1JVo8jJsNiXO26nO7vIyi
 oL+MD47+EBE6xslx+Xbmt/l3oadwe21bgJZyO6J5A6TjRRQ2d2HYZ0Dxpy2kb2gCUBNs
 iV8w==
X-Gm-Message-State: AOAM533Ylik9QRBnsP7v8EH9dawdrSdyfwXr7MQCbD2QRk+4TEGiZ9GO
 S+dWOieNPMI5K5CP8eHfgOSM8yVhwBic0Ci/5859xqr8wF4=
X-Google-Smtp-Source: ABdhPJzWmbmt0oFIsXa53uxSWL8e4indcIAREp0Z7wrigu5x85NTkDYYrpYzVJd1RW2QVB0w3cxhfG1V3DVAKuXzdpw=
X-Received: by 2002:a05:6402:714:: with SMTP id
 w20mr13253426edx.62.1630935602712; 
 Mon, 06 Sep 2021 06:40:02 -0700 (PDT)
MIME-Version: 1.0
References: <20210906124637.48eb8af5.olaf@aepfle.de>
In-Reply-To: <20210906124637.48eb8af5.olaf@aepfle.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 6 Sep 2021 15:39:50 +0200
Message-ID: <CAEaD8JPOEeAkrpWZAG-VyaaqXAbX3ca4L1pQeJiEc4wiZ2XWcw@mail.gmail.com>
Subject: Re: submenu fails to see variables
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000040546005cb53c970"
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Mon, 06 Sep 2021 13:40:06 -0000

--00000000000040546005cb53c970
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 6 sept. 2021 =C3=A0 12:49, Olaf Hering <olaf@aepfle.de> a =C3=A9cri=
t :

> For some reason global variables are not seen in a submenu {} section.
> Does anyone happen to know why this behavior is useful?
>
You need to export variable to make it visible in submenu

>
> Pseudocode:
>
> set var=3Dval
> menuentry "me" {
>  set
>  echo "var ${var}"
>  sleep 3
> }
>
> submenu "sm" {
>  set
>  echo "var ${var}"
>  sleep 3
> }
>
> Seen with grub 2.02 and 2.04.
>
>
> Thanks,
> Olaf
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000040546005cb53c970
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 6 sept. 2021 =C3=A0 12:49, Olaf Hering &lt;<a =
href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">For some reason global variables are=
 not seen in a submenu {} section.<br>
Does anyone happen to know why this behavior is useful?<br></blockquote></d=
iv></div><div dir=3D"auto">You need to export variable to make it visible i=
n submenu</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
<br>
Pseudocode:<br>
<br>
set var=3Dval<br>
menuentry &quot;me&quot; {<br>
=C2=A0set<br>
=C2=A0echo &quot;var ${var}&quot;<br>
=C2=A0sleep 3<br>
}<br>
<br>
submenu &quot;sm&quot; {<br>
=C2=A0set<br>
=C2=A0echo &quot;var ${var}&quot;<br>
=C2=A0sleep 3<br>
}<br>
<br>
Seen with grub 2.02 and 2.04.<br>
<br>
<br>
Thanks,<br>
Olaf<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000040546005cb53c970--

