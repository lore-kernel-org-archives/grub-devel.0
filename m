Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qPWg4-0004gt-Ah
	for mharc-grub-devel@gnu.org; Fri, 28 Jul 2023 19:15:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1qPWg1-0004gQ-Ig
 for grub-devel@gnu.org; Fri, 28 Jul 2023 19:15:17 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1qPWfx-0001xN-V4
 for grub-devel@gnu.org; Fri, 28 Jul 2023 19:15:17 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 180D8413C2
 for <grub-devel@gnu.org>; Fri, 28 Jul 2023 23:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1690586110;
 bh=VMHTMNG2w7EBjZXCJXRnszr/qoneTi7HeysvoWOvh6g=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=p9IM6e2Pzy9fdEtLZWB5YrEkw7YlFI5b/G8CrqofGVh1yhWfIVXV2/+U+aRUDQLQN
 PH+k5oZ+da+0T71uhi3l5LZeJpgjm4kjfOG8+5zhj6TIIXhGV1LkxnwSAUgt3OrkiK
 JDXcRct0Rq0APTXKyvN3SpdTPBUI6OxOdXBVsO6qdQ7Z2R1MdG4OUYlwkNj6F3UBSK
 FIcpIv+lIiZBFJSh6qT1B0bQ5fY24kaTQVHW+mX4287YUmcj1nbmJxt8Cw3YtlIj/i
 xuJAr0Aiu2J9BlWmI9o46IyTu58HKBGg9LbexFALYuDFJsAW7OxnOBs3Ou8WHw1Bw+
 rr+lmJPA2DJkQ==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-3fbdf341934so14592315e9.3
 for <grub-devel@gnu.org>; Fri, 28 Jul 2023 16:15:10 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1690586109; x=1691190909;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=VMHTMNG2w7EBjZXCJXRnszr/qoneTi7HeysvoWOvh6g=;
 b=fRGeCe5ayjy/RAMn3/oKcBhiIvAPDjK2Atv6GEEx0A0xryHnBuseZVP5qNU6+oRH1e
 fzn9HHinCns2y8tJZQj+rVfBCKMIINP93ymSjrCR7zgE1E2uXYRx0UuQJXm7e+ESND7Z
 DPh5NQII+zWHV4l4UUlqDOaRey+NaAOrTWAj7/XTucDDJ8/JKGtqUBJo1PWJ7kqFFpUZ
 MoHA1huUfuyRCUaxUTZDA9rtheHdaByliBS3kACQqd2yNx7yqDjL5lQ1oZEb82ejYp+s
 wQdmC/YAmGWHy2XO9x3x5hsYWUOBo3jXKF0hq41+sPp0Jo9drIF2A8i5HdZXALXZck/T
 n8Fg==
X-Gm-Message-State: ABy/qLbuluui/MCe/A/CMaLDh2h07tx5Umji9aVSU0McLw7jm1r/2xUX
 oGUC09NytJ5gYeVH4PaafsgIkwVoQ0eY1hHGZpMk4pdtg1Hhg7dkV5/m/lyBUh3Hdjyckg55W0O
 P6w3cYUQ81+5lyhiteTeByTHfs0ju5KpxF86Nj3EeYuj15HXy0zb2
X-Received: by 2002:a1c:4c04:0:b0:3fb:e254:b81e with SMTP id
 z4-20020a1c4c04000000b003fbe254b81emr3196344wmf.12.1690586109443; 
 Fri, 28 Jul 2023 16:15:09 -0700 (PDT)
X-Google-Smtp-Source: APBJJlEz3wRYJ1Q3EpQ54NmwpIUwXJ+QHtfcBNb+va5zzJh8kogWu1d/ZjpFHydJDmAwRLpWFPxUem23cBQ5pPqn1tw=
X-Received: by 2002:a1c:4c04:0:b0:3fb:e254:b81e with SMTP id
 z4-20020a1c4c04000000b003fbe254b81emr3196333wmf.12.1690586108973; Fri, 28 Jul
 2023 16:15:08 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1690405064.git.development@efficientek.com>
 <CAEaD8JNHLpKrJtPL2cE0iqBjo+N5hH0BYh2dzer9k2jhhj8h6Q@mail.gmail.com>
In-Reply-To: <CAEaD8JNHLpKrJtPL2cE0iqBjo+N5hH0BYh2dzer9k2jhhj8h6Q@mail.gmail.com>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Sat, 29 Jul 2023 00:14:58 +0100
Message-ID: <CADWks+aKOC_WEhTo9wa5s9=oNXLbeoDcCvpoTkcUE_zAe+cZ-g@mail.gmail.com>
Subject: Re: [PATCH 0/4] EFI envblk
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000007ce80b0601944004"
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 28 Jul 2023 23:15:19 -0000

