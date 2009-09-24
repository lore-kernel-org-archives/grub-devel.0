Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqkoV-0004L7-Tv
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2009 05:40:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqkoS-0004KZ-RK
	for grub-devel@gnu.org; Thu, 24 Sep 2009 05:40:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqkoN-0004KD-4l
	for grub-devel@gnu.org; Thu, 24 Sep 2009 05:40:31 -0400
Received: from [199.232.76.173] (port=54686 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqkoM-0004KA-WB
	for grub-devel@gnu.org; Thu, 24 Sep 2009 05:40:27 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:35882)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MqkoM-0001dX-9W
	for grub-devel@gnu.org; Thu, 24 Sep 2009 05:40:26 -0400
Received: by fxm1 with SMTP id 1so1237773fxm.31
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 02:40:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=jQV5ero3dMaRXVmEa0qwvSkQZcFS6w6szqKae8aH07U=;
	b=ERyqxNqYIJOi3ncTRyL9Va953rR7r0lN+DjPac6fVwhExfXsJchpSO+Drrvuyi4JCA
	s+LLMk0DRMaMCPSdf8sUJIxIdgY86fPcN/4hwWuX6pw/s0wofb3kmffbB+BN8PqHGr6U
	k1rb0Uw3UX+r7ufFUFzjn9tD04TGR9eJqTREo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=RsT12WqZ+pdvKESmDIZRBQ3jl0ZDA4wSh90Mcmza9F45lkdo2mrttrdA9QsKQYZgFp
	txDm3OpZNBH3AAdxXifvckPqyzW7C1xAXv6w6zNPLrOorWQ84Xty9qS8kD7YmXX1655a
	64yCuF8nGItXkKP9tJ9zKBpLXG3CoyWUg+y6k=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.231.15 with SMTP id d15mr2860514fgh.74.1253785225267; Thu, 
	24 Sep 2009 02:40:25 -0700 (PDT)
In-Reply-To: <ca0f59980909240151s741421b1wcceac97ee14eb89@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909201117h220b9d72r5af31d4d3c5ab51b@mail.gmail.com>
	<a5d587fb0909210216l4d8ba41fi50fa625ba302e647@mail.gmail.com>
	<ca0f59980909210756g2466b73dide0f97edd550af01@mail.gmail.com>
	<a5d587fb0909230429i39ffb68fl3b5eb6630a83c4ee@mail.gmail.com>
	<ca0f59980909230511h6c44eec4p63ccebab5e6dd84c@mail.gmail.com>
	<ca0f59980909231010w228b2265i49551c27ff8f3398@mail.gmail.com>
	<ca0f59980909231226i359ae036m9ed9d83e62f2071c@mail.gmail.com>
	<a5d587fb0909240020t3f8ca6e3h8360c3b89a4e449e@mail.gmail.com>
	<ca0f59980909240151s741421b1wcceac97ee14eb89@mail.gmail.com>
Date: Thu, 24 Sep 2009 11:40:25 +0200
X-Google-Sender-Auth: 908633201a1fda3c
Message-ID: <a5d587fb0909240240n20ce3eb6t78a05f102b7db539@mail.gmail.com>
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
X-List-Received-Date: Thu, 24 Sep 2009 09:40:33 -0000

2009/9/24 Bean <bean123ch@gmail.com>:
> On Thu, Sep 24, 2009 at 3:20 PM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> Hello,
>>
>> Thanks for this menu preview looks very good.
>>
>> I guess it could use more padding but if that can be added in the
>> style there is no problem with that.
>>
>> There is also an odd column with blue background in text mode. Is that
>> replacement for the icons? I guess they should not be displayed if it
>> is not possible to render them.
>
> Hi,
>
> The default handling for bitmap is to replace it with rect if it can't
> be displayed (text mode or file not found), although I can just skip
> it for the image in label widget.

Since there should be no element that shows only bitmap it can be
simply omitted.

>
>>
>> There is also a background glitch in graphics mode. In text mode the
>> background of the menu items is cyan but it is blue in graphics.
>
> It's actually the background image back.png, if you want to use color
> rect, change
>
> background =3D "/menu/back.png,,#808080/cyan"
>
> to
>
> background =3D ",#808080/cyan"

