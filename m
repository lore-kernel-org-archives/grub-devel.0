Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mN8Xo-00026l-37
	for mharc-grub-devel@gnu.org; Mon, 06 Sep 2021 02:55:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57030)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mN8Xj-00022f-2R
 for grub-devel@gnu.org; Mon, 06 Sep 2021 02:55:47 -0400
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e]:40644)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mN8Xf-0004Ow-1o
 for grub-devel@gnu.org; Mon, 06 Sep 2021 02:55:45 -0400
Received: by mail-ej1-x62e.google.com with SMTP id lc21so11417954ejc.7
 for <grub-devel@gnu.org>; Sun, 05 Sep 2021 23:55:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=9fe9DA4LNWhw2v4rPNC1Mt2UwKJ3rsu+1qWer0UuSGc=;
 b=fY0pB0S5pY90zCXqEoOFSfjeFS0u+FIhrf2k8HPZ0NEhsJnPi7YPegTDXQTN/LVDIu
 kjwhutoBtvEU/rnuiyUlLKvVQPpbrgqbGYqWxbwwYOIXQdPdzfIcmhQWbR0Acs34CWhl
 /75j+3zKPW9p53ftEa3EoHubAf2LGRayUYFA0NfD7cEiFWF+LOEwy1mxScV5i/4eX0fJ
 YCTViG1Gh2wzgbifaLolwKtuhJpAH6oPF+E1O+mpzQfU9NR7sbaXFGyxmGyirThJSnIA
 McKHRB9d/G2VOTa+1dbIip8h0frqEAMqnjkl4S9rZavdAcjTOwYopCZi/bdtPkB7+Gf1
 nVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=9fe9DA4LNWhw2v4rPNC1Mt2UwKJ3rsu+1qWer0UuSGc=;
 b=s3eLbwxOBMfOlPkAvw5z92ucIqBAWshuiuvrGPevfKV/zNDhcK/EvpdYt822TGAvBM
 oqC+JBfWxmJmR1afaD1Efo9yyBMPWLuGAvJcjQOMOA9x1P0Rvyjdmg7FxYav9HJUViKi
 jpj8LdJEGciaeBJBojr5dt4UFxNsBm4g+WRkGd9uAv6lO5MDNn0prd8EW5OTERLepsFv
 xSU/ucz7MKqCOkBakd2pablyujTbjpqhRzfubgu0y3/dtzpjxw92umCkEtzDtwymjoVj
 LUDgT2pYh3GSiDtBijgAMFyezf6SVKjmJQeuKTzzsJ9FeeXHLxusa4+z1SxPZHp3ixGP
 qRJA==
X-Gm-Message-State: AOAM532BnD8NZOhDKo7XS2h1kv+RiTyJFZkMNNtQdE1ZaL61qstV83kP
 VKlRtXkTOREHoq/RZe001y3pBODR3IE2cg2DC6qs8TVFf2o=
X-Google-Smtp-Source: ABdhPJyodqN2CxJTMZ6jiudUtFxWguRsb65MIrbxA4JWdo+pQXyGVrJumx0Ge/QcEDdPdNVfTUSTlHJblLO2WsUH7fo=
X-Received: by 2002:a17:907:1108:: with SMTP id
 qu8mr12223779ejb.58.1630911341409; 
 Sun, 05 Sep 2021 23:55:41 -0700 (PDT)
MIME-Version: 1.0
References: <20210906054615.217738-1-dja@axtens.net>
 <20210906054615.217738-5-dja@axtens.net>
 <CAEaD8JPst5vebtBagWG7z2iVr5unO4szp-BRFy01i6cAK+7CDQ@mail.gmail.com>
In-Reply-To: <CAEaD8JPst5vebtBagWG7z2iVr5unO4szp-BRFy01i6cAK+7CDQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 6 Sep 2021 08:55:29 +0200
Message-ID: <CAEaD8JMaE7s8fk7qw_qF4ihOc3pq3=+APnmTaSR+7e3n2breNg@mail.gmail.com>
Subject: Re: [PATCH 5/5] powerpc: remove GRUB_IEEE1275_FLAG_NO_ANSI
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000002a3ad005cb4e2388"
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x62e.google.com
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
X-List-Received-Date: Mon, 06 Sep 2021 06:55:49 -0000

--0000000000002a3ad005cb4e2388
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le lun. 6 sept. 2021 =C3=A0 08:53, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> a =C3=A9crit :

> Any reason to drop OpenHackware?
>
I've just seen the other mail thread. Will answer there

