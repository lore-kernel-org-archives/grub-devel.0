Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwKXN-0006HD-A1
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 14:49:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwKXL-0006EM-H0
	for grub-devel@gnu.org; Fri, 09 Oct 2009 14:49:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwKXF-00067v-Lo
	for grub-devel@gnu.org; Fri, 09 Oct 2009 14:49:54 -0400
Received: from [199.232.76.173] (port=52453 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwKXF-00067a-G2
	for grub-devel@gnu.org; Fri, 09 Oct 2009 14:49:49 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:56493)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MwKXE-0002tV-VW
	for grub-devel@gnu.org; Fri, 09 Oct 2009 14:49:49 -0400
Received: by pxi40 with SMTP id 40so7562568pxi.24
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 11:49:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=04DQooFhQnq2fZPaIYqYOidV5SHPe8MSL+/p2VhAcKI=;
	b=mjC4UfGnfYk/6nSjBuRvsnTuldQFgii3XdIHRiH5rGsXpmCdeNSJNU/TrGa+WZyu9u
	PgiEimMNpmjTuPF2tAInaAzkcDQuvyJMKu5x+6PNkqezcNb6efESxJshd/nsD8s1Kj7p
	0hYhXmRAMa/1MqYIhdO9MRq53z6uTCApLaf9s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=bwq43xavfuhpWK9mpYsymjbkFHpI/I+VXLd/6GaxFqFRUv5ID6VypHiRf4tfxa9umX
	J5YzgcotG5nZsGCwEvK4p1hX1x4FB0I6FfhcDG7LrgSftCgDeXJ/UvSoVQYLLns1AcTe
	KbxvpYvV7ai+XeU1ouxRCOCqxFKvD7hudb1Sc=
MIME-Version: 1.0
Received: by 10.140.177.21 with SMTP id z21mr277919rve.52.1255114188126; Fri, 
	09 Oct 2009 11:49:48 -0700 (PDT)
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
Date: Sat, 10 Oct 2009 02:49:48 +0800
Message-ID: <ca0f59980910091149o1f616ef6nbf1e32b54398f6f1@mail.gmail.com>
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
X-List-Received-Date: Fri, 09 Oct 2009 18:49:56 -0000

On Sat, Oct 10, 2009 at 2:28 AM, richardvoigt@gmail.com
<richardvoigt@gmail.com> wrote:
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
>>>> =A0border_top =3D button_top
>>>> =A0border_left =3D button_left
>>>> =A0...
>>>> }
>>>>
>>>> }
>>>
>>> I don't like this. =A0It's a unit testing nightmare. Matter of fact, so
>>> is auto-layout. =A0I don't want my bootloader to be a web browser. =A0I
>>> want it to be reliable and load fast.
>>>
>>> At the very least, please keep the actual boot sequencing (the stuff
>>> equivalent to menu.lst of grub-0.97) separate and let the GUI stuff
>>> incorporate them by reference. =A0Then provide a hotkey (e.g. hold 'R'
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
> You've already got modules. =A0I think that if you provide the following
> few functions, people will make mutually compatible extensions that
> could then be merged into the main tree as desired:
>
> Some data structure for holding the boot sequence commands, like grub
> legacy's menu.lst but without the look-and-feel stuff.
> Enumeration of available boot sequences (and possibly bootable media
> not listed in the user's configuration).
> A function for executing a particular boot sequence by id-string.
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
>
> A function for obtaining the user's stored GUI configuration (content
> is specific to the extension).
> And a global setting that specifies which GUI extension is to be loaded.
>
> You can provide a couple prebuilt extensions such as simple scrolling
> text list selectable with arrow keys ala grub-legacy (no GUI
> configuration) and a fancier one more like rEFIt with one horizontal
> list of kernel icons above and a set of tools below (GUI configuration
> is the set of items to place in the toolbar, all others go in the
> kernel list). =A0These are small enough in scope to get right and cover
> completely with tests.
>
> Yes, fancier menus will emerge out on the net. =A0Yes, they'll be
> incompatible and have some duplication of effort in terms of
> auto-layout. =A0But every one of the auto-layout routines will be far
> simpler, because it doesn't have to let the user choose how to divide
> space, etc. =A0Each only has to accommodate more items in the
> already-defined layout. =A0Plus, users can always fallback to a good
> version and recovery from a messed-up GUI configuration will be made
> easier.
>
> And, you can work on an extension which is the infinitely-flexible
> pseudo-CSS pseudo-HTML autolayout engine you're already started on.
> But I'm suspicious that it'll never be finished because the scope is
> so large.

Hi,

Actually the menu system is split into different modules, you can use
it to build your own ui:

region:
low level drawing api, use to construct ui that work in both text and
graphic mode

config loader:
loads tree structure config file

widget:
widget infrastructure function

ui component:
widgets

Users can extend ui by writing new widget, some of the complex task
like layout manager is already handled by the widget manager.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


