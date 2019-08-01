Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1ht6eR-0005hi-VA
	for mharc-grub-devel@gnu.org; Thu, 01 Aug 2019 04:41:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55247)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1ht6eP-0005bZ-ED
 for grub-devel@gnu.org; Thu, 01 Aug 2019 04:41:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1ht6eO-0000cT-IX
 for grub-devel@gnu.org; Thu, 01 Aug 2019 04:41:29 -0400
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e]:43984)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ht6eO-0000c2-CF
 for grub-devel@gnu.org; Thu, 01 Aug 2019 04:41:28 -0400
Received: by mail-ed1-x52e.google.com with SMTP id e3so68384743edr.10
 for <grub-devel@gnu.org>; Thu, 01 Aug 2019 01:41:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=MwBgGRAVeONsTx8ydNTjKQJtvhIJL5C5YBzIycffApo=;
 b=Ig2wCjJyvTejbT3RXuxuPPMsPWU238LwiHiAwtqF2LtWnvR2T6SAQFwZ2covZxZv1J
 dS2iR3topRANe74fNoIs6vdeSjMjpeh4/41pktGcEBZVGkYp8TcTvHhaLtwfQApe0qsD
 RY+2NjS/dWrN6qkG2gBdVQpTarAGZ883lOBBO35ibeUE9h6NDJKk8DuzjWs0xALN9HW/
 1DdORy+GMtT4iRK50XyQPibpMPATxVVEDH2Cupe0IRF5JEeVsajcY9bAR2GCLSGXC7rl
 3T2SChVI8hYt7KDC3mvaapeePW8kpJrobV/bTOtQVMF0EsiPihhbeuwYDpmJJy1i1B/Y
 w/uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=MwBgGRAVeONsTx8ydNTjKQJtvhIJL5C5YBzIycffApo=;
 b=TZRu/bVD5bgMyPVqDMnpabnvPyAApV9PqiCxah7aOORmOINSz5ThxSTPYcKpVMi7VM
 fnyJtZxszbRkawQ0JM5PiYR7zpeYPx02k8hBU/fW6/B06eVZv+AD4IcHZ7npufzkpJeX
 P6Vcc+RdrCgwZaF0CGKyGTvqovIdpsHj260RZ2287IW7m8AnCk+TKM1Saxr93b1qpA7v
 ZF+tnxdUWy4cDIl2NO6htItIopEKqS6f8n+n0yClLjc8be1P3wdZtlV1l0Y4dy8344s6
 8gu1PGbdUCrrKiq6uG6+/TGMTdQjX1R4LMX2cuAHVtxw8QY/NUfCA0N/YF2thTsmgKbZ
 43Yg==
X-Gm-Message-State: APjAAAXygf7yvnBbV2UefMYj5yB+V49Co3w6knIvGLCOfnf1mPAeNtnu
 I3O9vPxCoyojcrpAtBiZwtaAIaMYPw/2c86F2EnVVk1hAAk=
X-Google-Smtp-Source: APXvYqyE+XIoBRxX0WkitqOQd+eQkwtfwJJnBb6vYmOecIrvaMRH5kAZmpYYtktJfaP+hVyRHsK52M3CywrzxXdGvTc=
X-Received: by 2002:a50:8a04:: with SMTP id i4mr111663523edi.301.1564648886566; 
 Thu, 01 Aug 2019 01:41:26 -0700 (PDT)
MIME-Version: 1.0
References: <4097a05e.5117.16c4b315e20.Coremail.zhang_uestc1@163.com>
In-Reply-To: <4097a05e.5117.16c4b315e20.Coremail.zhang_uestc1@163.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 1 Aug 2019 10:41:15 +0200
Message-ID: <CAEaD8JPxKqQdJRcous65BLL2iJdBNhGrp+S4amNq0n2Cs-p4TQ@mail.gmail.com>
Subject: Re: Can the grub2.02 improve the limit of initrd size in 64-bit
 system? (Lennart Sorensen)
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000150285058f0a350a"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::52e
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
X-List-Received-Date: Thu, 01 Aug 2019 08:41:30 -0000

--000000000000150285058f0a350a
Content-Type: text/plain; charset="UTF-8"

On Thu, 1 Aug 2019, 05:20 Zhang, <zhang_uestc1@163.com> wrote:

>
> Yes,I want to an initrd  as big as possible on  the service where ram size
> is large.
>
Why? Please detail your usecase

>
>

--000000000000150285058f0a350a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Thu, 1 Aug 2019, 05:20 Zhang, &lt;<a href=3D"mailto=
:zhang_uestc1@163.com">zhang_uestc1@163.com</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex"><div style=3D"line-height:1.7;color:#000000;font-si=
ze:14px;font-family:Arial"><div><br></div><div>Yes,I want to an initrd=C2=
=A0 as big as possible on=C2=A0 the service where ram size is large.</div><=
div></div></div></blockquote></div></div><div dir=3D"auto">Why? Please deta=
il your usecase</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex"><div style=3D"line-height:1.7;color:#000000;font-size=
:14px;font-family:Arial"><div><br></div></div>
</blockquote></div></div></div>

--000000000000150285058f0a350a--

