Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bXV54-0003Xl-Rs
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2016 11:06:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39532)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXV50-0003Un-Sp
	for grub-devel@gnu.org; Wed, 10 Aug 2016 11:06:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXV4y-0001im-5F
	for grub-devel@gnu.org; Wed, 10 Aug 2016 11:06:01 -0400
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:36032)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1bXV4x-0001ho-Oe
	for grub-devel@gnu.org; Wed, 10 Aug 2016 11:06:00 -0400
Received: by mail-wm0-x231.google.com with SMTP id q128so99638268wma.1
	for <grub-devel@gnu.org>; Wed, 10 Aug 2016 08:05:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=VxuhHQoakOjEg+M5amy9J8cy9apbkv43mGWY/h1bce4=;
	b=EHdqvaSY7vahvBiRVL3qgEAk1WujbMDc5ndyhFPoC7CZS8zbZY+bpH3vXMTPPsxY2z
	2vSy5Hvru8RB/9o/nl1v5RKx2MATeFKWk/WwsI+kLhb5y1XNApBge0jfkOLo9Lp9GYDg
	atQg+eM0jO3zvrf2Y85txzDRdNSaKC0jmhfbqwE8g6aYv+pE6ohB9kmKe6UeYwyfsHsX
	C1Mp/pSTekR8+Ovcue91XWiHg3RFfa+dN/E+a2mxNeiQZQI20pb0ReiLxY/ClrXhlzuU
	X7Z5INhsZPqv/pe6qNPCz9vQWRBmPTVwZlAzyUIoHozDPQy8xw9eTvYwMo3GtcxkedWA
	/bsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=VxuhHQoakOjEg+M5amy9J8cy9apbkv43mGWY/h1bce4=;
	b=OF9eqaY5P9WH6rvCDkxpRZUxCVOK7RcUHRx8uP8UUXx4tNGL/j9/JDBZzucmpr+NyE
	oS4WGm5p18IZOl79e52MogtcYNmjx1jtb2Rr7+vTF8PfkaNq0CDo3oGIZAe2z4PgWiqg
	83j7Te+QG7Jr/eHNmtawF+CaQ0A7mUtwxlyQNJDEQQj2ByXqB/fO6MWRIsrd94DcBD6k
	VLGBeOeDKonrcFXXfMlIqcGwKDoGJERzQ2TRRjNXqMJ0ed8qfXrA2rXKWMbNNjtvnO+m
	5q328KpqGh2PA9XYDDFpvjCPWExOHDWF/U1bq5xfUl499cJua4+QZGgNQngDMx38eu/9
	TE3w==
X-Gm-Message-State: AEkoousT6SF7yrtCkaDp14ZJJOZKBdv7zSBPEKKCU1s6h/L+kk0dYWNO5B5duTDHeZ2dzsUJ3THyEFNr5/oD8Q==
X-Received: by 10.194.166.37 with SMTP id zd5mr4441519wjb.170.1470841558812;
	Wed, 10 Aug 2016 08:05:58 -0700 (PDT)
MIME-Version: 1.0
References: <CAA0a8nUVvpiEsPKz7-1tR0KnvQ9AphiHsNgN3KWksVS9JKrmFw@mail.gmail.com>
	<CAEaD8JNXwR6nJMLEKaZNFmrLVebCywmsWg1ezpV=j8Fx0g6CGA@mail.gmail.com>
	<c50f69f4-0f44-f9d2-f167-ac205ecb87de@snowmoose.com>
In-Reply-To: <c50f69f4-0f44-f9d2-f167-ac205ecb87de@snowmoose.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 10 Aug 2016 15:05:48 +0000
Message-ID: <CAEaD8JN8B0YEo47bPFi0Gqn0vO+NC=ssACCoiSV7Jw=OZCdbbg@mail.gmail.com>
Subject: Re: Question: How to force GRUB module dependency?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e01183a50a2558f0539b8fc05
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Wed, 10 Aug 2016 15:06:04 -0000

--089e01183a50a2558f0539b8fc05
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Fri, Jun 3, 2016 =C3=A0 3:03 PM, Alan Perry <aperry@snowmoose.com> a =C3=
=A9crit :

> I think that I recognize this issue. There is a direct call into a
> driver to get the device handle. If you want to substitute that driver,
> then the substitute driver needs to have that same global function.
>
> There should be a better way to get that device handle than calling
> directly into the driver.
>
Please provide more details. Device handle is something opaque on purpose
and is only exposed in very limited manner. Which function do you have in
mind?

>
> alan
>
> On 6/2/16 12:17 PM, Vladimir 'phcoder' Serbinenko wrote:
> >
> > No. And you shouldn't have the 2 different global functions named. Why
> > can't you just rename one of the functions?
> >
> >
> > Le jeu. 2 juin 2016 21:16, Mat Troi <mattroisang@gmail.com
> > <mailto:mattroisang@gmail.com>> a =C3=A9crit :
> >
> >     Hi,
> >
> >     If there are two modules that have the same function names.  Is
> >     there a way to force a 3rd module to pick up the right dependency?
> >
> >     For example:
> >     Mod A and mod B both contain function_foo
> >
> >     Mod C uses function_foo.
> >
> >     Right now, mod C is using function_foo in mod B, is there a way I
> >     can force mod C to use function_foo in mod A?
> >
> >     Thanks,
> >     Mat Troi
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e01183a50a2558f0539b8fc05
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Fri, Jun 3, 2016 =C3=A0=C2=A03:03 PM, Alan Perry &lt;<a href=3D"mailto:a=
perry@snowmoose.com">aperry@snowmoose.com</a>&gt; a =C3=A9crit=C2=A0:<br></=
div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">I think that I recognize this issue. The=
re is a direct call into a<br>
driver to get the device handle. If you want to substitute that driver,<br>
then the substitute driver needs to have that same global function.<br>
<br>
There should be a better way to get that device handle than calling<br>
directly into the driver.<br></blockquote><div>Please provide more details.=
 Device handle is something opaque on purpose and is only exposed in very l=
imited manner. Which function do you have in mind?=C2=A0</div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">
<br>
alan<br>
<br>
On 6/2/16 12:17 PM, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;<br>
&gt; No. And you shouldn&#39;t have the 2 different global functions named.=
 Why<br>
&gt; can&#39;t you just rename one of the functions?<br>
&gt;<br>
&gt;<br>
&gt; Le jeu. 2 juin 2016 21:16, Mat Troi &lt;<a href=3D"mailto:mattroisang@=
gmail.com" target=3D"_blank">mattroisang@gmail.com</a><br>
&gt; &lt;mailto:<a href=3D"mailto:mattroisang@gmail.com" target=3D"_blank">=
mattroisang@gmail.com</a>&gt;&gt; a =C3=A9crit :<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0Hi,<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0If there are two modules that have the same functio=
n names.=C2=A0 Is<br>
&gt;=C2=A0 =C2=A0 =C2=A0there a way to force a 3rd module to pick up the ri=
ght dependency?<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0For example:<br>
&gt;=C2=A0 =C2=A0 =C2=A0Mod A and mod B both contain function_foo<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0Mod C uses function_foo.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0Right now, mod C is using function_foo in mod B, is=
 there a way I<br>
&gt;=C2=A0 =C2=A0 =C2=A0can force mod C to use function_foo in mod A?<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0Thanks,<br>
&gt;=C2=A0 =C2=A0 =C2=A0Mat Troi<br>
&gt;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--089e01183a50a2558f0539b8fc05--

