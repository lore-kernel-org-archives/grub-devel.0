Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hhOtc-0007Yg-TQ
	for mharc-grub-devel@gnu.org; Sat, 29 Jun 2019 21:44:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56845)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <jasonkushmaul@gmail.com>) id 1hhOtZ-0007YR-T4
 for grub-devel@gnu.org; Sat, 29 Jun 2019 21:44:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <jasonkushmaul@gmail.com>) id 1hhOtY-000436-Dy
 for grub-devel@gnu.org; Sat, 29 Jun 2019 21:44:45 -0400
Received: from mail-io1-xd33.google.com ([2607:f8b0:4864:20::d33]:36751)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <jasonkushmaul@gmail.com>)
 id 1hhOtY-000423-8P
 for grub-devel@gnu.org; Sat, 29 Jun 2019 21:44:44 -0400
Received: by mail-io1-xd33.google.com with SMTP id h6so20797249ioh.3
 for <grub-devel@gnu.org>; Sat, 29 Jun 2019 18:44:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=JsW57qJvTsTZnYQY5hVqUknoblITN5X7MqwL6p4fjMo=;
 b=Cbaev0vONa3NGGvcPKuwzQ9PMH3xu/8AwYQpIS5g1ZR17Ux0x5k+mBgM54LpRQvV3F
 1pd0CsaUZ7GZ+pDv61VoxQYoe1ex20QNLKfH6NRQSsRD0iBOVgPvDIZptkn1KotSaThd
 1A0tl38zr0utkAMJmhGXnCdRqEDY7jH2Bh+rlWfsmowYClNlzBnjwFmlwwDjhZltgjfR
 UFrFV06suBXgLl+uu4gyLL6DwUjP/Jdxaa52QpE4Tn3VnLrJblvS8PaQc7KmeXsMic/0
 Td6vo6vmhlgGsbJ35nY9QdACOFD3fiCv5nYTg/vkwMGW2jqPY2qDVRjUZqqby3dQrnQ3
 cOOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=JsW57qJvTsTZnYQY5hVqUknoblITN5X7MqwL6p4fjMo=;
 b=EVsNiAF3w0FieQc71RzMezBbrkMO/H0I5AOSe0wAf5Qkdf8WxyI1ypuhdyYQputELE
 9ZY+jx7ZgGErz+DW221PLuGn1QaZqVak+PYPW8g6ruNaCMmUNKlmvp7fP9InSnpLEC2Q
 y0v0Bafut+yMBLq+vWLGiNqhxeW1q2DNRL0k1wDUR0YEIvogB0IdaUjy29snGBHfcXqQ
 atQNF+8FXc9X0EJW7aAz5wNz+kh1jwSNFsxSbDNNX4ccxZJQTbgbkomXQTJIOiXEuu6K
 Ur0MwshEIi2lZDGCKdZE/Ya6mfGGqHU7cOlCmR/rFcz/W9s9fQRhfo4VO2tREUoeqrxR
 0pzQ==
X-Gm-Message-State: APjAAAVWUXo789EQoA4nHGZbfeQ6Wdq57kMfy/1ELeu2ydsHYpEuDdNi
 LJhhmturOpTut5oXNXa+pbRfBFd4w3pmEyquMwon9g==
X-Google-Smtp-Source: APXvYqy3ILWm9a8b/X3Rutuou+sbvNtwugCoDjVY/LWZSrLrBX9kA7XRYgeddCVrhBz4iU1mqHaPBNC9zaxeTayv5go=
X-Received: by 2002:a5d:85c3:: with SMTP id e3mr16264144ios.265.1561859082463; 
 Sat, 29 Jun 2019 18:44:42 -0700 (PDT)
