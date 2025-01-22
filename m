Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7108DC02181
	for <grub-devel@archiver.kernel.org>; Wed, 22 Jan 2025 20:13:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tah5n-0006UB-RN; Wed, 22 Jan 2025 15:12:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1tah5m-0006Ta-BO
 for grub-devel@gnu.org; Wed, 22 Jan 2025 15:12:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1tah5k-0000Cq-IA
 for grub-devel@gnu.org; Wed, 22 Jan 2025 15:12:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1737576767;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=YBaT8UpVryH2zam6fs7Mc/SmRDNdSq4VxwMm6AXqHl0=;
 b=fUxqtRInf9wucI8BJnAMXesxd1ihprVxI9FGAtnXKFnWqS8Y8jura7Bcm29mxqjRMFP/LU
 /uX4cwGDlz6ncdCsOFLetzRNz/YRa8SIClmD4kj6kvmOdsAM7rKvFduf6Q3GVxSMCIiRxx
 z5koRprSZGfBOvt/MaRabFfrDVDuaMQ=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-369--vcpo6TDMWWAJ3U6TrHTCw-1; Wed, 22 Jan 2025 15:12:45 -0500
X-MC-Unique: -vcpo6TDMWWAJ3U6TrHTCw-1
X-Mimecast-MFC-AGG-ID: -vcpo6TDMWWAJ3U6TrHTCw
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-6e19e09cc20so3226996d6.2
 for <grub-devel@gnu.org>; Wed, 22 Jan 2025 12:12:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1737576765; x=1738181565;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=YBaT8UpVryH2zam6fs7Mc/SmRDNdSq4VxwMm6AXqHl0=;
 b=JwTH9mWtaKVDufeyJW3VC7oJby1VPhfDttwUI980yoOsuHmLRv4Pmxi+G/YV9q8qYd
 Wd39FW2bQFvmcYQwdc4GuXfrieDHlXil3u/b42xp4C381nCpTVfkHguWSAD1K7SHlKlJ
 slF+5zEAM/e2gZlZBf7xY5rr+sDpPnHWAFIxv9266m4kYom3p5qR2wwIV4ND/yYx4WP7
 IF/dEVCiG8Or0OYftd3Cnhcq7kS1FcJQ0ljbe5zitxwMhufNTmkx8/GCXMugn63+31TK
 2w3B/QyyZYGqG4e1IAUXbL3wzd4jLhIoJpPJ9hg6sdAWqJ9L8EqKOKS+C9im2Yy7/pvR
 KkkA==
X-Gm-Message-State: AOJu0YzNn8sYUW0X5cczn3o/bQGUHSqDN+ImmWovuDxJRjvjZUd25BZr
 c2v3DhyL2rHqVFyj82EQChrjxV+8oLvSDJXGtO8RBdoapqf3hdqDQxnXlzd1dtm6idWBjwFWIWL
 2k1iQ9Ow4+J29IA1n4kZEEnUIXWc7vMKMykQLldc26JwXIjGJEWmqdaNXWZSAFk64I4PWifYKjZ
 ewvCewUqg+Z0pjFuvpRGA3aiKeK3F9GcliOQ==
X-Gm-Gg: ASbGnctVTyEpq4y5gi8NBveXiYebUeRPMdLE8KKHsgZiMUXdmLfC/jCFBs+dghEG5qE
 UjsGH7I75OVUFSkOfPtGU1OZvmF6IozKjDXmi7AqPNySongIyfuununovteWq+ZyP/KMzyiYo3U
 vbTVDgOKk=
X-Received: by 2002:a05:6214:230a:b0:6e1:7b35:a0d5 with SMTP id
 6a1803df08f44-6e1b216fddemr397212726d6.7.1737576765309; 
 Wed, 22 Jan 2025 12:12:45 -0800 (PST)
X-Google-Smtp-Source: AGHT+IFDM3jIZy59h3UHtPWK3e4YKfMEIpPVN5i5UbxDmjYmnwz+aUm/4tHIud610FHCpLqubrsF6xeP20DENsQ14XI=
X-Received: by 2002:a05:6214:230a:b0:6e1:7b35:a0d5 with SMTP id
 6a1803df08f44-6e1b216fddemr397212316d6.7.1737576764896; Wed, 22 Jan 2025
 12:12:44 -0800 (PST)
