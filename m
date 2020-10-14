Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kShR0-0001IR-M0
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2020 10:07:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58922)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kShQz-0001IH-94
 for grub-devel@gnu.org; Wed, 14 Oct 2020 10:07:17 -0400
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636]:34915)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kShQw-0002U1-Io
 for grub-devel@gnu.org; Wed, 14 Oct 2020 10:07:16 -0400
Received: by mail-ej1-x636.google.com with SMTP id p5so2220994ejj.2
 for <grub-devel@gnu.org>; Wed, 14 Oct 2020 07:07:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=LZQ2QrNG2lA8GnzkdXpOoitJYPbqfASogcZmX7hxZ7g=;
 b=eQ2yFeIOw8Y9gDpC+83M8ubJrFNgBtvsM1efsr4r94z1WNMsJVGHsC9H4RSimLtSYL
 45Hjp6WwniAFP+P/vl1PgVx/JFQ6iCEdnOIbY/Jx3MQgkv/QJoQfOydiPTHtEBFA/0To
 RDCZf28dnsYEBpUZabZ/W2sYvCxb6Yv8ZvTAGN/PyZuPXqrP39jLNqoR4/ZRGL9a/lQH
 w3fevsnnsDor7FoyPUl7hcQboGg+UpqXs16+Zp2fSeTxK3kl2blHTFBaNCyRTE7sdPVu
 JntrYZn8U95WDMHDa1q4BRJTbhImN2xM28o8ImcXZbN2zKctQSYV0SwN7ZkR1LG9bPPR
 EF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=LZQ2QrNG2lA8GnzkdXpOoitJYPbqfASogcZmX7hxZ7g=;
 b=OMBN6tzxMv5q/r2R5AlsV6+hNN3SeKp5/93xjwle+8aqOGhnXH4OjKdy2cVSVTJFk5
 tJMnDjzLCDzXhhB1vUyE6wruEtKL02s5cBF7FjPtE9e0pRLr5fj668NG51AyzY6cGoRx
 m9InVGCxhvHo35MVCTGYr48tzTuZwyPabZiS7UPSi9dMheaZytNClM3x8JfvDOAEZvmR
 VmIGTe0GbP6yNgykJllUWWrJCdhyFeWzNI7bdfQBOjztRJV2rjnVmVY1ZAzkmqJ3MPfb
 EBFOlqK+gIyzp6uUrR8uSDjT3XbKriFJJbfQCr2ZtkPnT81beS+aKJqAMrU3VnuLLqEU
 nx6Q==
X-Gm-Message-State: AOAM531wvEovO7lWEc1wsM/zqu59aAzKY6Rk+nhab2O9ag3Rj441MC6j
 /rprpN/lPCk6v9+bmxyulDIFnua6cNsXc1BDOq+JTLYv
X-Google-Smtp-Source: ABdhPJzaKHoHa6oqB3SZPo+VUUa4ywWigoaiWT9DnerQQeIm+24GQP3YAk5z2+rlvpo3HFPAtLPZSRvZsFHqjmAx3Nk=
X-Received: by 2002:a17:906:8c6:: with SMTP id
 o6mr5441038eje.304.1602684430981; 
 Wed, 14 Oct 2020 07:07:10 -0700 (PDT)
MIME-Version: 1.0
References: <a4360f95-49df-03cd-6878-82ff97244fed@linux.alibaba.com>
In-Reply-To: <a4360f95-49df-03cd-6878-82ff97244fed@linux.alibaba.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 14 Oct 2020 16:06:57 +0200
Message-ID: <CAEaD8JOpwaW=mbV--iE496X9hnR0uqnTFiUCKhFXvuTwBZcnAg@mail.gmail.com>
Subject: Re: Why Lua support was removed
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000003221df05b1a20cd6"
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x636.google.com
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
X-List-Received-Date: Wed, 14 Oct 2020 14:07:17 -0000

--0000000000003221df05b1a20cd6
Content-Type: text/plain; charset="UTF-8"

Lua is not part of official grub. You need to add grub-contrib for it to
work. If you still have problem even with grub-contrib enabled please let
me know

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

--0000000000003221df05b1a20cd6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Lua is not part of official grub. You need to add grub-co=
ntrib for it to work. If you still have problem even with grub-contrib enab=
led please=C2=A0let me know</div><br><div class=3D"gmail_quote"><div dir=3D=
"ltr" class=3D"gmail_attr">On Wed, 14 Oct 2020, 10:34 Tianjia Zhang, &lt;<a=
 href=3D"mailto:tianjia.zhang@linux.alibaba.com">tianjia.zhang@linux.alibab=
a.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi everyone,<b=
r>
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

--0000000000003221df05b1a20cd6--

