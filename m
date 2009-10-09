Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwLz7-0004lx-0F
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 16:22:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwLz5-0004kS-BS
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:22:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwLz0-0004e7-Hr
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:22:38 -0400
Received: from [199.232.76.173] (port=59443 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwLz0-0004dy-Bw
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:22:34 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:50047)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MwLyz-0008Pn-PO
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:22:34 -0400
Received: by fxm1 with SMTP id 1so6221540fxm.31
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 13:22:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=yhKRGKJXkuBcDzR6xXZTwgmKFXOWG8MKD0vzbBZOKjI=;
	b=dtRVT04X47u8EE14YWdfAZ5+VzOBKTIgEGoJYxc10c23x1NCvs8C8+Tbw2xxJ+HJvu
	ICSJK7k7O67ipV3bcd6OhWg2gms8qyxVmxHlMG6Llb3xTzJkxNd890GhmKNzVfaau7mJ
	Jd1M4Oef4IfrfxSuGb6lF93ihYaEsXOTNox8E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=IoZCGH7uqnLYdFgK5p4kYW6P+af0ZXzKsO7X4dNdyxTyEl5dx2c7ua36EvTHMm4dNb
	NVx7bqgdvrkiSJJkUjKK6A3/DdEj/QbFLzSldL3pigB2p/ZZ4TGljvUVZdDPQ41h/A/0
	EQLckPvN+Eqqp2BBI9sNraKZ5iTH1b+s0oz44=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.229.18 with SMTP id b18mr2816624fgh.34.1255119752527; Fri, 
	09 Oct 2009 13:22:32 -0700 (PDT)
In-Reply-To: <2e59e6970910091128x697e46b1oc1ddddcc6718b3ca@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910082045y5d955d28j7b0088bc23b119a1@mail.gmail.com>
	<a5d587fb0910090452s436070bamae9da3f8afdbcf3b@mail.gmail.com>
	<ca0f59980910090548o16dd337cjf6b50212fa1e36e@mail.gmail.com>
	<a5d587fb0910090720p51839490j69145593a02e55d2@mail.gmail.com>
	<ca0f59980910090754n5dee715cxc6fa90c483ce49bb@mail.gmail.com>
	<a5d587fb0910090857n3c3fe936jb83d2b4549896c3b@mail.gmail.com>
	<2e59e6970910090956n5da80ef3s48b7227e77dfbc50@mail.gmail.com>
	<a5d587fb0910091009o3b968ebahee939b12a66b5f11@mail.gmail.com>
	<2e59e6970910091128x697e46b1oc1ddddcc6718b3ca@mail.gmail.com>
Date: Fri, 9 Oct 2009 22:22:32 +0200
X-Google-Sender-Auth: 8f7ad4086c7a728d
Message-ID: <a5d587fb0910091322w5cc23631ua02561262007f803@mail.gmail.com>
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
X-List-Received-Date: Fri, 09 Oct 2009 20:22:39 -0000

2009/10/9 richardvoigt@gmail.com <richardvoigt@gmail.com>:
> On Fri, Oct 9, 2009 at 12:09 PM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> 2009/10/9 richardvoigt@gmail.com <richardvoigt@gmail.com>:
>>>> I am suggesting an interface that allows style commands like
>>>>
>>>> style {
>>>>
>>>> (class=3D=3Dbutton).(text=3D=3DOK) { <style> }
>>>>
>>>> (class=3D=3Ddialog).<nothing here>.(class=3Dbutton) { <style> }
>>>>
>>>> (class=3D=3Dbuttonbar) { direction =3D right_to_left }
>>>>
>>>> (class=3D=3Dbutton) {
>>>> =C2=A0border_top =3D button_top
>>>> =C2=A0border_left =3D button_left
>>>> =C2=A0...
>>>> }
>>>>
>>>> }
>>>
>>> I don't like this. =C2=A0It's a unit testing nightmare. Matter of fact,=
 so
