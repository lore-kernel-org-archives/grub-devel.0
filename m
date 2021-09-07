Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mNfpe-0004cP-4q
	for mharc-grub-devel@gnu.org; Tue, 07 Sep 2021 14:28:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56202)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mNfpa-0004bN-Ox
 for grub-devel@gnu.org; Tue, 07 Sep 2021 14:28:27 -0400
Received: from mail-ua1-x932.google.com ([2607:f8b0:4864:20::932]:44814)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mNfpY-0007s4-C4
 for grub-devel@gnu.org; Tue, 07 Sep 2021 14:28:25 -0400
Received: by mail-ua1-x932.google.com with SMTP id e20so2539451uam.11
 for <grub-devel@gnu.org>; Tue, 07 Sep 2021 11:28:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=ZHroNkuPGeAlQa1l3a4Y/TfB1FBzXvkXfMMZZ48ISzQ=;
 b=agtVVRtbHNepYIT1AGS8dOMREUXtISAnoQJiXCrZIAUYA/2Du9Ew0CgPUXapGVB5qN
 HwesH0Gpx+7dlmZOlOsio+QnWoIUDfvhL1j4Qy/ZK5tUEitSe3ypDxzbFupeSAXcIw7X
 D+VUd6/xK4Q5vuNSYNwGfwfTh8Y0khw6to/JKKHKKCx4Xmg0rWs3ZuyGD5lM+W5xFfgY
 6yRtMyP2qJTVFJvGiyTWufgpvtENvI9at2kIT2Kdqg/wv4uE2XsM9CEOqapISUsBcwfc
 KKws6IMWnvC7CJZYoQNe2o51WyLb2NMhzPfRQFgq34QnskYlFBnRH0uQnny/DDlEqtgD
 Zcng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=ZHroNkuPGeAlQa1l3a4Y/TfB1FBzXvkXfMMZZ48ISzQ=;
 b=FH+NBaRPAvGdNTlYDM7fWPyCZiBPpbQLPBWtQ1w7BWKrAgbUgYOosELzlfYj0O4oE8
 iOeukR+PJT5aONJcM+wV+imyRaDmctq1My0BSPXJUegejJkE2oO15LiE8TeLX7FFLdQJ
 JPF+Yygtei6e3XRkGOeAKF3U+0qxQq65JVBet6Fejt88M+P/myNE7hbgGhNcjBfaopsg
 hNP49yuSiR/wIN0FdWFtvmCFBqbQzaHp/4yMu3Uk/eQVvqDGwLbJqpqcjhJfATRCkEfw
 N4pzBq5JaL7MmCwcuMko9C4ch5hPedCjxQMHtlaw3AYKUkBHuy4S9rMxnznbiKFYouqT
 sz3w==
X-Gm-Message-State: AOAM532LnhlsqqtwKiINIZGraqHRlhw6NHBXgvZ8X0vYOoDaVf+ppn8/
 t+xmoWh836iX87/bLlyCz90tXs5KQ/4XsWy3xfM=
X-Google-Smtp-Source: ABdhPJynVzcXSk+vJoJuB4CH5XdwR4ohWKE6Cbh5ukyrIUkSDmGiA5NAWatblAdYfS9fN5i5FPx6D+cr8GjxqQbvGys=
X-Received: by 2002:ab0:496b:: with SMTP id a40mr10030966uad.33.1631039302357; 
 Tue, 07 Sep 2021 11:28:22 -0700 (PDT)
MIME-Version: 1.0
References: <20210902165035.1986540-1-e.velu@criteo.com>
 <20210903020920.GA10996@mazu>
 <430b82c2-cda3-07ad-4050-f6f5456027ef@criteo.com>
 <CAL2JzuzbSSW6dkrRx1EF0-ZofCpBdrV9XZiRth-_8b3u2xff7Q@mail.gmail.com>
 <20210907180138.fk545wdojmzhpppk@tomti.i.net-space.pl>
In-Reply-To: <20210907180138.fk545wdojmzhpppk@tomti.i.net-space.pl>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Tue, 7 Sep 2021 20:28:10 +0200
Message-ID: <CAL2JzuzQe3j6TxKn6JctiJhSJtkUF-rMOKB3EcpiMr_6ccM1UA@mail.gmail.com>
Subject: Re: [PATCH v2] kern/efi: Adding efi-watchdog command
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Michael Chang <mchang@suse.com>, alexander.burmashev@oracle.com, 
 phcoder@gmail.com, Arthur Mesh <amesh@juniper.net>
Content-Type: multipart/alternative; boundary="0000000000003b567405cb6bee41"
Received-SPF: pass client-ip=2607:f8b0:4864:20::932;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-ua1-x932.google.com
X-Spam_score_int: 1
X-Spam_score: 0.1
X-Spam_bar: /
X-Spam_report: (0.1 / 5.0 requ) BAYES_20=-0.001, DKIM_SIGNED=0.1,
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
X-List-Received-Date: Tue, 07 Sep 2021 18:28:27 -0000

--0000000000003b567405cb6bee41
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks !

Le mar. 7 sept. 2021 =C3=A0 20:01, Daniel Kiper <dkiper@net-space.pl> a =C3=
=A9crit :

> On Tue, Sep 07, 2021 at 01:20:05PM +0200, Erwan Velu wrote:
> > Daniel, anything more about this V2 before I prepare the V3 ?
>
> I will be looking at it this week.
>
> Daniel
>

--0000000000003b567405cb6bee41
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thanks !</div></div><br><div class=3D"gmail_quote"><d=
iv dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0mar. 7 sept. 2021 =C3=A0=C2=A02=
0:01, Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-sp=
ace.pl</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex">On Tue, Sep 07, 2021 at 01:20:05PM +0200, Erwan Velu wro=
te:<br>
&gt; Daniel, anything more about this V2 before I prepare the V3 ?<br>
<br>
I will be looking at it this week.<br>
<br>
Daniel<br>
</blockquote></div>

--0000000000003b567405cb6bee41--

