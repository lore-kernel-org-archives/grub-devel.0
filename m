Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0E19FCAC5BA
	for <grub-devel@archiver.kernel.org>; Thu, 25 Sep 2025 18:05:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v1qKs-0003y3-C0; Thu, 25 Sep 2025 14:04:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v1qKq-0003x2-D2
 for grub-devel@gnu.org; Thu, 25 Sep 2025 14:04:52 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v1qKb-0002SB-26
 for grub-devel@gnu.org; Thu, 25 Sep 2025 14:04:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1758823470;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=mz0zS1wq0tngowgA9FHNy6mqIsrNtNmpuQpBzUoyevo=;
 b=SdK/rQl8atzus4CPjS519UercbiNByR/BZF6n46Kc0b6IVaS53c9LXGIc2Z6bEfjL1IVE6
 muEFLo+oqkvvGUyh76+CEFvXmubaopIcv2wY58S/Lg0Tj5dhDoZDyOtqVP87lRK9a9nzbk
 vo9lIsCeBSU9BBq+FQ4cQm72hCvhzLs=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-639-_GAzaveuO_uw2CyzWm1Ubg-1; Thu, 25 Sep 2025 14:04:28 -0400
X-MC-Unique: _GAzaveuO_uw2CyzWm1Ubg-1
X-Mimecast-MFC-AGG-ID: _GAzaveuO_uw2CyzWm1Ubg_1758823468
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-82968fe9e8cso329534885a.0
 for <grub-devel@gnu.org>; Thu, 25 Sep 2025 11:04:28 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758823468; x=1759428268;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=mz0zS1wq0tngowgA9FHNy6mqIsrNtNmpuQpBzUoyevo=;
 b=jm3oOt3sSKSnErKv7eFUukK9hBukMlBCulF9ZW7LvOttVS4qk2wswT2uRQ9Q3O2FU0
 QYusLVe4aNpJhLuJI/iqi5NpZYC97C6+IMIwXW01x1QDpMFFJF7XSUeHVNMw98Sa8o/r
 6oFSsB9YW8OfXqoF1S53zgxGeP5dSnTgtgLUNI9ep4MMpoWanl4Je40Pb5vgZG6PbTn4
 1rUiY16HYkPfVkwtWTh0/RdXCX5J1SOYSv3cMwc8DQ/IpuUT1Yt2XjJMvOJRXMOVwl9f
 Ld/5O1C0NBRxifhNdO/zWZJLjhN+xGfDc2VsNI0xsH5rEYIPQYflV22ECZZiH27oqGxE
 R1Dg==
X-Gm-Message-State: AOJu0YyoZizkte+2K464Giixykl+QHCJgFywOCjaVTmuXCFX3/FIRUie
 YKZm28uc5Sod4ajcM1RkPmYB3kIBm4dv81ZLrdxhp6zaSZ7rkEtHONXwE8cJXg0uqQ7dixYka/e
 AbuJ65j0KiS3/G8HaI6dFyRruuw5mkd5DUxZPGgOv685FhulOGprYpSWW83ULQ4eFvg1t2pAwSC
 R+3X5Z1bqfpcNBibTY1y/V0b+NFzw=
X-Gm-Gg: ASbGncu8DktWDzF1ok0C7Xkn6bukOSZDOgsxHIq67WeWK7di7o3d5HvMajouVY0nyQ0
 lokB2hwrH46AsjAUXLxT2fdUJP7YXKWHljWDUXMXe4Fcl8yVuMr/aij/Ag+ogKDyc5AcnI2AOlm
 0l027eA9L5iJtlMl1oYbpDOdyc1qzFEa6bKUMGUkcT6FTwe5cgpHk=
X-Received: by 2002:a05:6214:6115:b0:806:2c1a:771b with SMTP id
 6a1803df08f44-8062c1a7b5emr29924666d6.4.1758823467633; 
 Thu, 25 Sep 2025 11:04:27 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGA7wTIHe+fa/r6uz4kFqUv0WSEBOpMCyhQozLrnEv4UnR76f55uqCupSD+zQWJSlzUsVnKfygdSGdIbVsHfUg=
X-Received: by 2002:a05:6214:6115:b0:806:2c1a:771b with SMTP id
 6a1803df08f44-8062c1a7b5emr29924246d6.4.1758823467187; Thu, 25 Sep 2025
 11:04:27 -0700 (PDT)
MIME-Version: 1.0
References: <20250923233332.2748851-1-lsandova@redhat.com>
 <CAEaD8JPUwQq_Cs9R0AmBe2Y-BUdx9wuWRHC87CqJv728HmLQ6Q@mail.gmail.com>
