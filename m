Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jF701-0000oW-9x
	for mharc-grub-devel@gnu.org; Thu, 19 Mar 2020 22:03:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38728)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dimitri.ledkov@surgut.co.uk>) id 1jF6zy-0000oO-7C
 for grub-devel@gnu.org; Thu, 19 Mar 2020 22:02:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dimitri.ledkov@surgut.co.uk>) id 1jF6zw-0006bB-Ne
 for grub-devel@gnu.org; Thu, 19 Mar 2020 22:02:58 -0400
Received: from mail-oi1-f179.google.com ([209.85.167.179]:36147)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1jF6zw-0006b1-JM
 for grub-devel@gnu.org; Thu, 19 Mar 2020 22:02:56 -0400
Received: by mail-oi1-f179.google.com with SMTP id k18so4996976oib.3
 for <grub-devel@gnu.org>; Thu, 19 Mar 2020 19:02:56 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=ezLK1gfzAXdX3ERZOXUidEWTWCs6/h48svqEW3xRKkY=;
 b=pJMJ/q27KKQha7F9IccqT2Xyog/8vKcvo9+EBokCIGTFdL6gWF4sABheRhOghgmscN
 GEe1iki4gEexJ7L64up7mbLzQCFqnZLMSGsAG04XIjnLFusWm+E2iROSxy/BZJT4Zi4y
 YgDRZGMqa0dXp63S05T/W7DgciOWwokSeBnt72FRpl7ShQdqM56ArvUtw7EdAUydq+i8
 DVMcbkhPXski8zoZk3XZaj/YaIjSgnvZrYY/uJnRTLGRvGiyTOPW2vwlGS3l7++o3LhE
 NY4HCDnPghWSXtWfvXYag/zWnLQ6ctfX+S367UZ19JAW4qdR/RTUdXqLmUmwFWUlbBop
 Sk1A==
X-Gm-Message-State: ANhLgQ2VwbP31gR6RuDRXxW7SJO9yRVp1Vsj4HVh0u4JD0a7IL9qWLzk
 qDtyit/8ZwK5QSUAlTEZSMMDCVkU5wKHjTpmosfoiA==
X-Google-Smtp-Source: ADFU+vvPmK8inHjw2eO1wUmLVtRfXKzcVwR985F0NJ++fZgVE/lfgAp+mcWKjpS4EVdM4r7tfcw6yCLPp7h1vEvCjrA=
X-Received: by 2002:aca:ddc4:: with SMTP id u187mr4857526oig.129.1584669775657; 
 Thu, 19 Mar 2020 19:02:55 -0700 (PDT)
MIME-Version: 1.0
References: <e79db980-de26-ddba-0807-f0f9d5b0864a@gmail.com>
 <CANBHLUjgZ90OauaNs+uZS8Ck2kC20SSqjiZR1=xU=tLxZOAMZQ@mail.gmail.com>
 <045c36fa-2574-e2af-00c4-5b77ef59363f@gmail.com>
In-Reply-To: <045c36fa-2574-e2af-00c4-5b77ef59363f@gmail.com>
From: Dimitri John Ledkov <xnox@ubuntu.com>
Date: Fri, 20 Mar 2020 02:02:43 +0000
Message-ID: <CANBHLUit5LmbiCq9ymX9BS-9ZvcgcPTuFV2br9pqEeBzGVqAFw@mail.gmail.com>
Subject: Re: are posix-shell-compliant continuation lines valid/supported, or
 not, in /etc/default/grub ?
To: pgnet.dev@gmail.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000010929105a13fafbf"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 209.85.167.179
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
X-List-Received-Date: Fri, 20 Mar 2020 02:02:59 -0000

--00000000000010929105a13fafbf
Content-Type: text/plain; charset="UTF-8"

I am sorry which email are the "quoted" phrases from?

