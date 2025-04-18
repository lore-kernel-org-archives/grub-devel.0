Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E1C0AC369AB
	for <grub-devel@archiver.kernel.org>; Fri, 18 Apr 2025 15:48:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5nwx-0007DV-I8; Fri, 18 Apr 2025 11:48:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u5nwt-00075d-Ea
 for grub-devel@gnu.org; Fri, 18 Apr 2025 11:48:16 -0400
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u5nwr-0002KS-5U
 for grub-devel@gnu.org; Fri, 18 Apr 2025 11:48:15 -0400
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-30bef9b04adso19438441fa.1
 for <grub-devel@gnu.org>; Fri, 18 Apr 2025 08:48:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744991290; x=1745596090; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=esOo8jMAFR4CD1KrfMO7TxWQ0B+L9xvVo2fl5gL9n4Y=;
 b=fQ19LzLjOEKAhOA+VmLrzlxZq39gIydflv5jCHFJ+7GpAK0faKTA67osk0F4kKPJK8
 Dx8yYTFxLri5ThOEU9FZ5Ew+YSddMb6+lEYhonfXSH74qpmcNRObqzDzvr62hkf0CJ0b
 UIj0tL/jCi9+b9OJlHAcJ/QrupSmP8Ovb5MIGZcxstrB8ESYUlHHMkchQ974eGEN9hmQ
 Y9gnM0xSbxnxj/R7gg4tPkEeOvmxGViodmLCg1zJq6QiqEqdtPbWqsmuGB2+jb2ZDnmT
 iDOUUkiAFGsQ7xkoj0lvoqvvJ50b7VMJCtBEBJKkN50gPvaktY9wmni/S+jpl7/xoRoK
 iX4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744991290; x=1745596090;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=esOo8jMAFR4CD1KrfMO7TxWQ0B+L9xvVo2fl5gL9n4Y=;
 b=MPt8s3yLwaIRfV3ZshYkIAbThOX+Ck864IWag5bz+NnD88nM4vmxS6qnS9mqNRDqf9
 0lacNRnjd8NHmEhInS23n6qlurt8Ql9NuYlnKg8HXcTsZUUaalUt+nmSmetcWEMq3Raq
 FOxXbtiauSx6N4TiN2fjnP+AUJUBcoF5twv5J7pV8l0k903Q0Nq5meb94PFs9dKV3rca
 P1L/Tf00NbvHBLweB+2Pxwxn9BcNLlORmTvspXqy4AxkT7aHRofb9zvOicnoQx24u8F7
 1GKjrfxUqqfO2+RsiFP9g4jWdKYlAcSI/4PBc+0qLNZtVFTDLIZMUjUeJguXYJAhHLyK
 JcSQ==
X-Gm-Message-State: AOJu0YyY05zUV1PzXJA03oyD621UeDe/nqtLqw0x96mzEdGSef1POHO5
 u6Xd8QpZ1bGKgyEUY2pd29xm9XpWh/KCov7qpcwQg4iHxH0CGGIdBi1b8t0l+Psy5kMz673BuwE
 ebwpWuH3js2B0DpdhKS2jm78ggbRepw==
X-Gm-Gg: ASbGncvM/1UMoBpGRwsHlJ9TeqxcqW4j6Yntlj+C35lKdi48Rwhuy8XsZE8SpIJAqul
 BocKQmi0qDRG2QDk5vu6obMCUcyodlvVnQXcbVp+FDAtqCMCZdQbKteVz4GWLnZbd3mYknXkL0a
 noN2TMR2/jSSCcuTF8RebFwVlIY6PFgbnJ+A==
X-Google-Smtp-Source: AGHT+IEmWcubookDSu963rlU2lmCyHjW9+GZtRHWEiZQtMH1mpMSdMT4MoTrcubctee185C4DYogkJrzsivCWaqsv0M=
X-Received: by 2002:a2e:bea3:0:b0:310:856b:6862 with SMTP id
 38308e7fff4ca-310904dae54mr8982901fa.12.1744991289753; Fri, 18 Apr 2025
 08:48:09 -0700 (PDT)
