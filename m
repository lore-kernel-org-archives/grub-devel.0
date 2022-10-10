Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ohxGX-0008C3-4U
	for mharc-grub-devel@gnu.org; Mon, 10 Oct 2022 14:12:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54910)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1ohxGU-00088J-GL
 for grub-devel@gnu.org; Mon, 10 Oct 2022 14:12:35 -0400
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030]:41517)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1ohxGP-0007Jx-H0
 for grub-devel@gnu.org; Mon, 10 Oct 2022 14:12:31 -0400
Received: by mail-pj1-x1030.google.com with SMTP id
 q10-20020a17090a304a00b0020b1d5f6975so9906871pjl.0
 for <grub-devel@gnu.org>; Mon, 10 Oct 2022 11:12:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=ZlGII4laYp8E++s7zmlQ5XKn58gKN7TimskJkScHQw8=;
 b=OKGMkQb1j5CW6Pskph1oBFZ9ZCYAlmvrEY7CnfQPHZIoSpt25DCKWHvPRVxtM/Ob8J
 mR39/M8EavuwJkL0Jo1kTInyzbFK0xfJKWCcvQ6TLEKi8qRxrGSJbNMHpBszB1IkndUE
 CHXz2AVdbSqyQc/DQdqnAQu956tEf6/AJ3zmWw8ZwHhz8SRQ3J40gvCQauaYaZUhWyZj
 ZI5sA15ceazDz3HWfM+XKW6jfGSERH2oFEFwiCdKdnD0/GVffjMONcX+jgrF78AMwSgF
 390Iag49QQtKQnv41pCLIYtV4QInzG7sjT9+g0nPLAFccXwKSer7Y1rOMwaEbW4lRozZ
 GXLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ZlGII4laYp8E++s7zmlQ5XKn58gKN7TimskJkScHQw8=;
 b=Go8okg/V6KMqm/mp2X8VfNwlrTBTo/Qex80MbeksIp1H5ZAo/PjxCpLiouYpG2zoQa
 nuAnxrDAfhhwa6j62eakfcFgkGIgPm6j73n/jHkZaA/Vl/hjIC+RsEDTus/TEZfNSOB1
 7x9iamfYqnXCbzayeTuFfflH0WCaVGc1ZmPy3F7/QxfZsmeglMEteg8JmBXeHMDp2B2J
 rA7qpdCtEbOOn2a3yW2HsgXrAkXQkvzyYU0jHmsjy0B9E1jPyQtKQT5siuGL8q3bhn2G
 vD6WYdrZ2zTRhEJ1rHBwpqTk3Pv/MHJ/bdDIGX6mbbeAyjAxF6BRrz3320HbyzIcWHm1
 w3Xg==
X-Gm-Message-State: ACrzQf2SDbPS0HnO7nJRoYr6SjyaXshoqAv5tliFmd7QukjF+iRLribe
 tkQT5N/6HAIcjSZgEokPSORmjaDcF7p1bSzTmtU3Lg==
X-Google-Smtp-Source: AMsMyM7xKh7uWDVYdSHif7jdXZ8zL+foiIK6QW9xQgK5bDJ5kYRupvqzOKSjg/2FTE1NcvpFIAUHmJ9vVTbXAyuLmkQ=
X-Received: by 2002:a17:902:7081:b0:178:6154:9d79 with SMTP id
 z1-20020a170902708100b0017861549d79mr20649302plk.79.1665425547102; Mon, 10
 Oct 2022 11:12:27 -0700 (PDT)
MIME-Version: 1.0
References: <20221007085030.341045-1-atishp@rivosinc.com>
 <20221010145324.zxuoasdiojx3qx6m@tomti.i.net-space.pl>
