Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4Vuf-0002Tf-AH
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2012 06:17:09 -0500
Received: from eggs.gnu.org ([208.118.235.92]:56871)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Andreas.Vogel@anvo-it.de>) id 1S4VuZ-0002TB-4I
	for grub-devel@gnu.org; Mon, 05 Mar 2012 06:17:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Andreas.Vogel@anvo-it.de>) id 1S4VuS-0005Zr-AM
	for grub-devel@gnu.org; Mon, 05 Mar 2012 06:17:02 -0500
Received: from wp191.webpack.hosteurope.de ([80.237.132.198]:58635)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Andreas.Vogel@anvo-it.de>) id 1S4VuS-0005Zh-0w
	for grub-devel@gnu.org; Mon, 05 Mar 2012 06:16:56 -0500
Received: from p4ff1551c.dip.t-dialin.net ([79.241.85.28]
	helo=neptun.omega.ssw.de); authenticated
	by wp191.webpack.hosteurope.de running ExIM with esmtpsa
	(TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	id 1S4VuQ-0005CH-8S; Mon, 05 Mar 2012 12:16:54 +0100
Received: from localhost (localhost [127.0.0.1])
	by neptun.omega.ssw.de (Postfix) with ESMTP id 47660E180A8;
	Mon,  5 Mar 2012 12:16:53 +0100 (CET)
X-Virus-Scanned: amavisd-new at omega.ssw.de
Received: from neptun.omega.ssw.de ([127.0.0.1])
	by localhost (neptun.omega.ssw.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id zKR8D3HWG39D; Mon,  5 Mar 2012 12:16:35 +0100 (CET)
Received: from [192.168.2.43] (p640.fritz.box [192.168.2.43])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	by neptun.omega.ssw.de (Postfix) with ESMTP id 4FB4DE180A7;
	Mon,  5 Mar 2012 12:16:34 +0100 (CET)
Message-ID: <4F54A094.1000000@anvo-it.de>
Date: Mon, 05 Mar 2012 12:16:36 +0100
From: Andreas Vogel <Andreas.Vogel@anvo-it.de>
User-Agent: Mozilla/5.0 (Windows NT 5.1;
	rv:10.0.2) Gecko/20120216 Thunderbird/10.0.2
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: Ideas for the future
References: <4F541349.7070704@anvo-it.de> <4F541723.6030105@gmail.com>
In-Reply-To: <4F541723.6030105@gmail.com>
X-Enigmail-Version: 1.3.5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-bounce-key: webpack.hosteurope.de; andreas.vogel@anvo-it.de; 1330946216;
	435f65dd; 
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 80.237.132.198
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 05 Mar 2012 11:17:07 -0000

Am 05.03.2012 02:30, schrieb Vladimir '=CF=86-coder/phcoder' Serbinenko:
>> this works already. For submenus this doesn't work as the submenu
>> entries are not re-evaluated after execution of it's menuentries.
>> Example:
>>      set lang=3Dus
>>      menuentry 'Boot with lang=3D$lang' { ... ; linux lang=3D$lang ; b=
oot }
>>      submenu Settings {
>>          submenu 'Language... (current lang =3D $lang)' {
>>              menuentry --silent=3D1 'Set lang US'  { set lang=3Dus }
>>              menuentry --silent=3D1 'Set lang DE'  { set lang=3Dde }
>>          }
>>      }
> 1) Environment variable substitution in menus. For normal menu entries
> Have you seen the argument possibility?
Yes, I know about it. But that doesn't help because the submenu
definition is read only once, so after that initial read the title is
and remains static text.


>> 2) Environment variable substitutions in theme labels. Theme labels
>> should be able to reference environment variables for display. It
>> would/could be even great to use environment variables for different
>> things in themes (fonts, pictures, etc...).
> That seems pretty vague do you have an idea in mind?
Sure. I wanna be able to display labels in the theme which shows the
current language, keyboard and other parameters which are used to boot
the linux kernel and which can be set in the settings submenu. All those
settings are environment variables, but right now there is no way to use
them in themes.


>>   By this it would be possible
>> to use a quite generic theme.txt file for different resolutions, etc.
> This is already possible. Use percent notation for desired size and
> rendering will figure out the actual size basing on constraints.
I know about that, but that's not the point.
I have smth in mind like:

