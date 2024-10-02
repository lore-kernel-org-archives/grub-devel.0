Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B2710CEACF3
	for <grub-devel@archiver.kernel.org>; Wed,  2 Oct 2024 17:40:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sw3Kr-0005eJ-Ul; Wed, 02 Oct 2024 13:40:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sw3Ko-0005dZ-Ur
 for grub-devel@gnu.org; Wed, 02 Oct 2024 13:40:23 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sw3Km-0002CQ-HM
 for grub-devel@gnu.org; Wed, 02 Oct 2024 13:40:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727890818;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=W2zlTZ3Cs+OWKCD23BLLj6eDI2yydB2RPzfI/ftCGo8=;
 b=NBomRk5lShXK0FK11Q74UUt1bu8q7pgHYL9XXQe83hQPpwtOExMmw+FIVoQzNsYzAQJHaz
 vGNVl1A1/C+Tvryb5ox8gIXmd5d+XGL4MzA8hJCHPR6gmrahh53uEh5TvGlJaFQMwbKwZS
 6lL7c7v9f4u28WNJNn0LVZasvGzAksg=
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-296-68gARf6VPm2nEheHWou-Ag-1; Wed, 02 Oct 2024 13:40:12 -0400
X-MC-Unique: 68gARf6VPm2nEheHWou-Ag-1
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-507858fa6a3so9777e0c.0
 for <grub-devel@gnu.org>; Wed, 02 Oct 2024 10:40:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727890812; x=1728495612;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=W2zlTZ3Cs+OWKCD23BLLj6eDI2yydB2RPzfI/ftCGo8=;
 b=Q6lLwR14/e7PLUfImOAXXF+AKGjfXuAenj5vUy9ixFLpb2J/JEd2iQvYkYY98u0HO6
 laeGpS1xcjl1LWZKNdAW96gw/4prUXS+gD2AyjrQ4NmYE7s+9G6bnOT04dYCv/Nt2Ldb
 TEr2c5mZcpCN0zckaEKs//7YuIRSje9LYEfpowm9QJhCQIkJqqMx0v0Z+2f0S2dDnMtq
 TuwEYYNEZp0PSNhyTHDW4cUs/maEpFB43sk4DCXcnl0+NH0gpdkc5xQBaXNeN1F9a+jS
 IVO694UemUIbUUOp0VJNePoQ41ui4v74ne+In4OynwGBtvYtteheTq5i+8Dx+sDx2nlv
 1NLg==
X-Gm-Message-State: AOJu0YxYQzqXjA30IX76KiBEgupqqWslGmCcFOIJOScKqXi0AoNRWfxv
 QvSSvYW4LsVlggsQKmxruuTACGmfwXWCMzpHGqwVnIAAq7yAwChfmuXSkluc+uTWbtFFbc1eWi6
 fX248RGzlJ+EVJzXddjzhK+wpuRcI7KTCR9WPpveUdnc4/R3DJCCJeWjfucqsxy3rCR/+cHF1cv
 8nSluYa5rZua8MV3/fHdQ30+uP6TKA/szmpw==
X-Received: by 2002:a05:6122:c8c:b0:50a:cb38:31d5 with SMTP id
 71dfb90a1353d-50c582a656cmr3424845e0c.12.1727890812121; 
 Wed, 02 Oct 2024 10:40:12 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFc/OdEK5y0/VANftg8BRHLnX+2Q92ZUnTjge3faEiVkROCRt3ZPJWMU4/oopWZGkwxq8XrMZM3qfRfx9nZmxk=
X-Received: by 2002:a05:6122:c8c:b0:50a:cb38:31d5 with SMTP id
 71dfb90a1353d-50c582a656cmr3424806e0c.12.1727890811673; Wed, 02 Oct 2024
 10:40:11 -0700 (PDT)
MIME-Version: 1.0
References: <20240930174349.1295414-1-lsandova@redhat.com>
 <20240930174349.1295414-6-lsandova@redhat.com>
 <CAEaD8JOOFN7Zb21x-iA68nfJ5tN=+85rh1uzW0TKYDzU9_+McA@mail.gmail.com>
In-Reply-To: <CAEaD8JOOFN7Zb21x-iA68nfJ5tN=+85rh1uzW0TKYDzU9_+McA@mail.gmail.com>
From: Leo Sandoval <lsandova@redhat.com>
Date: Wed, 2 Oct 2024 11:40:00 -0600
Message-ID: <CACF7NTgphCOtpWzhfgXgPvofPxi2CgTFfyGEEXNBt8TJVLXLwA@mail.gmail.com>
Subject: Re: [PATCH 05/20] normal/menu: Allow "fallback" to include entries by
 title, not just number.
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.144,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============9019334496463599090=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============9019334496463599090==
Content-Type: multipart/alternative; boundary="0000000000000a725c062381ee8e"

