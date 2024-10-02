Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 306F0CEACF3
	for <grub-devel@archiver.kernel.org>; Wed,  2 Oct 2024 17:52:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sw3WL-00078d-1r; Wed, 02 Oct 2024 13:52:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sw3WJ-00075X-EQ
 for grub-devel@gnu.org; Wed, 02 Oct 2024 13:52:15 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sw3WH-0003oX-Mm
 for grub-devel@gnu.org; Wed, 02 Oct 2024 13:52:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727891531;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9PrslVd/rnbthW5iGB90ntR98Wr0AwPISp7IwDmlp6w=;
 b=NrLF70XcKvqoH1RpKb4RxAfRtMFvx/PO9BvjPmn4dK11n3GiPRoyHBIgndu69rVgqo0nqr
 rzuGWZUmzWPd5vdIC2B+TvA7DEBpadJdqYAlVv4jplrDr8QSoTI1xmLZgfuafWYiwuZtZw
 kssPkT0sGryJyJUkdqN4kb+a6M1h4bM=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-463-J7e_NiqmPDm7iprvJAW0Lg-1; Wed, 02 Oct 2024 13:52:09 -0400
X-MC-Unique: J7e_NiqmPDm7iprvJAW0Lg-1
Received: by mail-vk1-f197.google.com with SMTP id
 71dfb90a1353d-50abe7744d5so21083e0c.0
 for <grub-devel@gnu.org>; Wed, 02 Oct 2024 10:52:09 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727891529; x=1728496329;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=9PrslVd/rnbthW5iGB90ntR98Wr0AwPISp7IwDmlp6w=;
 b=tL4Id6lIgUOpbJEM7CKXqySuVSu8cEDwgzABJg0xPGrzQGi33WAPR+p9qIqRBq0bSF
 ZxtG1V6coIpDJ+d/E4jLkHH+5C0blZ+51ILZOLisUAFBkwgUBWyAeXPDdOpXn49BDH9G
 VAMGsNS0GtzL+gaD1+663p4HWkE6yLrHI1CE25+hJcPYL5DwXOgu5CNsMIdyWu4BPi8V
 w6tLdSmMWzbdZHjKWxfjIG0y1nFUHtL6dW8yuiraUsE7P6O7sufxu2/wpH4v1a5uF8pe
 wg7znjrKYeb5h2hkSZoqEyox8RAo4Dk2sDxjL7BPpv24NrX/lTifPwVK0CZjYl4k+BBo
 Vn8g==
X-Gm-Message-State: AOJu0YxN1LNKsXHFPJRCOI6QERsloSR9C8wiySB3sMUwA5MnIFWmmRIj
 nrwIX5IiXC7DUzsAmLNLdpLJJaxlwZkmwI4acBv3QHaaL6lhyfJ/6u1rBWOjnNbrClC/gLSUyXG
 vp3/7HaQF2KpI4j8YlsmvG4xR7YDEHhMcK39UEQ1hqSyIHFv86dXgSPUTxtjjWYwqgyc1zjhNRW
 +LFD3G06IUs/ORPNTrBM5W48Mb1BwcsUc=
X-Received: by 2002:a05:6122:2028:b0:4ec:f7d0:e71c with SMTP id
 71dfb90a1353d-50c58125a58mr3452981e0c.4.1727891529104; 
 Wed, 02 Oct 2024 10:52:09 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IF6DnQBaHGO82xmZs69DQQF1uCcGdDv5E9+H+CeRibbA9tsDTX3+QepwL5IvsPHS4pwORPxugrLP2PjTvfROa8=
X-Received: by 2002:a05:6122:2028:b0:4ec:f7d0:e71c with SMTP id
 71dfb90a1353d-50c58125a58mr3452966e0c.4.1727891528714; Wed, 02 Oct 2024
 10:52:08 -0700 (PDT)
MIME-Version: 1.0
References: <20240930174349.1295414-1-lsandova@redhat.com>
 <20240930174349.1295414-4-lsandova@redhat.com>
 <CAEaD8JOaYKnywUJ-RwdLXuvUR3ce98-Wz2pVYsA=Y9umewXD_A@mail.gmail.com>
