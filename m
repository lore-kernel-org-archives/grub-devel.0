Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D2706C369C2
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 22:39:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7MGw-0007Gs-Nw; Tue, 22 Apr 2025 18:39:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1u7MGv-0007FZ-B8
 for grub-devel@gnu.org; Tue, 22 Apr 2025 18:39:21 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1u7MGs-0002Xu-EF
 for grub-devel@gnu.org; Tue, 22 Apr 2025 18:39:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1745361554;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=n8XLdo4QSV15XWQQbF6D2DpSZvXoaDlxAaYEtVDT1d8=;
 b=V8hopXOQ295hRKmcq9kyQGyDKXbrONdCFP826xwWFIXnfUScfA1VKo1JIUfOWxOJBmL2y9
 FwVnkkVi+cTFElnBlNbZZOM/siBbu7dJk7Rx7zchvf4tneC0XkBM2UEt2mljRXCm8pV64B
 XwbAYWf1y4eUvz7Z3NpvMtGlGIV3Zu4=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-54--H-dJU5jNhCSHrlZf8UZaA-1; Tue, 22 Apr 2025 18:39:12 -0400
X-MC-Unique: -H-dJU5jNhCSHrlZf8UZaA-1
X-Mimecast-MFC-AGG-ID: -H-dJU5jNhCSHrlZf8UZaA_1745361552
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-6eeb5e86c5fso64751246d6.1
 for <grub-devel@gnu.org>; Tue, 22 Apr 2025 15:39:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745361552; x=1745966352;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=xCpN4wbwTLM64GKxidmLVqJ6SP2XUOYrP8hy3h6Kfj4=;
 b=EMov3DkaN9scif0yd9UL3oblpxqxBdZ3LtyQZg9+yCtVv8yNHArVP7fl0BmVKPvukQ
 50JxvwoCZ5X0vNRF1nJTsFpR832YdMsIc+KiMLgun1/9KmEZep1WuuOOyHhoWNqW4ClT
 G2ZggvVziW4Dfb+RedakKqIleKRc0a8SjJRkjZf8EBayQdGPcIy+rvFXo6QiS5VIlLIG
 iUdJ2QKzug83cdalbivNilEmpDy/ShdbEwtVwCRpHAx9HLguH9uJANKhHNHdsqpqhBXV
 nieZgL5tOW/XiRyPcXgVHDKsFWCbA4XHbYDMBXTFtuqq9nembaDq4TzR7JpUbhwiG5JD
 Nyrg==
X-Gm-Message-State: AOJu0YwjAunldzWnKun4d6hQKsPwMRBLm10mqIc/LRAi4PSlqOYdkYW7
 hpOTkKTviuMWw3eeStg8Qid5gINLq5tHoUC5bykvMHMrLBM2nI+o0KbILcRbSrtKFwdy6e3qvY8
 u6g+EqNKD8zCwaNniR0kPklWKBv3GUTFsyTKJVOIaRqptvOhyLyoEeajEpk119b+IrZwIU4Lf8q
 Rslrwa2iHg4YyT2DQBSSMUYVqDe6MnGi4umg==
X-Gm-Gg: ASbGncuzEWFnYTcz2lH0OrTHrKqM1PQsAAl9tX7J+x8kZGsCZmehJCkINIhCskVi2Jy
 zukJxqU+GovHD+ikFkkr/dx/bN2S9VJjF3aais7q+nlCqj/HKYtmchJM2CI/zct8HEf5uHgxhy/
 rWVoxLi27PoCKgB6o25AUG1uN3
X-Received: by 2002:a05:6214:4004:b0:6ea:d393:962b with SMTP id
 6a1803df08f44-6f2c4577a9dmr251081486d6.22.1745361552308; 
 Tue, 22 Apr 2025 15:39:12 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IE6v+0E2C+OF+c8nBo97sVHjjbXNPj3u1/XoqXvWanN81aY5EzwQy4hcNN/UL6UdmVAyQCORZEwRVjaqG4DlRQ=
X-Received: by 2002:a05:6214:4004:b0:6ea:d393:962b with SMTP id
 6a1803df08f44-6f2c4577a9dmr251081226d6.22.1745361551875; Tue, 22 Apr 2025
 15:39:11 -0700 (PDT)
MIME-Version: 1.0
References: <20250411220105.311277-1-lsandova@redhat.com>
 <CAEaD8JOm542Uf=XsZsgN2YabL2nD+i3CHoDpgaBCeKZ7m-O6Lg@mail.gmail.com>
