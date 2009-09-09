Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlKnd-0005O8-Ah
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2009 06:53:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlKna-0005N9-O0
	for grub-devel@gnu.org; Wed, 09 Sep 2009 06:53:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlKnZ-0005MT-A8
	for grub-devel@gnu.org; Wed, 09 Sep 2009 06:53:13 -0400
Received: from [199.232.76.173] (port=46164 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlKnY-0005ML-Ph
	for grub-devel@gnu.org; Wed, 09 Sep 2009 06:53:12 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:51948)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MlKnY-0006Cf-5T
	for grub-devel@gnu.org; Wed, 09 Sep 2009 06:53:12 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1952468fge.12
	for <grub-devel@gnu.org>; Wed, 09 Sep 2009 03:53:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=ZgdnWah8OKJlT1JghcxU1PYlDxtnt3AYOHH/rRoRQgw=;
	b=JPPOAxvRVxO+qdSQBCpEz3RN6eaaDpJm/KlgbmWI0z0QFy0oduIx3NE0Mn1mcFmPgu
	n/dnhHf541S5TtuZe/wxAkcvzwk/Tqgl2vQM4ni8YqjncRip9ghRtlp45Uy7s4NU7VHk
	YQ7R6o4glYZDYu47gjj0g4/82GFJ0pPloNDno=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=MKahNJ3Op6bnhyzDxftEDdoLh7hNH4RD0kNhVRNFuKRcVoMihxn8/4xbYwYU9UTw+Z
	b7CyOvqljIXW1H0xjzULh8yru6tyMEGce++MakVE0F65ruCUakYOcIHuxFkjN/uOjeVS
	1a/+IDz6GMHuspSmDqEu5joqUu9azEle5FvYM=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.231.19 with SMTP id d19mr40765fgh.48.1252493590233; Wed, 09 
	Sep 2009 03:53:10 -0700 (PDT)
In-Reply-To: <ca0f59980909080737y862a847w229e1385df3f914f@mail.gmail.com>
References: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>
	<a5d587fb0909080114s3f914652va09dfec47df50101@mail.gmail.com>
	<ca0f59980909080414y7b8fc815i6ad8a685af839af7@mail.gmail.com>
	<ca0f59980909080737y862a847w229e1385df3f914f@mail.gmail.com>
Date: Wed, 9 Sep 2009 12:53:10 +0200
X-Google-Sender-Auth: 1c18893b67f3aa48
Message-ID: <a5d587fb0909090353h5c2d059h42e66ab1efc0e86a@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (second draft)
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
X-List-Received-Date: Wed, 09 Sep 2009 10:53:15 -0000

2009/9/8 Bean <bean123ch@gmail.com>:
> Hi,
>
> After more consideration, perhaps we should use the following
> component structure:
>
> frame - window border
> panel - layout manager with scroll bar support
> window - frame + panel

What has window that frame+panel does no have?

I think it is reasonable to just put two elements when this
functionality is wanted.

On the other hand, implementing a frame separately from panel has the
disadvantage that the frame cannot be drawn between the panel
children. Why not just add a frame to every element and make it
optional so that it is shown only for elements where it is wanted? If
somebody wants multiple frames (ie double frame) they can just stack
multiple panes with frames and padding.

> label - text
> image - image

I don't think that image is a useful user-acessible component. Even if
images are internally rendered differently from text there is no
reason for image to be a separate component. Grub has no means of
converting images to ascii art for displaying in text mode. Even if it
did there is no guarantee that two images that looked distinct
originally are converted to ascii art blobs that can be told apart.

If you envision using ascii art a lot in grub then perhaps it should
be implemented as a special graphics format that can be also displayed
in text console. Still ascii art does not work on dumb terminals,
braille terminals, etc.

IMHO we should not encourage components that have only graphical (or
semi-graphical) representation that cannot be represented as plain
text. If an icon or image is wanted it should be packed into a label
with a plaintext description. It is possible to hide the description
when the element is shown on display that can render graphics (or use
an empty description) but there should be no image-only component.

> button - button

What's the difference between label and button?
What would the button typically do?

> list - list box

What's the difference between panel containing multiple labels and a list b=
ox?

> edit - multi-line edit box

Yes, this is actually useful compound element. A multiline edit is
more that a bunch of single line edits stacked inside a panel.

I guess it should be possible to have a single-line edit or password
edit. Currently grub does not have passwords in gfxterm so no such
thing is used but they are in planning.
This is probably also possible by limiting the multiline edit to single lin=
e.

> term - terminal emulator =C2=A0(extends edit component)
> menu - menu list (extends list box)

How does it differ from a listbox?

I would rather have as few elements as possible.

This way the implementation of the elements should be smaller and
easier to maintain.

Styling the menu should be easier with fewer elements with fewer
baroque properties and obscure limitations.

You would need to use some IDs or names for the elements and selectors
like CSS selectors or X properties so that styles do not break if
somebody adds a new label above the menu.

The menuentry command could be removed altogether and the grub.d
scripts updated accordingly or if you want to keep it for
compatibility perhaps this command should just add labels to a panel
identified by an environment variable.

>
> We should be able to construct more powerful component using the above
> simple ones, I'm considering adding a dialog tree:
>
> + dialog
> {
> =C2=A0+ edit
> =C2=A0{
> =C2=A0 =C2=A0+ window
> =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0class =3D "edit"
> =C2=A0 =C2=A0 =C2=A0+ edit
> =C2=A0 =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0}
> =C2=A0 =C2=A0}
> =C2=A0}
> =C2=A0+ message
> =C2=A0{
> =C2=A0 =C2=A0+ window
> =C2=A0 =C2=A0 {
> =C2=A0 =C2=A0 =C2=A0 class =3D "message"
> =C2=A0 =C2=A0 =C2=A0 + label
> =C2=A0 =C2=A0 =C2=A0 {
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 text =3D $1
> =C2=A0 =C2=A0 =C2=A0 }
> =C2=A0 =C2=A0 }
> =C2=A0}
> }

Couldn't this be done as a function in the support shell scripts that
are used for generating the grub.cfg?

>
> Then we can use something like this to show a popup message dialog:
>
> popup message "Hello World"

What would you report in these popups?

Currently grub messages only happen outside of the menu while booting.

It can possibly change but at best you could probably designate a log
output element that gets the printf messages and displays them as
multiline text.

>
> And for components with input focus, we can add hotkey node to add action=
s:

I think this could be also useful for components without focus.

However, these keys (and especially key combinations with a modifier)
might not work on some limited or broken key inputs (serial, efi).

Thanks

Michal