MIME-Version: 1.0
References: <20250411103820.108548-1-tobias.heider@canonical.com>
 <CAEaD8JMqxzDSRh4tuM7xCP-gLsWU5bPt_QTPdvRnW429DeCVvA@mail.gmail.com>
In-Reply-To: <CAEaD8JMqxzDSRh4tuM7xCP-gLsWU5bPt_QTPdvRnW429DeCVvA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 18 Apr 2025 18:47:59 +0300
X-Gm-Features: ATxdqUEGfw9VJ6-B5_4-4KacgQ5EQk8miK0mxsIUWuPD-Ktl_LRp4O-VWz4AFnw
Message-ID: <CAEaD8JPOg9ES3-c1Y7kgBzAin_z75cVh1Hzimp0etOzF8BXefw@mail.gmail.com>
Subject: Re: [PATCH] kern/efi/mm: try allocating in the lower 4GB first
To: Tobias Heider <tobias.heider@canonical.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>, steev@kali.org
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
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
Content-Type: multipart/mixed; boundary="===============6768095804433762655=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6768095804433762655==
Content-Type: multipart/alternative; boundary="000000000000f647d106330f71c6"

--000000000000f647d106330f71c6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Can you run lsefimmap and lspaging on the system in question? lspaging
patch is in neighboring thread

Regards
Vladimir 'phcoder' Serbinenko

Le ven. 11 avr. 2025, 14:01, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> a =C3=A9crit :

> How early is this bug? Do you see "Welcome to GRUB"? Does recompiling wit=
h
> fPIC help? Do you have memory map dump and paging table dump?
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Le ven. 11 avr. 2025, 13:39, Tobias Heider <tobias.heider@canonical.com>
> a =C3=A9crit :
>
>> On arm64 we can't restrict memory usage below 0xffffffff as we do
>> on x86 because there is no guarantee memory in that range exists
>> at all (an example is Apple Silicon).
>> Instead, try to allocate in the lower 4GB range first and fall
>> back to the entire available address space if that did not work.
>>
>> This fixes a bug on Snapdragon X Elite devices such as the Lenovo
>> Thinkpad T14s which crashes when accessing memory above 0xffffffff.
>>
>> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
>> ---
>>
>>  For previous discussion see
>>  https://lists.gnu.org/archive/html/grub-devel/2025-04/msg00072.html
>>
>>  In contrast to the previous patch this one affects all archs.
>>  It seems generally safe not to limit it to arm64 with the fallback
>>  to the old behaviour but I'd be interested to hear if there are any
>>  concerns.
>>  Tested on a Snapdragon X Elite and Macbook M2 Air.
>>
>>  grub-core/kern/efi/mm.c | 16 +++++++++++++---
>>  1 file changed, 13 insertions(+), 3 deletions(-)
>>
>> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
>> index df238b165..029d975dd 100644
>> --- a/grub-core/kern/efi/mm.c
>> +++ b/grub-core/kern/efi/mm.c
>> @@ -168,9 +168,19 @@ grub_efi_allocate_pages_real
>> (grub_efi_physical_address_t address,
>>  void *
>>  grub_efi_allocate_any_pages (grub_efi_uintn_t pages)
>>  {
>> -  return grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS,
>> -                                      pages,
>> GRUB_EFI_ALLOCATE_MAX_ADDRESS,
>> -                                      GRUB_EFI_LOADER_DATA);
>> +  void *ret;
>> +
>> +  ret =3D grub_efi_allocate_pages_real (0xffffffff,
>> +                                     pages,
>> GRUB_EFI_ALLOCATE_MAX_ADDRESS,
>> +                                     GRUB_EFI_LOADER_DATA);
>> +  if (ret =3D=3D NULL)
>> +    {
>> +      grub_errno =3D GRUB_ERR_NONE;
>> +      ret =3D grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS=
,
>> +                                         pages,
>> GRUB_EFI_ALLOCATE_MAX_ADDRESS,
>> +                                         GRUB_EFI_LOADER_DATA);
>> +    }
>> +  return ret;
>>  }
>>
>>  void *
>> --
>> 2.48.1
>>
>>

