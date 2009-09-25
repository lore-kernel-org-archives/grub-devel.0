Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mr6fi-0005bK-UV
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 05:00:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mr6fg-0005aa-NM
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:00:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mr6fb-0005YQ-6O
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:00:56 -0400
Received: from [199.232.76.173] (port=48073 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mr6fa-0005YK-WC
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:00:51 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:41609)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mr6fa-0005yv-5N
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:00:50 -0400
Received: by fxm1 with SMTP id 1so2004420fxm.31
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 02:00:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=IHsbCOYfadci5GlL1zy8MhBix44yMgEkOC55mevA+FI=;
	b=mBtWiDc8BIL+g2kHBbEJNgoQ6JUz4wAZ97a4EJ2dUHZAxmLYpX/aS0aJJcaPV82O4V
	HOfB7pt8CZlAF3wk9jpSpv4Rv6G9vt8caBMXtK6cm7d6wRf8XymSSEh/OtpztoBnGOQE
	0jqxECkGTv9idYYJXqH0DjQ3GAB+0tMRK29Gk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=D83TA9eh/pC17huEUyYmL3++pk0S8l7KvNm6ZJz4zX+Q9kVFQpJcPo62ImnJeNeN/B
	jfp8EqHiJy2Nu/ICnrcRxIVyFutBMhaXS2XVCM5o76qpPOrq/aT8qn1U1/hoLaVmOmO6
	oI8QRU2wAdA5RtoluFiF0HUY32UfORkUi/QNo=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.154.32 with SMTP id b32mr789751fge.10.1253869248900; Fri, 
	25 Sep 2009 02:00:48 -0700 (PDT)
In-Reply-To: <ca0f59980909250100w1069383dw9c0cbef2a63a5216@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909230511h6c44eec4p63ccebab5e6dd84c@mail.gmail.com>
	<ca0f59980909231010w228b2265i49551c27ff8f3398@mail.gmail.com>
	<ca0f59980909231226i359ae036m9ed9d83e62f2071c@mail.gmail.com>
	<a5d587fb0909240020t3f8ca6e3h8360c3b89a4e449e@mail.gmail.com>
	<ca0f59980909240151s741421b1wcceac97ee14eb89@mail.gmail.com>
	<a5d587fb0909240240n20ce3eb6t78a05f102b7db539@mail.gmail.com>
	<ca0f59980909240331u3ec9b3b8ob5a2c15a79640035@mail.gmail.com>
	<a5d587fb0909241500wed0bdadi21f9fa711b7347cf@mail.gmail.com>
	<ca0f59980909250100w1069383dw9c0cbef2a63a5216@mail.gmail.com>
Date: Fri, 25 Sep 2009 11:00:48 +0200
X-Google-Sender-Auth: 52a30e5e12ff5853
Message-ID: <a5d587fb0909250200o2361d493oae57d31fa4091504@mail.gmail.com>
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
X-List-Received-Date: Fri, 25 Sep 2009 09:00:57 -0000