set myfont=3D"Fixed Regular 10"
if [ "$gfxmode" =3D "800x600" ] ; then set myfont=3D"Fixed Regular 12" ; =
fi
if [ "$gfxmode" =3D "1280x1024" ] ; then set myfont=3D"Fixed Regular 14" =
; fi

and in the theme

+ boot_menu {
    item_font =3D "$myfont"
}

This is just an example. We could use it for almost everything in the
theme: background pictures, colors, fonts, text, etc. E.g., why do i
need to have 2 different theme.txt files when i just wanna have a
different desktop image?

BTW, another point which might be addressed in the future: the global
theme properties like "desktop-image" or "title-text" use minus char
between words, all other properties are using underline. Not really
consistent.


>
>> 3) Enhanced hotkey handling: support ALT, SHIFT and CTRL modifiers.
>>
>> 4) menuentry/submenu --hidden 0|1
> We don't use 0|1. We just make it argumentless and option toggles the
> behaviour
I know. But there is a slight advantage using a boolean argument for
such commands: it's a little nicer to deal with them when using variables=
=2E
E.g.:

    if [ "feature" =3D unavail ] ; then
        set hidden=3D1
    else
        set hidden=3D0
    fi
    menuentry "Boot memtest86" --hidden $hidden { ... }

for looks nicer opposed to

    if [ "feature" =3D unavail ] ; then
        set hidden=3D"--hidden"
    else
        set hidden=3D
    fi
    menuentry "Boot memtest86" $hidden { ... }

When i implemented my patches, i wanted to use both ways: a command line
option with an optional argument. By this we would have had what you
preference and my way too. Regarding optional arguments the option
handling in GRUB is actually broken by design, so this is,
unfortunately, not an option.

The reason for why i say that optional argument parsing is broken by
design is because of that:
Let's assume the menuentry command.
When I define an additional option -s | --silent taking an optional
integer argument, then calling

    menuentry title --silent { echo OK }

gives an error "--silent requires an integer". This is because the
option parsing code handles the "{ ... }" as the value to the option
--silent.
The only way to prevent this (not acceptable IMO) is to call

    menuentry title --silent -- { echo OK }


>> Hidden menuentries behave the same like normal menu entries but they a=
re
>> not visible on the screen. They can only be activated using a hotkey. =
By
>> this you can define a help screen using hotkey F1 but no visible menu
>> entry is needed.
> The problem is that such entries are not usable if the hotkey in
> question is unavailable because of terminal limitations.
Don't really understand your argument. Of course you'll have problems if
you use a key which is not available on your keyboard. For my example
implementing a help screen which is shown by pressing F1 you can use
another hotkey, e.g. <CTRL>-h.
I don't really see the point against having hidden menuentries,
especially when taking into account that i provided a real life example.


>> 5) menuentry --silent 0|1
>> When using menuentries which just sets some variables or do some other=

>> (non booting tasks), it's really bothering to see a flickering empty
>> terminal box just for nothing. When this flag is set, the terminal box=

>> will not be shown by default when the entry is executed. Execution of
>> submenus should be always silent.
> Rather than removing messages better move them to some status bar in
> the theme.
You didn't get the point. Why should any terminal box open when there is
nothing to display? When there are errors, the terminal box will open
anyway.
What bothers me (and btw. a quite some others) is that when you have
such a menu entry
    menuentry 'Set language to US' { set lang=3Dus }
and when executing this entry an empty terminal box will be shown for a
very short time (opened and closed). It's just flickering, totally
useless and bothering, not nice.


>> 6) menuentry --enabled 0|1
>> It's a good practice to show menuentries even if they are not applicab=
le
>> in different situations (that's common for all major menu systems). If=
 a
>> menu entry is disabled, it is shown but it is not operable. E.g. one
>> might have a general grub config file which supports booting a bunch o=
f
>> ISO images. When an ISO image is not found and instead of not showing =
a
>> menuentry for that, those menuentry could be shown as disabled.
> This seems like just cluttering the view. Remember that in some
> applications (e.g. braille) menu has to be very concise. We support
> even the tiny (40x1) terminal geometries.
Not at all. Every decent menu system supports disabled menu entries and
serious design guides suggest better to have disabled menu entries than
not to show them at all. If you have a look in Firefox, Thunderbird
(just to mention 2 programs), you'll see  that they all use disabled
menu entries.
Btw, I don't really understand your point about braille displays: a
disabled menu entry would look almost the same like an enabled one.


Andreas


