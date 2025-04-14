Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0BE3BC369B2
	for <grub-devel@archiver.kernel.org>; Mon, 14 Apr 2025 09:48:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4GQY-0007fW-DU; Mon, 14 Apr 2025 05:48:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4GPp-0007Nq-OI
 for grub-devel@gnu.org; Mon, 14 Apr 2025 05:47:50 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4GPn-0000ou-9f
 for grub-devel@gnu.org; Mon, 14 Apr 2025 05:47:45 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-30ddad694c1so40746791fa.2
 for <grub-devel@gnu.org>; Mon, 14 Apr 2025 02:47:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744624060; x=1745228860; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=KBCIe06GGFuV2ASWl129k+ZbAinc0UIXmvmvYCMQ+IM=;
 b=R/AzDF/9Ckxb1P96NeFCHVtvEEr/9/TaHs5S08SFYMIAb59Now53t1u91cGxzX8gAy
 xsubFAEk8Vfq6mGnDRaLjybrixPMSJq2YdN1k4x/SeYcHDZ6b5jzSqMhv5zUQucWzgOk
 VL4ZJbdJdg6ax1y4uZYYOFeU2iqPEkcFjDlx4IqWE/WW4dfDZNY9t6Tl5ahNprm3GEog
 MwkXIcVPlUsUsPqZWK5cRBYQWgeybTOACoWjafHt4AMxg/jkIQx7fpO/BszhWEzaphOj
 0ca6sAF2h7EOKOXJU3RHsXWPqwpvYGusJ2NBpwPVb+amTCSVgy6grwwvv4u57uE6Jyqe
 2QqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744624060; x=1745228860;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=KBCIe06GGFuV2ASWl129k+ZbAinc0UIXmvmvYCMQ+IM=;
 b=q2SwYrij0ZBqp6whWWrY1E0vi1t01PVaiZ45J4fZQrv+HiIhNq4grVgz+vCLqfwSYL
 6E6COsOTyYRGzQMUHDvxhBPtU+tB/+xfdVIy0kpNOB1Yh7LBrmPECt4Mhxkw69CsD0AS
 wb3PypAtPf2ZRusEYtSJit3JC0LvRVFDQ0F3Qh5dHZZyI/Bt00YNbI66Th2uH7woqqbh
 PHoSU4SJm258+l0si/jMkBEbres7RR3jQ26Zqs6BDB5UBJPEDaaSO6Wu3yR58XNXRB7+
 MA38ytsE2ULxzcc2BZATz2VRgEyH7xUijOKySlIXqyXPJvrxG82hynxCAz/X22tOdtbF
 1VzA==
X-Gm-Message-State: AOJu0YyWH8SCbuvZH73j3fSEke2QA4d1yxZhW7Rc8VtfS3KyRhcEOKeK
 /KEwBNqoRn1XLHJLlJhNC6dv2HWSpIc+ZHn/jxT1Yfaz4ATxbaLMOPQhQnEVQ0TZIdR3F6MKq68
 50HwRtR2jdfnPC1UCuNqH1175XNSfxQ==
X-Gm-Gg: ASbGncuS2n7AxE68pOdR/YJTyEGBgenMVWIGfQ785X4nx0FojNqvDlN/+RY7dH6G4lr
 Rqe42n8LbIgR3c64MDgkGh4orPZk5CBgShB2qJhjO72QD0zXOXErRfuz5HMs2bPB5jFbxrjzCyk
 uwP9h4S8xyOKKxhTqODO5UpU8=
X-Google-Smtp-Source: AGHT+IFfWrkAY+al6UzGS4hlgofPWlUS2aqoiHIj9vZNL/TXf0DeaERZjipdUkLoRWLjwJT4Hw0RMRTBT3xKEhzVj+A=
X-Received: by 2002:a05:651c:220a:b0:300:3307:389d with SMTP id
 38308e7fff4ca-310499faf74mr35711231fa.19.1744624059459; Mon, 14 Apr 2025
 02:47:39 -0700 (PDT)
MIME-Version: 1.0
References: <20240621081919.212329-1-rmetrich@redhat.com>
 <CA+tGYp7H2UxJFkSQQDW+rAUHrahi01VUyhR6=Y49qeSwHBhnLg@mail.gmail.com>
