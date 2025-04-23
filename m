Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50C86C369CB
	for <grub-devel@archiver.kernel.org>; Wed, 23 Apr 2025 16:30:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7czB-0005tN-TA; Wed, 23 Apr 2025 12:30:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u7cz9-0005r8-JX
 for grub-devel@gnu.org; Wed, 23 Apr 2025 12:30:07 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u7cz6-0003OK-SA
 for grub-devel@gnu.org; Wed, 23 Apr 2025 12:30:07 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-30c091b54aaso819931fa.3
 for <grub-devel@gnu.org>; Wed, 23 Apr 2025 09:30:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745425802; x=1746030602; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=chnfjaIZKc7jzfsxRnj0j5qOa+l1mOt2pdUADUJX4d0=;
 b=hKT1Cm14RGRSZEKYEs38Ri8vWfjt7z5GpeyJ4sGn8Xizuq2g1ZL2HtJyInzb9RTwgd
 4ecsyoot9ZCECfX0RUmJdNAK2LazQQ7Us0f9VxTF9PGdipHzCZd2U58Ztxlp/d7iDuX6
 Bgs553DAxcVWDw9lE8OOcmasRsfrkqsX1WgL6kjGuyDdiF6yzn6Uf5wfKI9LamDyOtDC
 uvyAslfiLwwNDV1wTRHTO3irwpBEYkdVmQVcDddrmL0QdjwYqQOqDeFf4RPkbvejejO1
 VCE7beJlkHqtMAo97ZMZ/oKLgwKLH1kKofro0tD7i5Vt4vLjZEKdnwAInb6ofYJMRgEy
 9xLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745425802; x=1746030602;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=chnfjaIZKc7jzfsxRnj0j5qOa+l1mOt2pdUADUJX4d0=;
 b=Dh14exwtfcaejzTAMsIWZu4fojNgsW4s34KZdPKr6gLs79GymfWIAkHk3ttENpEKpL
 NjY2FAcDnys4c+u7eRq5d3cCD6IgbNsAZJP5izUrjiuhBZ5VPmKk95EH/moavHb1Nqia
 r3Y4y4Qsxb81tFmxzXNUt8pP+9YVaR2avem9gFnF3hCrkPCucs3aLX8so/vnKW6SXWSw
 WOgJZNOC6ioQUHQWpbAiubaBfYIrhBRWn3nKL0kgS1i2Tk5CZWi/TVxEPmVA5FHwGKLD
 jLkXcveDNmpaR6/LaC0dVpTEcx6Qw4c2vUEQZXEL+qt9Ou07qIf8njLul/gKAwLIgXtt
 8NyA==
X-Gm-Message-State: AOJu0YwAjW6OzD7xyoMbf7bk+f9E3711kHDkQ04EsZGX9SzD9odozzCW
 u5n9AYhcueb+KtxF31l+u6hqxqnjsgdD9SNJB+ihLZ4EhSUUxARQL3o4PW9cH1wzW8YgyHfyM3k
 51wCm2kcxdCRP+vDIr1CVrKk+xEo928P1
X-Gm-Gg: ASbGncsw4LM7/qzs6D/6DUCAc7HyFSgv5QaONsHlFjgK+6/kZtfQzQmj2GUvJBQ/FDF
 VxbV65Q/G4gsMegFqS/4zGWs5yuSKK+TQ8VNLZes/EHDMu7s8BM0D7EfubulZn44PhQyw8bNxPK
 +XaneF/Ma/Dc6e9vgMet4TPik=
X-Google-Smtp-Source: AGHT+IHsz+o8O3IAfoYFSRX0OyycrqlpIHRlataes3ySh9XJldo8rpbhXnOlRgAZ+uhoA77xXOjpQuvqTdjk0rC60sY=
X-Received: by 2002:a2e:a99c:0:b0:30c:6f3a:dce9 with SMTP id
 38308e7fff4ca-310904dc6famr62223741fa.10.1745425801856; Wed, 23 Apr 2025
 09:30:01 -0700 (PDT)
