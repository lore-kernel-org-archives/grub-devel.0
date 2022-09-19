Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oaQAQ-0006We-1P
	for mharc-grub-devel@gnu.org; Mon, 19 Sep 2022 19:27:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57238)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oaQAK-0006Jn-VZ
 for grub-devel@gnu.org; Mon, 19 Sep 2022 19:27:05 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a]:44810)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oaQAI-0003Fm-9I
 for grub-devel@gnu.org; Mon, 19 Sep 2022 19:27:04 -0400
Received: by mail-ej1-x62a.google.com with SMTP id r18so2152960eja.11
 for <grub-devel@gnu.org>; Mon, 19 Sep 2022 16:27:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date;
 bh=2T1Vuwu0LgMpZPoCbNr8jTR0Fd8odV9zyounJJ7gIOc=;
 b=SPmmDEcN8NHlCTbwULitW90ZiQQTnF1TVXA8KcPGK51H2UBFLA8PMJOTBiZuIGrRwa
 B42ty2KypSDvdRVszUmQ1S65y4lsx/gowMOnapbgo6kEBO1SDWbzsu8Ya69Qo5NxDzX2
 VgpxTsXaRVuruCTEu4dsE+DNewh1FzEIfGYku012eQ6p1W/cDCQ0wnJ4R1TBFs7npttD
 JuZzgxDq9WJiDNM+kPK8P51aLDBVwVxZ2A0wWDCQUhnaRxeAr6CJ9HdjQUmSQVy0HMuI
 DaoN4OmFim+Ojqx3Ey8TWWIqskZaU4pmXmrCyOIr+bZ1R0v6qQcv2ArDOPn2LzVbS0ra
 p92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date;
 bh=2T1Vuwu0LgMpZPoCbNr8jTR0Fd8odV9zyounJJ7gIOc=;
 b=V1I8S7sD/jfxySwKFEJy6Lesi61KEHcPsgjsPk4nRVG1WAPFJirvvxHVEHj0pSR0rI
 94jTv6ovkgawuZKvwmz9EA08pPAZEqh3rmOFv3NKFtuIagrJb9ciP/5MLrOoXZKpmbv4
 pJ80bSIVyRnbJuQN8Gp0ToMc12WeP5L104Es0UtaTGs7SZkl82BbRKQCS5Wd4M5I2/w+
 2ILr+DTvIkmc+ChDlPpM0/Hz80/OHwq2o7ODW1WiiTvtXU9VW3KpcrrW+Jj3l/3pBH1l
 S+xdfYbvkV4Fq/8kmlBNcCO0GS/gNmFNGvxXwQTxbGSOAEFSS2DWImjA8W6DeqIGuVj4
 jNfg==
X-Gm-Message-State: ACrzQf2S163v/Vr6QNpBIkji51e9AZJaZi4xldHyaVqw6El1waEO7KB2
 8WOfaAatDaAYRPsxYi8gVuNY9H8PJuy8ZuTywwXcthuJHTazgQ==
X-Google-Smtp-Source: AMsMyM7xAQbZBGVeowA0rOXk6FzsUGrthHQDieA55DuWVqLqZh9fBZN8OmpxQ9oHb2GNuZkN0I3rqJUTt7JPSh0zRKA=
X-Received: by 2002:a17:907:3fa6:b0:77c:3420:ab42 with SMTP id
 hr38-20020a1709073fa600b0077c3420ab42mr15390116ejc.141.1663630019216; Mon, 19
 Sep 2022 16:26:59 -0700 (PDT)
MIME-Version: 1.0
References: <CAP_WnRwrvACX1TSTvcPcsyOGvwe7J=8O7iMSOV+AkXQtstm71g@mail.gmail.com>
In-Reply-To: <CAP_WnRwrvACX1TSTvcPcsyOGvwe7J=8O7iMSOV+AkXQtstm71g@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 20 Sep 2022 01:26:48 +0200
Message-ID: <CAEaD8JNBVdgS-DMxVgoiYS_H8DHk4q52DeHpAhjWzZDGA3=Ohw@mail.gmail.com>
Subject: Re: error symbol 'grub_disk_native_sectors' not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000554b1b05e9100c88"
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 19 Sep 2022 23:27:05 -0000

--000000000000554b1b05e9100c88
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You run grub-install on wrong drive

Le lun. 19 sept. 2022, 22:05, PetaFLOPS Computing Ltd. <petaflops@gmail.com=
>
a =C3=A9crit :

> Hello,
>
> Please check this MX-Linux forum thread:
>
> http://forum.mxlinux.org/viewtopic.php?p=3D696219
>
> (my post there is #10)
>
> as well as this earlier communication:
>
> https://www.mail-archive.com/grub-devel@gnu.org/msg31333.html
>
> Kind regards,
>
> PanicanWhyasker
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000554b1b05e9100c88
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">You run grub-install on wrong drive</div><br><div class=
=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 19 sept. 202=
2, 22:05, PetaFLOPS Computing Ltd. &lt;<a href=3D"mailto:petaflops@gmail.co=
m">petaflops@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex"><div dir=3D"ltr"><pre><code>Hello,<br><br></code></pre><pre=
><code>Please check this MX-Linux forum thread:<br><br><a href=3D"http://fo=
rum.mxlinux.org/viewtopic.php?p=3D696219" target=3D"_blank" rel=3D"noreferr=
er">http://forum.mxlinux.org/viewtopic.php?p=3D696219</a><br></code></pre><=
pre><code>(my post there is #10)<br></code></pre><pre><code>as well as this=
 earlier communication:<br><br><a href=3D"https://www.mail-archive.com/grub=
-devel@gnu.org/msg31333.html" target=3D"_blank" rel=3D"noreferrer">https://=
www.mail-archive.com/grub-devel@gnu.org/msg31333.html</a><br><br></code></p=
re><pre><code>Kind regards,<br><br></code></pre><pre><code>PanicanWhyasker<=
br></code></pre></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000554b1b05e9100c88--

