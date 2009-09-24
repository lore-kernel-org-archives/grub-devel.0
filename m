Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqidK-0006K3-Mk
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2009 03:20:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqidJ-0006Jn-Ns
	for grub-devel@gnu.org; Thu, 24 Sep 2009 03:20:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqidH-0006IG-45
	for grub-devel@gnu.org; Thu, 24 Sep 2009 03:20:52 -0400
Received: from [199.232.76.173] (port=33123 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqidG-0006IB-R7
	for grub-devel@gnu.org; Thu, 24 Sep 2009 03:20:50 -0400
Received: from mx20.gnu.org ([199.232.41.8]:9875)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <hramrach@gmail.com>) id 1MqidG-0006Vt-4D
	for grub-devel@gnu.org; Thu, 24 Sep 2009 03:20:50 -0400
Received: from fg-out-1718.google.com ([72.14.220.158])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MqidF-0006nE-E4
	for grub-devel@gnu.org; Thu, 24 Sep 2009 03:20:49 -0400
Received: by fg-out-1718.google.com with SMTP id e21so1564140fga.12
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 00:20:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=8+ZeL6dW2Cqd+26ihNt8cGqwPx76oxwV9NKJTXZZz4Q=;
	b=CQHZIHfohzSH/g49y8xBW2QZvffWJNywcT2xKSOVeCyLNA3cQie5JkYhRxVb0J+ayt
	FXy6NZe9Ib+qdH0FbxjcodKWAlwWZESzezaDUJmkzZ1v1eUxX7hS5+JNeaEuD7A4jqEt
	/VBsTiCOByQI80Kda7QcziZ4nU8pTmVMrNIr8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=XWc2Z4HBQp0VNJE/1YbVfF5uc28akYDGhlJTNTw3emEukPgoeZtaRuiLppnQSvHbwx
	lt2PnNWm0Zg/csQoTb2G+jsfKcSqXNWdZPUvCc9xFDVt5u/COCvqnm4aX+kH5IlxMysA
	38XcB7bV+DKtwGIvVZObNumY3Wfa3nOn/EDLg=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.41.19 with SMTP id o19mr2757609fgo.45.1253776847621; Thu, 
	24 Sep 2009 00:20:47 -0700 (PDT)
In-Reply-To: <ca0f59980909231226i359ae036m9ed9d83e62f2071c@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909191348g35d4887en849fc79c1bd26285@mail.gmail.com>
	<a5d587fb0909200130q5bd77617ida6078a85a50d44f@mail.gmail.com>
	<ca0f59980909201117h220b9d72r5af31d4d3c5ab51b@mail.gmail.com>
	<a5d587fb0909210216l4d8ba41fi50fa625ba302e647@mail.gmail.com>
	<ca0f59980909210756g2466b73dide0f97edd550af01@mail.gmail.com>
	<a5d587fb0909230429i39ffb68fl3b5eb6630a83c4ee@mail.gmail.com>
	<ca0f59980909230511h6c44eec4p63ccebab5e6dd84c@mail.gmail.com>
	<ca0f59980909231010w228b2265i49551c27ff8f3398@mail.gmail.com>
	<ca0f59980909231226i359ae036m9ed9d83e62f2071c@mail.gmail.com>
Date: Thu, 24 Sep 2009 09:20:47 +0200
X-Google-Sender-Auth: 47e180b5675bc142
Message-ID: <a5d587fb0909240020t3f8ca6e3h8360c3b89a4e449e@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Thu, 24 Sep 2009 07:20:53 -0000

Hello,

Thanks for this menu preview looks very good.

I guess it could use more padding but if that can be added in the
style there is no problem with that.

There is also an odd column with blue background in text mode. Is that
replacement for the icons? I guess they should not be displayed if it
is not possible to render them.

There is also a background glitch in graphics mode. In text mode the
background of the menu items is cyan but it is blue in graphics.

