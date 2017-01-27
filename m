Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cXDlK-0007W0-Fs
	for mharc-grub-devel@gnu.org; Fri, 27 Jan 2017 16:08:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59550)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXDlH-0007VN-59
	for grub-devel@gnu.org; Fri, 27 Jan 2017 16:08:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cXDlG-0005HQ-0B
	for grub-devel@gnu.org; Fri, 27 Jan 2017 16:08:47 -0500
Received: from mail-ua0-x233.google.com ([2607:f8b0:400c:c08::233]:33683)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cXDlF-0005HF-QG
	for grub-devel@gnu.org; Fri, 27 Jan 2017 16:08:45 -0500
Received: by mail-ua0-x233.google.com with SMTP id i68so213723228uad.0
	for <grub-devel@gnu.org>; Fri, 27 Jan 2017 13:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=123L952MFA/mlISwwtsjo55ZbhWQPVCcAvtg02K2WVo=;
	b=HC3wyyBuhwi75HfoyDVIpJ4S15aBKHABh/AkPhJwU/XyLC46kY7ayB2Fz/GY1QA+iT
	WqOaM5F6rKdU1EsACgWQE//Zyd/XK/dutaFyj/7DNWIlV93+S4tvqwied8cXZmRXtcuq
	+SmSo0F4QyQ0MyM0kJJozNfrb2ADFvrvfBRfAMgDz4G17azxmThp+CHcIQXlyy2tuq37
	3HWv2EtsfkNtt0n3NSih7+AOoYeqyU8kE7V3PNSKnSGKp01RvocN/wrtcV8LFSvTxygm
	GG7AADq7IlM45UATiYdK2BQajxVCxO70GqBZwBf6Qd+jYDq533xwxJuENqXi0vCyXlgT
	eLVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=123L952MFA/mlISwwtsjo55ZbhWQPVCcAvtg02K2WVo=;
	b=hB7vCgR/fapc2khWooVcFEi4oRnSX6QeulGPb5StZf6KUwJU4t+YaXfRxyAQ+06NAF
	5cpz7lzH7VGPb3KLyTi7+dWha5hLq0ho/M8ZT/TM/lo4i3WRvja34Oz1UYYm+OrDYdZO
	ef8jOSYUqQanA3k5HPsM8S+3meVMYRj6J3/B+sSOLANnCeoWNJhA9AJ3qYjEDsgo1ovb
	lVHulsts18XbzHMXIhw4+LvpZ0mNVp4i7Rnoj/4Ogl4uUwKdGEo6apAxjzFR6ntXLQ5A
	5/9s8RDacQYyTNkyjYEvdNJf3p8jNw2gt8e4LlGNsb4EAYJQDfCL5MTJU3iqKqw9czys
	+iig==
X-Gm-Message-State: AIkVDXKxw2i4q/d7Y6b9akRXwezv6Q6erKMd4fvXqxpQ64q3UNw5BiqpcirB5Yuq8/LOp9QWmsAw/kg9HsivPg==
X-Received: by 10.176.3.35 with SMTP id 32mr4581890uat.163.1485551323621; Fri,
	27 Jan 2017 13:08:43 -0800 (PST)
MIME-Version: 1.0
References: <20170124003828.24762-1-mjg59@coreos.com>
	<CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
	<CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
In-Reply-To: <CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 27 Jan 2017 21:08:33 +0000
Message-ID: <CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11359e5ef0afad054719de06
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::233
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Jan 2017 21:08:48 -0000

--001a11359e5ef0afad054719de06
Content-Type: text/plain; charset=UTF-8

On Tue, 24 Jan 2017, 05:14 Matthew Garrett <mjg59@coreos.com> wrote:

> On Mon, Jan 23, 2017 at 6:03 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > Ok. Good. Still, can we use verifiers framework ? We can adjust it if
> > needed. Also it's still post-release material
>
> Where's the branch? I wasn't able to find it on Savannah.
>
I must have accidentally deleted it on the server. I'll reupload it when
I'll have access to the laptop in question on Monday

>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11359e5ef0afad054719de06
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, 24 Jan 2017, 05=
:14 Matthew Garrett &lt;<a href=3D"mailto:mjg59@coreos.com">mjg59@coreos.co=
m</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, Jan 23, 20=
17 at 6:03 PM, Vladimir &#39;phcoder&#39; Serbinenko<br class=3D"gmail_msg"=
>
&lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"gmail_msg" target=3D"_bla=
nk">phcoder@gmail.com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt; Ok. Good. Still, can we use verifiers framework ? We can adjust it if<=
br class=3D"gmail_msg">
&gt; needed. Also it&#39;s still post-release material<br class=3D"gmail_ms=
g">
<br class=3D"gmail_msg">
Where&#39;s the branch? I wasn&#39;t able to find it on Savannah.<br class=
=3D"gmail_msg"></blockquote></div><div>I must have accidentally deleted it =
on the server. I&#39;ll reupload it when I&#39;ll have access to the laptop=
 in question on Monday</div><div class=3D"gmail_quote"><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">
<br><br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a11359e5ef0afad054719de06--