It's background of the menu panel, the items still do have cyan
background so that should apply (and should make the text visible).

>
>
>>
>> 2009/9/23 Bean <bean123ch@gmail.com>:
>>> Hi,
>>>
>>> Update:
>>> Add label widget
>>> Simple layout manager for panel widget.
>>>
>>> The resource file for new demo is uploaded at:
>>> http://grub4dos.sourceforge.net/menu.zip
>>>
>>> Here is the theme file for new demo:
>>>
>>> screen
>>> {
>>
>> This is an odd element. Can't this be another panel or just background
>> form the toplevel panel?
>>
>> It may be easier this way initially but getting the layout of the
>> inner pane right without a special element means that the layout is
>> actually usable at all levels.
>>
>> Also requiring a screen element makes it harder to just take a menu
>> and pack it inside another menu.
>
> The config file can store other information besides screen layout, for
> example styles. I use the screen node to locate the top widget.

That should not be necessary. Either a particular panel is installed
as the top window explicitly (and this should be possible because
later it should be possible to replace it with another panel) or one
is selected based on some implicit rule.

>
> As for menu, it's better to move it to a different tree, and reference
> it in the menu widget, perhaps something like this:

What is a menu widget, and how does it relate to the other menu widget(s)?

I do not see the connection.

I also do not see why the panel cannot be specified completely at the
very start.

If need be it could be done like

panel top_menu{
}

# add to the panel
panel top_menu{
#these don't have a name
 label {
  text =3D Ubuntu Linux
  Icon =3D ubuntu.png
}}

panel top_menu{
 label {
  text =3D Debian GNU/Linux
  icon =3D debian.png
}}

show top_menu

Adding to an already created object should be possible
programatically, and it is possible even in configuration. However,
this method is quite error-prone in case you mistype the element name.

Defining the element tree all at once either succeeds or fails visibly.

>
>
> screen {
> =C2=A0menu {
> =C2=A0 =C2=A0start =3D "sub_menu/bb"
> =C2=A0}
> }
>
> menu {
> =C2=A0item {
> =C2=A0 =C2=A0title =3D "aa"
> =C2=A0 =C2=A0command =3D =C2=A0..
> =C2=A0}
> =C2=A0menu {
> =C2=A0 =C2=A0title =3D "sub_menu"
> =C2=A0 =C2=A0item {
> =C2=A0 =C2=A0 =C2=A0title =3D "bb"
> =C2=A0 =C2=A0 =C2=A0command =3D =C2=A0..
> =C2=A0 =C2=A0}
> =C2=A0 =C2=A0item {
> =C2=A0 =C2=A0 =C2=A0title =3D "cc"
> =C2=A0 =C2=A0 =C2=A0command =3D =C2=A0..
> =C2=A0 =C2=A0}
> =C2=A0}
> }
>
> Then we can use <enter> and <escape> to walk the menu tree. menu
> widget would generate the corresponding label based on the current
> menu level.
>
>>
>>> =C3=A1panel
>>> =C3=A1{
>>> =C3=A1 =C3=A1x =3D "5"
>>> =C3=A1 =C3=A1y =3D "5"
>>
>> What is x and y? Isn't there a more descriptive name for this property?
>>
>> Why does a panel even need x and y?
>
> x, y is the top left coordination of the widget. x,y,width,height is
> used to defined the position of widget, although for label, it can be
> omit as panel can calculate it for them.
>

This is not what layout should be about. Internally the position and
size of the element should be known but people are usually concerned
about the element being in the center of the screen, offset at least
some amount from each edge, etc.


>> Typically it needs something like margin or border or padding to get
>> some offset between the inner elements and the outside.
>>
>> This also reminds me that there is nice way of handling pixels in text
>> mode - just ignore them. That places the menu inside something like
>> this
>>
>> http://www.gnome-look.org/CONTENT/content-files/84298-terminal.jpg
>>
>> would also look reasonably in text where the image is not displayed.
>>
>
> But sometimes we also need border in text mode, currently it would
> show bitmap in graphic mode, and a ascii box in text mode.

This is somewhat problematic. What if I have a border in the
background bitmap already but want to show a border in text mode. How
does this work if I set the border bitmap only for some directions
(incomplete border) ?


>
>>>
>>> =C3=A1 =C3=A1top_left =3D "/menu/menu_tl.png,,black/cyan/#0x250F"
>>> =C3=A1 =C3=A1top =3D "/menu/menu_t.png,tiling,black/cyan/#0x2501"
>>> =C3=A1 =C3=A1top_right =3D "/menu/menu_tr.png,,black/cyan/#0x2513"
>>> =C3=A1 =C3=A1left =3D "/menu/menu_l.png,tiling,black/cyan/#0x2503"
>>> =C3=A1 =C3=A1right =3D "/menu/menu_r.png,tiling,black/cyan/#0x2503"
>>> =C3=A1 =C3=A1bottom_left =3D "/menu/menu_bl.png,,black/cyan/#0x2517"
>>> =C3=A1 =C3=A1bottom =3D "/menu/menu_b.png,tiling,black/cyan/#0x2501"
>>> =C3=A1 =C3=A1bottom_right =3D "/menu/menu_br.png,tiling,black/cyan/#0x2=
51B"
>>>
>>> =C3=A1 =C3=A1background =3D "/menu/back.png,,#808080/cyan"
>>>
>>> =C3=A1 =C3=A1label
>>> =C3=A1 =C3=A1{
>>> =C3=A1 =C3=A1 =C3=A1color =3D "black/cyan"
>>> =C3=A1 =C3=A1 =C3=A1image =3D "/menu/debian.png,,blue"
>>> =C3=A1 =C3=A1 =C3=A1title =3D "Hello Debian"
>>> =C3=A1 =C3=A1 =C3=A1spacing =3D 1
>>> =C3=A1 =C3=A1}
>>> =C3=A1 =C3=A1label
>>> =C3=A1 =C3=A1{
>>> =C3=A1 =C3=A1 =C3=A1color =3D "yellow/cyan"
>>> =C3=A1 =C3=A1 =C3=A1image =3D "/menu/ubuntu.png,,blue"
>>> =C3=A1 =C3=A1 =C3=A1title =3D "Hello Ubuntui (long)"
>>> =C3=A1 =C3=A1 =C3=A1spacing =3D 1
>>> =C3=A1 =C3=A1}
>>> =C3=A1 =C3=A1label
>>> =C3=A1 =C3=A1{
>>> =C3=A1 =C3=A1 =C3=A1color =3D "blue/cyan"
>>> =C3=A1 =C3=A1 =C3=A1image =3D "/menu/gentoo.png,,blue"
>>> =C3=A1 =C3=A1 =C3=A1title =3D "Hello Gentoo"
>>> =C3=A1 =C3=A1 =C3=A1spacing =3D 1
>>> =C3=A1 =C3=A1}
>>> =C3=A1}
>>> }
>>>
>>> The x/y/width/height property is not set in label widget, they'll be
>>> calculated automatically by panel. The width/height property of panel
>>> is also skipped, which means using the minimum width/height that
>>> contains child widgets.
>>>
>>> The full properties of these widgets are:
>>>
>>> screen:
>>> background - background image
>>>
>>> panel:
>>> background - background image
>>> top_left. top, top_right, left, right, bottom_left, bottom,
>>> bottom_right - image for borders
>>
>> Are these meant to be borders only?
>>
>> I guess people who use something like
>>
>> http://openclipart.org/people/Anonymous/Anonymous_celtic_vine_corner.svg
>>
>> won't want the whole menu offset by the size of the image.
>>
>> Is it possible to set a border without supplying these images?
>
> For those image, just use it as background image. Perhaps sometime like t=
his:
>
> panel
> {
> =C2=A0background =3D "image.png"
> =C2=A0panel
> =C2=A0{
> =C2=A0 =C2=A0x =3D 10%
> =C2=A0 =C2=A0y =3D 10%
> =C2=A0 =C2=A0width =3D -0
> =C2=A0 =C2=A0height =3D -0
> =C2=A0 =C2=A0..
> }

That would work for single decoration. However, if I have such
decoration for multiple locations (ie top right and bottom left) I
would have to compose them into a single image and scale them which is
doable but not nice, especially because scaling is slow and ugly.

Also in some cases the border bitmap is meant to be mostly background
(ie it contains the border and a large gradient that only slightly
differs from the background colour).

Thanks

Michal


