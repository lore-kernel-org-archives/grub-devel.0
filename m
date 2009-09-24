Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqwMW-00081F-DK
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2009 18:00:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqwMU-00080v-8o
	for grub-devel@gnu.org; Thu, 24 Sep 2009 18:00:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqwMS-00080j-Gq
	for grub-devel@gnu.org; Thu, 24 Sep 2009 18:00:24 -0400
Received: from [199.232.76.173] (port=40367 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqwMS-00080g-D1
	for grub-devel@gnu.org; Thu, 24 Sep 2009 18:00:24 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:45981)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MqwMR-0004jr-O0
	for grub-devel@gnu.org; Thu, 24 Sep 2009 18:00:24 -0400
Received: by fg-out-1718.google.com with SMTP id e21so1004fga.12
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 15:00:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=uJ9fufdFpVdh+y/cdFYRl1jVTkPtYue9D9VGoJ9tDnQ=;
	b=DI9pD/JlnhjgBCK/e9vK3MNW1q0MbR7VEXYrks6uWVPc6ZW1B8OUfF1WCxhax6neIf
	EcsFyqO9BDHCZwiUIeVIyJsipx7KXKsvkUCjQAKdKxibb4TGuLj6HALtvVBvcunOkRiH
	gHbLv/mhtFSufjCt6b3hmfyU6UQAGCDSeVQKQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Z5vClI/2NZ0nRKNbT4+zDJw42MERvOgSAlJQBLKaf4dyprDu56HD2qgcnarHoEa7tU
	9+FEG+eUenrZluITRqqG34TYDC03ng34usi80AA9T14/DQ4rBPrF8PEOBxvhQKjN6qFK
	ZMTYGeBtDE3he4wRG7zILcWv5G/hTZdKhkGbY=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.8.36 with SMTP id 36mr450485fgh.7.1253829621756; Thu, 24 
	Sep 2009 15:00:21 -0700 (PDT)
In-Reply-To: <ca0f59980909240331u3ec9b3b8ob5a2c15a79640035@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909210756g2466b73dide0f97edd550af01@mail.gmail.com>
	<a5d587fb0909230429i39ffb68fl3b5eb6630a83c4ee@mail.gmail.com>
	<ca0f59980909230511h6c44eec4p63ccebab5e6dd84c@mail.gmail.com>
	<ca0f59980909231010w228b2265i49551c27ff8f3398@mail.gmail.com>
	<ca0f59980909231226i359ae036m9ed9d83e62f2071c@mail.gmail.com>
	<a5d587fb0909240020t3f8ca6e3h8360c3b89a4e449e@mail.gmail.com>
	<ca0f59980909240151s741421b1wcceac97ee14eb89@mail.gmail.com>
	<a5d587fb0909240240n20ce3eb6t78a05f102b7db539@mail.gmail.com>
	<ca0f59980909240331u3ec9b3b8ob5a2c15a79640035@mail.gmail.com>
Date: Fri, 25 Sep 2009 00:00:21 +0200
X-Google-Sender-Auth: 1a358298b28a896e
Message-ID: <a5d587fb0909241500wed0bdadi21f9fa711b7347cf@mail.gmail.com>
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
X-List-Received-Date: Thu, 24 Sep 2009 22:00:26 -0000

2009/9/24 Bean <bean123ch@gmail.com>:
> On Thu, Sep 24, 2009 at 5:40 PM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>>>>
>>>> There is also a background glitch in graphics mode. In text mode the
>>>> background of the menu items is cyan but it is blue in graphics.
>>>
>>> It's actually the background image back.png, if you want to use color
>>> rect, change
>>>
>>> background =3D "/menu/back.png,,#808080/cyan"
>>>
>>> to
>>>
>>> background =3D ",#808080/cyan"
>>
>> It's background of the menu panel, the items still do have cyan
>> background so that should apply (and should make the text visible).
>
> Hi,
>
> Oh, background color is ignored in graphic mode text, as it can ruin
> the background image.

Isn't that what transparent background is for?


