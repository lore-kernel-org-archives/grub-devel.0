Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iEt9T-0007yw-It
	for mharc-grub-devel@gnu.org; Mon, 30 Sep 2019 06:43:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44707)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iEt9Q-0007yG-LY
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:43:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iEt9P-0005jl-AN
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:43:32 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534]:33199)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iEt9P-0005iI-1h
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:43:31 -0400
Received: by mail-ed1-x534.google.com with SMTP id c4so8203639edl.0
 for <grub-devel@gnu.org>; Mon, 30 Sep 2019 03:43:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=X5TyxORiGDNnZXk4HCNaELfFPo3RacU8gTi5xuuTr5U=;
 b=GCD6dmb8QzL0YEtRSl5BhLkk4pQf5l3ebr8VpDBoTzRjZE8Zr6xUvJvCHUJxVaOKKj
 Suw2IfjNH31R2GEDJkl6hogCwfOA0S28UF/JW4Tuf+KUi4xl+swifnLP7ZoCvKGMVITR
 /wnfADGiJfi7ZHclSZebAS0bhsFCDTOhcGGZ/lgQIN3+DS3j0r3DaCF3OHH8q1UDgCX3
 8mnACuFwO7udPRMQDOaxMOztlSA9wJ7pciLhh2B+xpNMdHuvVOCN9U5Mi5DthBqBX41W
 IIyXZNuTuET1JtbbR6t+lqqEnDq7IxMILrcUW6CeqVPCnoWY4UJn9gqXtu0hwie3saoI
 Po+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=X5TyxORiGDNnZXk4HCNaELfFPo3RacU8gTi5xuuTr5U=;
 b=s/SNh7FprxNCXxilrIgwjsyqDQYCtV2HV1N8/SEryNtqpSYTPlG3JQDB6hc/9ikB+4
 dPiE2cydL1CNE4yoiNQRscANLNtBjIrew9yVRDlKSrryOFhqLoiEqURtoQO5p7eFbGmk
 2I5ednyyDS2s+XmLguxtDPMP45vRUhutjflltHj1ojw/jg0rOzW3H5aqzHdwloaWjX+i
 gIBWQPu5eNY6adNBjGBB5NYkTMQ80SpZTGoxHAeEVpiQ3Bh3jBSODeOhrQXnvLvUnzSx
 /zQ8/26wzxm4a/vQpiaCJTJmbDvh8Yt3gpAtoYA1B6mQfxwyxsu0MshKDWmDFIgBkgxI
 RQtg==
X-Gm-Message-State: APjAAAWo2tpKBVBYNlEZ3KcI9ueP99cKlYNe7SlveboShHMtdLw/mhqy
 Bh5YXqY/e0mgo2yaJEqlJKgJC9tIuU5xDNYoxhDkUcLOpNo=
X-Google-Smtp-Source: APXvYqzR7XxayMIlVPmvx7OZPplTUSws5JtMxVq7TOAv1m7tRcWDu80RfcMQgkfvHMpvXJDkIXTpR/RihHnHubGWDK8=
X-Received: by 2002:a17:906:3717:: with SMTP id
 d23mr18653228ejc.266.1569840208639; 
 Mon, 30 Sep 2019 03:43:28 -0700 (PDT)
MIME-Version: 1.0
References: <5c1cfcf8b9675625a908c2cd203fccefef274d3f.camel@segfault.party>
 <20190930101602.326gjnxhpvsh7pf6@tomti.i.net-space.pl>
In-Reply-To: <20190930101602.326gjnxhpvsh7pf6@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 30 Sep 2019 13:43:15 +0300
Message-ID: <CAEaD8JOtpHPvM-WVuMeFR9i2FO6nVf5CnXxv4ptn+EKHC7-bOQ@mail.gmail.com>
Subject: Re: Interest in a patch to edit/view EFI Boot* variables
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000fd792e0593c2e721"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::534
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
X-List-Received-Date: Mon, 30 Sep 2019 10:43:34 -0000

--000000000000fd792e0593c2e721
Content-Type: text/plain; charset="UTF-8"

Also we need to add safeguards to never fill more than half of variable
storage, same as Linux. Just to avoid bricking bad firmwares

On Mon, 30 Sep 2019, 13:16 Daniel Kiper, <dkiper@net-space.pl> wrote:

> On Sun, Sep 15, 2019 at 05:14:02PM +0200, Sam van Kampen via Grub-devel
> wrote:
> > Hey all,
> >
> > To solve a problem I faced on my own system I've been working on a
> > patch that adds support for viewing and editing EFI Boot* variables
> > (BootOrder, BootNext, BootXXXX) from GRUB, and was wondering if there
> > was any interest in including the functionality upstream.
> >
> > In its current form, the patch adds a new module (efibootvars.mod),
> > which adds the commands `bootnext`, `bootentries` and `bootorder`.
> >
> > My plan is to send the patch for review once I've finished view and
> > edit functionality for `bootnext` and `bootorder`. `bootentries` can
> > currently only show BootXXXX variables - I might add support for
> > editing them in a subsequent patch, but they are a significantly more
> > complex data structure (EFI_LOAD_OPTION), hence editing is not
> > currently included.
> >
> > Please let me know what you think,
>
> Makes sense for me. So, please post it. Though I would consider
> disabling that functionality if UEFI secure boot is enabled. Please
> take a look at grub-core/commands/efi/shim_lock.c for more details.
>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000fd792e0593c2e721
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Also we need to add safeguards to never fill more than ha=
lf of variable storage, same as Linux. Just to avoid bricking bad firmwares=
</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">=
On Mon, 30 Sep 2019, 13:16 Daniel Kiper, &lt;<a href=3D"mailto:dkiper@net-s=
pace.pl">dkiper@net-space.pl</a>&gt; wrote:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">On Sun, Sep 15, 2019 at 05:14:02PM +0200, Sam van Kampen via Grub-=
devel wrote:<br>
&gt; Hey all,<br>
&gt;<br>
&gt; To solve a problem I faced on my own system I&#39;ve been working on a=
<br>
&gt; patch that adds support for viewing and editing EFI Boot* variables<br=
>
&gt; (BootOrder, BootNext, BootXXXX) from GRUB, and was wondering if there<=
br>
&gt; was any interest in including the functionality upstream.<br>
&gt;<br>
&gt; In its current form, the patch adds a new module (efibootvars.mod),<br=
>
&gt; which adds the commands `bootnext`, `bootentries` and `bootorder`.<br>
&gt;<br>
&gt; My plan is to send the patch for review once I&#39;ve finished view an=
d<br>
&gt; edit functionality for `bootnext` and `bootorder`. `bootentries` can<b=
r>
&gt; currently only show BootXXXX variables - I might add support for<br>
&gt; editing them in a subsequent patch, but they are a significantly more<=
br>
&gt; complex data structure (EFI_LOAD_OPTION), hence editing is not<br>
&gt; currently included.<br>
&gt;<br>
&gt; Please let me know what you think,<br>
<br>
Makes sense for me. So, please post it. Though I would consider<br>
disabling that functionality if UEFI secure boot is enabled. Please<br>
take a look at grub-core/commands/efi/shim_lock.c for more details.<br>
<br>
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000fd792e0593c2e721--