>
> Le lun. 6 sept. 2021 =C3=A0 07:48, Daniel Axtens <dja@axtens.net> a =C3=
=A9crit :
>
>> Open Hack'Ware was the only user.
>>
>> Signed-off-by: Daniel Axtens <dja@axtens.net>
>> ---
>>  grub-core/term/ieee1275/console.c | 4 +---
>>  include/grub/ieee1275/ieee1275.h  | 3 ---
>>  2 files changed, 1 insertion(+), 6 deletions(-)
>>
>> diff --git a/grub-core/term/ieee1275/console.c
>> b/grub-core/term/ieee1275/console.c
>> index ad2574d65086..0664dfd8a3c3 100644
>> --- a/grub-core/term/ieee1275/console.c
>> +++ b/grub-core/term/ieee1275/console.c
>> @@ -248,9 +248,7 @@ grub_console_init_lately (void)
>>  {
>>    const char *type;
>>
>> -  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_NO_ANSI))
>> -    type =3D "dumb";
>> -  else if (grub_ieee1275_test_flag
>> (GRUB_IEEE1275_FLAG_CURSORONOFF_ANSI_BROKEN))
>> +  if (grub_ieee1275_test_flag
>> (GRUB_IEEE1275_FLAG_CURSORONOFF_ANSI_BROKEN))
>>      type =3D "ieee1275-nocursor";
>>    else
>>      type =3D "ieee1275";
>> diff --git a/include/grub/ieee1275/ieee1275.h
>> b/include/grub/ieee1275/ieee1275.h
>> index 6ce347e1ce30..b24505295bca 100644
>> --- a/include/grub/ieee1275/ieee1275.h
>> +++ b/include/grub/ieee1275/ieee1275.h
>> @@ -106,9 +106,6 @@ enum grub_ieee1275_flag
>>    /* OLPC / XO firmware hangs when accessing USB devices.  */
>>    GRUB_IEEE1275_FLAG_OFDISK_SDCARD_ONLY,
>>
>> -  /* Open Hack'Ware don't support the ANSI sequence.  */
>> -  GRUB_IEEE1275_FLAG_NO_ANSI,
>> -
>>    /* OpenFirmware hangs on qemu if one requests any memory below 1.5
>> MiB.  */
>>    GRUB_IEEE1275_FLAG_NO_PRE1_5M_CLAIM,
>>
>> --
>> 2.30.2
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--0000000000002a3ad005cb4e2388
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le lun. 6 sept. 2021 =C3=A0 08:53, Vladimir &#39;phcod=
er&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.c=
om</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div=
 dir=3D"auto">Any reason to drop OpenHackware?</div></blockquote></div></di=
v><div dir=3D"auto">I&#39;ve just seen the other mail thread. Will answer t=
here</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex"><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_a=
ttr">Le lun. 6 sept. 2021 =C3=A0 07:48, Daniel Axtens &lt;<a href=3D"mailto=
:dja@axtens.net" target=3D"_blank" rel=3D"noreferrer">dja@axtens.net</a>&gt=
; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Open Hack&#39=
;Ware was the only user.<br>
<br>
Signed-off-by: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">dja@axtens.net</a>&gt;<br>
---<br>
=C2=A0grub-core/term/ieee1275/console.c | 4 +---<br>
=C2=A0include/grub/ieee1275/ieee1275.h=C2=A0 | 3 ---<br>
=C2=A02 files changed, 1 insertion(+), 6 deletions(-)<br>
<br>
diff --git a/grub-core/term/ieee1275/console.c b/grub-core/term/ieee1275/co=
nsole.c<br>
index ad2574d65086..0664dfd8a3c3 100644<br>
--- a/grub-core/term/ieee1275/console.c<br>
+++ b/grub-core/term/ieee1275/console.c<br>
@@ -248,9 +248,7 @@ grub_console_init_lately (void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0const char *type;<br>
<br>
-=C2=A0 if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_NO_ANSI))<br>
-=C2=A0 =C2=A0 type =3D &quot;dumb&quot;;<br>
-=C2=A0 else if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CURSORONOFF_AN=
SI_BROKEN))<br>
+=C2=A0 if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CURSORONOFF_ANSI_BR=
OKEN))<br>
=C2=A0 =C2=A0 =C2=A0type =3D &quot;ieee1275-nocursor&quot;;<br>
=C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0type =3D &quot;ieee1275&quot;;<br>
diff --git a/include/grub/ieee1275/ieee1275.h b/include/grub/ieee1275/ieee1=
275.h<br>
index 6ce347e1ce30..b24505295bca 100644<br>
--- a/include/grub/ieee1275/ieee1275.h<br>
+++ b/include/grub/ieee1275/ieee1275.h<br>
@@ -106,9 +106,6 @@ enum grub_ieee1275_flag<br>
=C2=A0 =C2=A0/* OLPC / XO firmware hangs when accessing USB devices.=C2=A0 =
*/<br>
=C2=A0 =C2=A0GRUB_IEEE1275_FLAG_OFDISK_SDCARD_ONLY,<br>
<br>
-=C2=A0 /* Open Hack&#39;Ware don&#39;t support the ANSI sequence.=C2=A0 */=
<br>
-=C2=A0 GRUB_IEEE1275_FLAG_NO_ANSI,<br>
-<br>
=C2=A0 =C2=A0/* OpenFirmware hangs on qemu if one requests any memory below=
 1.5 MiB.=C2=A0 */<br>
=C2=A0 =C2=A0GRUB_IEEE1275_FLAG_NO_PRE1_5M_CLAIM,<br>
<br>
-- <br>
2.30.2<br>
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
</blockquote></div></div></div>

--0000000000002a3ad005cb4e2388--

