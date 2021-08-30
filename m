Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mKfaN-00017H-H2
	for mharc-grub-devel@gnu.org; Mon, 30 Aug 2021 07:36:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42344)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mKfaL-000178-NI
 for grub-devel@gnu.org; Mon, 30 Aug 2021 07:36:17 -0400
Received: from mail-vk1-xa2b.google.com ([2607:f8b0:4864:20::a2b]:40660)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mKfaK-0006Qs-Be
 for grub-devel@gnu.org; Mon, 30 Aug 2021 07:36:17 -0400
Received: by mail-vk1-xa2b.google.com with SMTP id 3so1120243vkg.7
 for <grub-devel@gnu.org>; Mon, 30 Aug 2021 04:36:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=Iz3fgHTWQ1U4ebgw4FbHRx2nl6gxMEK7VMsFyDgpZbQ=;
 b=i65mUtxVwhY5LbZFbTGMCqUCzSRXTEsSKXEKvhXDsoI/HJMg2yj/TIhRi3XL3M3P4X
 nRCbw0TLsDYw6/lHOHGIKOP8kM/V+GhRypMI9xs48ZxfNKwEKnYBCEI1Lj48J4SiLCu6
 60YnSKKziGjxK91P/4/k8AWyb2jY2N745FT32N2ExvEOE6OgoeSBYiQsKXCSaeKbC9Go
 bEgCmoqvz+Q19warTmgoicCdS9pODg+83a1LX74lpEz8OdJNGude9C2f/rC3GoaZEysI
 vnZezbXEm9kfMs4NMVaUWh23Q1PwzOwEvzYqE5abYqg9NAVwRHCNo+jzZjg+CWocxLzF
 16TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=Iz3fgHTWQ1U4ebgw4FbHRx2nl6gxMEK7VMsFyDgpZbQ=;
 b=GGL8GYJf++61DJtHQ/sFFepudNjmc0xoyULzoLF/eiWBezsJNpWYo1Caz13WS6jBbo
 fA+UM6FEqT9aT0AztcArbV00CUvq0kB4qqmNY57Osrh9R7QY538gKrY3qMPS484G5U/I
 14xsCfDjACMIvMe6ySd9SYo7dROmiraWmIx3em4PFgQY7+6xRs4Yc0kZ+r4RazNG/1oI
 6manANIbjglt5ULBejvf9IMQKdTe2wrK1srRCGGN7cIA8nBzgCDXZWQNfaBsCcpqFgQd
 3yCoGHysPqDQ+q7RmlLaQ4AGjNxBzIlHJQ+AD/SUtUUwHtTsNuQLwgAJYAKQVDku6C0j
 eH+g==
X-Gm-Message-State: AOAM533o/rQst7rvAKVZjbcXj+yk7ImEmKzD2y60K9RV1cK6Z6ouz3te
 +cl8LQvZGL+LjFCVnKLD1D7ONR6QxWk8h6ZSR0c=
X-Google-Smtp-Source: ABdhPJyd3SzdZx6sCgIiGT0t4ZRI8PlQPC2YCiUQsq0JVvi4ebtC6vHkdb8qY0hKgnkYB3u35HVCDTzubjSRbhxwUrk=
X-Received: by 2002:a1f:9e11:: with SMTP id h17mr13045450vke.16.1630323375270; 
 Mon, 30 Aug 2021 04:36:15 -0700 (PDT)
MIME-Version: 1.0
References: <CAL2Jzuz5UBn5CN3F+wBQ6p1LnooY_VUYC-xgULe+4KkNpmt12w@mail.gmail.com>
 <CAL2Jzuxp30E3ireXhVsYqehnx_5mR4J-tqYSwiX11RmebE10tg@mail.gmail.com>
 <6276585f-4731-73ed-8487-ad7dd327e16a@molgen.mpg.de>
In-Reply-To: <6276585f-4731-73ed-8487-ad7dd327e16a@molgen.mpg.de>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Mon, 30 Aug 2021 13:36:03 +0200
Message-ID: <CAL2JzuyNbeWfFC_ApdSKK5fY44G_tbg77Wt6VekcnX-SCiXTXw@mail.gmail.com>
Subject: Re: Resurrecting the UEFI Watchdog
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: dkiper@net-space.pl, daniel.kiper@oracle.com, 
 alexander.burmashev@oracle.com, phcoder@gmail.com, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000a6f11805cac53dc5"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2b;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-vk1-xa2b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 30 Aug 2021 11:36:17 -0000

--000000000000a6f11805cac53dc5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'll do it, thx !

Le lun. 30 ao=C3=BBt 2021 =C3=A0 12:02, Paul Menzel <pmenzel@molgen.mpg.de>=
 a =C3=A9crit :

> Dear Erwan,
>
>
> Am 30.08.21 um 11:14 schrieb Erwan Velu:
> > As per Paul Menzel email, I'm adding the 4 maintainers in CC of this
> > original email.
>
> I am sorry for the misunderstanding. *it* referred to the patch.
>
> > I can offer to refresh & resent this patch to the mailing list if this
> > helps its adoption.
>
> Yes, that is what I meant and would be preferred.
>
>
> Kind regards,
>
> Paul
>

--000000000000a6f11805cac53dc5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I&#39;ll do it, thx !<br></div><br><div class=3D"gmail_quo=
te"><div dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0lun. 30 ao=C3=BBt 2021 =
=C3=A0=C2=A012:02, Paul Menzel &lt;<a href=3D"mailto:pmenzel@molgen.mpg.de"=
>pmenzel@molgen.mpg.de</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid =
rgb(204,204,204);padding-left:1ex">Dear Erwan,<br>
<br>
<br>
Am 30.08.21 um 11:14 schrieb Erwan Velu:<br>
&gt; As per Paul Menzel email, I&#39;m adding the 4 maintainers in CC of th=
is<br>
&gt; original email.<br>
<br>
I am sorry for the misunderstanding. *it* referred to the patch.<br>
<br>
&gt; I can offer to refresh &amp; resent this patch to the mailing list if =
this<br>
&gt; helps its adoption.<br>
<br>
Yes, that is what I meant and would be preferred.<br>
<br>
<br>
Kind regards,<br>
<br>
Paul<br>
</blockquote></div>

--000000000000a6f11805cac53dc5--