In-Reply-To: <CAEaD8JPUwQq_Cs9R0AmBe2Y-BUdx9wuWRHC87CqJv728HmLQ6Q@mail.gmail.com>
Date: Thu, 25 Sep 2025 12:04:16 -0600
X-Gm-Features: AS18NWDaFamdQpP3oRTPGgMNbN3BHSak4vJqDusI15L-QptMznTvbS1IqZQ2Pu8
Message-ID: <CACF7NThk12Hzv1BcE1LijzZhwzNYg52OBtoj54gAFTqkrpw+Wg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] Make grub_error() more verbose
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: YXGsQePZElWg3KD7Y1pzsIU8Lbll2KnudGmPY8ANf_w_1758823468
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.445,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============3991336922694651056=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3991336922694651056==
Content-Type: multipart/alternative; boundary="000000000000fc0f30063fa3ff49"

--000000000000fc0f30063fa3ff49
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Sep 24, 2025 at 1:55=E2=80=AFPM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> What is the influence on core.img size on i386-pc? Are we still within ou=
r
> promises for supporting 31K gaps with simple config?
>

running this in both grub versions

$ grub2-mkimage -O i386-pc -p /tmp -o core.img biosdisk part_msdos ext2

core.img file increases from  34538 to 35132 bytes, so the increase is
about 0.6K.

Regards
> Vladimir 'phcoder' Serbinenko
>
> Le mer. 24 sept. 2025, 02:34, Leo Sandoval via Grub-devel <
> grub-devel@gnu.org> a =C3=A9crit :
>
>> From: Peter Jones <pjones@redhat.com>
>>
>> Signed-off-by: Peter Jones <pjones@redhat.com>
>> ---
>>  grub-core/kern/err.c | 13 +++++++++++--
>>  include/grub/err.h   |  8 ++++++--
>>  2 files changed, 17 insertions(+), 4 deletions(-)
>>
>> diff --git a/grub-core/kern/err.c b/grub-core/kern/err.c
>> index 53c734de70..aebfe0cf83 100644
>> --- a/grub-core/kern/err.c
>> +++ b/grub-core/kern/err.c
>> @@ -33,15 +33,24 @@ static struct grub_error_saved
>> grub_error_stack_items[GRUB_ERROR_STACK_SIZE];
>>  static int grub_error_stack_pos;
>>  static int grub_error_stack_assert;
>>
>> +#ifdef grub_error
>> +#undef grub_error
>> +#endif
>> +
>>  grub_err_t
>> -grub_error (grub_err_t n, const char *fmt, ...)
>> +grub_error (grub_err_t n, const char *file, const int line, const char
>> *fmt, ...)
>>  {
>>    va_list ap;
>> +  int m;
>>
>>    grub_errno =3D n;
>>
>> +  m =3D grub_snprintf (grub_errmsg, sizeof (grub_errmsg), "%s:%d:", fil=
e,
>> line);
>> +  if (m < 0)
>> +    m =3D 0;
>> +
>>    va_start (ap, fmt);
>> -  grub_vsnprintf (grub_errmsg, sizeof (grub_errmsg), _(fmt), ap);
>> +  grub_vsnprintf (grub_errmsg + m, sizeof (grub_errmsg) - m, _(fmt), ap=
);
>>    va_end (ap);
>>
>>    return n;
>> diff --git a/include/grub/err.h b/include/grub/err.h
>> index 202fa8a7ae..7530f58b29 100644
>> --- a/include/grub/err.h
>> +++ b/include/grub/err.h
>> @@ -88,8 +88,12 @@ struct grub_error_saved
>>  extern grub_err_t EXPORT_VAR(grub_errno);
>>  extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];
>>
>> -grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt, ...)
>> -    __attribute__ ((format (GNU_PRINTF, 2, 3)));
>> +grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file,
>> const int line, const char *fmt, ...)
>> +       __attribute__ ((format (GNU_PRINTF, 4, 5)));
>> +
>> +#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__, fmt,
>> ##__VA_ARGS__)
>> +
>> +
>>  void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__
>> ((noreturn));
>>  void EXPORT_FUNC(grub_error_push) (void);
>>  int EXPORT_FUNC(grub_error_pop) (void);
>> --
>> 2.50.1
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--000000000000fc0f30063fa3ff49
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Sep 24,=
 2025 at 1:55=E2=80=AFPM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=
