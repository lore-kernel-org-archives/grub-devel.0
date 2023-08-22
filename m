Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2F3A6EE49A5
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 22:02:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYZSW-0008JW-Lw; Tue, 22 Aug 2023 18:02:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZST-0008JA-IF
 for grub-devel@gnu.org; Tue, 22 Aug 2023 18:02:41 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYZSQ-0007rn-Sg
 for grub-devel@gnu.org; Tue, 22 Aug 2023 18:02:41 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-3fe5c0e587eso47043225e9.0
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 15:02:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692741757; x=1693346557;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=dnMiF3TwMFoNOJ3HfzwqnM9BiSY9x6lIyDi8YjVp0Ao=;
 b=jie0iMQzbUcj6UB2zrfLYRPAlW+4nBmwV0WKuk5y3HWxp5C1A+So2WZ8WAdfI8z8+9
 uogsp4s4G54KrGQphEJUGeCn811x3O48Pa12lOObr1vMIBWQMRgs98JVwgimhUzpuxdj
 cV7E2IapIRxoeYxJ2y9KpccmnsdWylzmMzFaKGVvmHpZFUV77KW+tbnwZH9TBJSlpBsv
 xLwNWp/GYB3N5unKMZ41gGqr8a7ILuENoBnHRrpLuptlkouTecJ+Cqn22fhHdDNGG395
 aTIe79HC3pekCYzHi0r09ZFh941PGoMAnw+Vr57jQuxixf9URRH1+bGTxxxgJZXEG1im
 JNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692741757; x=1693346557;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=dnMiF3TwMFoNOJ3HfzwqnM9BiSY9x6lIyDi8YjVp0Ao=;
 b=cI5HAfcQXf7q98G9bihOvrqBIDZSbVmas4zSxGApPCbFTF1piFWt6FlMBeSTsubcQ0
 TMdwuJA+UH+ZsDA9Sh9iyug6SwwI1k8eQ0aizO5In3DWdKSFPiQcxk7C9q5CE6TqGNEP
 2+7V31ks+XVcZQywm8FSF05WLjoej/pVqLRxHnAGy7fbe9QrEkzUQRAIsO9OoTqky/In
 L1JOoHYFZgUlUxfPwHwATo51LiB5ujZnT5Kp1KP+DZm1zBxvnIBdzkOmqlNnK8+oFvor
 aZK4tngsvG7q0EBpmO2tZ6Hy3CmYs4/AyaNwAy0+o61kZQ6zPzGJSGG7jlr54seGLu1x
 4cHw==
X-Gm-Message-State: AOJu0YzkMNzIMMyciDcmRLEGDi4+r0Cwiur9YNNW80sxPHpEM3qvjElq
 VkSPHrk36UESjRcTaxdWrefN906qJXTu/u+XIt+O6MrTiDmxTA==
X-Google-Smtp-Source: AGHT+IFMGDacGDWBQd+yrmN9YuMZ+8D1GW8MWXdOfF2WQo5OoLilrh266H8x0B7NHB7MTmdlneV+4H7BWfrL4sH2EN0=
X-Received: by 2002:a1c:7508:0:b0:3fe:dd91:b5b6 with SMTP id
 o8-20020a1c7508000000b003fedd91b5b6mr8383666wmc.25.1692741756539; Tue, 22 Aug
 2023 15:02:36 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-2-vitaly.kuzmichev@rtsoft.de>
In-Reply-To: <20230822213924.183321-2-vitaly.kuzmichev@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 23 Aug 2023 00:02:24 +0200
Message-ID: <CAEaD8JM0o=dc1nCUskY48gU4MibRO=JQAcA1BKQEvFkiQZrD-g@mail.gmail.com>
Subject: Re: [PATCH v5 01/16] partmap/gpt: Add grub_gpt_partition_get_uuid()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x331.google.com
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
Content-Type: multipart/mixed; boundary="===============1963299130604055547=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1963299130604055547==
Content-Type: multipart/alternative; boundary="00000000000018592406038a27ef"