In-Reply-To: <CA+tGYp7H2UxJFkSQQDW+rAUHrahi01VUyhR6=Y49qeSwHBhnLg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 14 Apr 2025 12:47:29 +0300
X-Gm-Features: ATxdqUFcfNfxbkRTUFKdlD3AnBIsAK2Htuj6lAz9rLD-YDLpneZCp1vDtN96HAg
Message-ID: <CAEaD8JOpFMGEbPA9trqMPNkbaPXKKuOXdHc-8dwQ+PbYR5sP5Q@mail.gmail.com>
Subject: Re: [PATCH v1] grub-probe: detect DDF container similar to IMSM
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marta Lewandowska <mlewando@redhat.com>,
 =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>, 
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22f.google.com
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
Content-Type: multipart/mixed; boundary="===============6380717024936021428=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6380717024936021428==
Content-Type: multipart/alternative; boundary="00000000000054b03f0632b9f166"

--00000000000054b03f0632b9f166
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for bringing this up

Regards
Vladimir 'phcoder' Serbinenko

Le lun. 14 avr. 2025, 12:25, Marta Lewandowska via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> Hi Daniel, Vladimir,
> Could one of you please provide some feedback for Renaud's patch..?
>
> thanks!
> marta
>
> On Fri, Jun 21, 2024 at 10:21=E2=80=AFAM Renaud M=C3=A9trich <rmetrich@re=
dhat.com>
> wrote:
>
>> DDF and IMSM are very similar in handling, especially these should not
>> be considered as RAID abstraction.
>> This fixes the requirement of having a device map when probing DDF
>> containers.
>>
>> Fixes https://issues.redhat.com/browse/RHEL-44336
>>
>> Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
>> ---
>>  grub-core/osdep/linux/getroot.c | 19 +++++++++++++------
>>  1 file changed, 13 insertions(+), 6 deletions(-)
>>
>> diff --git a/grub-core/osdep/linux/getroot.c
>> b/grub-core/osdep/linux/getroot.c
>> index 7dd775d2a..0c6c12945 100644
>> --- a/grub-core/osdep/linux/getroot.c
>> +++ b/grub-core/osdep/linux/getroot.c
>> @@ -119,7 +119,7 @@ struct btrfs_ioctl_search_args {
>>                                 struct btrfs_ioctl_fs_info_args)
>>
>>  static int
>> -grub_util_is_imsm (const char *os_dev);
>> +grub_util_is_imsm_or_ddf (const char *os_dev);
>>
>>
>>  #define ESCAPED_PATH_MAX (4 * PATH_MAX)
>> @@ -635,10 +635,10 @@ out:
>>  }
>>
>>  static int
>> -grub_util_is_imsm (const char *os_dev)
>> +grub_util_is_imsm_or_ddf (const char *os_dev)
>>  {
>>    int retry;
>> -  int is_imsm =3D 0;
>> +  int is_imsm_or_ddf =3D 0;
>>    int container_seen =3D 0;
>>    const char *dev =3D os_dev;
>>
>> @@ -699,10 +699,17 @@ grub_util_is_imsm (const char *os_dev)
>>           if (strncmp (buf, "MD_METADATA=3Dimsm",
>>                        sizeof ("MD_METADATA=3Dimsm") - 1) =3D=3D 0)
>>             {
>> -             is_imsm =3D 1;
>> +             is_imsm_or_ddf =3D 1;
>>               grub_util_info ("%s is imsm", dev);
>>               break;
>>             }
>> +         if (strncmp (buf, "MD_METADATA=3Dddf",
>> +                      sizeof ("MD_METADATA=3Dddf") - 1) =3D=3D 0)
>> +           {
>> +             is_imsm_or_ddf =3D 1;
>> +             grub_util_info ("%s is ddf", dev);
>> +             break;
>> +           }
>>         }
>>
>>        free (buf);
>> @@ -713,7 +720,7 @@ grub_util_is_imsm (const char *os_dev)
>>
>>    if (dev !=3D os_dev)
>>      free ((void *) dev);
>> -  return is_imsm;
>> +  return is_imsm_or_ddf;
>>  }
>>
>>  char *
>> @@ -1078,7 +1085,7 @@ grub_util_get_dev_abstraction_os (const char
>> *os_dev)
>>
>>    /* Check for RAID.  */
>>    if (!strncmp (os_dev, "/dev/md", 7) && ! grub_util_device_is_mapped
>> (os_dev)
>> -      && !grub_util_is_imsm (os_dev))
>> +      && !grub_util_is_imsm_or_ddf (os_dev))
>>      return GRUB_DEV_ABSTRACTION_RAID;
>>    return GRUB_DEV_ABSTRACTION_NONE;
>>  }
>> --
>> 2.45.2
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

--00000000000054b03f0632b9f166
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Thank you for bringing this up</div><div><br></div><=
div data-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39=
; Serbinenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_conta=
iner"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 14 avr. 2025, 12:25, Ma=
rta Lewandowska via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">gr=
ub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex"><div dir=3D"ltr"><div>Hi Daniel, Vladimir,</div><div>Could one of=
 you please provide some feedback for Renaud&#39;s patch..?</div><div><br><=
