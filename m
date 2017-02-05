Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1caMr8-00079U-KN
	for mharc-grub-devel@gnu.org; Sun, 05 Feb 2017 08:27:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60576)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1caMr5-00078y-Mh
	for grub-devel@gnu.org; Sun, 05 Feb 2017 08:27:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1caMr4-0007j7-PT
	for grub-devel@gnu.org; Sun, 05 Feb 2017 08:27:47 -0500
Received: from mail-ua0-x22e.google.com ([2607:f8b0:400c:c08::22e]:35485)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1caMr4-0007j2-KV
	for grub-devel@gnu.org; Sun, 05 Feb 2017 08:27:46 -0500
Received: by mail-ua0-x22e.google.com with SMTP id y9so44512081uae.2
	for <grub-devel@gnu.org>; Sun, 05 Feb 2017 05:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=/Ruy1lKlUBe0u+H9ojvvjSy8B/tqgzwqncOTWAo7Gf8=;
	b=uR0vw0u8CuOnQ7iwyQzje6eOfQ0SvyBhWwWJbvGL2iFA90v5haqdeCpCfOlEx5K6wf
	UoGfW9DHL4mUy/xL5AGhGEU+Ru/Io7CWBvJccr/oKND4omgPvT35tnZSUfBEDQiFvUZA
	uEq1JtXL5AitanPXIuXbBmpnSB3NVHQkJBTaUyWiAyjCo/i8OIAw4VhYzPw4dFqxhfbr
	bPgOh2IRFqZKof4MQv3lDT+panyC9K9UCxFw6JxEQA7PS4NUzBXuf163GPxrRXXMyVLB
	+Br6ePK2eMNmSENog9ULKzqRGvGVCoHs5373X6WVAQLcRUlOCaRUepjNbrk4iQAsA4ki
	swsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=/Ruy1lKlUBe0u+H9ojvvjSy8B/tqgzwqncOTWAo7Gf8=;
	b=Y2Y9FvJoEnyVsYGWn853p7POVPYPpsYjFz7ctZrafCwAJnG+sFWiqNASSNppapwcdP
	aZwQzv1dNm52Ux2+u4XPs9MxuiS0DfXChK4Jqr5igsm8vmzYuUREafYhYrvQvBIdNSDa
	ua8dfwoL0aNvqYNG2ZYO3IzowPPeS8QSXwG/APBEeEvcQkRRcL/00WIFIbfMt7NDEkMW
	UNGPiyS15TPjuaNfIAwGV4oJoW9BZCVrBGy9lzXYY6g8ss84N+RmAlKlfHH1AdatpYLn
	6a1fiFJKjDYZw1Mvwja8+QPuY9T7wPx+DbL4UGhJOtd2qc9jZ2omhdV7A4k513d9ZRwS
	s+VQ==
X-Gm-Message-State: AIkVDXL2rt9+VbDAlwGqXBE0OavGIDPSBhpJKYtPnYwHUKI6OF7qs0M9541lAPcSi8XEMZDNcIoo9eAvKMEwaQ==
X-Received: by 10.176.81.234 with SMTP id h39mr2949621uaa.83.1486301265551;
	Sun, 05 Feb 2017 05:27:45 -0800 (PST)
MIME-Version: 1.0
References: <20170124003828.24762-1-mjg59@coreos.com>
	<CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
	<CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
	<CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
	<20170204212359.GA11656@srcf.ucam.org>
In-Reply-To: <20170204212359.GA11656@srcf.ucam.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 05 Feb 2017 13:27:34 +0000
Message-ID: <CAEaD8JNkw386SMmADrC_EHj9GvmydW_ahDVgmo24yKQ+c0+x_g@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c19204cf666730547c87aec
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22e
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
X-List-Received-Date: Sun, 05 Feb 2017 13:27:48 -0000

--94eb2c19204cf666730547c87aec
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Rebased and uploaded to branch phcoder/verifiers.

Le Sat, Feb 4, 2017 =C3=A0 10:24 PM, Matthew Garrett <mjg59@srcf.ucam.org> =
a
=C3=A9crit :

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

--94eb2c19204cf666730547c87aec
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Rebased and uploaded to branch=C2=A0phcoder/verifiers.</di=
v><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0Sat, Feb 4, 2017 =
=C3=A0=C2=A010:24 PM, Matthew Garrett &lt;<a href=3D"mailto:mjg59@srcf.ucam=
.org">mjg59@srcf.ucam.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">On Fri, Jan 27, 2017 at 09:08:33PM +0000, Vladimir &#39;=
phcoder&#39; Serbinenko wrote:<br class=3D"gmail_msg">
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
</blockquote></div>

--94eb2c19204cf666730547c87aec--

