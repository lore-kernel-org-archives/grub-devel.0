Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npHa8-00046G-SE
	for mharc-grub-devel@gnu.org; Thu, 12 May 2022 18:46:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44782)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npHa6-00045c-GS
 for grub-devel@gnu.org; Thu, 12 May 2022 18:46:50 -0400
Received: from mail-vs1-xe2c.google.com ([2607:f8b0:4864:20::e2c]:37622)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npHa4-00057l-Mt
 for grub-devel@gnu.org; Thu, 12 May 2022 18:46:50 -0400
Received: by mail-vs1-xe2c.google.com with SMTP id t85so6699191vst.4
 for <grub-devel@gnu.org>; Thu, 12 May 2022 15:46:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=y6TNmxN4Dgm6vi5K9UrnsRF7LTdxHE3XC9XKWKDzyI4=;
 b=0paskPzSgOhJ/VZFdc72F3DQNYGwAP+JeOg2N4IaAVU6R3Fq6w9R0i2HrtE7luRQu0
 sM+6/PGO+LBdrIn0omuLCQJrHOn4ptpOkq03GLuV8o/8dgaACE+UbnNf1O25sEiWYxO2
 WMihO4Eak634c1+ZzHc5yjL8SBm8MMP+WPMQ8/YjkpYLco0g4bb3OjHqlZn0gYB7ZMOX
 w89iGnCOCl45UpCDsdz6EXD9QXTivIcxrCMgYCROoYk+RgOurTM6qRvALxMC1D9yFR+S
 bs1zuddfFA2yn/75P6pNOI+o6uS6QqeT9u+sDnuMtgidFgKNNoCE07wLdh+0yILzTJIy
 pyKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=y6TNmxN4Dgm6vi5K9UrnsRF7LTdxHE3XC9XKWKDzyI4=;
 b=dPdqE6L/zIC1Y28Nmixc+EIvIAgqFd7cEv4Yh63bTf5H9lkr3YduKl1ObD3+ZKHWd4
 fgADO/HNANuvEZmbzTD/CR50MWwjmdSn44+8lFrfJKsog/g6YpeBPlfjBK6S4GaYO8jU
 Jac5DmVmUvW+ZdBqhK6WzQq7pZt8IaZW2/UMQ31evzwVuPsKiLmh/nD7rx0p9BZyONFr
 5wZn545rZPrNnCEEhg8f7YB/mSUlLMHx9IYm/vnzX6NGrN06KPY4ae5OdNNQrkAQ/dxa
 ATgVz8GN5OSawMewqvuYt0ECwX5u9ov7ntTcRyBgPycHnbwKpiBEnrhdn9RJS2Koz5el
 JiwA==
X-Gm-Message-State: AOAM532tUVGy901lPfIPHg8LvGiptCw+CAtDWZoCQsB5mEeRVS8ewDC0
 +TUxdrpPWsa51k4zYHFpeQu0rw==
X-Google-Smtp-Source: ABdhPJykEC4f3ZdWA8ni1+RRaEK1gx+Xl+mLyrQKjN9R1e5VP/EH4hbVmjwtkrKtR6NAlb66Tk+7cA==
X-Received: by 2002:a67:2ec4:0:b0:32c:c442:a309 with SMTP id
 u187-20020a672ec4000000b0032cc442a309mr1076804vsu.32.1652395607537; 
 Thu, 12 May 2022 15:46:47 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 i2-20020a9f3042000000b0036273c68563sm153144uab.3.2022.05.12.15.46.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 12 May 2022 15:46:47 -0700 (PDT)
Date: Thu, 12 May 2022 17:46:35 -0500
From: Glenn Washburn <development@efficientek.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Gerd Hoffmann
 <kraxel@redhat.com>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 2/2] docs: Add documentation for the efitextmode command
Message-ID: <20220512174635.3ab7aa61@crass-HP-ZBook-15-G2>
In-Reply-To: <5ce3eb2f-951c-67c5-093d-08371851427f@molgen.mpg.de>
References: <cover.1652324591.git.development@efficientek.com>
 <3f2a99621316eeb84272a97b7c2bd3f16fbc56ff.1652324591.git.development@efficientek.com>
 <5ce3eb2f-951c-67c5-093d-08371851427f@molgen.mpg.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2c;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 12 May 2022 22:46:50 -0000

On Thu, 12 May 2022 08:08:32 +0200
Paul Menzel <pmenzel@molgen.mpg.de> wrote:

> Dear Glenn,
>=20
>=20
> Thank you for the patch. Two small nits.
>=20
> Am 12.05.22 um 05:07 schrieb Glenn Washburn:
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
>=20
> *Add documentation for =E2=80=A6* could be abbreviated to *Document =E2=
=80=A6* in the=20
> git commit message summary.
>=20
> > ---
> >   docs/grub.texi | 23 +++++++++++++++++++++++
> >   1 file changed, 23 insertions(+)
> >=20
> > diff --git a/docs/grub.texi b/docs/grub.texi
> > index 3b5522b0a..50ef28edd 100644
> > --- a/docs/grub.texi
> > +++ b/docs/grub.texi
> > @@ -4202,6 +4202,7 @@ you forget a command, you can run the command @co=
mmand{help}
> >  * distrust::                    Remove a pubkey from trusted keys
> >  * drivemap::                    Map a drive to another
> >  * echo::                        Display a line of text
> > +* efitextmode::                 Set/Get text output mode resolution
> >  * eval::                        Evaluate agruments as GRUB commands
> >  * export::                      Export an environment variable
> >  * false::                       Do nothing, unsuccessfully
> > @@ -4638,6 +4639,28 @@ character will print that character.
> >   @end deffn
> >  =20
> >  =20
> > +@node efitextmode
> > +@subsection efitextmode
> > +
> > +@deffn Command efitextmode [min | max | mode_num]
> > +When used with no arguments displays all available text output modes. =
The
> > +set mode determines the columns and rows of the text display when in
> > +text mode. An asterisk, @samp{*}, will be at the end of the line of the
> > +currently set mode.
> > +
> > +Otherwise the command only takes a single parameter, which can be
> > +@samp{min}, @samp{max}, or a mode number given by the listing when run
> > +with no arguments. These arguments set the mode to the minimum, maximu=
m,
> > +and particular mode respectively.
> > +
> > +By default GRUB will start in whatever mode the EFI firmware defaults =
to.
> > +There are firmwares known to setup the default mode such that output
>=20
> The verb *set up* is spelled with a space.
>=20
> > +behaves strangely. Setting the mode can fix this.
>=20
> Should your device be mentioned in the documentation, and one of the=20
> strangeness be described?

I deliberately was vague here because I don't think the specifics
matter. The point I wanted to get across is that if your text mode
EFI console is behaving strangely (define it how ever you want), that a
mode switch may fix things. This is not to presume that other
strangeness can't be fixed by doing a mode switch. Perhaps I could add
after "strangely", ", for example your cursor in the grub shell never
reaches the bottom of the screen or when typing input characters from
previous command output are overwritten". I don't think my device need
be mentioned.

Glenn

> > +
> > +Note: This command is only available on EFI platforms.
> > +@end deffn
> > +
> > +
> >   @node eval
> >   @subsection eval
>=20
>=20
> Kind regards,
>=20
> Paul

