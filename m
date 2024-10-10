Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0E676CFC5EC
	for <grub-devel@archiver.kernel.org>; Thu, 10 Oct 2024 18:27:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syxs9-0008JQ-8G; Thu, 10 Oct 2024 14:26:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1syxs6-0008Eu-Ud
 for grub-devel@gnu.org; Thu, 10 Oct 2024 14:26:47 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1syxs2-000151-0k
 for grub-devel@gnu.org; Thu, 10 Oct 2024 14:26:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728584801;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=E93XV8chCS82xIUAkKL+stbvYuC7Boe0g3uAqJbfBbY=;
 b=DNAEXUeSNVLQ3BcN54tx93mSuj2sYOirawh5jbeNg+1zhdG0CD6aI2Py5CUn2Oed/QxUZS
 pUuRhRiLktY3hsHavsEeGGQ9j++jrhhz1F25Qtj6OMBx1LIq9nMPMEjbtXFkD+6n+3XpCH
 62s8qM3RvK8dFtSDb+F6j3pFtEKb4X8=
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-478-BEHPh-XGMQyTZ7j_Xyd6Lg-1; Thu, 10 Oct 2024 14:26:39 -0400
X-MC-Unique: BEHPh-XGMQyTZ7j_Xyd6Lg-1
Received: by mail-vk1-f198.google.com with SMTP id
 71dfb90a1353d-50ca7690238so257433e0c.2
 for <grub-devel@gnu.org>; Thu, 10 Oct 2024 11:26:39 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728584799; x=1729189599;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=E93XV8chCS82xIUAkKL+stbvYuC7Boe0g3uAqJbfBbY=;
 b=sVNqJnlSq97wzN0AntHYXHXus19Q5xyTHDJwMj5FDeaJp1BbISLxqLi3wpV+55HEoA
 X90EhUppAPFA6BSopWX3zCX74BJVjV7Vy7O1OR3rCAdrRzXMtSY4N3HDOBBjh3g8C+4C
 AGEouoUA910KHU6RWHCUs8sUy7jl/IgARC/cuHxz7fFiR3qivsNDHHR1u240Zib0Wm1v
 qeT74C79wB3EoAXhL5UxEXqcqdSM/4ompOrnuRxUt6erugvOHPmEGKnBq1X3NKsJjVGU
 9g8uShZXakj7GMIlbl6dHcjgMVu/Eu0lbqn/SHsqyBCLKhi8Xk01uS4q7Av6Xh1PeuZY
 l9kg==
X-Gm-Message-State: AOJu0YyLjTWEfyh08YX8CgOK4S2ymB78uDEPLXmwIFeDW4McT6bM0IY8
 HtaUP3wb4ObEMZGy58F968NnvryAyZH3wEr3nrinUftojblZZR0SQ13mXlwEJgvJj+47iCupq93
 33YvNCilXz4o/KEif8r99G2im/cPJxBjJxcq4hxUqlok3UqDf/l77bnRH4b9ZEpxWdAEmXxrl/8
 illgzQflaaSdtgMGUYeEgs3qTGqykr0Cg=
X-Received: by 2002:a05:6122:2508:b0:50a:caec:70a2 with SMTP id
 71dfb90a1353d-50cf09de999mr5512221e0c.4.1728584798812; 
 Thu, 10 Oct 2024 11:26:38 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEl7tdu2cod6WY9YcOb1DrVmOxJECl8G5Wv80Dl8E+ty2bo5/7bdihW96FP+bKSzvCT+y5KtXV6jd5+nGtmKzY=
X-Received: by 2002:a05:6122:2508:b0:50a:caec:70a2 with SMTP id
 71dfb90a1353d-50cf09de999mr5512198e0c.4.1728584798388; Thu, 10 Oct 2024
 11:26:38 -0700 (PDT)
MIME-Version: 1.0
References: <20241007182110.1408064-1-lsandova@redhat.com>
 <20241007182110.1408064-21-lsandova@redhat.com>
 <868fa52c-e791-4c6a-90b8-2f6746fc22f3@oracle.com>
In-Reply-To: <868fa52c-e791-4c6a-90b8-2f6746fc22f3@oracle.com>
From: Leo Sandoval <lsandova@redhat.com>
Date: Thu, 10 Oct 2024 12:26:27 -0600
Message-ID: <CACF7NTjMock_L9wqJpKm1MAfCupcmBJqQj4154BxMiJ+Fg3a8Q@mail.gmail.com>
Subject: Re: [PATCH v1 37/37] chainloader: Use grub_efi_...() memory helpers
 where reasonable.
To: ross.philipson@oracle.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.149,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============1474669663756291549=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1474669663756291549==
Content-Type: multipart/alternative; boundary="000000000000df8e1d06242382f6"

--000000000000df8e1d06242382f6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 7, 2024 at 1:44=E2=80=AFPM <ross.philipson@oracle.com> wrote:

