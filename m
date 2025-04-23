Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4E14C369CB
	for <grub-devel@archiver.kernel.org>; Wed, 23 Apr 2025 18:29:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7eqF-0006I2-0u; Wed, 23 Apr 2025 14:29:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1u7eqC-0006HJ-Vu
 for grub-devel@gnu.org; Wed, 23 Apr 2025 14:29:01 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1u7eq9-0008JL-22
 for grub-devel@gnu.org; Wed, 23 Apr 2025 14:29:00 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1745432935;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ucLUlVC3pPiyb8mQPOl65fTd65Ka/g/AFELrwnwwp8s=;
 b=i9atDsLsel3evLa9LY1enV9H9lm31y3lx3/jfJ1GM/1Q70yC5rXpygzvdnQ11Y4Dn15VyY
 VqRB3lMzolEGQsKMPw/hV+IIumXb+ON0c2ALxG4qlk2CWAwW4k9+PmcHviMrq6FtO2wxIn
 RT5LoubHut/sT1UD+DltWEEqdN8uxg0=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-353-hZIiwAVQOM-acA0J3ZxMBA-1; Wed, 23 Apr 2025 14:28:49 -0400
X-MC-Unique: hZIiwAVQOM-acA0J3ZxMBA-1
X-Mimecast-MFC-AGG-ID: hZIiwAVQOM-acA0J3ZxMBA_1745432929
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-6ed0cc28f7dso4015076d6.0
 for <grub-devel@gnu.org>; Wed, 23 Apr 2025 11:28:49 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745432929; x=1746037729;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=teGrYJsjDdV+n46K4W7DTrXHunqtbsU87Lp2lUukEpY=;
 b=Y72kDGEdyDWlaooPUX1Jm2z2QWSUS6970Cxb0n6f1chW7Wkdcpj/8myzUcj+/k5TkL
 lHM7EaqvV4MEXf1FHlC0psSwzedwhmye8GkcznwGz1P87/b9cKWe9rjJfIg8fTucBluI
 LZVMcpsYkmdx2guTyr8wAwY3lMlmDFm8qWRHnw/JZKMIzO8NH/s0zaPuuBbhgFJ3D2mP
 PtFaixtFwvSfBNipyAEm9+ZEgZGd4GIBhYGDeZ4gRqe7mh0vHYpdjH/WqiBzWQ34GlXz
 uMdWn5mdAgSp0TsXUF6GyqBeMhrjBs4dCv0WbVispM6m2fDrseazpMHBbeq47DJ2d33E
 8SMw==
X-Gm-Message-State: AOJu0YwO/hTm5P1H+PmuLWeDjzYLY48XiP9lDAr+OIRppJIt2NnGjH0Q
 HwDvmYh/M/hiPSVODboTOfuTemeRoqeYscA49RaFkEsR6tqIlL5MY/3iJNUZ7PWOypnvF/tXPy3
 8scwfRsqpg7Zk82h9DDNtl8CTfJjtKug2sCQimgzytt5mScgqs0Fzj7sql//qODJvZ9whd316bE
 zbBefFb8hXuH2/XloXQkkd1olXg7jCvQe9WA==
X-Gm-Gg: ASbGncuoTvmEfdXMuzKT5Q80oMD2PBa7KAG/Di26OhaaQlzovd5r3UyHVzud6l3oDM0
 ioRS+yRgP2BWSoQZ/vrdMO1a/LapwekI/x3vyOPP6Qy4YlB+UHcxlm5ktzXfUGWRWIn8iUPq+Vo
 UgUL03Fa2lpNxlVMYBe79IvT2b
X-Received: by 2002:a05:6214:1c8e:b0:6f2:a4cf:5fd9 with SMTP id
 6a1803df08f44-6f2c46b075bmr323987376d6.45.1745432929021; 
 Wed, 23 Apr 2025 11:28:49 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGPLhGzHM2gQrfwZmuzurKPqh1vUogNSPaDT+lO7c3Fn+Hxailp4KtWA6ee5D+/fpAexsX2uFWuXaUe8McObRU=
X-Received: by 2002:a05:6214:1c8e:b0:6f2:a4cf:5fd9 with SMTP id
 6a1803df08f44-6f2c46b075bmr323987086d6.45.1745432928580; Wed, 23 Apr 2025
 11:28:48 -0700 (PDT)
MIME-Version: 1.0
References: <20250411220105.311277-1-lsandova@redhat.com>
 <CAEaD8JOm542Uf=XsZsgN2YabL2nD+i3CHoDpgaBCeKZ7m-O6Lg@mail.gmail.com>
 <CACF7NTggHOuqC-35UaQvUQU6PdZ3qY6w6+uVd3ofdJ0Xhh6S2A@mail.gmail.com>
 <CAEaD8JNqSA2N_QsjCL43huPd3LuAX8JMUsGbBRjLCqNBXgt-KA@mail.gmail.com>
