Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1caMrq-0007PN-9G
	for mharc-grub-devel@gnu.org; Sun, 05 Feb 2017 08:28:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60710)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1caMro-0007PE-LI
	for grub-devel@gnu.org; Sun, 05 Feb 2017 08:28:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1caMrn-0007y2-NC
	for grub-devel@gnu.org; Sun, 05 Feb 2017 08:28:32 -0500
Received: from mail-vk0-x235.google.com ([2607:f8b0:400c:c05::235]:36222)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1caMrn-0007xo-I1
	for grub-devel@gnu.org; Sun, 05 Feb 2017 08:28:31 -0500
Received: by mail-vk0-x235.google.com with SMTP id t8so41081231vke.3
	for <grub-devel@gnu.org>; Sun, 05 Feb 2017 05:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=kEGX/bZuI1V/HsRnYBTpVxUA1gf0R/8rzFBysKEYNas=;
	b=nwf1G8006nZPb4g4wpJvcBarBjcrxXGuRJ2cX53M6+dQBxWKCzoJ5nM4u4niR0MPAh
	y6KDNfG4/tHxMDzfVsCi/+9BEna555i+VJRGiMFAyY5OUjudrEe5b/fD9MHcJxzHtXWF
	5YQ89jcT4kNBxLgM8LNEScnWzjZmCJHdYKJ54sENjMprNnzuWPglnouMt5QUrjxb2z6B
	chSmsYMKJKZChYZ3/BOfTNNNZa8tpXe6Jfv+bPE3uvuqSKgGQmUQdOjW5WfgSGh67rIY
	b0L86vw65qT4SMdSgLz7D/MmODLMd3osGtClTbsT965OET6Nr+E96ct03znFNlodtyPO
	d1/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=kEGX/bZuI1V/HsRnYBTpVxUA1gf0R/8rzFBysKEYNas=;
	b=QUmKlX5ZCh2lX/fsTfHKqjmWiHlTjMW3nU9Hi1uIimd2xeQ9JFSwlZwPQUO0ZbTxrL
	XSBsiIqcmlQuo5Kfc36I6zunYxqjPChEtwDDROH+/61iLQSazIs2VgemgznwHtW9HpCh
	mjZv2UP7ODj4vOzUjeh+Kng3KYsJnlPPdVfkwZuLtY8Tq+BXQxsRn9y21KYuiy9EKiFf
	Lbit5UrlsJQ09t6nz6cZkU6+ywSdYgUQKgGCu6lROdD8Ts/IRIEu1xaTYO+7jvZgQofn
	3bAeN7kz5bTgJca4ZDob6D0oWc1L7fbRXUAxgqGvAiqNJ/XqGpNM+ETZt1z2ay+RKYey
	h3jw==
X-Gm-Message-State: AMke39mpXYYtGFTgda1LJxmvZCqW1uZgSu/GcTO4uCcTzNqwwqlDkrNpvjlQMekeH2il0IFiu6jRwIOGVnMrOw==
X-Received: by 10.31.228.71 with SMTP id b68mr2752641vkh.141.1486301310864;
	Sun, 05 Feb 2017 05:28:30 -0800 (PST)
MIME-Version: 1.0
References: <20170124003828.24762-1-mjg59@coreos.com>
	<CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
	<CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
	<CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
	<20170204212359.GA11656@srcf.ucam.org>
	<CAEaD8JNkw386SMmADrC_EHj9GvmydW_ahDVgmo24yKQ+c0+x_g@mail.gmail.com>
In-Reply-To: <CAEaD8JNkw386SMmADrC_EHj9GvmydW_ahDVgmo24yKQ+c0+x_g@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 05 Feb 2017 13:28:20 +0000
Message-ID: <CAEaD8JO+U4-jmZ4p6iK9zcsEpNht5Hi69WzYuM4yEEKdkNwFjQ@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c0949dea9d4310547c87d2d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::235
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
X-List-Received-Date: Sun, 05 Feb 2017 13:28:33 -0000

--94eb2c0949dea9d4310547c87d2d
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

See verify.h for the interface. Obviously if you need changes in the API,
please say.

Le Sun, Feb 5, 2017 =C3=A0 2:27 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> a =C3=A9crit :

> Rebased and uploaded to branch phcoder/verifiers.
>
> Le Sat, Feb 4, 2017 =C3=A0 10:24 PM, Matthew Garrett <mjg59@srcf.ucam.org=
> a
> =C3=A9crit :
>
> On Fri, Jan 27, 2017 at 09:08:33PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
>
> > I must have accidentally deleted it on the server. I'll reupload it whe=
n
> > I'll have access to the laptop in question on Monday
>
> Hi,
>
> Did you have any luck digging this up?
>
> --
> Matthew Garrett | mjg59@srcf.ucam.org
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--94eb2c0949dea9d4310547c87d2d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">See verify.h for the interface. Obviously if you need chan=
ges in the API, please say.</div><br><div class=3D"gmail_quote"><div dir=3D=
"ltr">Le=C2=A0Sun, Feb 5, 2017 =C3=A0=C2=A02:27 PM, Vladimir &#39;phcoder&#=
39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=
=3D"ltr" class=3D"gmail_msg">Rebased and uploaded to branch=C2=A0phcoder/ve=
rifiers.</div><br class=3D"gmail_msg"><div class=3D"gmail_quote gmail_msg">=
<div dir=3D"ltr" class=3D"gmail_msg">Le=C2=A0Sat, Feb 4, 2017 =C3=A0=C2=A01=
0:24 PM, Matthew Garrett &lt;<a href=3D"mailto:mjg59@srcf.ucam.org" class=
=3D"gmail_msg" target=3D"_blank">mjg59@srcf.ucam.org</a>&gt; a =C3=A9crit=
=C2=A0:<br class=3D"gmail_msg"></div><blockquote class=3D"gmail_quote gmail=
_msg" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">On Fri, Jan 27, 2017 at 09:08:33PM +0000, Vladimir &#39;phcoder&#39; Ser=
binenko wrote:<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt; I must have accidentally deleted it on the server. I&#39;ll reupload i=
t when<br class=3D"gmail_msg">
&gt; I&#39;ll have access to the laptop in question on Monday<br class=3D"g=
mail_msg">
<br class=3D"gmail_msg">
Hi,<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Did you have any luck digging this up?<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
Matthew Garrett | <a href=3D"mailto:mjg59@srcf.ucam.org" class=3D"gmail_msg=
" target=3D"_blank">mjg59@srcf.ucam.org</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div></blockquote></div>

--94eb2c0949dea9d4310547c87d2d--

