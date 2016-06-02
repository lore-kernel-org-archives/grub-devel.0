Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b8Y7p-0005gP-G1
	for mharc-grub-devel@gnu.org; Thu, 02 Jun 2016 15:17:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44674)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1b8Y7n-0005gH-KE
	for grub-devel@gnu.org; Thu, 02 Jun 2016 15:17:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1b8Y7m-0008K5-Bl
	for grub-devel@gnu.org; Thu, 02 Jun 2016 15:17:47 -0400
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:35658)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1b8Y7l-0008Id-MW
	for grub-devel@gnu.org; Thu, 02 Jun 2016 15:17:46 -0400
Received: by mail-wm0-x229.google.com with SMTP id a136so244615675wme.0
	for <grub-devel@gnu.org>; Thu, 02 Jun 2016 12:17:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=PX+KDjXCjzrrgZZaeuyotgxRrLV9PZ0cEraY996wl4E=;
	b=hn9I3bPN4oH/wNSnT0GovV9bVaC3ylVj5lW/sM84TiyPRpP9zp9gphRTXjUZEcs0uA
	tBN9NBjuqaIYprXf1/ENomSwoeoL8UqI0uEsnQQ7rr/QilZDGZvaxZaY0fe8Un6reZQ6
	kR5KB0oD9cpAuuu8lRfX5ldHuF/Kr+ycN6YaXQZcyhONRaSakt/CUes9RxLhBTZQX/q9
	Ecbf99XFVGc69EPkXL9I0WI/JnLfWyJDF3G3nMAxxlQ/JsviVb33jfZtmZo54lZ6njSS
	bkAt2qQuEefKU2CsK6eKok5N6AWuuq3jSbLaeBTypiVKfeVCTD0vaCyRtUDezd9g7FO/
	1e8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=PX+KDjXCjzrrgZZaeuyotgxRrLV9PZ0cEraY996wl4E=;
	b=CQx7lvGqBLXknIR2xbP2wU/2ZCFlGckHS+8Ae3J0U6krVHBgiXDeQj3ZKCvH08TRqU
	corezs1nAQFhG0Xf0ETeYA6arzJFdqycdGCHr2Ht72Y5eS7YihgJcmn5BB7SmW7AMXw6
	xuUqPtIbaz+xOtbFxy/WA4ALbpNopiX54g+uIUyReezoVyDXfhTk9e29yUf0p8mvRWDW
	rPGCvO1D0urUbiL3NgG86MDNKsI6gyan84ZI8puZTmXuQBvBrfxmiaXyNhKJfbhsfBnI
	40ltZFfHz1di5SNMTpxpPJr6pM7Cu9GXHVA/KC+guj74xVQBIvccYB1y79FpYf/zznlL
	sPdw==
X-Gm-Message-State: ALyK8tJbJpP2DKTwPQ4kI3FmI0TEszeqZrTz7LXdV9sJ3nfdx1HAOPnInVLPyj8wdNLKpV+4+U0SL8oYca1NNQ==
X-Received: by 10.28.113.86 with SMTP id m83mr305861wmc.67.1464895063551; Thu,
	02 Jun 2016 12:17:43 -0700 (PDT)
MIME-Version: 1.0
References: <CAA0a8nUVvpiEsPKz7-1tR0KnvQ9AphiHsNgN3KWksVS9JKrmFw@mail.gmail.com>
In-Reply-To: <CAA0a8nUVvpiEsPKz7-1tR0KnvQ9AphiHsNgN3KWksVS9JKrmFw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 02 Jun 2016 19:17:33 +0000
Message-ID: <CAEaD8JNXwR6nJMLEKaZNFmrLVebCywmsWg1ezpV=j8Fx0g6CGA@mail.gmail.com>
Subject: Re: Question: How to force GRUB module dependency?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1146913ee575980534507579
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Thu, 02 Jun 2016 19:17:48 -0000

--001a1146913ee575980534507579
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

No. And you shouldn't have the 2 different global functions named. Why
can't you just rename one of the functions?

Le jeu. 2 juin 2016 21:16, Mat Troi <mattroisang@gmail.com> a =C3=A9crit :

> Hi,
>
> If there are two modules that have the same function names.  Is there a
> way to force a 3rd module to pick up the right dependency?
>
> For example:
> Mod A and mod B both contain function_foo
>
> Mod C uses function_foo.
>
> Right now, mod C is using function_foo in mod B, is there a way I can
> force mod C to use function_foo in mod A?
>
> Thanks,
> Mat Troi
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1146913ee575980534507579
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">No. And you shouldn&#39;t have the 2 different global functi=
ons named. Why can&#39;t you just rename one of the functions?</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le jeu. 2 juin 2016 21:16, =
Mat Troi &lt;<a href=3D"mailto:mattroisang@gmail.com">mattroisang@gmail.com=
</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div d=
ir=3D"ltr"><div><div><div>Hi,<br><br></div>If there are two modules that ha=
ve the same function names.=C2=A0 Is there a way to force a 3rd module to p=
ick up the right dependency?<br><br></div><div>For example:<br></div><div>M=
od A and mod B both contain function_foo<br><br></div><div>Mod C uses funct=
ion_foo.<br><br></div><div>Right now, mod C is using function_foo in mod B,=
 is there a way I can force mod C to use function_foo in mod A?<br></div><d=
iv><br></div>Thanks,<br></div>Mat Troi<br></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1146913ee575980534507579--