In-Reply-To: <CAEaD8JNqSA2N_QsjCL43huPd3LuAX8JMUsGbBRjLCqNBXgt-KA@mail.gmail.com>
Date: Wed, 23 Apr 2025 12:28:37 -0600
X-Gm-Features: ATxdqUH160gO8TkaRYBFnwivjfqn1aAPGw5xvOaTz_n5EOMdOiG38qZEItNHCIU
Message-ID: <CACF7NTj=ryK4+rztSx44qgrX2+T8hJ-DhmGJDqPFy2KN4Pq+1g@mail.gmail.com>
Subject: Re: [PATCH 1/2] Include function name on debug traces
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6-RgVDf51Jj18pSIYl_3WxHABCp2_M20vgyS6bTlX7k_1745432929
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.294,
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
Content-Type: multipart/mixed; boundary="===============3461946500426548107=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3461946500426548107==
Content-Type: multipart/alternative; boundary="000000000000b0108906337645a0"

--000000000000b0108906337645a0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Apr 23, 2025 at 10:30=E2=80=AFAM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> Le mer. 23 avr. 2025, 01:39, Leo Sandoval <lsandova@redhat.com> a =C3=A9c=
rit :
>
>>
>>
>> On Tue, Apr 15, 2025 at 9:28=E2=80=AFAM Vladimir 'phcoder' Serbinenko <
>> phcoder@gmail.com> wrote:
>>
>>> What is the code size increase on i386-pc? Did you test it? This is
>>> likely to result in a big one
>>>
>>
>> I did not test the binary size impact but  du'ing does not show
>> much degradation (around 24kb increase) on my fedora box
>>
>
> The size of modules is mostly irrelevant. What matters are the core sizes=
.
> ./grub-mkimage -O i386-pc -p /boot/grub -o core.img biosdisk part_msdos
> ext2
> Resulting core has to be under 31K for all the filesystems (replace ext2
> with different FS) except btrfs and zfs
>

Thanks for the pointers. These are the sizes then

-rw-r--r--. 1 root root 34K Apr 23 20:19 core-no-function-name.img
-rw-r--r--. 1 root root 35K Apr 23 20:20 core-with-function-name.img <---

(or in bytes

-rw-r--r--. 1 root root 34524 Apr 23 20:19 core-no-function-name.img
-rw-r--r--. 1 root root 34870 Apr 23 20:20 core-with-function-name.img
)

so, in both cases img files are both > 31K, so is there something am I
missing?

I used the command you suggested, same params.


>> before patch
>>
>> # du  /boot/grub2/
>> 3404 /boot/grub2/i386-pc
>> 5484 /boot/grub2/locale
>> 2344 /boot/grub2/fonts
>> 11252 /boot/grub2/
>>
>> with patch
>>
>> # du  /boot/grub2/
>> 3428 /boot/grub2/i386-pc
>> 5484 /boot/grub2/locale
>> 2344 /boot/grub2/fonts
>> 11276 /boot/grub2/
>>
>>
>>
>>
>>>
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
>>>
>>> Le sam. 12 avr. 2025, 01:03, Leo Sandoval via Grub-devel <
>>> grub-devel@gnu.org> a =C3=A9crit :
>>>
>>>> Together with the line number, the debug trace with the function name
>>>> provides a bit more context and could be useful when inspecting log.
>>>>
>>>> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
>>>> ---
>>>>  grub-core/kern/misc.c | 4 ++--
>>>>  include/grub/misc.h   | 5 +++--
>>>>  2 files changed, 5 insertions(+), 4 deletions(-)
>>>>
>>>> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
>>>> index 2b79223935..90c71d7cea 100644
>>>> --- a/grub-core/kern/misc.c
>>>> +++ b/grub-core/kern/misc.c
>>>> @@ -231,14 +231,14 @@ grub_debug_enabled (const char * condition)
>>>>  }
>>>>
>>>>  void
>>>> -grub_real_dprintf (const char *file, const int line, const char
>>>> *condition,
>>>> +grub_real_dprintf (const char *file, const char *function, const int
>>>> line, const char *condition,
>>>>                    const char *fmt, ...)
>>>>  {
>>>>    va_list args;
>>>>
>>>>    if (grub_debug_enabled (condition))
>>>>      {
>>>> -      grub_printf ("%s:%d:%s: ", file, line, condition);
>>>> +      grub_printf ("%s:%s:%d:%s: ", file, function, line, condition);
>>>>        va_start (args, fmt);
>>>>        grub_vprintf (fmt, args);
>>>>        va_end (args);
>>>> diff --git a/include/grub/misc.h b/include/grub/misc.h
>>>> index e087e7b3e8..881af5ca98 100644
>>>> --- a/include/grub/misc.h
>>>> +++ b/include/grub/misc.h
>>>> @@ -35,7 +35,7 @@
>>>>  #define ARRAY_SIZE(array) (sizeof (array) / sizeof (array[0]))
>>>>  #define COMPILE_TIME_ASSERT(cond) switch (0) { case 1: case !(cond): =
;
>>>> }
>>>>
>>>> -#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE,
>>>> __LINE__, condition, __VA_ARGS__)
>>>> +#define grub_dprintf(condition, ...) grub_real_dprintf(GRUB_FILE,
>>>> __FUNCTION__, __LINE__, condition, __VA_ARGS__)
>>>>
>>>>  void *EXPORT_FUNC(grub_memmove) (void *dest, const void *src,
>>>> grub_size_t n);
>>>>  char *EXPORT_FUNC(grub_strcpy) (char *dest, const char *src);
>>>> @@ -410,9 +410,10 @@ grub_puts (const char *s)
>>>>  int EXPORT_FUNC(grub_puts_) (const char *s);
>>>>  int EXPORT_FUNC(grub_debug_enabled) (const char *condition);
>>>>  void EXPORT_FUNC(grub_real_dprintf) (const char *file,
>>>> +                                     const int function,
>>>>                                       const int line,
>>>>                                       const char *condition,
>>>> -                                     const char *fmt, ...)
>>>> __attribute__ ((format (GNU_PRINTF, 4, 5)));
>>>> +                                     const char *fmt, ...)
>>>> __attribute__ ((format (GNU_PRINTF, 5, 6)));
>>>>  int EXPORT_FUNC(grub_printf) (const char *fmt, ...) __attribute__
>>>> ((format (GNU_PRINTF, 1, 2)));
>>>>  int EXPORT_FUNC(grub_printf_) (const char *fmt, ...) __attribute__
>>>> ((format (GNU_PRINTF, 1, 2)));
>>>>  int EXPORT_FUNC(grub_vprintf) (const char *fmt, va_list args);
>>>> --
>>>> 2.48.1
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>

