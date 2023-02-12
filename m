Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pRLTd-0004kd-0p
	for mharc-grub-devel@gnu.org; Sun, 12 Feb 2023 18:09:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pRLTZ-0004kQ-MN
 for grub-devel@gnu.org; Sun, 12 Feb 2023 18:09:41 -0500
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1pRLTX-0006ou-Qs
 for grub-devel@gnu.org; Sun, 12 Feb 2023 18:09:41 -0500
Received: by mail-vs1-xe30.google.com with SMTP id h19so11345438vsv.13
 for <grub-devel@gnu.org>; Sun, 12 Feb 2023 15:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=kt2fCet+wV+F+JqFXaO7qWHS5wU/VoLzI4orSMOy7zA=;
 b=ljV188JfS9XISdhw4tSNrSmHSnGvUArZinSB7SLPRiqp1Al2IFBIa5f1U16+v60sgU
 jYSwGkh+Kplyqa7uuRaMMXgYN4vZGag6RZeznrX9ImpChKm63fVuo9sKV2Y4LKpa6Fj0
 Lnp07b/3aJfICu5rfmLso0ZnMqSTv6m/3vIucMNtgRHrMTzMAKcAEUtYqTDjva+nPauX
 5QBpVRMZV43FvFN3qtdC/NL4bHdVDLP2S+/nbBtYDHGsK3OZVIsmQZq1o5GY5bkJxry+
 eW0JyD+/JN1GLvDhIqkdqIMVVJJXvLOTKzA7g3U8wnO05Ua4pkC+4DFlKbHCThzXx8P3
 p2IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=kt2fCet+wV+F+JqFXaO7qWHS5wU/VoLzI4orSMOy7zA=;
 b=7nZjbUbOrGGvEcdJg28LR+8xd4iNE1DywAQ2/5dZ94/B/I7IzuTYNmwQR3yXdgld+w
 Ga9lCHOMKRoMO0n4/tn8/PSWNRLVqKmTAgWsXa16fwWo5mEL/fu75WDNL7SzITqDJvM0
 cFdn7G4KcQ5oCBuQQ13opGHtnaz0aTdUw7mPBRbYbNRJjlz8V6wZocvJIwlA2NFYYlmO
 t8WftztoyobFVWIcnGP8uKyhPGy4BSh0NLIcRgNzV+szwRvu/qNWrY83R1V1bybj50tP
 v3NR1KteyUy/WJFV3a2Ajw908eiO2H3qWNDL3vDXUR6At7iMI+Hh0HcWrV5WlkmmCsNs
 aHGw==
X-Gm-Message-State: AO0yUKVXlHAEMm6cbflDrehXFGXrTOGhFQLov5qgLHP43dm+O9yLvtv5
 Q/bIvQiZzEXvUsakgPflSXKVp+llVwPNWl32NphvB7hTXOZT9uqv
X-Google-Smtp-Source: AK7set8t/VadBnbPzT80mdrHB44KMnqQMAYpHW2ms8tOm8woz+AZOuEiEH71inUoyH44TBSAzwrLMuxB0r4T6/Vn49Y=
X-Received: by 2002:a05:6102:32c7:b0:40e:46ce:29cf with SMTP id
 o7-20020a05610232c700b0040e46ce29cfmr4517104vss.27.1676243377494; Sun, 12 Feb
 2023 15:09:37 -0800 (PST)
MIME-Version: 1.0
References: <13303390270227427405@scdbackup.webframe.org>
In-Reply-To: <13303390270227427405@scdbackup.webframe.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 13 Feb 2023 00:09:26 +0100
Message-ID: <CAEaD8JPm6uK_i37ghXPbNzK04qo2LX1iPBh1-1NVCvs6wFoNeA@mail.gmail.com>
Subject: Re: make check: grub-mkrescue fails missing unicode.pf2. Leftovers in
 /tmp
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000129e3105f488d360"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e30;
 envelope-from=phcoder@gmail.com; helo=mail-vs1-xe30.google.com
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
X-List-Received-Date: Sun, 12 Feb 2023 23:09:41 -0000

--000000000000129e3105f488d360
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Look at the end of configure message. Is free type enabled? Was unifont
found?

Le ven. 10 f=C3=A9vr. 2023, 12:11, Thomas Schmitt <scdbackup@gmx.net> a =C3=
=A9crit :