2009/9/25 Bean <bean123ch@gmail.com>:
> On Fri, Sep 25, 2009 at 6:00 AM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> Certainly an element that does not have any parent is special.
>> Inventing a new element only for the purpose of not having a parent
>> seems over the board, though.
>>
>> There is certainly some check necessary for this situation but there
>> is no need to force the user to implement the check in the
>> configuration. What if the screen element is omitted and a panel or
>> label is created without any enclosing screen? Would it fail in some
>> way ? Crash even?
>
> Hi,
>
> Actually the config file format is designed to work with things other
> than graphic menu. Tree structure is quite common and can be used by
> other modules. Currently the loading is separated into two steps,
> first loadcfg /menu/theme.txt to load the config tree, and menutest
> search the config tree for a screen root node and interpret its
> children as widgets. If there are more than one screen node, the
> content is merged together.
>
> Another example for possible usage of tree structure is pxe config, we
> can load different config file based on current ip/mac address. So a
> config file may look like this:
>
> screen
> {
> =C2=A0panel {}
> =C2=A0panel {}
> }
>
> pxe
> {
> =C2=A0config =3D "a1.cfg"
> =C2=A0192.168.2
> =C2=A0{
> =C2=A0 =C2=A0config =3D "a2.cfg"
> =C2=A0 =C2=A010 { config =3D "a3.cfg" }
> =C2=A0 =C2=A020 { config =3D "a4.cfg" }
> =C2=A0}
> }
>
> graphic menu only uses the screen tree, it won't conflict with pxe module=
.
>
> This is somewhat similar to the structure of xorg.conf. It has many
> sections like "Files", "InputDevice", "Device", "Screen". Different
> module would inspect the sections it needs to find config information.
>
>>
>>> to cover the screen:
>>>
>>> screen
>>> {
>>> =C2=A0panel
>>> =C2=A0{
>>> =C2=A0 =C2=A0x =3D 0
>>> =C2=A0 =C2=A0y =3D 0
>>> =C2=A0 =C2=A0width =3D 100%
>>> =C2=A0 =C2=A0height =3D 100%
>>> =C2=A0}
>>> }
>>>
>>>>
>>>>>
>>>>> As for menu, it's better to move it to a different tree, and referenc=
e
>>>>> it in the menu widget, perhaps something like this:
>>>>
>>>> What is a menu widget, and how does it relate to the other menu widget=
(s)?
>>>>
>>>> I do not see the connection.
>>>>
>>>> I also do not see why the panel cannot be specified completely at the
>>>> very start.
>>>>
>>>> If need be it could be done like
>>>>
>>>> panel top_menu{
>>>> }
>>>>
>>>> # add to the panel
>>>> panel top_menu{
>>>> #these don't have a name
>>>> =C3=A1label {
>>>> =C3=A1text =3D Ubuntu Linux
>>>> =C3=A1Icon =3D ubuntu.png
>>>> }}
>>>>
>>>> panel top_menu{
>>>> =C3=A1label {
>>>> =C3=A1text =3D Debian GNU/Linux
>>>> =C3=A1icon =3D debian.png
>>>> }}
>>>>
>>>> show top_menu
>>>>
>>>> Adding to an already created object should be possible
>>>> programatically, and it is possible even in configuration. However,
>>>> this method is quite error-prone in case you mistype the element name.
>>>>
>>>> Defining the element tree all at once either succeeds or fails visibly=
.
>>>>
>>>
>>> Consider submenu, for example, in the first level, it shows three
>>> label aa, bb, cc, after clicking aa, it change to label dd, ee,ff. In
>>> this case, label can be set directly in panel, otherwise we need
>>> complex mechanism to add/remove them on the air.
>>>
>>> menu is a special widget that handles these for us. It reads the menu
>>> from another place and generate the labels inside a panel.
>>>
>>
>> I don't see submenus as a vital part of the system.
>>
>> If you start with submenus you have to solve the problem of opening a
>> submenu so that it fits on the screen and does not obscure the item
>> with which you activated it so that you know what you are doing. All
>> desktops I have seen so far fail miserably at this task and sometimes
>> manage to get around their failure with mouse navigation, sometimes
>> not.
>
> We can use in-place replacement, the sub menu would occupied space of
> original menu, This would avoid popups.

That's also a possibility. It allows displaying arbitrarily nested
menus without switching the layout.
I'm not sure this is a good thing. I would prefer if people who want
to have submenus designed them as separate screens with their own
layout. This should allow easy integration of whole a menu from a
different system and it should help with displaying submenus with huge
amount of choices like "select language" submenu.