--00000000000018592406038a27ef
Content-Type: text/plain; charset="UTF-8"

>
> +       {
> +         disk = grub_disk_open (dev->disk->name);
> +         if (disk && grub_disk_read (disk, pt->offset, pt->index,
> +                                     sizeof (gptdata), &gptdata) == 0)
>
Did you test this? It looks like you're missing a line
disk->partition = disk->partition->parent;
And the restore disk->partition

> +           {
> +             guid = &gptdata.guid;
> +             guid->data1 = grub_le_to_cpu32 (guid->data1);
> +             guid->data2 = grub_le_to_cpu16 (guid->data2);
> +             guid->data3 = grub_le_to_cpu16 (guid->data3);
> +             part_uuid = grub_xasprintf ("%pG", guid);
> +           }
> +         if (!part_uuid)
> +           grub_error_push ();
> +         grub_disk_close (disk);
> +         if (!part_uuid)
> +           grub_error_pop ();
> +       }
> +    }
> +
> +  return part_uuid;
> +}
> +
>  grub_err_t
>  grub_gpt_partition_map_iterate (grub_disk_t disk,
>                                 grub_partition_iterate_hook_t hook,
> diff --git a/include/grub/gpt_partition.h b/include/grub/gpt_partition.h
> index 020e71920..e52834ac2 100644
> --- a/include/grub/gpt_partition.h
> +++ b/include/grub/gpt_partition.h
> @@ -74,5 +74,7 @@ grub_gpt_partition_map_iterate (grub_disk_t disk,
>                                 grub_partition_iterate_hook_t hook,
>                                 void *hook_data);
>
> +char *
> +grub_gpt_partition_get_uuid (grub_device_t dev);
>
>  #endif /* ! GRUB_GPT_PARTITION_HEADER */
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000018592406038a27ef
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><div class=3D"gmail_quote"><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex"><br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0disk =3D grub_disk_open (dev-&gt;disk-&g=
t;name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (disk &amp;&amp; grub_disk_read (disk=
, pt-&gt;offset, pt-&gt;index,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sizeof (gptdata)=
, &amp;gptdata) =3D=3D 0)<br></blockquote></div></div><div dir=3D"auto">Did=
 you test this? It looks like you&#39;re missing a line</div><div dir=3D"au=
to">disk-&gt;partition =3D disk-&gt;partition-&gt;parent;</div><div dir=3D"=
auto">And the restore disk-&gt;partition=C2=A0</div><div dir=3D"auto"><div =
class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0guid =3D &amp;gptdata.guid=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0guid-&gt;data1 =3D grub_le=
_to_cpu32 (guid-&gt;data1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0guid-&gt;data2 =3D grub_le=
_to_cpu16 (guid-&gt;data2);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0guid-&gt;data3 =3D grub_le=
_to_cpu16 (guid-&gt;data3);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0part_uuid =3D grub_xasprin=
tf (&quot;%pG&quot;, guid);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!part_uuid)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error_push ();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_close (disk);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!part_uuid)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error_pop ();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return part_uuid;<br>
+}<br>
+<br>
=C2=A0grub_err_t<br>
=C2=A0grub_gpt_partition_map_iterate (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_partition_iterate_hook_t hook,<=
br>
diff --git a/include/grub/gpt_partition.h b/include/grub/gpt_partition.h<br=
>
index 020e71920..e52834ac2 100644<br>
--- a/include/grub/gpt_partition.h<br>
+++ b/include/grub/gpt_partition.h<br>
@@ -74,5 +74,7 @@ grub_gpt_partition_map_iterate (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_partition_iterate_hook_t hook,<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 void *hook_data);<br>
<br>
+char *<br>
+grub_gpt_partition_get_uuid (grub_device_t dev);<br>
<br>
=C2=A0#endif /* ! GRUB_GPT_PARTITION_HEADER */<br>
-- <br>
2.34.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000018592406038a27ef--


--===============1963299130604055547==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1963299130604055547==--