--000000000000f647d106330f71c6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div>Can you run lsefimmap and lspaging on the syste=
m in question? lspaging patch is in neighboring thread</div><div><br></div>=
<div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#3=
9; Serbinenko<br></div><br><div class=3D"gmail_quote gmail_quote_container"=
><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 11 avr. 2025, 14:01, Vladimi=
r &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phc=
oder@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex"><div dir=3D"auto"><div>How early is this bug? Do you see &quot;Welc=
ome to GRUB&quot;? Does recompiling with fPIC help? Do you have memory map =
dump and paging table dump?</div><div><br></div><div data-smartmail=3D"gmai=
l_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div></di=
v><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le v=
en. 11 avr. 2025, 13:39, Tobias Heider &lt;<a href=3D"mailto:tobias.heider@=
canonical.com" target=3D"_blank" rel=3D"noreferrer">tobias.heider@canonical=
.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On=
 arm64 we can&#39;t restrict memory usage below 0xffffffff as we do<br>
on x86 because there is no guarantee memory in that range exists<br>
at all (an example is Apple Silicon).<br>
Instead, try to allocate in the lower 4GB range first and fall<br>
back to the entire available address space if that did not work.<br>
<br>
This fixes a bug on Snapdragon X Elite devices such as the Lenovo<br>
Thinkpad T14s which crashes when accessing memory above 0xffffffff.<br>
<br>
Signed-off-by: Tobias Heider &lt;<a href=3D"mailto:tobias.heider@canonical.=
com" rel=3D"noreferrer noreferrer" target=3D"_blank">tobias.heider@canonica=
l.com</a>&gt;<br>
---<br>
<br>
=C2=A0For previous discussion see<br>
=C2=A0<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2025-04/msg0=
0072.html" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blank">https=
://lists.gnu.org/archive/html/grub-devel/2025-04/msg00072.html</a><br>
<br>
=C2=A0In contrast to the previous patch this one affects all archs.<br>
=C2=A0It seems generally safe not to limit it to arm64 with the fallback<br=
>
=C2=A0to the old behaviour but I&#39;d be interested to hear if there are a=
ny<br>
=C2=A0concerns.<br>
=C2=A0Tested on a Snapdragon X Elite and Macbook M2 Air.<br>
<br>
=C2=A0grub-core/kern/efi/mm.c | 16 +++++++++++++---<br>
=C2=A01 file changed, 13 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index df238b165..029d975dd 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -168,9 +168,19 @@ grub_efi_allocate_pages_real (grub_efi_physical_addres=
s_t address,<br>
=C2=A0void *<br>
=C2=A0grub_efi_allocate_any_pages (grub_efi_uintn_t pages)<br>
=C2=A0{<br>
-=C2=A0 return grub_efi_allocate_pages_real (GRUB_EFI_MAX_USABLE_ADDRESS,<b=
r>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pages, GRUB_EFI=
_ALLOCATE_MAX_ADDRESS,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI_LOADER=
_DATA);<br>
+=C2=A0 void *ret;<br>
+<br>
+=C2=A0 ret =3D grub_efi_allocate_pages_real (0xffffffff,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pages, GRUB_EFI_=
ALLOCATE_MAX_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_EFI_LOADER_=
DATA);<br>
+=C2=A0 if (ret =3D=3D NULL)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 =C2=A0 ret =3D grub_efi_allocate_pages_real (GRUB_EFI_MAX_US=
ABLE_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pa=
ges, GRUB_EFI_ALLOCATE_MAX_ADDRESS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GR=
UB_EFI_LOADER_DATA);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 return ret;<br>
=C2=A0}<br>
<br>
=C2=A0void *<br>
-- <br>
2.48.1<br>
<br>
</blockquote></div>
</blockquote></div></div></div>

--000000000000f647d106330f71c6--


--===============6768095804433762655==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6768095804433762655==--