>>> is auto-layout. =C2=A0I don't want my bootloader to be a web browser. =
=C2=A0I
>>> want it to be reliable and load fast.
>>>
>>> At the very least, please keep the actual boot sequencing (the stuff
>>> equivalent to menu.lst of grub-0.97) separate and let the GUI stuff
>>> incorporate them by reference. =C2=A0Then provide a hotkey (e.g. hold '=
R'
>>> during boot) to skip all GUI (and I mean skip everything configurable,
>>> not just text vs graphics) and provide a simple selection with no
>>> nesting, no icons, no borders, no fonts, no colors, no multiple lists,
>>> just everything in one big scrollable list, with access to the command
>>> line.
>>
>> The thing is that people *demand* that things are configurable, and
>> for grub legacy poorly written (possibly because grub-legacy was hard
>> to extend) patches for that were created which were not incorporated
>> into the mainline grub-legacy.
>>
>> So the choice here is to support configurable menu (and try to strip
>> features as much as possible to keep the complexity reasonable while
>> still maintain reasonable flexibility) or accept that several ad-hoc
>> graphics menu implementations will eventually emerge on the net.
>
> Or you can stop trying to solve all the world's problems (and getting
> an equivalent number of bugs), and design something that lends itself
> to extension.
>
> You've already got modules. =C2=A0I think that if you provide the followi=
ng
> few functions, people will make mutually compatible extensions that
> could then be merged into the main tree as desired:
>
> Some data structure for holding the boot sequence commands, like grub
> legacy's menu.lst but without the look-and-feel stuff.
> Enumeration of available boot sequences (and possibly bootable media
> not listed in the user's configuration).
> A function for executing a particular boot sequence by id-string.

What do you mean by:

- boot seqence

- bootable media

- structure for holding boot sequence commands

I suspect you can think of the new (and old) menu configuration as a
structure to hold boot sequence commands if by boot sequence you mean
something like:
  linux /boot/vmlinuz root=3D/dev/sda1 ro
  initrd /boot/initrd.gz

In the new menu configuration the style which specifies how this is
drawn can be separate form the menu configuration.

>
> A function for printing text in text-mode.
>
> A class for holding a screen-buffer. (readable attributes such as
> width and height)
> A function for presenting the screen-buffer, and returning after a key
> is pressed or timeout (or possibly if bootable media is inserted).
> A function for filling a rectangular subregion with a specific color.
> A function for drawing a box (flags for which sides to draw, color of
> sides, and single-or-double line, and raster-combining op such as XOR
> to help with highlighting selected items).
> A function for drawing a bitmap.
> A function for drawing a string (specify color).

We already have these functions in video subsystem.

Just having them does not make a nice menu magically appear on your
screen. That's what the new menu system is about.

>
> A function for obtaining the user's stored GUI configuration (content
> is specific to the extension).
> And a global setting that specifies which GUI extension is to be loaded.

We need a gui extension that actually works, even if it is the old
console menu or gfxterm. They still do have configuration and layout
that have to work reasonably for them to be usable but they are not
customizable at all. This causes problems. For example the key
bindings that include the Ctrl modifier do not work on Apple EFI and
grub itself has to be patched to change these, they cannot be set in a
configuration file.

>
> You can provide a couple prebuilt extensions such as simple scrolling
> text list selectable with arrow keys ala grub-legacy (no GUI
> configuration) and a fancier one more like rEFIt with one horizontal
> list of kernel icons above and a set of tools below (GUI configuration
> is the set of items to place in the toolbar, all others go in the
> kernel list). =C2=A0These are small enough in scope to get right and cove=
r
> completely with tests.

Why should we bother?

gfxterm is there but people complain it's too limited and even the
rEFIt author acknowledges the UI is too limited and inflexible so we
need something more general than that.

>
> Yes, fancier menus will emerge out on the net. =C2=A0Yes, they'll be
> incompatible and have some duplication of effort in terms of
> auto-layout. =C2=A0But every one of the auto-layout routines will be far

There is no need for numerous extensions if the menu system in grub
can do what most people want.

> simpler, because it doesn't have to let the user choose how to divide
> space, etc. =C2=A0Each only has to accommodate more items in the

Why so?

You either manage screen space or your menu overflows on one edge when
you have too many (or too long) items.

> already-defined layout. =C2=A0Plus, users can always fallback to a good
> version and recovery from a messed-up GUI configuration will be made
> easier.

Why should fallback in a more general system be difficult? You still
have the command line and you can store and use multiple
configurations, that's not going to change.

>
> And, you can work on an extension which is the infinitely-flexible
> pseudo-CSS pseudo-HTML autolayout engine you're already started on.
> But I'm suspicious that it'll never be finished because the scope is
> so large.

There are numerous toolkits far more complex than this, and they are
finished and working.

I am also actively trying to keep this one as simple as possible.

Thanks

Michal