In-Reply-To: <CAEaD8JOm542Uf=XsZsgN2YabL2nD+i3CHoDpgaBCeKZ7m-O6Lg@mail.gmail.com>
Date: Tue, 22 Apr 2025 16:39:00 -0600
X-Gm-Features: ATxdqUEXmMP5drGdnLOGXdcpjTMxzojggQ9wvbmB6zya7Xd2TZ6hTadPDZmPSsA
Message-ID: <CACF7NTggHOuqC-35UaQvUQU6PdZ3qY6w6+uVd3ofdJ0Xhh6S2A@mail.gmail.com>
Subject: Re: [PATCH 1/2] Include function name on debug traces
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 7fbSOLSgwPXLQ9B6zFG5K1m9SWwqwLx1yoIv6IhjH-s_1745361552
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.411,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2199016373367554364=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2199016373367554364==
Content-Type: multipart/alternative; boundary="0000000000004df360063365a7d9"

--0000000000004df360063365a7d9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Apr 15, 2025 at 9:28=E2=80=AFAM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> What is the code size increase on i386-pc? Did you test it? This is likel=
y
> to result in a big one
>

I did not test the binary size impact but  du'ing does not show
much degradation (around 24kb increase) on my fedora box

before patch

# du  /boot/grub2/
3404 /boot/grub2/i386-pc
5484 /boot/grub2/locale
2344 /boot/grub2/fonts
11252 /boot/grub2/

with patch

# du  /boot/grub2/
3428 /boot/grub2/i386-pc
5484 /boot/grub2/locale
2344 /boot/grub2/fonts
11276 /boot/grub2/




>
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Le sam. 12 avr. 2025, 01:03, Leo Sandoval via Grub-devel <
> grub-devel@gnu.org> a =C3=A9crit :
>
>> Together with the line number, the debug trace with the function name
>> provides a bit more context and could be useful when inspecting log.
>>
>> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
>> ---
>>  grub-core/kern/misc.c | 4 ++--
>>  include/grub/misc.h   | 5 +++--
>>  2 files changed, 5 insertions(+), 4 deletions(-)
>>
>> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
>> index 2b79223935..90c71d7cea 100644
>> --- a/grub-core/kern/misc.c
>> +++ b/grub-core/kern/misc.c
>> @@ -231,14 +231,14 @@ grub_debug_enabled (const char * condition)
>>  }
>>
>>  void
>> -grub_real_dprintf (const char *file, const int line, const char
>> *condition,
>> +grub_real_dprintf (const char *file, const char *function, const int
>> line, const char *condition,
>>                    const char *fmt, ...)
>>  {
>>    va_list args;
>>
>>    if (grub_debug_enabled (condition))
>>      {
>> -      grub_printf ("%s:%d:%s: ", file, line, condition);
>> +      grub_printf ("%s:%s:%d:%s: ", file, function, line, condition);
>>        va_start (args, fmt);
>>        grub_vprintf (fmt, args);
>>        va_end (args);
>> diff --git a/include/grub/misc.h b/include/grub/misc.h
>> index e087e7b3e8..881af5ca98 100644
>> --- a/include/grub/misc.h
>> +++ b/include/grub/misc.h
>> @@ -35,7 +35,7 @@
>>  #define ARRAY_SIZE(array) (sizeof (array) / sizeof (array[0]))
>>  #define COMPILE_TIME_ASSERT(cond) switch (0) { case 1: case !(cond): ; =
}
>>
>> -#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE,
>> __LINE__, condition, __VA_ARGS__)
>> +#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE,
>> __FUNCTION__, __LINE__, condition, __VA_ARGS__)
>>
>>  void *EXPORT_FUNC(grub_memmove) (void *dest, const void *src,
>> grub_size_t n);
>>  char *EXPORT_FUNC(grub_strcpy) (char *dest, const char *src);
>> @@ -410,9 +410,10 @@ grub_puts (const char *s)
>>  int EXPORT_FUNC(grub_puts_) (const char *s);
>>  int EXPORT_FUNC(grub_debug_enabled) (const char *condition);
>>  void EXPORT_FUNC(grub_real_dprintf) (const char *file,
>> +                                     const int function,
>>                                       const int line,
>>                                       const char *condition,
>> -                                     const char *fmt, ...) __attribute_=
_
>> ((format (GNU_PRINTF, 4, 5)));
>> +                                     const char *fmt, ...) __attribute_=
_
>> ((format (GNU_PRINTF, 5, 6)));
>>  int EXPORT_FUNC(grub_printf) (const char *fmt, ...) __attribute__
>> ((format (GNU_PRINTF, 1, 2)));
>>  int EXPORT_FUNC(grub_printf_) (const char *fmt, ...) __attribute__
>> ((format (GNU_PRINTF, 1, 2)));
>>  int EXPORT_FUNC(grub_vprintf) (const char *fmt, va_list args);
>> --
>> 2.48.1
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>

