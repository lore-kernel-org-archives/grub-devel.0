Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kShWZ-0004Sb-Jk
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2020 10:13:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60548)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kShWY-0004RQ-Lf
 for grub-devel@gnu.org; Wed, 14 Oct 2020 10:13:02 -0400
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532]:35514)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kShWW-0003FJ-KU
 for grub-devel@gnu.org; Wed, 14 Oct 2020 10:13:02 -0400
Received: by mail-ed1-x532.google.com with SMTP id cq12so3310113edb.2
 for <grub-devel@gnu.org>; Wed, 14 Oct 2020 07:13:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=CCb88cHqmr0zaullS0t7VWp7yttfr/9abfINSUiKzu0=;
 b=tsw4rDZKBKsK3shlwHeQ2EIlzRggb/Tl6hnShqY8itXSg1LYFl4s4Uj1/N1loTzbsv
 BAfWF+jJ1CdDddk+glVc6EYEVb3E8Y9I1WYL5DTXnx153iPSSad9tp1pDKcjPSKktTL2
 iU1FoCV7+bGgIvVc80BPKuMUsx0mGQoveS1SNQHmHZgwtsXHcsj5IRM9JUkUJSMTX9J/
 y7gEtRKsK90K0lB+WXVFH4KikxhKIL2vR+MtTOwPFJQ2YgBENJbNxh7EA/4RsuQfmc/P
 XpGBTdvqLeyQruoRVYqr8CSGoiBWdatHrgpOHYjuKokeqZiN21ajyJMBWSesWpUqnWi7
 Y5eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=CCb88cHqmr0zaullS0t7VWp7yttfr/9abfINSUiKzu0=;
 b=Z5heS6WLt58kHH80h1GOTTYT90NYMcncUWr4Dk8L7IabzjbvBI9z2Rh+SiE3I5Yx5L
 gp7VM45hdXv40f0NUgbwUIxIjFSY3I+l3DgALEU7AUKxQI+fAAlw+px1symK7Ak5uyj2
 TuqecvCzOCQcLAHF43qASy5/pDSxdJMrV8zdq4d+/dGssYKrvhbswaCf9WDNY0UROg7i
 UYPMGKfhtrdqMRsT+7I1IDoMRPYs4lUkbA2FIX//VMpo8t3p15lnh1brO5SeXa29Sl2V
 97E39r6zhV1ibXMcClsaCOZDV2yxUzUHGB7RpLhURfUfqdaW/7OKuwexH+WS75rrijvR
 MyRw==
X-Gm-Message-State: AOAM5335qBG5GrIxWu8KF5Zy3OCsd7mVdQh8qMrqke6l8hRFd+EkpM+A
 6IpeKHWBg0KKyoRv8GdbRK64xwsIdFz7hhqfTl+xZ5U/
X-Google-Smtp-Source: ABdhPJzYOdj1vsWiaFa/Ru/AqvetgPFvhD9d83w5tkxAw8YLfQteGp3tNulJ9raLbN7XQ3MIuYDzYqS7oeQ5lsBIwG0=
X-Received: by 2002:a50:e8cc:: with SMTP id l12mr5440532edn.29.1602684778297; 
 Wed, 14 Oct 2020 07:12:58 -0700 (PDT)
MIME-Version: 1.0
References: <a4360f95-49df-03cd-6878-82ff97244fed@linux.alibaba.com>
In-Reply-To: <a4360f95-49df-03cd-6878-82ff97244fed@linux.alibaba.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 14 Oct 2020 16:12:45 +0200
Message-ID: <CAEaD8JOoZ-AyJ-7nLP6WxU2rO9gtT+Em6g-u_bpxfU3aN_=X0A@mail.gmail.com>
Subject: Re: Why Lua support was removed
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, 
 Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Content-Type: multipart/alternative; boundary="000000000000e5bc6b05b1a220a7"
Received-SPF: pass client-ip=2a00:1450:4864:20::532;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x532.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Wed, 14 Oct 2020 14:13:02 -0000

--000000000000e5bc6b05b1a220a7
Content-Type: text/plain; charset="UTF-8"

Here is the repo: https://savannah.nongnu.org/git/?group=grub-extras
As to why is not in main repo:
1) it's a different license
2) it's a large codebase compared to grub itself
3) it's useful only in edge cases

So it was kept in separate repo
If you have any trouble please let me know


On Wed, 14 Oct 2020, 10:34 Tianjia Zhang, <tianjia.zhang@linux.alibaba.com>
wrote:

> Hi everyone,
>
> I want to use lua to do some logic on grub, which needs to be embedded
> in the lua interpreter. I found that grub supports lua as early as 2009,
> and only a few months later, the lua was removed. I checked the
> Changelog and git log, the reason for removal was not found, I want to
> know why the support for lua was removed.
>
> Judging from the current situation, if grub wants to support a scripting
> language, lua is undoubtedly the most suitable and completely feasible.
> Is it acceptable to support lua in grub now? If possible, I will
> consider doing this.
>
> Best regards,
> Tianjia
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000e5bc6b05b1a220a7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Here is the repo:=C2=A0<a href=3D"https://savannah.nongnu=
.org/git/?group=3Dgrub-extras">https://savannah.nongnu.org/git/?group=3Dgru=
b-extras</a><div dir=3D"auto">As to why is not in main repo:</div><div dir=
=3D"auto">1) it&#39;s a different license</div><div dir=3D"auto">2) it&#39;=
s a large codebase compared to grub itself</div><div dir=3D"auto">3) it&#39=
;s useful only in edge cases</div><div dir=3D"auto"><br></div><div dir=3D"a=
uto">So it was kept in separate repo</div><div dir=3D"auto">If you have any=
 trouble please let me know</div><div dir=3D"auto"><br></div></div><br><div=
 class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, 14 Oct=
 2020, 10:34 Tianjia Zhang, &lt;<a href=3D"mailto:tianjia.zhang@linux.aliba=
ba.com">tianjia.zhang@linux.alibaba.com</a>&gt; wrote:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">Hi everyone,<br>
<br>
I want to use lua to do some logic on grub, which needs to be embedded <br>
in the lua interpreter. I found that grub supports lua as early as 2009, <b=
r>
and only a few months later, the lua was removed. I checked the <br>
Changelog and git log, the reason for removal was not found, I want to <br>
know why the support for lua was removed.<br>
<br>
Judging from the current situation, if grub wants to support a scripting <b=
r>
language, lua is undoubtedly the most suitable and completely feasible. <br=
>
Is it acceptable to support lua in grub now? If possible, I will <br>
consider doing this.<br>
<br>
Best regards,<br>
Tianjia<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000e5bc6b05b1a220a7--