Because that's nothing that I have said. I hope you do understand that it
is intended for all of the Ubuntu installer & upgrade integrations to keep
valid configs compatible. And in general, distros do not intentially break
their users for no reason. I simply stated what are the most typical and
the most tested customisation and integration point for grub configs on
Ubuntu, without making any statements about supportability of the configs
that you have observed getting malformed.

On Fri, 20 Mar 2020, 01:08 PGNet Dev, <pgnet.dev@gmail.com> wrote:

> hi
>
> On 3/19/20 5:57 PM, Dimitri John Ledkov wrote:
>
>
> > What is the bug number there?
>
>
>
>
> https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1868138
>
>
>
> >  In general, we advise to customize via grub.d drop-in files instead of
> modifying etc/default/grub file itself.
>
>
>
> Sure, that's fine as advice.  Fwiw, it's different for different distros.
>
>
>
> Declarations that using posix-compliant continuations is "highly unusual
> abuse of POSIX shell semantics" is a different matter.
>
>
>
> Changing/breaking behavior in managing valid/working grub configs, and
> rationalizing it by "I do not see a need to support it"
>
>  is ... unhelpful.
>
>
>
> Particularly if Grub project/devs say that its usage *is* OK & compliant.
> Which is why I asked _here_; and, iiuc, seems that it *is*.
>
>
>
> Grub's stability, reproducibility and portability are critical.  It all
> works great, particularly when the excellent docs are followed.
>
> Happy to take ongoing conversation to the bug.
>
>
>
>

--00000000000010929105a13fafbf
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I am sorry which email are the &quot;quoted&quot; phrases=
 from?<div dir=3D"auto"><br></div><div dir=3D"auto">Because that&#39;s noth=
ing that I have said. I hope you do understand that it is intended for all =
of the Ubuntu installer &amp; upgrade integrations to keep valid configs co=
mpatible. And in general, distros do not intentially break their users for =
no reason. I simply stated what are the most typical and the most tested cu=
stomisation and integration point for grub configs on Ubuntu, without makin=
g any statements about supportability of the configs that you have observed=
 getting malformed.</div></div><br><div class=3D"gmail_quote"><div dir=3D"l=
tr" class=3D"gmail_attr">On Fri, 20 Mar 2020, 01:08 PGNet Dev, &lt;<a href=
=3D"mailto:pgnet.dev@gmail.com">pgnet.dev@gmail.com</a>&gt; wrote:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">hi<br>
<br>
On 3/19/20 5:57 PM, Dimitri John Ledkov wrote:<br>
<br>
<br>
&gt; What is the bug number there?<br>
<br>
<br>
<br>
<br>
<a href=3D"https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1868138" re=
l=3D"noreferrer noreferrer" target=3D"_blank">https://bugs.launchpad.net/ub=
untu/+source/grub2/+bug/1868138</a><br>
<br>
<br>
<br>
&gt;=C2=A0 In general, we advise to customize via grub.d drop-in files inst=
ead of modifying etc/default/grub file itself.<br>
<br>
<br>
<br>
Sure, that&#39;s fine as advice.=C2=A0 Fwiw, it&#39;s different for differe=
nt distros.<br>
<br>
<br>
<br>
Declarations that using posix-compliant continuations is &quot;highly unusu=
al abuse of POSIX shell semantics&quot; is a different matter.<br>
<br>
<br>
<br>
Changing/breaking behavior in managing valid/working grub configs, and rati=
onalizing it by &quot;I do not see a need to support it&quot;<br>
<br>
=C2=A0is ... unhelpful.<br>
<br>
<br>
<br>
Particularly if Grub project/devs say that its usage *is* OK &amp; complian=
t.=C2=A0 Which is why I asked _here_; and, iiuc, seems that it *is*.<br>
<br>
<br>
<br>
Grub&#39;s stability, reproducibility and portability are critical.=C2=A0 I=
t all works great, particularly when the excellent docs are followed.<br>
<br>
Happy to take ongoing conversation to the bug.<br>
<br>
<br>
<br>
</blockquote></div>

--00000000000010929105a13fafbf--