MIME-Version: 1.0
References: <20250411220105.311277-1-lsandova@redhat.com>
 <CAEaD8JOm542Uf=XsZsgN2YabL2nD+i3CHoDpgaBCeKZ7m-O6Lg@mail.gmail.com>
 <CACF7NTggHOuqC-35UaQvUQU6PdZ3qY6w6+uVd3ofdJ0Xhh6S2A@mail.gmail.com>
In-Reply-To: <CACF7NTggHOuqC-35UaQvUQU6PdZ3qY6w6+uVd3ofdJ0Xhh6S2A@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 23 Apr 2025 19:29:52 +0300
X-Gm-Features: ATxdqUF1jN8WXgnfClUhmo5RGTL13X7xpu5w1WCcR062k7-C04PcsWn8rcxQCvc
Message-ID: <CAEaD8JNqSA2N_QsjCL43huPd3LuAX8JMUsGbBRjLCqNBXgt-KA@mail.gmail.com>
Subject: Re: [PATCH 1/2] Include function name on debug traces
To: Leo Sandoval <lsandova@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============0288618305261610643=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0288618305261610643==
Content-Type: multipart/alternative; boundary="000000000000e6d1070633749ca5"

--000000000000e6d1070633749ca5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 23 avr. 2025, 01:39, Leo Sandoval <lsandova@redhat.com> a =C3=A9cri=
t :

>
>
> On Tue, Apr 15, 2025 at 9:28=E2=80=AFAM Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
>> What is the code size increase on i386-pc? Did you test it? This is
>> likely to result in a big one
>>
>
> I did not test the binary size impact but  du'ing does not show
> much degradation (around 24kb increase) on my fedora box
>

The size of modules is mostly irrelevant. What matters are the core sizes.
./grub-mkimage -O i386-pc -p /boot/grub -o core.img biosdisk part_msdos
ext2
Resulting core has to be under 31K for all the filesystems (replace ext2
with different FS) except btrfs and zfs

>
> before patch
>
> # du  /boot/grub2/
> 3404 /boot/grub2/i386-pc
> 5484 /boot/grub2/locale
> 2344 /boot/grub2/fonts
> 11252 /boot/grub2/
>
> with patch
>
> # du  /boot/grub2/
> 3428 /boot/grub2/i386-pc
> 5484 /boot/grub2/locale
> 2344 /boot/grub2/fonts
> 11276 /boot/grub2/
>
>
>
>
>>
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>> Le sam. 12 avr. 2025, 01:03, Leo Sandoval via Grub-devel <
>> grub-devel@gnu.org> a =C3=A9crit :
>>
>>> Together with the line number, the debug trace with the function name
>>> provides a bit more context and could be useful when inspecting log.
>>>
>>> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
>>> ---
>>>  grub-core/kern/misc.c | 4 ++--
>>>  include/grub/misc.h   | 5 +++--
>>>  2 files changed, 5 insertions(+), 4 deletions(-)
>>>
>>> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
>>> index 2b79223935..90c71d7cea 100644
>>> --- a/grub-core/kern/misc.c
>>> +++ b/grub-core/kern/misc.c
>>> @@ -231,14 +231,14 @@ grub_debug_enabled (const char * condition)
>>>  }
>>>
>>>  void
>>> -grub_real_dprintf (const char *file, const int line, const char
>>> *condition,
>>> +grub_real_dprintf (const char *file, const char *function, const int
>>> line, const char *condition,
>>>                    const char *fmt, ...)
>>>  {
>>>    va_list args;
>>>
>>>    if (grub_debug_enabled (condition))
>>>      {
>>> -      grub_printf ("%s:%d:%s: ", file, line, condition);
>>> +      grub_printf ("%s:%s:%d:%s: ", file, function, line, condition);
>>>        va_start (args, fmt);
>>>        grub_vprintf (fmt, args);
>>>        va_end (args);
>>> diff --git a/include/grub/misc.h b/include/grub/misc.h
>>> index e087e7b3e8..881af5ca98 100644
>>> --- a/include/grub/misc.h
>>> +++ b/include/grub/misc.h
>>> @@ -35,7 +35,7 @@
>>>  #define ARRAY_SIZE(array) (sizeof (array) / sizeof (array[0]))
>>>  #define COMPILE_TIME_ASSERT(cond) switch (0) { case 1: case !(cond): ;=
 }
>>>
>>> -#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE,
>>> __LINE__, condition, __VA_ARGS__)
>>> +#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE,
>>> __FUNCTION__, __LINE__, condition, __VA_ARGS__)
>>>
>>>  void *EXPORT_FUNC(grub_memmove) (void *dest, const void *src,
>>> grub_size_t n);
>>>  char *EXPORT_FUNC(grub_strcpy) (char *dest, const char *src);
>>> @@ -410,9 +410,10 @@ grub_puts (const char *s)
>>>  int EXPORT_FUNC(grub_puts_) (const char *s);
>>>  int EXPORT_FUNC(grub_debug_enabled) (const char *condition);
>>>  void EXPORT_FUNC(grub_real_dprintf) (const char *file,
>>> +                                     const int function,
>>>                                       const int line,
>>>                                       const char *condition,
>>> -                                     const char *fmt, ...)
>>> __attribute__ ((format (GNU_PRINTF, 4, 5)));
>>> +                                     const char *fmt, ...)
>>> __attribute__ ((format (GNU_PRINTF, 5, 6)));
>>>  int EXPORT_FUNC(grub_printf) (const char *fmt, ...) __attribute__
>>> ((format (GNU_PRINTF, 1, 2)));
>>>  int EXPORT_FUNC(grub_printf_) (const char *fmt, ...) __attribute__
>>> ((format (GNU_PRINTF, 1, 2)));
>>>  int EXPORT_FUNC(grub_vprintf) (const char *fmt, va_list args);
>>> --
>>> 2.48.1
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>