=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div>What =
is the influence on core.img size on i386-pc? Are we still within our promi=
ses for supporting 31K gaps with simple config?</div></div></blockquote><di=
v>=C2=A0</div><div>running this in both grub versions</div><div><br></div><=
div>$ grub2-mkimage -O i386-pc -p /tmp -o core.img biosdisk part_msdos ext2=
</div><div><br></div><div>core.img file increases from=C2=A0 34538 to=C2=A0=
35132 bytes, so the increase is about 0.6K.</div><div><br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div>Regards<br>Vl=
adimir &#39;phcoder&#39; Serbinenko<br></div></div><br><div class=3D"gmail_=
quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 24 sept. 2025, 02:34, =
Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org" targe=
t=3D"_blank">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex">From: Peter Jones &lt;<a href=
=3D"mailto:pjones@redhat.com" rel=3D"noreferrer" target=3D"_blank">pjones@r=
edhat.com</a>&gt;<br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" rel=3D"=
noreferrer" target=3D"_blank">pjones@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/err.c | 13 +++++++++++--<br>
=C2=A0include/grub/err.h=C2=A0 =C2=A0|=C2=A0 8 ++++++--<br>
=C2=A02 files changed, 17 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/kern/err.c b/grub-core/kern/err.c<br>
index 53c734de70..aebfe0cf83 100644<br>
--- a/grub-core/kern/err.c<br>
+++ b/grub-core/kern/err.c<br>
@@ -33,15 +33,24 @@ static struct grub_error_saved grub_error_stack_items[G=
RUB_ERROR_STACK_SIZE];<br>
=C2=A0static int grub_error_stack_pos;<br>
=C2=A0static int grub_error_stack_assert;<br>
<br>
+#ifdef grub_error<br>
+#undef grub_error<br>
+#endif<br>
+<br>
=C2=A0grub_err_t<br>
-grub_error (grub_err_t n, const char *fmt, ...)<br>
+grub_error (grub_err_t n, const char *file, const int line, const char *fm=
t, ...)<br>
=C2=A0{<br>
=C2=A0 =C2=A0va_list ap;<br>
+=C2=A0 int m;<br>
<br>
=C2=A0 =C2=A0grub_errno =3D n;<br>
<br>
+=C2=A0 m =3D grub_snprintf (grub_errmsg, sizeof (grub_errmsg), &quot;%s:%d=
:&quot;, file, line);<br>
+=C2=A0 if (m &lt; 0)<br>
+=C2=A0 =C2=A0 m =3D 0;<br>
+<br>
=C2=A0 =C2=A0va_start (ap, fmt);<br>
-=C2=A0 grub_vsnprintf (grub_errmsg, sizeof (grub_errmsg), _(fmt), ap);<br>
+=C2=A0 grub_vsnprintf (grub_errmsg + m, sizeof (grub_errmsg) - m, _(fmt), =
ap);<br>
=C2=A0 =C2=A0va_end (ap);<br>
<br>
=C2=A0 =C2=A0return n;<br>
diff --git a/include/grub/err.h b/include/grub/err.h<br>
index 202fa8a7ae..7530f58b29 100644<br>
--- a/include/grub/err.h<br>
+++ b/include/grub/err.h<br>
@@ -88,8 +88,12 @@ struct grub_error_saved<br>
=C2=A0extern grub_err_t EXPORT_VAR(grub_errno);<br>
=C2=A0extern char EXPORT_VAR(grub_errmsg)[GRUB_MAX_ERRMSG];<br>
<br>
-grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *fmt, ...)<br=
>
-=C2=A0 =C2=A0 __attribute__ ((format (GNU_PRINTF, 2, 3)));<br>
+grub_err_t EXPORT_FUNC(grub_error) (grub_err_t n, const char *file, const =
int line, const char *fmt, ...)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0__attribute__ ((format (GNU_PRINTF, 4, 5)));<br=
>
+<br>
+#define grub_error(n, fmt, ...) grub_error (n, __FILE__, __LINE__, fmt, ##=
__VA_ARGS__)<br>
+<br>
+<br>
=C2=A0void EXPORT_FUNC(grub_fatal) (const char *fmt, ...) __attribute__ ((n=
oreturn));<br>
=C2=A0void EXPORT_FUNC(grub_error_push) (void);<br>
=C2=A0int EXPORT_FUNC(grub_error_pop) (void);<br>
-- <br>
2.50.1<br>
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
</blockquote></div></div>

--000000000000fc0f30063fa3ff49--



--===============3991336922694651056==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3991336922694651056==--


