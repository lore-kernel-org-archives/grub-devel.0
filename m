Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mr5iy-0004uC-M2
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 04:00:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mr5iw-0004tn-TO
	for grub-devel@gnu.org; Fri, 25 Sep 2009 04:00:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mr5iq-0004s0-Py
	for grub-devel@gnu.org; Fri, 25 Sep 2009 04:00:13 -0400
Received: from [199.232.76.173] (port=52244 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mr5iq-0004rn-Ly
	for grub-devel@gnu.org; Fri, 25 Sep 2009 04:00:08 -0400
Received: from mx20.gnu.org ([199.232.41.8]:31335)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1Mr5iq-0002VM-3G
	for grub-devel@gnu.org; Fri, 25 Sep 2009 04:00:08 -0400
Received: from mail-px0-f178.google.com ([209.85.216.178])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mr5in-0000DP-C4
	for grub-devel@gnu.org; Fri, 25 Sep 2009 04:00:05 -0400
Received: by pxi8 with SMTP id 8so2989712pxi.27
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 01:00:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=21/3ErfBzaNhiZHh7k5XTn1qJTw/fK7t8ZfJPbk2C3A=;
	b=SZDUZZl0UOSh+hDqu4Jl0ROw1u7qKsOC7UhpWwI3HJZxJETK1byH2f3CtqTnkXb+qI
	zV+GMO4lPsQgeFi3vUer/pakX6zcK8hoXlyMKf6U4GYYjSPu4PwCps7RYLN6jmce708m
	gv89sXqdnB9IduIk8L8m4avjfzDOOawXTyDh0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=PVfwu3zwjS18NcCPzyBTAZNStmQEOWzMRMkNW1A15Xb5p9zFthDV6G4Hu345gQ4AmQ
	4p4yUx5F4D5ETH5ZpM0Jfp+atWzX9GVrG8nnbeJlg/l0R88sWvVK5rLCo3O9bRAJ4mBG
	6RpBgjCKvxe64KLjBFf2J30icyAGffhn95M/E=
MIME-Version: 1.0
Received: by 10.140.203.18 with SMTP id a18mr267192rvg.217.1253865602862; Fri, 
	25 Sep 2009 01:00:02 -0700 (PDT)
In-Reply-To: <a5d587fb0909241500wed0bdadi21f9fa711b7347cf@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0909230429i39ffb68fl3b5eb6630a83c4ee@mail.gmail.com>
	<ca0f59980909230511h6c44eec4p63ccebab5e6dd84c@mail.gmail.com>
	<ca0f59980909231010w228b2265i49551c27ff8f3398@mail.gmail.com>
	<ca0f59980909231226i359ae036m9ed9d83e62f2071c@mail.gmail.com>
	<a5d587fb0909240020t3f8ca6e3h8360c3b89a4e449e@mail.gmail.com>
	<ca0f59980909240151s741421b1wcceac97ee14eb89@mail.gmail.com>
	<a5d587fb0909240240n20ce3eb6t78a05f102b7db539@mail.gmail.com>
	<ca0f59980909240331u3ec9b3b8ob5a2c15a79640035@mail.gmail.com>
	<a5d587fb0909241500wed0bdadi21f9fa711b7347cf@mail.gmail.com>
Date: Fri, 25 Sep 2009 16:00:02 +0800
Message-ID: <ca0f59980909250100w1069383dw9c0cbef2a63a5216@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Fri, 25 Sep 2009 08:00:15 -0000

On Fri, Sep 25, 2009 at 6:00 AM, Michal Suchanek <hramrach@centrum.cz> wrot=
e:
> Certainly an element that does not have any parent is special.
> Inventing a new element only for the purpose of not having a parent
> seems over the board, though.
>
> There is certainly some check necessary for this situation but there
> is no need to force the user to implement the check in the
> configuration. What if the screen element is omitted and a panel or
> label is created without any enclosing screen? Would it fail in some
> way ? Crash even?

Hi,

Actually the config file format is designed to work with things other
than graphic menu. Tree structure is quite common and can be used by
other modules. Currently the loading is separated into two steps,
first loadcfg /menu/theme.txt to load the config tree, and menutest
search the config tree for a screen root node and interpret its
children as widgets. If there are more than one screen node, the
content is merged together.

Another example for possible usage of tree structure is pxe config, we
can load different config file based on current ip/mac address. So a
config file may look like this:

screen
{
  panel {}
  panel {}
}

pxe
{
  config =3D "a1.cfg"
  192.168.2
  {
    config =3D "a2.cfg"
    10 { config =3D "a3.cfg" }
    20 { config =3D "a4.cfg" }
  }
}

graphic menu only uses the screen tree, it won't conflict with pxe module.

This is somewhat similar to the structure of xorg.conf. It has many
sections like "Files", "InputDevice", "Device", "Screen". Different
module would inspect the sections it needs to find config information.

>
>> to cover the screen:
>>
>> screen
>> {
>> =A0panel
>> =A0{
>> =A0 =A0x =3D 0
>> =A0 =A0y =3D 0
>> =A0 =A0width =3D 100%
>> =A0 =A0height =3D 100%
>> =A0}
>> }
>>
>>>
>>>>
>>>> As for menu, it's better to move it to a different tree, and reference
>>>> it in the menu widget, perhaps something like this:
>>>
>>> What is a menu widget, and how does it relate to the other menu widget(=
s)?
>>>
>>> I do not see the connection.
>>>
>>> I also do not see why the panel cannot be specified completely at the
>>> very start.
>>>
>>> If need be it could be done like
>>>
>>> panel top_menu{
>>> }
>>>
>>> # add to the panel
>>> panel top_menu{
>>> #these don't have a name
>>> =E1label {
>>> =E1text =3D Ubuntu Linux
>>> =E1Icon =3D ubuntu.png
>>> }}
>>>
>>> panel top_menu{
>>> =E1label {
>>> =E1text =3D Debian GNU/Linux
>>> =E1icon =3D debian.png
>>> }}
>>>
>>> show top_menu
>>>
>>> Adding to an already created object should be possible
>>> programatically, and it is possible even in configuration. However,
>>> this method is quite error-prone in case you mistype the element name.
>>>
>>> Defining the element tree all at once either succeeds or fails visibly.
>>>
>>
>> Consider submenu, for example, in the first level, it shows three
>> label aa, bb, cc, after clicking aa, it change to label dd, ee,ff. In
>> this case, label can be set directly in panel, otherwise we need
>> complex mechanism to add/remove them on the air.
>>
>> menu is a special widget that handles these for us. It reads the menu
>> from another place and generate the labels inside a panel.
>>
>
> I don't see submenus as a vital part of the system.
>
> If you start with submenus you have to solve the problem of opening a
> submenu so that it fits on the screen and does not obscure the item
> with which you activated it so that you know what you are doing. All
> desktops I have seen so far fail miserably at this task and sometimes
> manage to get around their failure with mouse navigation, sometimes
> not.

We can use in-place replacement, the sub menu would occupied space of
original menu, This would avoid popups.

>
> A very good replacement for submenu is the option to make another
> panel the toplevel panel.
> This mechanism can be used for other tasks as well (ie messages, help
> texts). The same mechanisms that works for message should work for
> submenu.
>
> If you want something more cool consider
>
> panel main {
> =A0direction =3D horizontal
> =A0panel distro_choice {
> =A0direction =3Dvertical
> =A0label {
> =A0 text =3D Debian GNU/Linux
> =A0 action {
> =A0 =A0# a simple general command is needed to manipulate the component t=
ree
> =A0 =A0parent[2] =3D debian
> =A0 }
> =A0}
> =A0label {
> =A0 text =3D Gentoo Linux
> =A0 action {
> =A0 =A0parent[2] =3D gentoo
> =A0 }
> =A0}
> =A0}
> =A0panel debian {}
> }
>
> panel debian {
> =A0direction =3D vertical
> =A0label {
> =A0text =3D Debian GNU/Linux kernel version 2.6.30
> =A0action {
> =A0 ...
>
> panel gentoo
> =A0direction =3D vertical
> =A0label {
> =A0 text =3D Gentoo Linux kernel version 2.6.31
> =A0...

Actually I'd prefer to separate model and view. We can uses two config
sections, menu section define the menu content, and a menu widget
loads them and display the labels, something like this:

# screen section
screen
{
  panel
  {
    menu {}
  }
}

# menu section
menu
{
  "Boot Windows"
  {
    class =3D windows
    command =3D "chainload +1\nboot"
  }
  "Tools"
  {
    "Shutdown"
    {
      class =3D tool
      command =3D "halt"
    }
    "Reboot"
     {
       class =3D tool
       command =3D "reboot"
     }
  }
}

The theme file is provided system wide, but users have to fill in the
menu content, it's better to keep it as simple as possible, also the
structure of menu is not depended on the gui system, we can change the
widget interface without requires users to change the menu section.

>
> You should not need to specify anything in this case. The space should
> be divided by the toplevel panel, and you may possibly tune one or two
> values.
>
> panel {
> =A0direction =3D vertical
> =A0panel {}
> =A0panel ()
> =A0panel {}
> }
>
> should suffice to divide the screen in thirds.
>
> They would probably not be exact thirds, if one of the panels has more
> content it should get more space but that's usually what you want.

I'm currently working on a new layout manager uses the following
properties to control the position of children widgets:

max_columns - maximum number of widgets per row (default 1)
hspace - minimum horizontal space between widgets
vspace - minimum vertical space between widgets
halign - horizontal alignment, can be left, center and right
valign - vertical alignment, can be top, center and bottom

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