MIME-Version: 1.0
References: <CAOvZ_VgbHwtLvwJ2EuHAcYabzLZyeMe_wLqhe25F1JcX91qmxw@mail.gmail.com>
In-Reply-To: <CAOvZ_VgbHwtLvwJ2EuHAcYabzLZyeMe_wLqhe25F1JcX91qmxw@mail.gmail.com>
From: Jason Kushmaul <jasonkushmaul@gmail.com>
Date: Sat, 29 Jun 2019 21:44:31 -0400
Message-ID: <CAOvZ_Vhqk3R_iKHSS0_cRShyirUUpZRwWRYe7qzoR6SLBmsLwQ@mail.gmail.com>
Subject: Re: cryptodisk enabled returns to rescue prompt
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000ccd9cb058c80a7ac"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::d33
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
X-List-Received-Date: Sun, 30 Jun 2019 01:44:47 -0000

--000000000000ccd9cb058c80a7ac
Content-Type: text/plain; charset="UTF-8"

I'm sending this in a new thread using `git format-patch`

On Tue, Jun 25, 2019 at 12:48 AM Jason Kushmaul <jasonkushmaul@gmail.com>
wrote:

> Hello,
>
> I'm new to the list.  I've been working on this myself for personal
> reasons.  I think this should be viewed as an accessibility issue, not as a
> convenience.  Those that have motor impairments have a very difficult time
> booting their machines without a reboot, or rescue.
>
> Please see my patch attached which adds documentation, configuration, and
> implementation.  The patch is against master
> (4e7b5bb3be69633ed860cb74b0ef2c84a839523d) but I can change that if you
> like.
> I tested this in a virtualbox.
>
> If a more formal request is needed, I prepared this before finding this
> existing post:
>
> **************************************
> FEATURE
> **************************************
> Add LUKS full disk encryption passphrase retry config and logic, providing
> accessibility to people with motor impairments, Parkinson's, etc.
>
> **************************************
> JUSTIFICATION
> **************************************
> As of master (4e7b5bb3be69633ed860cb74b0ef2c84a839523d), I've found no
> other tickets mentioning this.
>
> When cryptodisk attempts to recover the key, it asks for the passphrase,
> just once.  You are required to reboot, or know how to recover grub
> yourself manually.
>
> Many people enjoy the confidence of encrypting their full disk, including
> /boot. However, for those who may be plagued with motor impairment, shaking
> of hands, twitches in the fingers as they type, one would have severe
> barriers to enjoying that same level of security due to bneing required to
> type a passphrase once, and getting it right without having to reboot again.
>
> I know there is a concern for security.  This configuration would default
> to 1 attempt as it is today, and those who chose, may choose any amount
> they like up to 256.  Defaulting to 1 will maintain exactly the same
> behavior for users upgrading.
>
> **************************************
> STEPS TO REPRODUCE
> **************************************
> Steps:
> * Setup
> * Observation
>
> Setup:
> * Encrypt the full disk using luks so that the /boot is contained in luks
> disk.
> * Use a passphrase 32 characters long with an equal distribution of
> [0-9a-zA-Z] and specials.
> * Boot and wait for passphrase prompt.
>
> Observation:
> Enter the incorrect password and hit enter.  You are not asked to retry,
> or allowed to configure it before install  of grub on the full disk crypto
> setup.  You must then type the full blown steps to ask again, or simply
> CTL-ALT-DEL and wait 45 more seconds...
>
> With the patches, one can configure with a "-t" and a number of retry
> attempts.  They will see the same prompt, see a notification about key
> recovery in progress, and if incorrect, another message stating such, but
> then be prompted again on failure.
>
> **************************************
> SUMMARY
> **************************************
> Those with motor impairments have a barrier preventing them from enjoying
>  LUKS full disk encryption with strong passphrases.  Causing them a need to
> reboot until correct.
>
> This is easy to reproduce, but a little more difficult to realize how
> people with impaired motor function would struggle.
>
> The changes in this patch offer a configurable way to increase the number
> of attempts from 1, to any number <= 256, but maintains the default
> behavior as all users expect, which is just 1 attempt.
>
>
>
>