>
>>
>>>
>>>
>>>>
>>>> 2009/9/23 Bean <bean123ch@gmail.com>:
>>>>> Hi,
>>>>>
>>>>> Update:
>>>>> Add label widget
>>>>> Simple layout manager for panel widget.
>>>>>
>>>>> The resource file for new demo is uploaded at:
>>>>> http://grub4dos.sourceforge.net/menu.zip
>>>>>
>>>>> Here is the theme file for new demo:
>>>>>
>>>>> screen
>>>>> {
>>>>
>>>> This is an odd element. Can't this be another panel or just background
>>>> form the toplevel panel?
>>>>
>>>> It may be easier this way initially but getting the layout of the
>>>> inner pane right without a special element means that the layout is
>>>> actually usable at all levels.
>>>>
>>>> Also requiring a screen element makes it harder to just take a menu
>>>> and pack it inside another menu.
>>>
>>> The config file can store other information besides screen layout, for
>>> example styles. I use the screen node to locate the top widget.
>>
>> That should not be necessary. Either a particular panel is installed
>> as the top window explicitly (and this should be possible because
>> later it should be possible to replace it with another panel) or one
>> is selected based on some implicit rule.
>
> screen is special case as width/height need to be set to the size of
> screen, but panel doesn't have initial size. We can always add a panel

Certainly an element that does not have any parent is special.
Inventing a new element only for the purpose of not having a parent
seems over the board, though.

There is certainly some check necessary for this situation but there
is no need to force the user to implement the check in the
configuration. What if the screen element is omitted and a panel or
label is created without any enclosing screen? Would it fail in some
way ? Crash even?

> to cover the screen:
>
> screen
> {
> =C2=A0panel
> =C2=A0{
> =C2=A0 =C2=A0x =3D 0
> =C2=A0 =C2=A0y =3D 0
> =C2=A0 =C2=A0width =3D 100%
> =C2=A0 =C2=A0height =3D 100%
> =C2=A0}
> }
>
>>
>>>
>>> As for menu, it's better to move it to a different tree, and reference
>>> it in the menu widget, perhaps something like this:
>>
>> What is a menu widget, and how does it relate to the other menu widget(s=
)?
>>
>> I do not see the connection.
>>
>> I also do not see why the panel cannot be specified completely at the
>> very start.
>>
>> If need be it could be done like
>>
>> panel top_menu{
>> }
>>
>> # add to the panel
>> panel top_menu{
>> #these don't have a name
>> =C3=A1label {
>> =C3=A1text =3D Ubuntu Linux
>> =C3=A1Icon =3D ubuntu.png
>> }}
>>
>> panel top_menu{
>> =C3=A1label {
>> =C3=A1text =3D Debian GNU/Linux
>> =C3=A1icon =3D debian.png
>> }}
>>
>> show top_menu
>>
>> Adding to an already created object should be possible
>> programatically, and it is possible even in configuration. However,
>> this method is quite error-prone in case you mistype the element name.
>>
>> Defining the element tree all at once either succeeds or fails visibly.
>>
>
> Consider submenu, for example, in the first level, it shows three
> label aa, bb, cc, after clicking aa, it change to label dd, ee,ff. In
> this case, label can be set directly in panel, otherwise we need
> complex mechanism to add/remove them on the air.
>
> menu is a special widget that handles these for us. It reads the menu
> from another place and generate the labels inside a panel.
>

I don't see submenus as a vital part of the system.

If you start with submenus you have to solve the problem of opening a
submenu so that it fits on the screen and does not obscure the item
with which you activated it so that you know what you are doing. All
desktops I have seen so far fail miserably at this task and sometimes
manage to get around their failure with mouse navigation, sometimes
not.

A very good replacement for submenu is the option to make another
panel the toplevel panel.
This mechanism can be used for other tasks as well (ie messages, help
texts). The same mechanisms that works for message should work for
submenu.

If you want something more cool consider

panel main {
 direction =3D horizontal
 panel distro_choice {
  direction =3Dvertical
  label {
   text =3D Debian GNU/Linux
   action {
    # a simple general command is needed to manipulate the component tree
    parent[2] =3D debian
   }
  }
  label {
   text =3D Gentoo Linux
   action {
    parent[2] =3D gentoo
   }
  }
 }
  panel debian {}
}

panel debian {
 direction =3D vertical
 label {
  text =3D Debian GNU/Linux kernel version 2.6.30
  action {
   ...

panel gentoo
  direction =3D vertical
  label {
   text =3D Gentoo Linux kernel version 2.6.31
 ...


>>>
>>>
>>> screen {
>>> =C3=A1menu {
>>> =C3=A1 =C3=A1start =3D "sub_menu/bb"
>>> =C3=A1}
>>> }
>>>
>>> menu {
>>> =C3=A1item {
>>> =C3=A1 =C3=A1title =3D "aa"
>>> =C3=A1 =C3=A1command =3D =C3=A1..
>>> =C3=A1}
>>> =C3=A1menu {
>>> =C3=A1 =C3=A1title =3D "sub_menu"
>>> =C3=A1 =C3=A1item {
>>> =C3=A1 =C3=A1 =C3=A1title =3D "bb"
>>> =C3=A1 =C3=A1 =C3=A1command =3D =C3=A1..
>>> =C3=A1 =C3=A1}
>>> =C3=A1 =C3=A1item {
>>> =C3=A1 =C3=A1 =C3=A1title =3D "cc"
>>> =C3=A1 =C3=A1 =C3=A1command =3D =C3=A1..
>>> =C3=A1 =C3=A1}
>>> =C3=A1}
>>> }
>>>
>>> Then we can use <enter> and <escape> to walk the menu tree. menu
>>> widget would generate the corresponding label based on the current
>>> menu level.

You should be able to use enter and escape with 'popups' as well with
the added benefit that no special component is needed.

>>>
>>>>
>>>>> =C3=9Fpanel
>>>>> =C3=9F{
>>>>> =C3=9F =C3=9Fx =3D "5"
>>>>> =C3=9F =C3=9Fy =3D "5"
>>>>
>>>> What is x and y? Isn't there a more descriptive name for this property=
?
>>>>
>>>> Why does a panel even need x and y?
>>>
>>> x, y is the top left coordination of the widget. x,y,width,height is
>>> used to defined the position of widget, although for label, it can be
>>> omit as panel can calculate it for them.
>>>
>>
>> This is not what layout should be about. Internally the position and
>> size of the element should be known but people are usually concerned
>> about the element being in the center of the screen, offset at least
>> some amount from each edge, etc.
>
> But sometimes we do need to set location manually. For example we may
> need to adjust the location of menu corresponds to the background
> image. IMO, layout manager is best used for widgets like label where
> location is not easy to calculate.

Location is almost never easy to calculate.
Further x,y,width,height are the low level measures that the drawing
code needs to know but they are almost always the wrong measures for
expressing the location.

If your background background has specific resolution and you measure
the offset and size of the terminal area you can equally well measure
the four magrins - top, left, bottom, right. You have to measure four
values either way.

However, if you want to leave some space around a panel then it cannot
be easily expressed as x,y, width and height. The panel may be drawn
on screens of different size, or it may be included in another panel.
The width changes but the border is the same in all cases. The
situation is similar when you want the panel centered.

I would encourage to use these properties that make combining elements
easier over the low-level width and height properties.

>
> And we can also use this feature to divide the screen into different
> blocks, like:
>
> panel
> {
> =C2=A0panel
> =C2=A0{
> =C2=A0 =C2=A0x =3D 0
> =C2=A0 =C2=A0y =3D 0
> =C2=A0 =C2=A0width =3D 100%
> =C2=A0 =C2=A0height =3D 30%
> =C2=A0}
> =C2=A0panel
> =C2=A0{
> =C2=A0 =C2=A0x =3D 0
> =C2=A0 =C2=A0y =3D 30%
> =C2=A0 =C2=A0width =3D 100%
> =C2=A0 =C2=A0height =3D 30%
> =C2=A0}
> =C2=A0panel
> =C2=A0{
> =C2=A0 =C2=A0x =3D 0
> =C2=A0 =C2=A0y =3D 60%
> =C2=A0 =C2=A0width =3D 100%
> =C2=A0 =C2=A0height =3D 40%
> =C2=A0}
> }
>

You should not need to specify anything in this case. The space should
be divided by the toplevel panel, and you may possibly tune one or two
values.

panel {
 direction =3D vertical
 panel {}
 panel ()
 panel {}
}

should suffice to divide the screen in thirds.

They would probably not be exact thirds, if one of the panels has more
content it should get more space but that's usually what you want.

Thanks

Michal