--000000000000b0108906337645a0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Apr 23,=
 2025 at 10:30=E2=80=AFAM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=
=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div><div>=
<br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_at=
tr">Le mer. 23 avr. 2025, 01:39, Leo Sandoval &lt;<a href=3D"mailto:lsandov=
a@redhat.com" target=3D"_blank">lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D=
"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote"><div dir=3D=
"ltr" class=3D"gmail_attr">On Tue, Apr 15, 2025 at 9:28=E2=80=AFAM Vladimir=
 &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" rel=
=3D"noreferrer" target=3D"_blank">phcoder@gmail.com</a>&gt; wrote:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border=
-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto"><div>W=
hat is the code size increase on i386-pc? Did you test it? This is likely t=
o result in a big one</div></div></blockquote><div><br></div><div>I did not=
 test the binary size impact but=C2=A0 du&#39;ing does not show much=C2=A0d=
egradation (around 24kb increase) on my fedora box</div></div></div></block=
quote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">The size of=
 modules is mostly irrelevant. What matters are the core sizes.</div><div d=
ir=3D"auto">./grub-mkimage -O i386-pc -p /boot/grub -o core.img biosdisk pa=
rt_msdos ext2=C2=A0</div><div dir=3D"auto">Resulting core has to be under 3=
1K for all the filesystems (replace ext2 with different FS) except btrfs an=
d zfs</div></div></blockquote><div><br></div><div>Thanks for the pointers. =
These are the sizes then</div><div><br></div><div>-rw-r--r--. 1 root root 3=
4K Apr 23 20:19 core-no-function-name.img<br>-rw-r--r--. 1 root root 35K Ap=
r 23 20:20 core-with-function-name.img &lt;---=C2=A0</div><div><br></div><d=
iv>(or in bytes</div><div><br></div><div>-rw-r--r--. 1 root root 34524 Apr =
23 20:19 core-no-function-name.img<br>-rw-r--r--. 1 root root 34870 Apr 23 =
20:20 core-with-function-name.img<br></div><div>)</div><div>=C2=A0</div><di=
v>so, in both cases img files are both &gt; 31K, so is there something am I=
 missing?</div><div><br></div><div>I used the command you suggested, same p=
arams.</div><div><br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex=
"><div dir=3D"auto"><div dir=3D"auto"><div class=3D"gmail_quote"><blockquot=
e class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px s=
olid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmai=
l_quote"><div><br></div><div>before patch<br><br># du =C2=A0/boot/grub2/<br=
>3404=09/boot/grub2/i386-pc<br>5484=09/boot/grub2/locale<br>2344=09/boot/gr=
ub2/fonts<br>11252=09/boot/grub2/<br><br>with patch<br><br># du =C2=A0/boot=
/grub2/<br>3428=09/boot/grub2/i386-pc<br>5484=09/boot/grub2/locale<br>2344=
=09/boot/grub2/fonts<br>11276=09/boot/grub2/<br></div><div><br></div><div><=
br></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin=
:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"=
><div dir=3D"auto"><div><br></div><div>Regards<br>Vladimir &#39;phcoder&#39=
; Serbinenko<br></div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr"=
 class=3D"gmail_attr">Le sam. 12 avr. 2025, 01:03, Leo Sandoval via Grub-de=
vel &lt;<a href=3D"mailto:grub-devel@gnu.org" rel=3D"noreferrer" target=3D"=
_blank">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex">Together with the line number, the d=
ebug trace with the function name<br>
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
</blockquote></div></div>

--000000000000b0108906337645a0--



--===============3461946500426548107==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3461946500426548107==--