In-Reply-To: <CAEaD8JOaYKnywUJ-RwdLXuvUR3ce98-Wz2pVYsA=Y9umewXD_A@mail.gmail.com>
From: Leo Sandoval <lsandova@redhat.com>
Date: Wed, 2 Oct 2024 11:51:58 -0600
Message-ID: <CACF7NTggaMQePOOf19mGj4iqVj9WGmkU-aGe5Tki02mJNtoiQw@mail.gmail.com>
Subject: Re: [PATCH 03/20] ieee1275: Disable GRUB video support for IBM power
 machines
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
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
Content-Type: multipart/mixed; boundary="===============4043116359666644119=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4043116359666644119==
Content-Type: multipart/alternative; boundary="000000000000c7a0160623821805"

--000000000000c7a0160623821805
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Sep 30, 2024 at 1:07=E2=80=AFPM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> This needs a detailed comment in quirks code as to why we disable video
> mode.
>

Agree. Let me include it in v2.


>
> Le lun. 30 sept. 2024, 20:47, Leo Sandoval <lsandova@redhat.com> a =C3=A9=
crit :
>
>> From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>>
>> Should fix the problem in bugzilla:
>> https://bugzilla.redhat.com/show_bug.cgi?id=3D973205
>>
>> Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
>> ---
>>  grub-core/kern/ieee1275/cmain.c  | 5 ++++-
>>  grub-core/video/ieee1275.c       | 9 ++++++---
>>  include/grub/ieee1275/ieee1275.h | 2 ++
>>  3 files changed, 12 insertions(+), 4 deletions(-)
>>
>> diff --git a/grub-core/kern/ieee1275/cmain.c
>> b/grub-core/kern/ieee1275/cmain.c
>> index e74de3248..810a089a9 100644
>> --- a/grub-core/kern/ieee1275/cmain.c
>> +++ b/grub-core/kern/ieee1275/cmain.c
>> @@ -89,7 +89,10 @@ grub_ieee1275_find_options (void)
>>    }
>>
>>    if (rc >=3D 0 && grub_strncmp (tmp, "IBM", 3) =3D=3D 0)
>> -    grub_ieee1275_set_flag
>> (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_FOR_DISKS);
>> +    {
>> +      grub_ieee1275_set_flag
>> (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_FOR_DISKS);
>> +      grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT)=
;
>> +    }
>>
>>    /* Old Macs have no key repeat, newer ones have fully working one.
>>       The ones inbetween when repeated key generates an escaoe sequence
>> diff --git a/grub-core/video/ieee1275.c b/grub-core/video/ieee1275.c
>> index ca3d3c3b2..5592e4bb7 100644
>> --- a/grub-core/video/ieee1275.c
>> +++ b/grub-core/video/ieee1275.c
>> @@ -351,9 +351,12 @@ static struct grub_video_adapter
>> grub_video_ieee1275_adapter =3D
>>
>>  GRUB_MOD_INIT(ieee1275_fb)
>>  {
>> -  find_display ();
>> -  if (display)
>> -    grub_video_register (&grub_video_ieee1275_adapter);
>> +  if (! grub_ieee1275_test_flag
>> (GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT))
>> +    {
>> +      find_display ();
>> +      if (display)
>> +        grub_video_register (&grub_video_ieee1275_adapter);
>> +    }
>>  }
>>
>>  GRUB_MOD_FINI(ieee1275_fb)
>> diff --git a/include/grub/ieee1275/ieee1275.h
>> b/include/grub/ieee1275/ieee1275.h
>> index 4f6e6aaa0..db0ec5f4c 100644
>> --- a/include/grub/ieee1275/ieee1275.h
>> +++ b/include/grub/ieee1275/ieee1275.h
>> @@ -145,6 +145,8 @@ enum grub_ieee1275_flag
>>    GRUB_IEEE1275_FLAG_POWER_VM,
>>
>>    GRUB_IEEE1275_FLAG_POWER_KVM,
>> +
>> +  GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT
>>  };
>>
>>  extern int EXPORT_FUNC(grub_ieee1275_test_flag) (enum grub_ieee1275_fla=
g
>> flag);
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

--000000000000c7a0160623821805
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Mon, Sep 30, 2024 at 1:07=E2=80=AF=
PM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmai=
l.com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex"><div dir=3D"auto">This needs a detailed comment in =
quirks code as to why we disable video mode.</div></blockquote><div><br></d=
iv><div>Agree. Let me include it in v2.</div><div>=C2=A0</div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px soli=
d rgb(204,204,204);padding-left:1ex"><br><div class=3D"gmail_quote"><div di=
r=3D"ltr" class=3D"gmail_attr">Le lun. 30 sept. 2024, 20:47, Leo Sandoval &=
lt;<a href=3D"mailto:lsandova@redhat.com" target=3D"_blank">lsandova@redhat=
.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex">From: Paulo Flabiano Smorigo &lt;<a href=3D"mailto:pfsmori=
go@br.ibm.com" rel=3D"noreferrer" target=3D"_blank">pfsmorigo@br.ibm.com</a=
>&gt;<br>
<br>
Should fix the problem in bugzilla:<br>
<a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D973205" rel=3D"nor=
eferrer noreferrer" target=3D"_blank">https://bugzilla.redhat.com/show_bug.=
cgi?id=3D973205</a><br>
<br>
Signed-off-by: Paulo Flabiano Smorigo &lt;<a href=3D"mailto:pfsmorigo@br.ib=
m.com" rel=3D"noreferrer" target=3D"_blank">pfsmorigo@br.ibm.com</a>&gt;<br=
>
Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redhat.com" re=
l=3D"noreferrer" target=3D"_blank">rharwood@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/ieee1275/cmain.c=C2=A0 | 5 ++++-<br>
=C2=A0grub-core/video/ieee1275.c=C2=A0 =C2=A0 =C2=A0 =C2=A0| 9 ++++++---<br=
>
=C2=A0include/grub/ieee1275/ieee1275.h | 2 ++<br>
=C2=A03 files changed, 12 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/kern/ieee1275/cmain.c b/grub-core/kern/ieee1275/cmai=
n.c<br>
index e74de3248..810a089a9 100644<br>
--- a/grub-core/kern/ieee1275/cmain.c<br>
+++ b/grub-core/kern/ieee1275/cmain.c<br>
@@ -89,7 +89,10 @@ grub_ieee1275_find_options (void)<br>
=C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0if (rc &gt;=3D 0 &amp;&amp; grub_strncmp (tmp, &quot;IBM&quot;=
, 3) =3D=3D 0)<br>
-=C2=A0 =C2=A0 grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_NO_TREE_SCANNING_=
FOR_DISKS);<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_NO_TREE_SC=
ANNING_FOR_DISKS);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_DISABLE_VI=
DEO_SUPPORT);<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0/* Old Macs have no key repeat, newer ones have fully working =
one.<br>
=C2=A0 =C2=A0 =C2=A0 The ones inbetween when repeated key generates an esca=
oe sequence<br>
diff --git a/grub-core/video/ieee1275.c b/grub-core/video/ieee1275.c<br>
index ca3d3c3b2..5592e4bb7 100644<br>
--- a/grub-core/video/ieee1275.c<br>
+++ b/grub-core/video/ieee1275.c<br>
@@ -351,9 +351,12 @@ static struct grub_video_adapter grub_video_ieee1275_a=
dapter =3D<br>
<br>
=C2=A0GRUB_MOD_INIT(ieee1275_fb)<br>
=C2=A0{<br>
-=C2=A0 find_display ();<br>
-=C2=A0 if (display)<br>
-=C2=A0 =C2=A0 grub_video_register (&amp;grub_video_ieee1275_adapter);<br>
+=C2=A0 if (! grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUP=
PORT))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 find_display ();<br>
+=C2=A0 =C2=A0 =C2=A0 if (display)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_video_register (&amp;grub_video_ieee1275_=
adapter);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI(ieee1275_fb)<br>
diff --git a/include/grub/ieee1275/ieee1275.h b/include/grub/ieee1275/ieee1=
275.h<br>
index 4f6e6aaa0..db0ec5f4c 100644<br>
--- a/include/grub/ieee1275/ieee1275.h<br>
+++ b/include/grub/ieee1275/ieee1275.h<br>
@@ -145,6 +145,8 @@ enum grub_ieee1275_flag<br>
=C2=A0 =C2=A0GRUB_IEEE1275_FLAG_POWER_VM,<br>
<br>
=C2=A0 =C2=A0GRUB_IEEE1275_FLAG_POWER_KVM,<br>
+<br>
+=C2=A0 GRUB_IEEE1275_FLAG_DISABLE_VIDEO_SUPPORT<br>
=C2=A0};<br>
<br>
=C2=A0extern int EXPORT_FUNC(grub_ieee1275_test_flag) (enum grub_ieee1275_f=
lag flag);<br>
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

--000000000000c7a0160623821805--



--===============4043116359666644119==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4043116359666644119==--