MIME-Version: 1.0
References: <20250109163431.652964-1-lsandova@redhat.com>
In-Reply-To: <20250109163431.652964-1-lsandova@redhat.com>
From: Leo Sandoval <lsandova@redhat.com>
Date: Wed, 22 Jan 2025 14:12:34 -0600
X-Gm-Features: AWEUYZn1VFVOWLebZ6_YMjOsz6TpgqfhdVJwy6GoxvVvmXdTZ4ltEQdX6wWxFBE
Message-ID: <CACF7NTi4yG-Y+CPtnX4q=3CBa4+NCjNZOT0+CX36Wv-tPm_xnQ@mail.gmail.com>
Subject: Re: [PATCH] term/ns8250: return in case of a null SPCR base addresses
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Stnp93kSqGk0S69fcdVis4vO0F53YNkXi4HrJl3kbFc_1737576765
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-2.996,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============0886269423875848974=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0886269423875848974==
Content-Type: multipart/alternative; boundary="000000000000d788d1062c511d75"

--000000000000d788d1062c511d75
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please ignore this patch, a better approach is
https://lists.gnu.org/archive/html/grub-devel/2025-01/msg00093.html

On Thu, Jan 9, 2025 at 10:37=E2=80=AFAM Leo Sandoval <lsandova@redhat.com> =
wrote:

> Serial SPCR MMIO null address are invalid, so return from function,
> otherwise
> invalid 'mmio,0' port names are generated halting the system when running
> terminal_input|output commands.
>
> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
> ---
>  grub-core/term/ns8250.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/grub-core/term/ns8250.c b/grub-core/term/ns8250.c
> index 23e8e0904..4ac0bc06a 100644
> --- a/grub-core/term/ns8250.c
> +++ b/grub-core/term/ns8250.c
> @@ -407,6 +407,9 @@ grub_serial_ns8250_add_mmio (grub_addr_t addr,
> unsigned int acc_size,
>    struct grub_serial_port *p;
>    unsigned i;
>
> +  if (addr =3D=3D NULL)
> +    return NULL;
> +
>    for (i =3D 0; i < GRUB_SERIAL_PORT_NUM; i++)
>      if (com_ports[i].use_mmio =3D=3D true && com_ports[i].mmio.base =3D=
=3D addr)
>        {
> --
> 2.47.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d788d1062c511d75
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Please ignore this=C2=A0patch, a better approach is=C2=A0<=
a href=3D"https://lists.gnu.org/archive/html/grub-devel/2025-01/msg00093.ht=
ml">https://lists.gnu.org/archive/html/grub-devel/2025-01/msg00093.html</a>=
</div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr"=
 class=3D"gmail_attr">On Thu, Jan 9, 2025 at 10:37=E2=80=AFAM Leo Sandoval =
&lt;<a href=3D"mailto:lsandova@redhat.com">lsandova@redhat.com</a>&gt; wrot=
e:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Serial SPCR M=
MIO null address are invalid, so return from function, otherwise<br>
invalid &#39;mmio,0&#39; port names are generated halting the system when r=
unning<br>
terminal_input|output commands.<br>
<br>
Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" targ=
et=3D"_blank">lsandova@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/term/ns8250.c | 3 +++<br>
=C2=A01 file changed, 3 insertions(+)<br>
<br>
diff --git a/grub-core/term/ns8250.c b/grub-core/term/ns8250.c<br>
index 23e8e0904..4ac0bc06a 100644<br>
--- a/grub-core/term/ns8250.c<br>
+++ b/grub-core/term/ns8250.c<br>
@@ -407,6 +407,9 @@ grub_serial_ns8250_add_mmio (grub_addr_t addr, unsigned=
 int acc_size,<br>
=C2=A0 =C2=A0struct grub_serial_port *p;<br>
=C2=A0 =C2=A0unsigned i;<br>
<br>
+=C2=A0 if (addr =3D=3D NULL)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
=C2=A0 =C2=A0for (i =3D 0; i &lt; GRUB_SERIAL_PORT_NUM; i++)<br>
=C2=A0 =C2=A0 =C2=A0if (com_ports[i].use_mmio =3D=3D true &amp;&amp; com_po=
rts[i].mmio.base =3D=3D addr)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-- <br>
2.47.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--000000000000d788d1062c511d75--



--===============0886269423875848974==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0886269423875848974==--


