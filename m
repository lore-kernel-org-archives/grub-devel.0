Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5DDBDC3DA5D
	for <grub-devel@archiver.kernel.org>; Mon, 22 Jul 2024 14:32:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sVu4l-0003yj-Bv; Mon, 22 Jul 2024 10:31:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sVu4f-0003xB-PN
 for grub-devel@gnu.org; Mon, 22 Jul 2024 10:31:38 -0400
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sVu4b-00062C-M7
 for grub-devel@gnu.org; Mon, 22 Jul 2024 10:31:36 -0400
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-66acac24443so20730517b3.1
 for <grub-devel@gnu.org>; Mon, 22 Jul 2024 07:31:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1721658692; x=1722263492; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=mZcUIA2jvI9lhnfgTW9Q3iB1ObGzxauZ4ZRX1miEWFs=;
 b=YI0I8KyM4zoWkg0XrX/LKTEhJtalR81Up9XskBfb6mh86e2vcoQu+/MJnmnTJ6fVQg
 V1yvZFeISdYKIkCqtYq1fSuKNy4/IaBUmwiWkVbisPsPjhMij6I0RxxZSwgC0IVeZJrZ
 Qh0+ZH7yfl1F7mFDSEH2hfGqqM+Y6F/LphFuYKoph9wQFqfG2cQ+IHD3SiQllZzVVmdf
 JASHqYosu4Btp3ZDpALgwM9IXnyoQ41U9cl26XP457Zj0Qu93nWz+bKaxQgkCsAF9RQO
 YMin292nN+c8b1RceBjPIhTplyP1+szmCl82VrZa8aCay5US0LXGfMXHlwJ2hcgdlxKt
 pxdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1721658692; x=1722263492;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=mZcUIA2jvI9lhnfgTW9Q3iB1ObGzxauZ4ZRX1miEWFs=;
 b=dDnu/2W4/68xSERGd7s3roYnMRknD6j86P33IfGsiLEKobUU+33AZJA8Oadl5NNQIm
 FHyGZ4KvSHfjR2YNwQZlM0dJcfEx9aqCwhHzRPTuUsEJoXW2ooamWbms5D7Mh8IF3SK7
 wf/7M1v8mHVXs+eypfcx43DIagJgUJ2+3ez8kELfN4Zn6QDsrvoCcKXZmvckfoeHjUMZ
 pO5cbG83dVGs0WhLE5LJaK9VOxPfbOP2kYaxTGtR5yX2WW0oJlkvrZ9I+mlHJwi/sLih
 4YdmOLq+zMORjMTMJUFnpkUSsbyP91TVpXAfyfAi5iWqRONHtfbHcRL7ZDw9XzY/7Ciu
 5W1g==
X-Gm-Message-State: AOJu0Yxv8sbJTDfLjjzSE7idIL0MDsro6HwgVauOg3KHk3lfby8C3adQ
 kwjiweljA78pGyj6HCZ4MZiH5IcDaWyYd2+TKcuw4uFqpkAW3+1yL3Ab8fpINx/kNQdrGeeJKRJ
 kGvbqKWWhLR1VgDYEi5b/dKJSIPYg8F1FKt7lvNwC
X-Google-Smtp-Source: AGHT+IH16zTzYCc+BANDV3zQAt6I/r1LQqgi2tSrvmhM+IWbouIKVY8FU0yuS/PFlkjVDdZnz3VjcOk+9dVOaMaPzaI=
X-Received: by 2002:a05:690c:318e:b0:64a:4161:4f91 with SMTP id
 00721157ae682-66ad8cc880dmr66715017b3.14.1721658692085; Mon, 22 Jul 2024
 07:31:32 -0700 (PDT)
MIME-Version: 1.0
References: <CA+04=DZs3sMVm+0HOBT8GXzi6J=mvX+rkFXi6xRQhejZ4AkgVw@mail.gmail.com>
 <CA+bRGFqkw-bN9YzaRht9=3e5aWc0tRvasEwoZ5mkxXBH4zbZgQ@mail.gmail.com>
