Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwKDB-0004WC-O6
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 14:29:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwKDA-0004TU-6L
	for grub-devel@gnu.org; Fri, 09 Oct 2009 14:29:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwKD4-0004Gt-0I
	for grub-devel@gnu.org; Fri, 09 Oct 2009 14:29:02 -0400
Received: from [199.232.76.173] (port=58926 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwKD3-0004GT-P8
	for grub-devel@gnu.org; Fri, 09 Oct 2009 14:28:57 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:46414)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1MwKD3-0007kG-7f
	for grub-devel@gnu.org; Fri, 09 Oct 2009 14:28:57 -0400
Received: by bwz20 with SMTP id 20so6909227bwz.42
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 11:28:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ZSsy71JGc4qxMMUa85Rqup8susmxY5Xj9yQXWKTV9/U=;
	b=oF2Blqi0B7JnGP4VOLXXTCpAKx9MX6xjT1U/8DkdmWHDHRHc2mHGY9WDdiHVkyfCRv
	vPrtiRCkBjRdRMkYsVbv5G55bzSUZWcjgGvWtQXfOPCh41gjg6uCKJUevTmoHiFMQFn8
	XjTyPhQ+tF2Le7BE/EWNx/HGOCDBo3Aht9iLw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=i/Xx2W+QyCekVS6ziRGdfF6aBXtEdR8eW30OrIfAJQ1a28LrD9M47OmE0MYAgF+oK9
	jCX2EhdjgCQaF8KQHNji/JByz94ib7QEo2qE6pIcu7ny70fcbhd+4dr9Vf/OYj4xyEBi
	z8NdeVFN5k64uokRXIeMjHBACj1UZPcc8Mh98=
MIME-Version: 1.0
Received: by 10.239.141.142 with SMTP id c14mr155285hba.1.1255112935644; Fri, 
	09 Oct 2009 11:28:55 -0700 (PDT)
In-Reply-To: <a5d587fb0910091009o3b968ebahee939b12a66b5f11@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910081434s17144c62p258e1aa5cb1b06ee@mail.gmail.com>
	<ca0f59980910082045y5d955d28j7b0088bc23b119a1@mail.gmail.com>
	<a5d587fb0910090452s436070bamae9da3f8afdbcf3b@mail.gmail.com>
	<ca0f59980910090548o16dd337cjf6b50212fa1e36e@mail.gmail.com>
	<a5d587fb0910090720p51839490j69145593a02e55d2@mail.gmail.com>
	<ca0f59980910090754n5dee715cxc6fa90c483ce49bb@mail.gmail.com>
	<a5d587fb0910090857n3c3fe936jb83d2b4549896c3b@mail.gmail.com>
	<2e59e6970910090956n5da80ef3s48b7227e77dfbc50@mail.gmail.com>
	<a5d587fb0910091009o3b968ebahee939b12a66b5f11@mail.gmail.com>
Date: Fri, 9 Oct 2009 13:28:55 -0500
Message-ID: <2e59e6970910091128x697e46b1oc1ddddcc6718b3ca@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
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
X-List-Received-Date: Fri, 09 Oct 2009 18:29:04 -0000

On Fri, Oct 9, 2009 at 12:09 PM, Michal Suchanek <hramrach@centrum.cz> wrot=
e:
> 2009/10/9 richardvoigt@gmail.com <richardvoigt@gmail.com>:
>>> I am suggesting an interface that allows style commands like
>>>
>>> style {
>>>
>>> (class=3D=3Dbutton).(text=3D=3DOK) { <style> }
>>>
>>> (class=3D=3Ddialog).<nothing here>.(class=3Dbutton) { <style> }
>>>
>>> (class=3D=3Dbuttonbar) { direction =3D right_to_left }
>>>
>>> (class=3D=3Dbutton) {
>>> =C2=A0border_top =3D button_top
>>> =C2=A0border_left =3D button_left
>>> =C2=A0...
>>> }
>>>
>>> }
>>
>> I don't like this. =C2=A0It's a unit testing nightmare. Matter of fact, =
so
>> is auto-layout. =C2=A0I don't want my bootloader to be a web browser. =
=C2=A0I
>> want it to be reliable and load fast.
>>
>> At the very least, please keep the actual boot sequencing (the stuff
>> equivalent to menu.lst of grub-0.97) separate and let the GUI stuff
>> incorporate them by reference. =C2=A0Then provide a hotkey (e.g. hold 'R=
'
>> during boot) to skip all GUI (and I mean skip everything configurable,
>> not just text vs graphics) and provide a simple selection with no
>> nesting, no icons, no borders, no fonts, no colors, no multiple lists,
>> just everything in one big scrollable list, with access to the command
>> line.
>
> The thing is that people *demand* that things are configurable, and
> for grub legacy poorly written (possibly because grub-legacy was hard
> to extend) patches for that were created which were not incorporated
> into the mainline grub-legacy.
>
> So the choice here is to support configurable menu (and try to strip
> features as much as possible to keep the complexity reasonable while
> still maintain reasonable flexibility) or accept that several ad-hoc
> graphics menu implementations will eventually emerge on the net.

Or you can stop trying to solve all the world's problems (and getting
an equivalent number of bugs), and design something that lends itself
to extension.

You've already got modules.  I think that if you provide the following
few functions, people will make mutually compatible extensions that
could then be merged into the main tree as desired:

Some data structure for holding the boot sequence commands, like grub
legacy's menu.lst but without the look-and-feel stuff.
Enumeration of available boot sequences (and possibly bootable media
not listed in the user's configuration).
A function for executing a particular boot sequence by id-string.

A function for printing text in text-mode.

A class for holding a screen-buffer. (readable attributes such as
width and height)
A function for presenting the screen-buffer, and returning after a key
is pressed or timeout (or possibly if bootable media is inserted).
A function for filling a rectangular subregion with a specific color.
A function for drawing a box (flags for which sides to draw, color of
sides, and single-or-double line, and raster-combining op such as XOR
to help with highlighting selected items).
A function for drawing a bitmap.
A function for drawing a string (specify color).

A function for obtaining the user's stored GUI configuration (content
is specific to the extension).
And a global setting that specifies which GUI extension is to be loaded.

You can provide a couple prebuilt extensions such as simple scrolling
text list selectable with arrow keys ala grub-legacy (no GUI
configuration) and a fancier one more like rEFIt with one horizontal
list of kernel icons above and a set of tools below (GUI configuration
is the set of items to place in the toolbar, all others go in the
kernel list).  These are small enough in scope to get right and cover
completely with tests.

Yes, fancier menus will emerge out on the net.  Yes, they'll be
incompatible and have some duplication of effort in terms of
auto-layout.  But every one of the auto-layout routines will be far
simpler, because it doesn't have to let the user choose how to divide
space, etc.  Each only has to accommodate more items in the
already-defined layout.  Plus, users can always fallback to a good
version and recovery from a messed-up GUI configuration will be made
easier.

And, you can work on an extension which is the infinitely-flexible
pseudo-CSS pseudo-HTML autolayout engine you're already started on.
But I'm suspicious that it'll never be finished because the scope is
so large.


