Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z7pI1-0000jn-5q
	for mharc-grub-devel@gnu.org; Wed, 24 Jun 2015 14:20:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38535)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1Z7pHx-0000jB-Ku
	for grub-devel@gnu.org; Wed, 24 Jun 2015 14:20:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1Z7pCn-00059j-Ae
	for grub-devel@gnu.org; Wed, 24 Jun 2015 14:15:28 -0400
Received: from mail-la0-x235.google.com ([2a00:1450:4010:c03::235]:33867)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1Z7pCn-00056x-09
	for grub-devel@gnu.org; Wed, 24 Jun 2015 14:15:25 -0400
Received: by lagx9 with SMTP id x9so31069766lag.1
	for <grub-devel@gnu.org>; Wed, 24 Jun 2015 11:15:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=r+YfgMkb64xRAH4Jd6H3U6sLC/UchaBI4V1xgbRA2CA=;
	b=sj583C1Vlc9JxC4hbAcikvxum5Sc2aGFWgeUndtejHuqBrLciCakOhaEHIw20gjbDI
	dW/S7oIu2BJ6U9rY3NMxkCxlvXcwzq72DpA2s4mMOvhymx3XPZBQYjgnVoUeJd5dI+tC
	gBCk2p6pZn7PJc2ocC68tI9bxrRi3lA6copNVzVirZFFR08oSsfp6hZBEY6vsTXlMlXh
	AZo3e/sItptEh6NVDgF61XAl2st2Cu7foDK4YhUFUCFqwgO2Gi/VIjXy3VcIYFSfhpfO
	Jy8+98ycNSv+llwSWbwrdqiP0+N5ipmKY7sd1o5P3FzOfQq89FGK8fOCY+8mvy2WwEJa
	vvDw==
MIME-Version: 1.0
X-Received: by 10.152.9.137 with SMTP id z9mr41445663laa.68.1435169723665;
	Wed, 24 Jun 2015 11:15:23 -0700 (PDT)
Received: by 10.114.186.6 with HTTP; Wed, 24 Jun 2015 11:15:23 -0700 (PDT)
In-Reply-To: <BLU437-SMTP62F8809585FEC0CF717EB8F6AF0@phx.gbl>
References: <BLU437-SMTP62F8809585FEC0CF717EB8F6AF0@phx.gbl>
Date: Wed, 24 Jun 2015 20:15:23 +0200
Message-ID: <CAN9vWDLqVUYFYW-R9uYFstp6sGXzSCj50+AzeSEHZinvZFb8yQ@mail.gmail.com>
Subject: Re: grub2 and touch screen
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1132f00a9255050519477dcf
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 24 Jun 2015 18:20:47 -0000

--001a1132f00a9255050519477dcf
Content-Type: text/plain; charset=UTF-8

doesn't your device have any buttons(volume?) without the keyboad?
That would be way easier then adding touchscreen support especially if UEFI
doesn't provide a API for that(which I guess it doesn't).

On Wed, Jun 24, 2015 at 2:06 PM, Theodore Christophe <
mission_theodore@hotmail.com> wrote:

> hello all,
>
> First of all, thank-you for your works.
>
> I have installed Fedora21 on my laptop (Medion all in one) with dual boot,
> and every-thing is working fine.
> Grub2 give me the choice between win8.1 and FC21, and other rescue.
>
> BUT when I use my laptop as touch pad (by removing the screen), with no
> keyboard, I could not select the boot I want to use. Fedora is the default
> and the touch screen is working fine after.
>
> Do you think that grub can manage the touch screen (something like two
> button win81 and FC21) ?
>
> Thank you for your attention,
> Christophe
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1132f00a9255050519477dcf
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">doesn&#39;t your device have any buttons(volume?) without =
the keyboad?<div>That would be way easier then adding touchscreen support e=
specially if UEFI doesn&#39;t provide a API for that(which I guess it doesn=
&#39;t).</div></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quot=
e">On Wed, Jun 24, 2015 at 2:06 PM, Theodore Christophe <span dir=3D"ltr">&=
lt;<a href=3D"mailto:mission_theodore@hotmail.com" target=3D"_blank">missio=
n_theodore@hotmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex">hello all,<br>
<br>
First of all, thank-you for your works.<br>
<br>
I have installed Fedora21 on my laptop (Medion all in one) with dual boot, =
and every-thing is working fine.<br>
Grub2 give me the choice between win8.1 and FC21, and other rescue.<br>
<br>
BUT when I use my laptop as touch pad (by removing the screen), with no key=
board, I could not select the boot I want to use. Fedora is the default and=
 the touch screen is working fine after.<br>
<br>
Do you think that grub can manage the touch screen (something like two butt=
on win81 and FC21) ?<br>
<br>
Thank you for your attention,<br>
Christophe<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div><br></div>

--001a1132f00a9255050519477dcf--