--0000000000000a725c062381ee8e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Sep 30, 2024 at 1:03=E2=80=AFPM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Using titles is broken concept and the only reason we support it in
> default is backwards compatibility. Maybe it's better to restrict it to
> just IDs
>
>
The word 'title' is still on the doc
https://www.gnu.org/software/grub/manual/grub/html_node/default.html#defaul=
t
, so we should support it, correct?  or update the doc instead and
completely remove the title option?



> Le lun. 30 sept. 2024, 20:48, Leo Sandoval <lsandova@redhat.com> a =C3=A9=
crit :
>
>> From: Peter Jones <pjones@redhat.com>
>>
>> Resolves: https://bugzilla.redhat.com/show_bug.cgi?id=3D1026084
>>
>> Signed-off-by: Peter Jones <pjones@redhat.com>
>> ---
>>  grub-core/normal/menu.c | 85 ++++++++++++++++++++++++++++-------------
>>  1 file changed, 58 insertions(+), 27 deletions(-)
>>
>> diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c
>> index 6a90e091f..6444ee6f9 100644
>> --- a/grub-core/normal/menu.c
>> +++ b/grub-core/normal/menu.c
>> @@ -163,15 +163,40 @@ grub_menu_set_timeout (int timeout)
>>      }
>>  }
>>
>> +static int
>> +menuentry_eq (const char *id, const char *spec)
>> +{
>> +  const char *ptr1, *ptr2;
>> +  ptr1 =3D id;
>> +  ptr2 =3D spec;
>> +  while (1)
>> +    {
>> +      if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>' && *ptr1 =3D=3D 0)
>> +       return ptr2 - spec;
>> +      if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>')
>> +       return 0;
>> +      if (*ptr2 =3D=3D '>')
>> +       ptr2++;
>> +      if (*ptr1 !=3D *ptr2)
>> +       return 0;
>> +      if (*ptr1 =3D=3D 0)
>> +       return ptr1 - id;
>> +      ptr1++;
>> +      ptr2++;
>> +    }
>> +  return 0;
>> +}
>> +
>>  /* Get the first entry number from the value of the environment variabl=
e
>> NAME,
>>     which is a space-separated list of non-negative integers.  The entry
>> number
>>     which is returned is stripped from the value of NAME.  If no entry
>> number
>>     can be found, -1 is returned.  */
>>  static int
>> -get_and_remove_first_entry_number (const char *name)
>> +get_and_remove_first_entry_number (grub_menu_t menu, const char *name)
>>  {
>>    const char *val, *tail;
>>    int entry;
>> +  int sz =3D 0;
>>
>>    val =3D grub_env_get (name);
>>    if (! val)
>> @@ -181,9 +206,39 @@ get_and_remove_first_entry_number (const char *name=
)
>>
>>    entry =3D (int) grub_strtoul (val, &tail, 0);
>>
>> +  if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)
>> +    {
>> +      /* See if the variable matches the title of a menu entry.  */
>> +      grub_menu_entry_t e =3D menu->entry_list;
>> +      int i;
>> +
>> +      for (i =3D 0; e; i++)
>> +       {
>> +         sz =3D menuentry_eq (e->title, val);
>> +         if (sz < 1)
>> +           sz =3D menuentry_eq (e->id, val);
>> +
>> +         if (sz >=3D 1)
>> +           {
>> +             entry =3D i;
>> +             break;
>> +           }
>> +         e =3D e->next;
>> +       }
>> +
>> +      if (sz > 0)
>> +       grub_errno =3D GRUB_ERR_NONE;
>> +
>> +      if (! e)
>> +       entry =3D -1;
>> +    }
>> +
>>    if (grub_errno =3D=3D GRUB_ERR_NONE)
>>      {
>> -      /* Skip whitespace to find the next digit.  */
>> +      if (sz > 0)
>> +       tail +=3D sz;
>> +
>> +      /* Skip whitespace to find the next entry.  */
>>        while (*tail && grub_isspace (*tail))
>>         tail++;
>>        grub_env_set (name, tail);
>> @@ -346,7 +401,7 @@ grub_menu_execute_with_fallback (grub_menu_t menu,
>>    grub_menu_execute_entry (entry, 1);
>>
>>    /* Deal with fallback entries.  */
>> -  while ((fallback_entry =3D get_and_remove_first_entry_number
>> ("fallback"))
>> +  while ((fallback_entry =3D get_and_remove_first_entry_number (menu,
>> "fallback"))
>>          >=3D 0)
>>      {
>>        grub_print_error ();
>> @@ -464,30 +519,6 @@ grub_menu_register_viewer (struct grub_menu_viewer
>> *viewer)
>>    viewers =3D viewer;
>>  }
>>
>> -static int
>> -menuentry_eq (const char *id, const char *spec)
>> -{
>> -  const char *ptr1, *ptr2;
>> -  ptr1 =3D id;
>> -  ptr2 =3D spec;
>> -  while (1)
>> -    {
>> -      if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>' && *ptr1 =3D=3D 0)
>> -       return 1;
>> -      if (*ptr2 =3D=3D '>' && ptr2[1] !=3D '>')
>> -       return 0;
>> -      if (*ptr2 =3D=3D '>')
>> -       ptr2++;
>> -      if (*ptr1 !=3D *ptr2)
>> -       return 0;
>> -      if (*ptr1 =3D=3D 0)
>> -       return 1;
>> -      ptr1++;
>> -      ptr2++;
>> -    }
>> -}
>> -
>> -
>>  /* Get the entry number from the variable NAME.  */
>>  static int
>>  get_entry_number (grub_menu_t menu, const char *name)
>> --
>> 2.46.1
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

--0000000000000a725c062381ee8e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Mon, Sep 30, 2024 at 1:03=E2=80=AF=
PM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmai=
l.com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex"><div dir=3D"auto">Using titles is broken concept an=
d the only reason we support it in default is backwards compatibility. Mayb=
e it&#39;s better to restrict it to just IDs</div><br></blockquote><div><br=
></div><div>The word &#39;title&#39; is still on the doc <a href=3D"https:/=
/www.gnu.org/software/grub/manual/grub/html_node/default.html#default">http=
s://www.gnu.org/software/grub/manual/grub/html_node/default.html#default</a=
> , so we should support it, correct?=C2=A0 or update the doc instead and c=
ompletely remove the title option?</div><div><br></div><div>=C2=A0</div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex"><div class=3D"gmail_quote"><=
div dir=3D"ltr" class=3D"gmail_attr">Le lun. 30 sept. 2024, 20:48, Leo Sand=
oval &lt;<a href=3D"mailto:lsandova@redhat.com" target=3D"_blank">lsandova@=
redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,=
204);padding-left:1ex">From: Peter Jones &lt;<a href=3D"mailto:pjones@redha=
t.com" rel=3D"noreferrer" target=3D"_blank">pjones@redhat.com</a>&gt;<br>
<br>
Resolves: <a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D1026084"=
 rel=3D"noreferrer noreferrer" target=3D"_blank">https://bugzilla.redhat.co=
m/show_bug.cgi?id=3D1026084</a><br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" rel=3D"=
noreferrer" target=3D"_blank">pjones@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/normal/menu.c | 85 ++++++++++++++++++++++++++++------------=
-<br>
=C2=A01 file changed, 58 insertions(+), 27 deletions(-)<br>
<br>
diff --git a/grub-core/normal/menu.c b/grub-core/normal/menu.c<br>
index 6a90e091f..6444ee6f9 100644<br>
--- a/grub-core/normal/menu.c<br>
+++ b/grub-core/normal/menu.c<br>
@@ -163,15 +163,40 @@ grub_menu_set_timeout (int timeout)<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0}<br>
<br>
+static int<br>
+menuentry_eq (const char *id, const char *spec)<br>
+{<br>
+=C2=A0 const char *ptr1, *ptr2;<br>
+=C2=A0 ptr1 =3D id;<br>
+=C2=A0 ptr2 =3D spec;<br>
+=C2=A0 while (1)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39; &amp;&amp; ptr2[1] !=
=3D &#39;&gt;&#39; &amp;&amp; *ptr1 =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return ptr2 - spec;<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39; &amp;&amp; ptr2[1] !=
=3D &#39;&gt;&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ptr2++;<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr1 !=3D *ptr2)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 =C2=A0 if (*ptr1 =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return ptr1 - id;<br>
+=C2=A0 =C2=A0 =C2=A0 ptr1++;<br>
+=C2=A0 =C2=A0 =C2=A0 ptr2++;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
=C2=A0/* Get the first entry number from the value of the environment varia=
ble NAME,<br>
=C2=A0 =C2=A0 which is a space-separated list of non-negative integers.=C2=
=A0 The entry number<br>
=C2=A0 =C2=A0 which is returned is stripped from the value of NAME.=C2=A0 I=
f no entry number<br>
=C2=A0 =C2=A0 can be found, -1 is returned.=C2=A0 */<br>
=C2=A0static int<br>
-get_and_remove_first_entry_number (const char *name)<br>
+get_and_remove_first_entry_number (grub_menu_t menu, const char *name)<br>
=C2=A0{<br>
=C2=A0 =C2=A0const char *val, *tail;<br>
=C2=A0 =C2=A0int entry;<br>
+=C2=A0 int sz =3D 0;<br>
<br>
=C2=A0 =C2=A0val =3D grub_env_get (name);<br>
=C2=A0 =C2=A0if (! val)<br>
@@ -181,9 +206,39 @@ get_and_remove_first_entry_number (const char *name)<b=
r>
<br>
=C2=A0 =C2=A0entry =3D (int) grub_strtoul (val, &amp;tail, 0);<br>
<br>
+=C2=A0 if (grub_errno =3D=3D GRUB_ERR_BAD_NUMBER)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* See if the variable matches the title of a menu en=
try.=C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 grub_menu_entry_t e =3D menu-&gt;entry_list;<br>
+=C2=A0 =C2=A0 =C2=A0 int i;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; e; i++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sz =3D menuentry_eq (e-&gt;title, val);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (sz &lt; 1)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sz =3D menuentry_eq (e-&gt;id, va=
l);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (sz &gt;=3D 1)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0entry =3D i;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e =3D e-&gt;next;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (sz &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (! e)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0entry =3D -1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0if (grub_errno =3D=3D GRUB_ERR_NONE)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 /* Skip whitespace to find the next digit.=C2=A0 */<b=
r>
+=C2=A0 =C2=A0 =C2=A0 if (sz &gt; 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0tail +=3D sz;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 /* Skip whitespace to find the next entry.=C2=A0 */<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0while (*tail &amp;&amp; grub_isspace (*tail))<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 tail++;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set (name, tail);<br>
@@ -346,7 +401,7 @@ grub_menu_execute_with_fallback (grub_menu_t menu,<br>
=C2=A0 =C2=A0grub_menu_execute_entry (entry, 1);<br>
<br>
=C2=A0 =C2=A0/* Deal with fallback entries.=C2=A0 */<br>
-=C2=A0 while ((fallback_entry =3D get_and_remove_first_entry_number (&quot=
;fallback&quot;))<br>
+=C2=A0 while ((fallback_entry =3D get_and_remove_first_entry_number (menu,=
 &quot;fallback&quot;))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_print_error ();<br>
@@ -464,30 +519,6 @@ grub_menu_register_viewer (struct grub_menu_viewer *vi=
ewer)<br>
=C2=A0 =C2=A0viewers =3D viewer;<br>
=C2=A0}<br>
<br>
-static int<br>
-menuentry_eq (const char *id, const char *spec)<br>
-{<br>
-=C2=A0 const char *ptr1, *ptr2;<br>
-=C2=A0 ptr1 =3D id;<br>
-=C2=A0 ptr2 =3D spec;<br>
-=C2=A0 while (1)<br>
-=C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39; &amp;&amp; ptr2[1] !=
=3D &#39;&gt;&#39; &amp;&amp; *ptr1 =3D=3D 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
-=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39; &amp;&amp; ptr2[1] !=
=3D &#39;&gt;&#39;)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
-=C2=A0 =C2=A0 =C2=A0 if (*ptr2 =3D=3D &#39;&gt;&#39;)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ptr2++;<br>
-=C2=A0 =C2=A0 =C2=A0 if (*ptr1 !=3D *ptr2)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
-=C2=A0 =C2=A0 =C2=A0 if (*ptr1 =3D=3D 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
-=C2=A0 =C2=A0 =C2=A0 ptr1++;<br>
-=C2=A0 =C2=A0 =C2=A0 ptr2++;<br>
-=C2=A0 =C2=A0 }<br>
-}<br>
-<br>
-<br>
=C2=A0/* Get the entry number from the variable NAME.=C2=A0 */<br>
=C2=A0static int<br>
=C2=A0get_entry_number (grub_menu_t menu, const char *name)<br>
-- <br>
2.46.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer" target=3D"_blank">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--0000000000000a725c062381ee8e--



--===============9019334496463599090==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============9019334496463599090==--