--0000000000004df360063365a7d9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Apr 15,=
 2025 at 9:28=E2=80=AFAM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=
=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div>What =
is the code size increase on i386-pc? Did you test it? This is likely to re=
sult in a big one</div></div></blockquote><div><br></div><div>I did not tes=
t the binary size impact but=C2=A0 du&#39;ing does not show much=C2=A0degra=
dation (around 24kb increase) on my fedora box</div><div><br></div><div>bef=
ore patch<br><br># du =C2=A0/boot/grub2/<br>3404=09/boot/grub2/i386-pc<br>5=
484=09/boot/grub2/locale<br>2344=09/boot/grub2/fonts<br>11252=09/boot/grub2=
/<br><br>with patch<br><br># du =C2=A0/boot/grub2/<br>3428=09/boot/grub2/i3=
86-pc<br>5484=09/boot/grub2/locale<br>2344=09/boot/grub2/fonts<br>11276=09/=
boot/grub2/<br></div><div><br></div><div><br></div><div>=C2=A0</div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1p=
x solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div><br></div=
><div>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></div><br><=
div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le sam. 12 =
avr. 2025, 01:03, Leo Sandoval via Grub-devel &lt;<a href=3D"mailto:grub-de=
vel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Together wi=
th the line number, the debug trace with the function name<br>
provides a bit more context and could be useful when inspecting log.<br>
<br>
Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" rel=
=3D"noreferrer" target=3D"_blank">lsandova@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/misc.c | 4 ++--<br>
=C2=A0include/grub/misc.h=C2=A0 =C2=A0| 5 +++--<br>
=C2=A02 files changed, 5 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
index 2b79223935..90c71d7cea 100644<br>
--- a/grub-core/kern/misc.c<br>
+++ b/grub-core/kern/misc.c<br>
@@ -231,14 +231,14 @@ grub_debug_enabled (const char * condition)<br>
=C2=A0}<br>
<br>
=C2=A0void<br>
-grub_real_dprintf (const char *file, const int line, const char *condition=
,<br>
+grub_real_dprintf (const char *file, const char *function, const int line,=
 const char *condition,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const =
char *fmt, ...)<br>
=C2=A0{<br>
=C2=A0 =C2=A0va_list args;<br>
<br>
=C2=A0 =C2=A0if (grub_debug_enabled (condition))<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;%s:%d:%s: &quot;, file, line, cond=
ition);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;%s:%s:%d:%s: &quot;, file, functio=
n, line, condition);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0va_start (args, fmt);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_vprintf (fmt, args);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0va_end (args);<br>
diff --git a/include/grub/misc.h b/include/grub/misc.h<br>
index e087e7b3e8..881af5ca98 100644<br>
--- a/include/grub/misc.h<br>
+++ b/include/grub/misc.h<br>
@@ -35,7 +35,7 @@<br>
=C2=A0#define ARRAY_SIZE(array) (sizeof (array) / sizeof (array[0]))<br>
=C2=A0#define COMPILE_TIME_ASSERT(cond) switch (0) { case 1: case !(cond): =
; }<br>
<br>
-#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE, __LINE__=
, condition, __VA_ARGS__)<br>
+#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE, __FUNCTI=
ON__, __LINE__, condition, __VA_ARGS__)<br>
<br>
=C2=A0void *EXPORT_FUNC(grub_memmove) (void *dest, const void *src, grub_si=
ze_t n);<br>
=C2=A0char *EXPORT_FUNC(grub_strcpy) (char *dest, const char *src);<br>
@@ -410,9 +410,10 @@ grub_puts (const char *s)<br>
=C2=A0int EXPORT_FUNC(grub_puts_) (const char *s);<br>
=C2=A0int EXPORT_FUNC(grub_debug_enabled) (const char *condition);<br>
=C2=A0void EXPORT_FUNC(grub_real_dprintf) (const char *file,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const int functi=
on,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const int line,=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *con=
dition,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *fmt,=
 ...) __attribute__ ((format (GNU_PRINTF, 4, 5)));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *fmt,=
 ...) __attribute__ ((format (GNU_PRINTF, 5, 6)));<br>
=C2=A0int EXPORT_FUNC(grub_printf) (const char *fmt, ...) __attribute__ ((f=
ormat (GNU_PRINTF, 1, 2)));<br>
=C2=A0int EXPORT_FUNC(grub_printf_) (const char *fmt, ...) __attribute__ ((=
format (GNU_PRINTF, 1, 2)));<br>
=C2=A0int EXPORT_FUNC(grub_vprintf) (const char *fmt, va_list args);<br>
-- <br>
2.48.1<br>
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

--0000000000004df360063365a7d9--



--===============2199016373367554364==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2199016373367554364==--