>
>>
>> A very good replacement for submenu is the option to make another
>> panel the toplevel panel.
>> This mechanism can be used for other tasks as well (ie messages, help
>> texts). The same mechanisms that works for message should work for
>> submenu.
>>
>> If you want something more cool consider
>>
>> panel main {
>> =C2=A0direction =3D horizontal
>> =C2=A0panel distro_choice {
>> =C2=A0direction =3Dvertical
>> =C2=A0label {
>> =C2=A0 text =3D Debian GNU/Linux
>> =C2=A0 action {
>> =C2=A0 =C2=A0# a simple general command is needed to manipulate the comp=
onent tree
>> =C2=A0 =C2=A0parent[2] =3D debian
>> =C2=A0 }
>> =C2=A0}
>> =C2=A0label {
>> =C2=A0 text =3D Gentoo Linux
>> =C2=A0 action {
>> =C2=A0 =C2=A0parent[2] =3D gentoo
>> =C2=A0 }
>> =C2=A0}
>> =C2=A0}
>> =C2=A0panel debian {}
>> }
>>
>> panel debian {
>> =C2=A0direction =3D vertical
>> =C2=A0label {
>> =C2=A0text =3D Debian GNU/Linux kernel version 2.6.30
>> =C2=A0action {
>> =C2=A0 ...
>>
>> panel gentoo
>> =C2=A0direction =3D vertical
>> =C2=A0label {
>> =C2=A0 text =3D Gentoo Linux kernel version 2.6.31
>> =C2=A0...
>
> Actually I'd prefer to separate model and view. We can uses two config
> sections, menu section define the menu content, and a menu widget
> loads them and display the labels, something like this:

There are a few problems here.

Firstly the menu is separated in model and view but the rest of the
components are not. If the rest does contain something important (like
a hotkey that pops up a panel with a help text) you have to repeat
that in each view that contains the menu. Partial separation makes the
system more confusing in my view.

Second if the separation leads to users creating many levels of
submenus then I would say it does not help usability of the system.

>
> # screen section
> screen
> {
> =C2=A0panel
> =C2=A0{
> =C2=A0 =C2=A0menu {}
> =C2=A0}
> }
>
> # menu section
> menu
> {
> =C2=A0"Boot Windows"
> =C2=A0{
> =C2=A0 =C2=A0class =3D windows
> =C2=A0 =C2=A0command =3D "chainload +1\nboot"
> =C2=A0}
> =C2=A0"Tools"
> =C2=A0{
> =C2=A0 =C2=A0"Shutdown"
> =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0class =3D tool
> =C2=A0 =C2=A0 =C2=A0command =3D "halt"
> =C2=A0 =C2=A0}
> =C2=A0 =C2=A0"Reboot"
> =C2=A0 =C2=A0 {
> =C2=A0 =C2=A0 =C2=A0 class =3D tool
> =C2=A0 =C2=A0 =C2=A0 command =3D "reboot"
> =C2=A0 =C2=A0 }
> =C2=A0}
> }
>
> The theme file is provided system wide, but users have to fill in the
> menu content, it's better to keep it as simple as possible, also the
> structure of menu is not depended on the gui system, we can change the
> widget interface without requires users to change the menu section.

Normally the users don't fill the menu either. It's generated by the
grub.d scripts.

The structure of the menu itself is not dependent on the layout in either c=
ase.
The (sub)menu is just a list of labels, the surrounding elements can
be generated as header and footer by the script.

>
>>
>> You should not need to specify anything in this case. The space should
>> be divided by the toplevel panel, and you may possibly tune one or two
>> values.
>>
>> panel {
>> =C2=A0direction =3D vertical
>> =C2=A0panel {}
>> =C2=A0panel ()
>> =C2=A0panel {}
>> }
>>
>> should suffice to divide the screen in thirds.
>>
>> They would probably not be exact thirds, if one of the panels has more
>> content it should get more space but that's usually what you want.
>
> I'm currently working on a new layout manager uses the following
> properties to control the position of children widgets:
>
> max_columns - maximum number of widgets per row (default 1)

If I understand it correctly this means that a panel is a bunch of
cells which are laid out horizontally and at some random point (but at
most after max_columns cells) a row break is inserted and the later
cells start in a new row.

I would prefer a more deterministic approach: the panel is either one
column or one row (vertical or horizontal).
This should cover the common cases, real tables are seldom needed.


> hspace - minimum horizontal space between widgets
> vspace - minimum vertical space between widgets

Then this is the space between widgets, and only one is needed.

> halign - horizontal alignment, can be left, center and right
> valign - vertical alignment, can be top, center and bottom
>

Thanks

Michal