--0000000000007ce80b0601944004
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 26 Jul 2023, 23:03 Vladimir 'phcoder' Serbinenko, <phcoder@gmail.co=
m>
wrote:

> Have you considered that some firmwares brick if EFI storage is over 50%
> full? Why not having a file on ESP instead?
>

Yes bricking did happen before. It was triggered by excessive runtime
updates of bootloader settings. It did surface bugs of reclaiming variable
storage which got fixed and released by most manufacturers. Due to recent
revocations EFI storage is now routinely excercises meaning it is now
reliable to use. EFI storage is used by kernel pstore too. Unlike read-only
ESP EFI storage can be ephemeral r/w through the lifecycle of VM across
reboots without a shutdown. Which is better than ESP.



> Le jeu. 27 juil. 2023, 00:09, Glenn Washburn <development@efficientek.com=
>
> a =C3=A9crit :
>
>> This patch series (for me) was motivated by the "gdb: Add more support f=
or
>> debugging on EFI platforms" patch series, which allowed printing in earl=
y
>> EFI init of the GDB command for properly loading symbols. That approach =
of
>> having the functionality be included at compile time was ultimately
>> rejected. During the discussion of that series, Robbie suggested[1] usin=
g
>> patches by Peter and in the Redhat downstream repo which uses an EFI
>> variable to store a GRUB env block. Using this, a user could store a
>> variable in the env block stored in the EFI variable and then have GRUB
>> load that env block in early init as a way to enable the printing of the
>> GDB command.
>>
>> I've taken the original patches by Peter, made more suitable for includi=
ng
>> in GRUB, fixed some bugs, and added a minor feature. The first patch, ad=
ds
>> env block loading in early EFI init from the GRUB_ENV EFI variable. The
>> second patch is included to provide tools for GRUB to set this EFI env
>> block itself, as opposed to needing to use the method suggested by
>> Robbie[1], which requires GNU/Linux and the user-space grub2-editenv
>> utility. Of course, if GRUB is crashing before one can run the
>> efi-export-env command, then other ways of creating and setting the EFI
>> envblk variable are necessary. The third patch adds a test which checks
>> the
>> usability of the commands and the early init loading. And the last patch=
,
>> whichvmotivated this series, prints the GDB command string if the GRUB
>> variable named "enable_earlyinit_gdbinfo" is present and is set to "1",
>> after
>> the env block is loaded from the GRUB_ENV EFI variable. We might want a
>> different name for the GRUB variable, I don't really have a preference.
>>
>> Glenn
>>
>> [1] https://mail.gnu.org/archive/html/grub-devel/2023-03/msg00072.html
>>
>> Glenn Washburn (2):
>>   tests: Add efienv_test for testing efi-export-env and efi-load-env
>>   efi: Print GDB command for loading symbols if variable exists
>>
>> Peter Jones (2):
>>   efi: Load env block from GRUB_ENV EFI variable in early init
>>   efi: Add efi-export-env and efi-load-env commands
>>
>>  Makefile.util.def            |   6 ++
>>  docs/grub.texi               |  24 +++++
>>  grub-core/Makefile.core.def  |   7 ++
>>  grub-core/commands/efi/env.c | 182 +++++++++++++++++++++++++++++++++++
>>  grub-core/kern/efi/efi.c     |   3 +
>>  grub-core/kern/efi/init.c    |  37 +++++++
>>  grub-core/lib/envblk.c       |  43 +++++++++
>>  include/grub/efi/efi.h       |   5 +
>>  include/grub/lib/envblk.h    |   3 +
>>  tests/efienv_test.in         |  57 +++++++++++
>>  10 files changed, 367 insertions(+)
>>  create mode 100644 grub-core/commands/efi/env.c
>>  create mode 100644 tests/efienv_test.in
>>
>> --
>> 2.34.1
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000007ce80b0601944004
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Wed, 26 Jul 2023, 23:03 Vladimir &#39;phcoder&#39; =
Serbinenko, &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&=
gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto">Have y=
ou considered that some firmwares brick if EFI storage is over 50% full? Wh=
y not having a file on ESP instead?</div></blockquote></div></div><div dir=
=3D"auto"><br></div><div dir=3D"auto">Yes bricking did happen before. It wa=
s triggered by excessive runtime updates of bootloader settings. It did sur=
face bugs of reclaiming variable storage which got fixed and released by mo=
st manufacturers. Due to recent revocations EFI storage is now routinely ex=
cercises meaning it is now reliable to use. EFI storage is used by kernel p=
store too. Unlike read-only ESP EFI storage can be ephemeral r/w through th=
e lifecycle of VM across reboots without a shutdown. Which is better than E=
SP.</div><div dir=3D"auto"><br></div><div dir=3D"auto"><br></div><div dir=
=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br><di=
v class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le jeu. 27 ju=
il. 2023, 00:09, Glenn Washburn &lt;<a href=3D"mailto:development@efficient=
ek.com" target=3D"_blank" rel=3D"noreferrer">development@efficientek.com</a=
>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This pat=
ch series (for me) was motivated by the &quot;gdb: Add more support for<br>
debugging on EFI platforms&quot; patch series, which allowed printing in ea=
rly<br>
EFI init of the GDB command for properly loading symbols. That approach of<=
br>
having the functionality be included at compile time was ultimately<br>
rejected. During the discussion of that series, Robbie suggested[1] using<b=
r>
patches by Peter and in the Redhat downstream repo which uses an EFI<br>
variable to store a GRUB env block. Using this, a user could store a<br>
variable in the env block stored in the EFI variable and then have GRUB<br>
load that env block in early init as a way to enable the printing of the<br=
>
GDB command.<br>
<br>
I&#39;ve taken the original patches by Peter, made more suitable for includ=
ing<br>
in GRUB, fixed some bugs, and added a minor feature. The first patch, adds<=
br>
env block loading in early EFI init from the GRUB_ENV EFI variable. The<br>
second patch is included to provide tools for GRUB to set this EFI env<br>
block itself, as opposed to needing to use the method suggested by<br>
Robbie[1], which requires GNU/Linux and the user-space grub2-editenv<br>
utility. Of course, if GRUB is crashing before one can run the<br>
efi-export-env command, then other ways of creating and setting the EFI<br>
envblk variable are necessary. The third patch adds a test which checks the=
<br>
usability of the commands and the early init loading. And the last patch,<b=
r>
whichvmotivated this series, prints the GDB command string if the GRUB<br>
variable named &quot;enable_earlyinit_gdbinfo&quot; is present and is set t=
o &quot;1&quot;, after<br>
the env block is loaded from the GRUB_ENV EFI variable. We might want a<br>
different name for the GRUB variable, I don&#39;t really have a preference.=
<br>
<br>
Glenn<br>
<br>
[1] <a href=3D"https://mail.gnu.org/archive/html/grub-devel/2023-03/msg0007=
2.html" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blank">https://=
mail.gnu.org/archive/html/grub-devel/2023-03/msg00072.html</a><br>
<br>
Glenn Washburn (2):<br>
=C2=A0 tests: Add efienv_test for testing efi-export-env and efi-load-env<b=
r>
=C2=A0 efi: Print GDB command for loading symbols if variable exists<br>
<br>
Peter Jones (2):<br>
=C2=A0 efi: Load env block from GRUB_ENV EFI variable in early init<br>
=C2=A0 efi: Add efi-export-env and efi-load-env commands<br>
<br>
=C2=A0Makefile.util.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A06 ++<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
|=C2=A0 24 +++++<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 |=C2=A0 =C2=A07 ++<br>
=C2=A0grub-core/commands/efi/env.c | 182 ++++++++++++++++++++++++++++++++++=
+<br>
=C2=A0grub-core/kern/efi/efi.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A03 +<br>
=C2=A0grub-core/kern/efi/init.c=C2=A0 =C2=A0 |=C2=A0 37 +++++++<br>
=C2=A0grub-core/lib/envblk.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 43 +++++++++=
<br>
=C2=A0include/grub/efi/efi.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A05 +<br=
>
=C2=A0include/grub/lib/envblk.h=C2=A0 =C2=A0 |=C2=A0 =C2=A03 +<br>
=C2=A0tests/<a href=3D"http://efienv_test.in" rel=3D"noreferrer noreferrer =
noreferrer" target=3D"_blank">efienv_test.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0|=C2=A0 57 +++++++++++<br>
=C2=A010 files changed, 367 insertions(+)<br>
=C2=A0create mode 100644 grub-core/commands/efi/env.c<br>
=C2=A0create mode 100644 tests/<a href=3D"http://efienv_test.in" rel=3D"nor=
eferrer noreferrer noreferrer" target=3D"_blank">efienv_test.in</a><br>
<br>
-- <br>
2.34.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000007ce80b0601944004--