> Hi,
>
> i encountered some stumblestones after running "make check":
>
> -------------------------------------------------------------------------
> I see in file ./test-suite.log :
>
>   FAIL: grub_func_test
>   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>   xorriso 1.5.2 : RockRidge filesystem manipulator, libburnia project.
>   ...
>   xorriso : FAILURE : Cannot determine attributes of source file
> '[...]/unicode.pf2' : No such file or directory
>   ...
>   ./grub-mkrescue: error: `xorriso` invocation failed
>   .
>   FAIL grub_func_test (exit status: 1)
>
> Instead of "[...]/" before "unicode.pf2" the log shows the absolute path
> of the local git repository of GRUB.
> I do not see a file unicode.pf2 anywhere in the repo tree after "make".
>
> I ran "make check" as ordinary user. But it would be strange if the
> existence of that file depends on superuser powers.
>
> -------------------------------------------------------------------------
> The /tmp directory is full of "grub" directories, like:
>
>   drwx------ 2 thomas thomas      4096 Feb 10 09:54 grub-shell.0DW38c5CQP
>
> They are mostly empty, except a few with sub-directory "netdir":
>
>   /tmp/grub-shell.OS3deKSNYs:
>   total 4
>   drwxr-xr-x 3 thomas thomas 4096 Feb 10 10:25 netdir
>
> and some with more content:
>
>   /tmp/grub-shell.wi7ZdDgpLf:
>   total 12
>   -rw-r--r-- 1 thomas thomas  347 Feb 10 10:25 grub.cfg
>   drwxr-xr-x 2 thomas thomas 4096 Feb 10 10:25 rom_directory
>   -rw-r--r-- 1 thomas thomas   20 Feb 10 10:25 testcase.cfg
>
> The timestamps of a group of data files in /tmp suggests that they stem
> from the "make check: run, too:
>
>   -rw-r--r-- 1 thomas thomas     17408 Feb 10 10:13 tmp.2XL4eFJ59j
>
>
> (No .iso files are to see. I looked into /tmp after realizing that those
> would not appear in the repo but in /tmp.)
>
> -------------------------------------------------------------------------
> And a noob question:
>
> Is there a way to only run the iso9660_test with all surrounding code
> of "make check" being in effect ?
> (I looked into Makefile but got stuck when looking for the entrails of
> target "check-recursive".)
>
>
> Have a nice day :)
>
> Thomas
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000129e3105f488d360
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Look at the end of configure message. Is free type enable=
d? Was unifont found?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 10 f=C3=A9vr. 2023, 12:11, Thomas Schmitt &lt;=
<a href=3D"mailto:scdbackup@gmx.net">scdbackup@gmx.net</a>&gt; a =C3=A9crit=
=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<br>
i encountered some stumblestones after running &quot;make check&quot;:<br>
<br>
-------------------------------------------------------------------------<b=
r>
I see in file ./test-suite.log :<br>
<br>
=C2=A0 FAIL: grub_func_test<br>
=C2=A0 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
<br>
=C2=A0 xorriso 1.5.2 : RockRidge filesystem manipulator, libburnia project.=
<br>
=C2=A0 ...<br>
=C2=A0 xorriso : FAILURE : Cannot determine attributes of source file &#39;=
[...]/unicode.pf2&#39; : No such file or directory<br>
=C2=A0 ...<br>
=C2=A0 ./grub-mkrescue: error: `xorriso` invocation failed<br>
=C2=A0 .<br>
=C2=A0 FAIL grub_func_test (exit status: 1)<br>
<br>
Instead of &quot;[...]/&quot; before &quot;unicode.pf2&quot; the log shows =
the absolute path<br>
of the local git repository of GRUB.<br>
I do not see a file unicode.pf2 anywhere in the repo tree after &quot;make&=
quot;.<br>
<br>
I ran &quot;make check&quot; as ordinary user. But it would be strange if t=
he<br>
existence of that file depends on superuser powers.<br>
<br>
-------------------------------------------------------------------------<b=
r>
The /tmp directory is full of &quot;grub&quot; directories, like:<br>
<br>
=C2=A0 drwx------ 2 thomas thomas=C2=A0 =C2=A0 =C2=A0 4096 Feb 10 09:54 gru=
b-shell.0DW38c5CQP<br>
<br>
They are mostly empty, except a few with sub-directory &quot;netdir&quot;:<=
br>
<br>
=C2=A0 /tmp/grub-shell.OS3deKSNYs:<br>
=C2=A0 total 4<br>
=C2=A0 drwxr-xr-x 3 thomas thomas 4096 Feb 10 10:25 netdir<br>
<br>
and some with more content:<br>
<br>
=C2=A0 /tmp/grub-shell.wi7ZdDgpLf:<br>
=C2=A0 total 12<br>
=C2=A0 -rw-r--r-- 1 thomas thomas=C2=A0 347 Feb 10 10:25 grub.cfg<br>
=C2=A0 drwxr-xr-x 2 thomas thomas 4096 Feb 10 10:25 rom_directory<br>
=C2=A0 -rw-r--r-- 1 thomas thomas=C2=A0 =C2=A020 Feb 10 10:25 testcase.cfg<=
br>
<br>
The timestamps of a group of data files in /tmp suggests that they stem<br>
from the &quot;make check: run, too:<br>
<br>
=C2=A0 -rw-r--r-- 1 thomas thomas=C2=A0 =C2=A0 =C2=A017408 Feb 10 10:13 tmp=
.2XL4eFJ59j<br>
<br>
<br>
(No .iso files are to see. I looked into /tmp after realizing that those<br=
>
would not appear in the repo but in /tmp.)<br>
<br>
-------------------------------------------------------------------------<b=
r>
And a noob question:<br>
<br>
Is there a way to only run the iso9660_test with all surrounding code<br>
of &quot;make check&quot; being in effect ?<br>
(I looked into Makefile but got stuck when looking for the entrails of<br>
target &quot;check-recursive&quot;.)<br>
<br>
<br>
Have a nice day :)<br>
<br>
Thomas<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000129e3105f488d360--