--000000000000e6d1070633749ca5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><br><div class=3D"gmail_quote gmail_q=
uote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 23 avr. 2025,=
 01:39, Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com">lsandova@re=
dhat.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote=
"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Apr 15, 2025 at 9:28=E2=80=
=AFAM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@g=
mail.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt; wr=
ote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D=
"auto"><div>What is the code size increase on i386-pc? Did you test it? Thi=
s is likely to result in a big one</div></div></blockquote><div><br></div><=
div>I did not test the binary size impact but=C2=A0 du&#39;ing does not sho=
w much=C2=A0degradation (around 24kb increase) on my fedora box</div></div>=
</div></blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto=
">The size of modules is mostly irrelevant. What matters are the core sizes=
.</div><div dir=3D"auto">./grub-mkimage -O i386-pc -p /boot/grub -o core.im=
g biosdisk part_msdos ext2=C2=A0</div><div dir=3D"auto">Resulting core has =
to be under 31K for all the filesystems (replace ext2 with different FS) ex=
cept btrfs and zfs</div><div dir=3D"auto"><div class=3D"gmail_quote gmail_q=
uote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div class=
=3D"gmail_quote"><div><br></div><div>before patch<br><br># du =C2=A0/boot/g=
rub2/<br>3404	/boot/grub2/i386-pc<br>5484	/boot/grub2/locale<br>2344	/boot/=
grub2/fonts<br>11252	/boot/grub2/<br><br>with patch<br><br># du =C2=A0/boot=
/grub2/<br>3428	/boot/grub2/i386-pc<br>5484	/boot/grub2/locale<br>2344	/boo=
t/grub2/fonts<br>11276	/boot/grub2/<br></div><div><br></div><div><br></div>=
<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=
=3D"auto"><div><br></div><div>Regards<br>Vladimir &#39;phcoder&#39; Serbine=
nko<br></div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D=
"gmail_attr">Le sam. 12 avr. 2025, 01:03, Leo Sandoval via Grub-devel &lt;<=
a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">g=
rub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex">Together with the line number, the debug trac=
e with the function name<br>
provides a bit more context and could be useful when inspecting log.<br>
<br>
Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" rel=
=3D"noreferrer noreferrer" target=3D"_blank">lsandova@redhat.com</a>&gt;<br=
>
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
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div>
</blockquote></div></div>
</blockquote></div></div></div>

--000000000000e6d1070633749ca5--


--===============0288618305261610643==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0288618305261610643==--

