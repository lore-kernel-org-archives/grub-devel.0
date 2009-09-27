Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrwM5-0006Lj-3M
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 12:12:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrwM3-0006La-N0
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:12:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrwLy-0006LO-VP
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:12:07 -0400
Received: from [199.232.76.173] (port=49016 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrwLy-0006LL-Rx
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:12:02 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:40984)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MrwLy-0002lo-As
	for grub-devel@gnu.org; Sun, 27 Sep 2009 12:12:02 -0400
Received: by fxm1 with SMTP id 1so3090397fxm.31
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 09:12:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=ot/Ym2p31fChb8+cyo6/ohwa2gQ2PRoeQou2/3W4IVI=;
	b=HBQkEmIqiJf+xAL1asMw1kgA+X6j1qqeep9HjFcquRbRCerGPx+x0Jaw3rZmiJNhzK
	ag7mFVLy9l+4F8CloihQvwkaHtgli/kiKIvrABmxDU5kOT2HvAtFADsgmdHfgIYu4ay/
	95VyKPqg+c4qXCAwPDSQDEe9HiDevfWs3jFI0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=u1PaDUqAZ+GjTu+ZiYPZSPbTjJk7WOIel7WAB6CsijKGTQ/4UhzVdEQQoHBQf1JzWc
	JubLLRPbFARqvVutTQqGa6JKm2H/RvUmkqWx9QgqAb9Bn6D4c0J98rF4fbIHA7fEU87o
	Yfvv9Lo3DF99IgbXXXQWVJV8xaTK1cS7jURgQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.204.156.15 with SMTP id u15mr2198895bkw.37.1254067921092; Sun, 
	27 Sep 2009 09:12:01 -0700 (PDT)
In-Reply-To: <ca0f59980909250845u3e524b2ekcc54bb6d2cd51cba@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909250100w1069383dw9c0cbef2a63a5216@mail.gmail.com>
	<a5d587fb0909250200o2361d493oae57d31fa4091504@mail.gmail.com>
	<ca0f59980909250212o198b66aeo519690e0a4ff9471@mail.gmail.com>
	<a5d587fb0909250246k26d32f47kb6b13e4a15016cb@mail.gmail.com>
	<ca0f59980909250302v5b8064f9jf05e2b31ed3d8dcd@mail.gmail.com>
	<a5d587fb0909250313l7619ade4u1ffe73c0a145779a@mail.gmail.com>
	<ca0f59980909250319j48350caahc7f509ab25e4eaa1@mail.gmail.com>
	<a5d587fb0909250337m54bcc6qe42bee4962ce8d65@mail.gmail.com>
	<ca0f59980909250845u3e524b2ekcc54bb6d2cd51cba@mail.gmail.com>
Date: Sun, 27 Sep 2009 18:12:01 +0200
X-Google-Sender-Auth: 0d86191354315335
Message-ID: <a5d587fb0909270912u43e4882bpd05250fd93ff7ca0@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 27 Sep 2009 16:12:07 -0000

Hello

2009/9/25 Bean <bean123ch@gmail.com>:
> Hi,
>
> Update:
>
> Some adjustment to data representation. For example:
>
> background =3D "/splash.png"
>
> means loads splash.png, no extra handling if loading fails (text mode
> or file not found)
>
> background =3D "/splash.png,,blue"
>
> means loads splash.png, if it fails, replace it with rect that has
> blue background

This sounds reasonable for a background image. The background can be
also used for transparent parts of the image. For a label icon the
background should be probably taken from the label, including
transparent background or image background. If the icon fails to load
the size is zero unless explicitly scaled.

>
> Add new number format to specify size for both graphic and text mode:
>
> space =3D 10/0

I would prefer if the spacing would not need to be specified
separately for text mode and graphics mode.

I hope I can get to creating some layout mockups so that we can see if
that is feasible.

>
> 10 pixel in graphic text, 0 in text mode
>
> New layout manger, it support the following parameters:
>
> columns
> valign
> halign
> width
> height
> vspace
> hspace
> vmargin
> hmargin
>
> width/height is the size of widget, if it's not set, the size is
> calculated automatically using the size of child widgets

For sizing two modes are useful: the minimum sizing that assigns the
size required to display all content and the maximum sizing that
expands the widget as much as possible. If width =3D 100% means that any
siblings are not displayed because the widget occupies exactly the
available space then a different notation would be useful for taking a
share of the available width.

>
> vmargin, hmargin is the distance between horizontal and vertical
> border, positive value is from left/top, while negative value is from
> right/bottom, for example:
>
> panel
> {
> =C2=A0vmargin =3D -0
> =C2=A0hmargin =3D -0
> }
>
> places the panel in the bottom right corner.

How does this resolve the problem of setting the top, left, bottom and
right margin without knowing the size (width, height) of the panel?

I know that when panel is drawn the size is known but the size might
not be known when the configuration is written (different screen sizes
or label lengths). Setting the size (width, height) might be
appropriate in some cases but in most it should be calculated
automatically so that the layout fits in the available space.

I might want a bit of space (like 0.5 em or 0.5c) around a label so
that the label text is not sticking to the border as it was in the
last demo.

If I have a background picture over which I want to draw the menu and
it has a designated area for this I can either measure the menu
position as x,y,width, height or as top, left, bottom, right. The
latter has the advantage that if I decide to allow scaling the picture
I can measure the margin in % and the rounding error for each border
is the same. For x,y,width,height the rounding error of the bottom
corner is twice as large.

In the general case I would want to avoid the menu sticking to the
border of the screen which again calls for a margin.

>
> Here is a sample config file that shows different valign/halign
> combination, the image file is inside the previous menu.zip.
>
> screen
> {
> =C2=A0halign =3D "center"
> =C2=A0valign =3D "center"
> =C2=A0columns =3D 3

This is not nice because when you add a new panel it wraps to the next
row. For most uses grouping panels in a single direction seems more
useful. When they have some logical order that order is preserved when
a new panel is added.

> =C2=A0background =3D "/menu/back.png"
>
> =C2=A0panel
> =C2=A0{
> =C2=A0 =C2=A0background =3D ",blue"
> =C2=A0 =C2=A0hspace =3D 10/0
> =C2=A0 =C2=A0vspace =3D 5/0
> =C2=A0 =C2=A0halign =3D left
> =C2=A0 =C2=A0valign =3D top
> =C2=A0 =C2=A0width =3D 28%
> =C2=A0 =C2=A0height =3D 28%

Calculating this value is error prone and redundant since it is the
same for all panels.

Thanks

Michal