In-Reply-To: <20221010145324.zxuoasdiojx3qx6m@tomti.i.net-space.pl>
From: Atish Kumar Patra <atishp@rivosinc.com>
Date: Mon, 10 Oct 2022 11:12:16 -0700
Message-ID: <CAHBxVyGWQU=QzGjsaQhbRG4hyxrGTkUK4MXVkH-O-0sz67C6Mw@mail.gmail.com>
Subject: Re: [v5 PATCH 0/3] Unify ARM64 & RISC-V Linux Loader
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Ard Biesheuvel <ardb@kernel.org>, 
 Daniel Kiper <daniel.kiper@oracle.com>, Fu Wei <tekkamanninja@gmail.com>, 
 Leif Lindholm <quic_llindhol@quicinc.com>, Nikita Ermakov <arei@altlinux.org>, 
 Atish Patra <atishp@atishpatra.org>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
 Julian Andres Klode <julian.klode@canonical.com>,
 Andreas Schwab <schwab@linux-m68k.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: multipart/alternative; boundary="00000000000022b3f005eab21a23"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=atishp@rivosinc.com; helo=mail-pj1-x1030.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 10 Oct 2022 18:12:35 -0000

--00000000000022b3f005eab21a23
Content-Type: text/plain; charset="UTF-8"

On Mon, Oct 10, 2022 at 7:54 AM Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Oct 07, 2022 at 01:50:27AM -0700, Atish Patra wrote:
> > This series unifies the linux loader for ARM64 & RISC-V. The linux loader
> > for ARM64 is pretty much arch independent. Thus, this series just moves
> > it to the common directory and update the make files.
> >
> > This series is rebased on top of Ard's LoadFile2 series[1].
> >
> > The unification effort was a little mess and I was to blame :(.
> > I started the effort but couldn't follow up after. Nikita picked it up
> > and rebased all the patches along with LoadFile2.
> >
> > However, Nikita did not follow up after v3 as well. Ard revised his
> > LoadFile2 series few weeks back. As the ocotober deadline for next grub
> > release is closing, I decided to rebase the patches so that RISC-V
> support
> > can be officially part of the release. Sorry for the mess/confusion.
>
> No worries, I know how it works. Thank you for rebase.
>
> Ard, Atish, your patch series seem to conflict. I think I would review
> and take Atish first. Then Ard would need to rebase. Any objections?
>
>
I have rebased this series on top of Ard's series already. So I think it
would be easier if Ard's series
is merged first. As this series has minimal changes, it won't take much
time to rebase once again
if required.



> Daniel
>

--00000000000022b3f005eab21a23
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Mon, Oct 10, 2022 at 7:54 AM Danie=
l Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&=
gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0=
px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Fr=
i, Oct 07, 2022 at 01:50:27AM -0700, Atish Patra wrote:<br>
&gt; This series unifies the linux loader for ARM64 &amp; RISC-V. The linux=
 loader<br>
&gt; for ARM64 is pretty much arch independent. Thus, this series just move=
s<br>
&gt; it to the common directory and update the make files.<br>
&gt;<br>
&gt; This series is rebased on top of Ard&#39;s LoadFile2 series[1].<br>
&gt;<br>
&gt; The unification effort was a little mess and I was to blame :(.<br>
&gt; I started the effort but couldn&#39;t follow up after. Nikita picked i=
t up<br>
&gt; and rebased all the patches along with LoadFile2.<br>
&gt;<br>
&gt; However, Nikita did not follow up after v3 as well. Ard revised his<br=
>
&gt; LoadFile2 series few weeks back. As the ocotober deadline for next gru=
b<br>
&gt; release is closing, I decided to rebase the patches so that RISC-V sup=
port<br>
&gt; can be officially part of the release. Sorry for the mess/confusion.<b=
r>
<br>
No worries, I know how it works. Thank you for rebase.<br>
<br>
Ard, Atish, your patch series seem to conflict. I think I would review<br>
and take Atish first. Then Ard would need to rebase. Any objections?<br>
<br></blockquote><div><br></div><div>I have rebased this series on top of A=
rd&#39;s series already. So I think it would be easier if Ard&#39;s series=
=C2=A0</div><div>is merged first. As this series has minimal changes, it wo=
n&#39;t take much time to rebase once again</div><div>if required.</div><di=
v><br></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex">
Daniel<br>
</blockquote></div></div>

--00000000000022b3f005eab21a23--

