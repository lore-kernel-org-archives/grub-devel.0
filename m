Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mqlc2-0006jN-3o
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2009 06:31:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mqlbz-0006j7-7s
	for grub-devel@gnu.org; Thu, 24 Sep 2009 06:31:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mqlbu-0006it-DI
	for grub-devel@gnu.org; Thu, 24 Sep 2009 06:31:42 -0400
Received: from [199.232.76.173] (port=54176 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mqlbt-0006iq-V5
	for grub-devel@gnu.org; Thu, 24 Sep 2009 06:31:38 -0400
Received: from mail-px0-f178.google.com ([209.85.216.178]:33612)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mqlbo-0002Fq-8o
	for grub-devel@gnu.org; Thu, 24 Sep 2009 06:31:37 -0400
Received: by pxi8 with SMTP id 8so1589127pxi.27
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 03:31:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1E2F/q4G3ZzUFykB1H/PBzMLGsFKuJWNbAQCMo7ajg4=;
	b=UJa1csbNlOUCfNeUmT3Z3rSerI5SuABLMODAYMbCrI15EwyAYhZsjYG8Fh8j8WqVzb
	+S9msmoEpMar4mfaJFDNOBoC6kCe3pA4Bgrcy97LmHRXU8xyw0cXD2frSfrKTdT5ET1j
	YQY2wYohKTLmuV+e77RhuJ3cnNodlXHzT2xJc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=KwyFq5VVu9gkB4lzQjNvbCjoIEFueWSzdBjzkSEaVjk3K5wlpWamDuLMX8rBeyVJ0I
	fzSzcbed73Ef6tVth8d/17Vbx8WtvoXeQ2RpVGBY176+i7fXu1aIcRC/K6wbpruCqAdU
	OLqxYg9mNBj2WNKy4bHZzxttlSk/VjtZOfyGI=
MIME-Version: 1.0
Received: by 10.140.125.18 with SMTP id x18mr193666rvc.235.1253788291022; Thu, 
	24 Sep 2009 03:31:31 -0700 (PDT)
In-Reply-To: <a5d587fb0909240240n20ce3eb6t78a05f102b7db539@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0909210216l4d8ba41fi50fa625ba302e647@mail.gmail.com>
	<ca0f59980909210756g2466b73dide0f97edd550af01@mail.gmail.com>
	<a5d587fb0909230429i39ffb68fl3b5eb6630a83c4ee@mail.gmail.com>
	<ca0f59980909230511h6c44eec4p63ccebab5e6dd84c@mail.gmail.com>
	<ca0f59980909231010w228b2265i49551c27ff8f3398@mail.gmail.com>
	<ca0f59980909231226i359ae036m9ed9d83e62f2071c@mail.gmail.com>
	<a5d587fb0909240020t3f8ca6e3h8360c3b89a4e449e@mail.gmail.com>
	<ca0f59980909240151s741421b1wcceac97ee14eb89@mail.gmail.com>
	<a5d587fb0909240240n20ce3eb6t78a05f102b7db539@mail.gmail.com>
Date: Thu, 24 Sep 2009 18:31:30 +0800
Message-ID: <ca0f59980909240331u3ec9b3b8ob5a2c15a79640035@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Thu, 24 Sep 2009 10:31:44 -0000

On Thu, Sep 24, 2009 at 5:40 PM, Michal Suchanek <hramrach@centrum.cz> wrot=
e:
>>>
>>> There is also a background glitch in graphics mode. In text mode the
>>> background of the menu items is cyan but it is blue in graphics.
>>
>> It's actually the background image back.png, if you want to use color
>> rect, change
>>
>> background =3D "/menu/back.png,,#808080/cyan"
>>
>> to
>>
>> background =3D ",#808080/cyan"
>
> It's background of the menu panel, the items still do have cyan
> background so that should apply (and should make the text visible).

Hi,

Oh, background color is ignored in graphic mode text, as it can ruin
the background image.

>
>>
>>
>>>
>>> 2009/9/23 Bean <bean123ch@gmail.com>:
>>>> Hi,
>>>>
>>>> Update:
>>>> Add label widget
>>>> Simple layout manager for panel widget.
>>>>
>>>> The resource file for new demo is uploaded at:
>>>> http://grub4dos.sourceforge.net/menu.zip
>>>>
>>>> Here is the theme file for new demo:
>>>>
>>>> screen
>>>> {
>>>
>>> This is an odd element. Can't this be another panel or just background
>>> form the toplevel panel?
>>>
>>> It may be easier this way initially but getting the layout of the
>>> inner pane right without a special element means that the layout is
>>> actually usable at all levels.
>>>
>>> Also requiring a screen element makes it harder to just take a menu
>>> and pack it inside another menu.
>>
>> The config file can store other information besides screen layout, for
>> example styles. I use the screen node to locate the top widget.
>
> That should not be necessary. Either a particular panel is installed
> as the top window explicitly (and this should be possible because
> later it should be possible to replace it with another panel) or one
> is selected based on some implicit rule.

screen is special case as width/height need to be set to the size of
screen, but panel doesn't have initial size. We can always add a panel
to cover the screen:

screen
{
  panel
  {
    x =3D 0
    y =3D 0
    width =3D 100%
    height =3D 100%
  }
}

>
>>
>> As for menu, it's better to move it to a different tree, and reference
>> it in the menu widget, perhaps something like this:
>
> What is a menu widget, and how does it relate to the other menu widget(s)=
?
>
> I do not see the connection.
>
> I also do not see why the panel cannot be specified completely at the
> very start.
>
> If need be it could be done like
>
> panel top_menu{
> }
>
> # add to the panel
> panel top_menu{
> #these don't have a name
> =A0label {
> =A0text =3D Ubuntu Linux
> =A0Icon =3D ubuntu.png
> }}
>
> panel top_menu{
> =A0label {
> =A0text =3D Debian GNU/Linux
> =A0icon =3D debian.png
> }}
>
> show top_menu
>
> Adding to an already created object should be possible
> programatically, and it is possible even in configuration. However,
> this method is quite error-prone in case you mistype the element name.
>
> Defining the element tree all at once either succeeds or fails visibly.
>

Consider submenu, for example, in the first level, it shows three
label aa, bb, cc, after clicking aa, it change to label dd, ee,ff. In
this case, label can be set directly in panel, otherwise we need
complex mechanism to add/remove them on the air.

menu is a special widget that handles these for us. It reads the menu
from another place and generate the labels inside a panel.

>>
>>
>> screen {
>> =A0menu {
>> =A0 =A0start =3D "sub_menu/bb"
>> =A0}
>> }
>>
>> menu {
>> =A0item {
>> =A0 =A0title =3D "aa"
>> =A0 =A0command =3D =A0..
>> =A0}
>> =A0menu {
>> =A0 =A0title =3D "sub_menu"
>> =A0 =A0item {
>> =A0 =A0 =A0title =3D "bb"
>> =A0 =A0 =A0command =3D =A0..
>> =A0 =A0}
>> =A0 =A0item {
>> =A0 =A0 =A0title =3D "cc"
>> =A0 =A0 =A0command =3D =A0..
>> =A0 =A0}
>> =A0}
>> }
>>
>> Then we can use <enter> and <escape> to walk the menu tree. menu
>> widget would generate the corresponding label based on the current
>> menu level.
>>
>>>
>>>> =E1panel
>>>> =E1{
>>>> =E1 =E1x =3D "5"
>>>> =E1 =E1y =3D "5"
>>>
>>> What is x and y? Isn't there a more descriptive name for this property?
>>>
>>> Why does a panel even need x and y?
>>
>> x, y is the top left coordination of the widget. x,y,width,height is
>> used to defined the position of widget, although for label, it can be
>> omit as panel can calculate it for them.
>>
>
> This is not what layout should be about. Internally the position and
> size of the element should be known but people are usually concerned
> about the element being in the center of the screen, offset at least
> some amount from each edge, etc.

But sometimes we do need to set location manually. For example we may
need to adjust the location of menu corresponds to the background
image. IMO, layout manager is best used for widgets like label where
location is not easy to calculate.

And we can also use this feature to divide the screen into different
blocks, like:

panel
{
  panel
  {
    x =3D 0
    y =3D 0
    width =3D 100%
    height =3D 30%
  }
  panel
  {
    x =3D 0
    y =3D 30%
    width =3D 100%
    height =3D 30%
  }
  panel
  {
    x =3D 0
    y =3D 60%
    width =3D 100%
    height =3D 40%
  }
}

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