In-Reply-To: <CA+bRGFqkw-bN9YzaRht9=3e5aWc0tRvasEwoZ5mkxXBH4zbZgQ@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 22 Jul 2024 09:31:21 -0500
Message-ID: <CA+04=DbLfANpeUfxe_jjO4ZUhp3L+4HeSq=SBQbv+DwWjnG0=A@mail.gmail.com>
Subject: Re: Idea / Feedback Request: GRUB Manual - Modules Documentation
 Improvements
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=adhamilt@gmail.com; helo=mail-yw1-x1135.google.com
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
Content-Type: multipart/mixed; boundary="===============5838718464993004500=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5838718464993004500==
Content-Type: multipart/alternative; boundary="000000000000c44705061dd6e655"

--000000000000c44705061dd6e655
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for the feedback, I just wanted to share that I am working on
this now - but it will take some time to work through all the modules.


Thanks!
- Andrew

On Thu, Jul 11, 2024 at 8:34=E2=80=AFAM Oliver Steffen <osteffen@redhat.com=
> wrote:

> Quoting Andrew Hamilton (2024-06-27 18:31:59)
> > Hello,
> >
> > I'm interested in helping expand the documentation in the GRUB Manual
> (section
> > 16) regarding available modules and a description of each. Currently th=
is
> > section is noted as "currently incomplete" - I'd like to expand upon
> this and
> > remove this note.
>
> I like it! Would be nice to have at least some basic description of the
> modules.
>
> >
> > HTML version (for 2.12): https://www.gnu.org/software/grub/manual/grub/
> > grub.html#Modules
> >
> > My understanding is this comes from "grub.texi" in GIT under the "docs"
> > directory.
> >
> >
> > My plan would be to document all the modules available in the GIT sourc=
e
> for
> > GRUB and add descriptions similar to the existing BLI module.
> >
> >
> > Any feedback on whether this would be a useful addition to the GRUB
> > documentation would be welcome.
> >
> > Sincerely,
> > Andrew Hamilton
>
> - Oliver
>
>

--000000000000c44705061dd6e655
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thank you for the feedback, I just wanted to share that I =
am working on this now - but it will take some time to work through all the=
 modules.<div><br></div><div><br></div><div>Thanks!</div><div>- Andrew</div=
></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr"=
>On Thu, Jul 11, 2024 at 8:34=E2=80=AFAM Oliver Steffen &lt;<a href=3D"mail=
to:osteffen@redhat.com">osteffen@redhat.com</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1p=
x solid rgb(204,204,204);padding-left:1ex">Quoting Andrew Hamilton (2024-06=
-27 18:31:59)<br>
&gt; Hello,<br>
&gt;<br>
&gt; I&#39;m interested in helping expand the documentation in the GRUB Man=
ual (section<br>
&gt; 16) regarding available modules and a description of each. Currently t=
his<br>
&gt; section is noted as &quot;currently incomplete&quot; - I&#39;d like to=
 expand upon this and<br>
&gt; remove this note.<br>
<br>
I like it! Would be nice to have at least some basic description of the<br>
modules.<br>
<br>
&gt;<br>
&gt; HTML version (for 2.12): <a href=3D"https://www.gnu.org/software/grub/=
manual/grub/" rel=3D"noreferrer" target=3D"_blank">https://www.gnu.org/soft=
ware/grub/manual/grub/</a><br>
&gt; grub.html#Modules<br>
&gt;<br>
&gt; My understanding is this comes from &quot;grub.texi&quot; in GIT under=
 the &quot;docs&quot;<br>
&gt; directory.<br>
&gt;<br>
&gt;<br>
&gt; My plan would be to document all the modules available in the GIT sour=
ce for<br>
&gt; GRUB and add descriptions similar to the existing BLI module.<br>
&gt;<br>
&gt;<br>
&gt; Any feedback on whether this would be a useful addition to the GRUB<br=
>
&gt; documentation would be welcome.<br>
&gt;<br>
&gt; Sincerely,<br>
&gt; Andrew Hamilton<br>
<br>
- Oliver<br>
<br>
</blockquote></div>

--000000000000c44705061dd6e655--


--===============5838718464993004500==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5838718464993004500==--