/div><div>thanks!</div><div>marta</div></div><br><div class=3D"gmail_quote"=
><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Jun 21, 2024 at 10:21=E2=80=
=AFAM Renaud M=C3=A9trich &lt;<a href=3D"mailto:rmetrich@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">rmetrich@redhat.com</a>&gt; wrote:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex">DDF and IMSM are very sim=
ilar in handling, especially these should not<br>
be considered as RAID abstraction.<br>
This fixes the requirement of having a device map when probing DDF<br>
containers.<br>
<br>
Fixes <a href=3D"https://issues.redhat.com/browse/RHEL-44336" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://issues.redhat.com/browse/RHEL-44=
336</a><br>
<br>
Signed-off-by: Renaud M=C3=A9trich &lt;<a href=3D"mailto:rmetrich@redhat.co=
m" target=3D"_blank" rel=3D"noreferrer">rmetrich@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/osdep/linux/getroot.c | 19 +++++++++++++------<br>
=C2=A01 file changed, 13 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/grub-core/osdep/linux/getroot.c b/grub-core/osdep/linux/getroo=
t.c<br>
index 7dd775d2a..0c6c12945 100644<br>
--- a/grub-core/osdep/linux/getroot.c<br>
+++ b/grub-core/osdep/linux/getroot.c<br>
@@ -119,7 +119,7 @@ struct btrfs_ioctl_search_args {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct btrfs_ioctl_fs_info_args)<br>
<br>
=C2=A0static int<br>
-grub_util_is_imsm (const char *os_dev);<br>
+grub_util_is_imsm_or_ddf (const char *os_dev);<br>
<br>
<br>
=C2=A0#define ESCAPED_PATH_MAX (4 * PATH_MAX)<br>
@@ -635,10 +635,10 @@ out:<br>
=C2=A0}<br>
<br>
=C2=A0static int<br>
-grub_util_is_imsm (const char *os_dev)<br>
+grub_util_is_imsm_or_ddf (const char *os_dev)<br>
=C2=A0{<br>
=C2=A0 =C2=A0int retry;<br>
-=C2=A0 int is_imsm =3D 0;<br>
+=C2=A0 int is_imsm_or_ddf =3D 0;<br>
=C2=A0 =C2=A0int container_seen =3D 0;<br>
=C2=A0 =C2=A0const char *dev =3D os_dev;<br>
<br>
@@ -699,10 +699,17 @@ grub_util_is_imsm (const char *os_dev)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (strncmp (buf, &quot;MD_METADATA=3Dim=
sm&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0sizeof (&quot;MD_METADATA=3Dimsm&quot;) - 1) =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is_imsm =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is_imsm_or_ddf =3D 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;%s i=
s imsm&quot;, dev);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (strncmp (buf, &quot;MD_METADATA=3Ddd=
f&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sizeof (&quot;MD_METADATA=3Dddf&quot;) - 1) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is_imsm_or_ddf =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_info (&quot;%s i=
s ddf&quot;, dev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0free (buf);<br>
@@ -713,7 +720,7 @@ grub_util_is_imsm (const char *os_dev)<br>
<br>
=C2=A0 =C2=A0if (dev !=3D os_dev)<br>
=C2=A0 =C2=A0 =C2=A0free ((void *) dev);<br>
-=C2=A0 return is_imsm;<br>
+=C2=A0 return is_imsm_or_ddf;<br>
=C2=A0}<br>
<br>
=C2=A0char *<br>
@@ -1078,7 +1085,7 @@ grub_util_get_dev_abstraction_os (const char *os_dev)=
<br>
<br>
=C2=A0 =C2=A0/* Check for RAID.=C2=A0 */<br>
=C2=A0 =C2=A0if (!strncmp (os_dev, &quot;/dev/md&quot;, 7) &amp;&amp; ! gru=
b_util_device_is_mapped (os_dev)<br>
-=C2=A0 =C2=A0 =C2=A0 &amp;&amp; !grub_util_is_imsm (os_dev))<br>
+=C2=A0 =C2=A0 =C2=A0 &amp;&amp; !grub_util_is_imsm_or_ddf (os_dev))<br>
=C2=A0 =C2=A0 =C2=A0return GRUB_DEV_ABSTRACTION_RAID;<br>
=C2=A0 =C2=A0return GRUB_DEV_ABSTRACTION_NONE;<br>
=C2=A0}<br>
-- <br>
2.45.2<br>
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
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000054b03f0632b9f166--


--===============6380717024936021428==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6380717024936021428==--