2009/9/23 Bean <bean123ch@gmail.com>:
> Hi,
>
> Update:
> Add label widget
> Simple layout manager for panel widget.
>
> The resource file for new demo is uploaded at:
> http://grub4dos.sourceforge.net/menu.zip
>
> Here is the theme file for new demo:
>
> screen
> {

This is an odd element. Can't this be another panel or just background
form the toplevel panel?

It may be easier this way initially but getting the layout of the
inner pane right without a special element means that the layout is
actually usable at all levels.

Also requiring a screen element makes it harder to just take a menu
and pack it inside another menu.

> =C2=A0panel
> =C2=A0{
> =C2=A0 =C2=A0x =3D "5"
> =C2=A0 =C2=A0y =3D "5"

What is x and y? Isn't there a more descriptive name for this property?

Why does a panel even need x and y?

Typically it needs something like margin or border or padding to get
some offset between the inner elements and the outside.

This also reminds me that there is nice way of handling pixels in text
mode - just ignore them. That places the menu inside something like
this

http://www.gnome-look.org/CONTENT/content-files/84298-terminal.jpg

would also look reasonably in text where the image is not displayed.

>
> =C2=A0 =C2=A0top_left =3D "/menu/menu_tl.png,,black/cyan/#0x250F"
> =C2=A0 =C2=A0top =3D "/menu/menu_t.png,tiling,black/cyan/#0x2501"
> =C2=A0 =C2=A0top_right =3D "/menu/menu_tr.png,,black/cyan/#0x2513"
> =C2=A0 =C2=A0left =3D "/menu/menu_l.png,tiling,black/cyan/#0x2503"
> =C2=A0 =C2=A0right =3D "/menu/menu_r.png,tiling,black/cyan/#0x2503"
> =C2=A0 =C2=A0bottom_left =3D "/menu/menu_bl.png,,black/cyan/#0x2517"
> =C2=A0 =C2=A0bottom =3D "/menu/menu_b.png,tiling,black/cyan/#0x2501"
> =C2=A0 =C2=A0bottom_right =3D "/menu/menu_br.png,tiling,black/cyan/#0x251=
B"
>
> =C2=A0 =C2=A0background =3D "/menu/back.png,,#808080/cyan"
>
> =C2=A0 =C2=A0label
> =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0color =3D "black/cyan"
> =C2=A0 =C2=A0 =C2=A0image =3D "/menu/debian.png,,blue"
> =C2=A0 =C2=A0 =C2=A0title =3D "Hello Debian"
> =C2=A0 =C2=A0 =C2=A0spacing =3D 1
> =C2=A0 =C2=A0}
> =C2=A0 =C2=A0label
> =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0color =3D "yellow/cyan"
> =C2=A0 =C2=A0 =C2=A0image =3D "/menu/ubuntu.png,,blue"
> =C2=A0 =C2=A0 =C2=A0title =3D "Hello Ubuntui (long)"
> =C2=A0 =C2=A0 =C2=A0spacing =3D 1
> =C2=A0 =C2=A0}
> =C2=A0 =C2=A0label
> =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0color =3D "blue/cyan"
> =C2=A0 =C2=A0 =C2=A0image =3D "/menu/gentoo.png,,blue"
> =C2=A0 =C2=A0 =C2=A0title =3D "Hello Gentoo"
> =C2=A0 =C2=A0 =C2=A0spacing =3D 1
> =C2=A0 =C2=A0}
> =C2=A0}
> }
>
> The x/y/width/height property is not set in label widget, they'll be
> calculated automatically by panel. The width/height property of panel
> is also skipped, which means using the minimum width/height that
> contains child widgets.
>
> The full properties of these widgets are:
>
> screen:
> background - background image
>
> panel:
> background - background image
> top_left. top, top_right, left, right, bottom_left, bottom,
> bottom_right - image for borders

Are these meant to be borders only?

I guess people who use something like

http://openclipart.org/people/Anonymous/Anonymous_celtic_vine_corner.svg

won't want the whole menu offset by the size of the image.

Is it possible to set a border without supplying these images?


>
> label
> font - font name
> color - font color
> image - icon image
> title - title text
> spacing - space between image and title

I guess it would be better to change the naming a bit.
I would use 'text' rather than 'title'. The label can be used even for
plain text, not only huge captions (and there is no choice actually
because we have only a single plain font).

'spacing' should not be used alone. There is font spacing, line
spacing, the padding between contained elements, the padding the
padding between the contained elements and the border....
Each should be possible to set by a property so there is clearly more
than one spacing.


Thanks

Michal