> On 10/7/24 11:21 AM, Leo Sandoval wrote:
> > From: Peter Jones <pjones@redhat.com>
> >
> > This uses grub_efi_allocate_pool(), grub_efi_free_pool(), and
> > grub_efi_free_pages() instead of open-coded efi_call_N() calls, so we
> > get more reasonable type checking.
>
> While the idea of putting wrappers around the EFI pool allocation calls
> seems reasonable (re: previous patch), this patch does not do what the
> comment says. Nothing seems to call grub_efi_allocate_pool(). But since
> something freed a pool in grub_chainloader_boot(), it must have been
> allocated somewhere. Was that part left out?
>

you are right in both points, comment is not precise and there are other
places where grub_efi_allocate_pool()
wrapper can be used but it is left out. Adding the allocate wrapper
deserves a separate patch, For the moment,
I will update the comment and bump the version.


> Thanks
> Ross
>
> >
> > Signed-off-by: Peter Jones <pjones@redhat.com>
> > ---
> >   grub-core/loader/efi/chainloader.c | 4 ++--
> >   1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/grub-core/loader/efi/chainloader.c
> b/grub-core/loader/efi/chainloader.c
> > index 1de98f783..203692450 100644
> > --- a/grub-core/loader/efi/chainloader.c
> > +++ b/grub-core/loader/efi/chainloader.c
> > @@ -95,7 +95,7 @@ grub_chainloader_boot (void *context)
> >       }
> >
> >     if (exit_data)
> > -    b->free_pool (exit_data);
> > +    grub_efi_free_pool (exit_data);
> >
> >     grub_loader_unset ();
> >
> > @@ -419,7 +419,7 @@ grub_cmd_chainloader (grub_command_t cmd
> __attribute__ ((unused)),
> >     grub_free (file_path);
> >
> >     if (address)
> > -    b->free_pages (address, pages);
> > +    grub_efi_free_pages (address, pages);
> >
> >     if (image_handle !=3D NULL)
> >       b->unload_image (image_handle);
>
>

--000000000000df8e1d06242382f6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Mon, Oct 7, 2024 at 1:44=E2=80=AFP=
M &lt;<a href=3D"mailto:ross.philipson@oracle.com">ross.philipson@oracle.co=
m</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin=
:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"=
>On 10/7/24 11:21 AM, Leo Sandoval wrote:<br>
&gt; From: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=3D"_=
blank">pjones@redhat.com</a>&gt;<br>
&gt; <br>
&gt; This uses grub_efi_allocate_pool(), grub_efi_free_pool(), and<br>
&gt; grub_efi_free_pages() instead of open-coded efi_call_N() calls, so we<=
br>
&gt; get more reasonable type checking.<br>
<br>
While the idea of putting wrappers around the EFI pool allocation calls <br=
>
seems reasonable (re: previous patch), this patch does not do what the <br>
comment says. Nothing seems to call grub_efi_allocate_pool(). But since <br=
>
something freed a pool in grub_chainloader_boot(), it must have been <br>
allocated somewhere. Was that part left out?<br></blockquote><div><br></div=
><div>you are right in both points, comment is not precise and there are ot=
her places where grub_efi_allocate_pool()</div><div>wrapper can be used but=
 it is left out. Adding the allocate wrapper deserves a separate patch, For=
 the moment,</div><div>I will update the comment and bump the version.</div=
><div><br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
Thanks<br>
Ross<br>
<br>
&gt; <br>
&gt; Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" ta=
rget=3D"_blank">pjones@redhat.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 =C2=A0grub-core/loader/efi/chainloader.c | 4 ++--<br>
&gt;=C2=A0 =C2=A01 file changed, 2 insertions(+), 2 deletions(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/loader/efi/chainloader.c b/grub-core/loader/efi=
/chainloader.c<br>
&gt; index 1de98f783..203692450 100644<br>
&gt; --- a/grub-core/loader/efi/chainloader.c<br>
&gt; +++ b/grub-core/loader/efi/chainloader.c<br>
&gt; @@ -95,7 +95,7 @@ grub_chainloader_boot (void *context)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0if (exit_data)<br>
&gt; -=C2=A0 =C2=A0 b-&gt;free_pool (exit_data);<br>
&gt; +=C2=A0 =C2=A0 grub_efi_free_pool (exit_data);<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0grub_loader_unset ();<br>
&gt;=C2=A0 =C2=A0<br>
&gt; @@ -419,7 +419,7 @@ grub_cmd_chainloader (grub_command_t cmd __attribu=
te__ ((unused)),<br>
&gt;=C2=A0 =C2=A0 =C2=A0grub_free (file_path);<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0if (address)<br>
&gt; -=C2=A0 =C2=A0 b-&gt;free_pages (address, pages);<br>
&gt; +=C2=A0 =C2=A0 grub_efi_free_pages (address, pages);<br>
&gt;=C2=A0 =C2=A0<br>
&gt;=C2=A0 =C2=A0 =C2=A0if (image_handle !=3D NULL)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0b-&gt;unload_image (image_handle);<br>
<br>
</blockquote></div></div>

--000000000000df8e1d06242382f6--



--===============1474669663756291549==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1474669663756291549==--