--000000000000ccd9cb058c80a7ac
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I&#39;m sending this in a new thread using `git format-pat=
ch`<br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail=
_attr">On Tue, Jun 25, 2019 at 12:48 AM Jason Kushmaul &lt;<a href=3D"mailt=
o:jasonkushmaul@gmail.com">jasonkushmaul@gmail.com</a>&gt; wrote:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div>Hel=
lo,</div><div><br></div><div>I&#39;m new to the list.=C2=A0 I&#39;ve been w=
orking on this myself for personal reasons.=C2=A0 I think this should be vi=
ewed as an accessibility issue, not as a convenience.=C2=A0 Those that have=
 motor impairments have a very difficult time booting their machines withou=
t a reboot, or rescue.</div><div><br></div><div>Please see my patch attache=
d which adds documentation, configuration, and implementation.=C2=A0 The pa=
tch is against master (4e7b5bb3be69633ed860cb74b0ef2c84a839523d) but I can =
change that if you like.<br></div><div>I tested this in a virtualbox.<br></=
div><div><br></div><div>If a more formal request is needed, I prepared this=
 before finding this existing post:</div><div><br></div><div>**************=
************************<br>FEATURE<br>************************************=
**<br>Add LUKS full disk encryption passphrase retry config and logic, prov=
iding accessibility to people with motor impairments, Parkinson&#39;s, etc.=
<br><br>**************************************<br>JUSTIFICATION<br>********=
******************************<br>As of master (4e7b5bb3be69633ed860cb74b0e=
f2c84a839523d), I&#39;ve found no other tickets mentioning this.<br><br>Whe=
n cryptodisk attempts to recover the key, it asks for the passphrase, just =
once.=C2=A0 You are required to reboot, or know how to recover grub yoursel=
f manually.<br><br>Many people enjoy the confidence of encrypting their ful=
l disk, including /boot. However, for those who may be plagued with motor i=
mpairment, shaking of hands, twitches in the fingers as they type, one woul=
d have severe barriers to enjoying that same level of security due to bnein=
g required to type a passphrase once, and getting it right without having t=
o reboot again.<br><br>I know there is a concern for security.=C2=A0 This c=
onfiguration would default to 1 attempt as it is today, and those who chose=
, may choose any amount they like up to 256.=C2=A0 Defaulting to 1 will mai=
ntain exactly the same behavior for users upgrading.<br></div><div><br></di=
v><div>**************************************<br>STEPS TO REPRODUCE<br>****=
**********************************<br>Steps:<br>* Setup<br>* Observation<br=
><br>Setup:<br>* Encrypt the full disk using luks so that the /boot is cont=
ained in luks disk.<br>* Use a passphrase 32 characters long with an equal =
distribution of [0-9a-zA-Z] and specials.<br>* Boot and wait for passphrase=
 prompt.<br><br>Observation:<br>Enter the incorrect password and hit enter.=
=C2=A0 You are not asked to retry, or allowed to configure it before instal=
l =C2=A0of grub on the full disk crypto setup.=C2=A0 You must then type the=
 full blown steps to ask again, or simply CTL-ALT-DEL and wait 45 more seco=
nds...<br><br>With the patches, one can configure with a &quot;-t&quot; and=
 a number of retry attempts.=C2=A0 They will see the same prompt, see a not=
ification about key recovery in progress, and if incorrect, another message=
 stating such, but then be prompted again on failure.<br><br>**************=
************************<br>SUMMARY<br>************************************=
**<br>Those with motor impairments have a barrier preventing them from enjo=
ying =C2=A0LUKS full disk encryption with strong passphrases.=C2=A0 Causing=
 them a need to reboot until correct.<br><br>This is easy to reproduce, but=
 a little more difficult to realize how people with impaired motor function=
 would struggle.<br><br>The changes in this patch offer a configurable way =
to increase the number of attempts from 1, to any number &lt;=3D 256, but m=
aintains the default behavior as all users expect, which is just 1 attempt.=
</div><div><br></div><div><br></div><div><br></div></div>
</blockquote></div>

--000000000000ccd9cb058c80a7ac--

