Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mVTBL-0004qI-7M
	for mharc-grub-devel@gnu.org; Wed, 29 Sep 2021 02:35:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mVTBK-0004q7-AY
 for grub-devel@gnu.org; Wed, 29 Sep 2021 02:35:06 -0400
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c]:41752)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mVTBI-0002R5-Hl
 for grub-devel@gnu.org; Wed, 29 Sep 2021 02:35:05 -0400
Received: by mail-ed1-x52c.google.com with SMTP id s17so4448630edd.8
 for <grub-devel@gnu.org>; Tue, 28 Sep 2021 23:35:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=PD7gw3S1VBlLfrd85hGJihY8DgKtPUpZ+46EedWimk8=;
 b=qEgvq1eoHS1dcDF+SN632esmoKp+K6x5om0FYb7G6sEp7JJxoMWExYgvKgpOM9pM2I
 HoCi8rdzmrCsfS3gjqQo44dL5BS1UEvtHUtvwtbgGZI6O8Z0NwaiRoiP0Hrf47ioP5kG
 krMW90J1Jy9aTdOSgpF6j9kju22fBNk/bcvYJKSvoWTrjUvtcOD3WYAQQWGAATp6ZBap
 9kXblXgk5GoyT7msrnAhRqIZwnb9d/CWjBR8bck2Si2ZIPGWSpD9d9i+qDRlk9GiEC3L
 kwGffn7t10g8J9e8s1MPHHxhGxVebUbzoYVVkAlGtYTrnsJt2csFmDTF2zKUq/tnXdua
 bhHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=PD7gw3S1VBlLfrd85hGJihY8DgKtPUpZ+46EedWimk8=;
 b=GZ17xgVrki+kGJ9PBXR+dDU0ZtsZR5c6eLX1X0vLQiAr5Jo/KZaz6aGx6uLrneN6CV
 qVMAY25sN1wp0DP8crKKExp9y0IRRqt1B93oeRp4aBJv2ieK78r+903FpThI2Swg+lEt
 EH/nqpFjq1r3wRZqzM8A9joDhkFa4msJo3dD6gU7TMt0m3HgtbtKcsoKtVrLfrpw6Y6Z
 T/uct+W0hvR7XLnQuUEU5p5JYWQisQcVqs6wfnSyx676Rt6ihL7Wz7DN4qQrCA268uAw
 y5ia2SGxHtuvqY1YjVAMHBUW3Z3JZ+cRMB1MtuND+gecI2n3K9ube2X3WCFBLuXeymND
 4Zdg==
X-Gm-Message-State: AOAM533/56isddvQr+DlJz1xvxEOxe5QJHUXeFKrQ9vO1fuM0i0vMm4L
 RtLrtJRcgSMqeRoK5SalYYApkFXStHk077G3ePde7zE3
X-Google-Smtp-Source: ABdhPJwnDOWlt3FF7rWjSyrw0HhZQAq5n6xi69Y4FwUlgv0UGCGKA0NL+pFmcT2NuEDJdYeUzd9/a6N8rVU/A23mvfs=
X-Received: by 2002:a17:906:4ccf:: with SMTP id
 q15mr11793095ejt.9.1632897302105; 
 Tue, 28 Sep 2021 23:35:02 -0700 (PDT)
MIME-Version: 1.0
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
In-Reply-To: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 29 Sep 2021 08:34:50 +0200
Message-ID: <CAEaD8JMqOKwh4WByCjcxe-G65_V_t=ohaJ6FFGy2LeCpZ+SfGg@mail.gmail.com>
Subject: Re: About the code style requirement
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000a5929505cd1c8796"
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52c.google.com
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
X-List-Received-Date: Wed, 29 Sep 2021 06:35:06 -0000

--000000000000a5929505cd1c8796
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 29 sept. 2021, 07:42, Qu Wenruo via Grub-devel <grub-devel@gnu.org>
a =C3=A9crit :

> Hi,
>
> I'm recently considering to cross-port btrfs-progs/U-boot btrfs code to
> GRUB, so that we can have more unified code base, with more features
> (and of-course bug fixes)
>
Did you check the license compatibility first? GRUB is GPLv3+ project and
we can't accept code that is GPLv2-only. What license is the code that you
want to use?

>
> But the first blockage I'm hitting is the code style.
>
> It looks like GRUB is using its own code style which is not found in
> kernel/btrfs-progs/U-boot.
>
> But I didn't find where the code style doc is, so is it a hard
> requirement to follow the existing style even we're cross-porting most
> code unmodified from other projects?
>
> Thanks,
> Qu
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000a5929505cd1c8796
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 29 sept. 2021, 07:42, Qu Wenruo via Grub-devel=
 &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
I&#39;m recently considering to cross-port btrfs-progs/U-boot btrfs code to=
 <br>
GRUB, so that we can have more unified code base, with more features <br>
(and of-course bug fixes)<br></blockquote></div></div><div dir=3D"auto">Did=
 you check the license compatibility first? GRUB is GPLv3+ project and we c=
an&#39;t accept code that is GPLv2-only. What license is the code that you =
want to use?</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">
<br>
But the first blockage I&#39;m hitting is the code style.<br>
<br>
It looks like GRUB is using its own code style which is not found in <br>
kernel/btrfs-progs/U-boot.<br>
<br>
But I didn&#39;t find where the code style doc is, so is it a hard <br>
requirement to follow the existing style even we&#39;re cross-porting most =
<br>
code unmodified from other projects?<br>
<br>
Thanks,<br>
Qu<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000a5929505cd1c8796--

