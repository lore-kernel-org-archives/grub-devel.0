Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MliA0-000612-Ce
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2009 07:49:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mli9y-00060U-OY
	for grub-devel@gnu.org; Thu, 10 Sep 2009 07:49:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mli9x-0005zJ-BE
	for grub-devel@gnu.org; Thu, 10 Sep 2009 07:49:53 -0400
Received: from [199.232.76.173] (port=52955 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mli9x-0005zC-0w
	for grub-devel@gnu.org; Thu, 10 Sep 2009 07:49:53 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:19183)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mli9w-0006dT-Fq
	for grub-devel@gnu.org; Thu, 10 Sep 2009 07:49:52 -0400
Received: by fg-out-1718.google.com with SMTP id 22so20884fge.12
	for <grub-devel@gnu.org>; Thu, 10 Sep 2009 04:49:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=vNYR5yoDmO8iEKTQTgv/nRQ3wIF/Zn+TCVKJotnjGGo=;
	b=fvbvdWumQ9GzpMoayhUHhUtad7Qa6qPsgMqbQQYSXQ7jhuc7/pUVvrQgyXgu45bShW
	Cf1e6aXgotVbf+APXAXTRxmTHohNa80nTplCJ7/0azizF2fNbP/sid4SP3ABtHG0/jM9
	eS8prwk9W0kClFuOJefa9F3AEDxCLeR9hm6e8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=St/lZZ47hXwUzhMOcsx59mtaoktnbQ7r+Jwt063nU0W5X13kVPV3f8QLvpzBFh3gGF
	TFlGTD1eBsWDUYp1/QKv9btQCK9we4V9n79R07jkh2ZSYBPCqt3R/dYAFyTl1QNDBV8o
	RA9P+Raf9JibIRqHmD0IPoN5KtibGtq3ziovY=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.243.15 with SMTP id q15mr1106335fgh.21.1252583390629; Thu, 
	10 Sep 2009 04:49:50 -0700 (PDT)
In-Reply-To: <ca0f59980909100141u2cedcf09m5e12b53d0c6932be@mail.gmail.com>
References: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>
	<a5d587fb0909080114s3f914652va09dfec47df50101@mail.gmail.com>
	<ca0f59980909080414y7b8fc815i6ad8a685af839af7@mail.gmail.com>
	<ca0f59980909080737y862a847w229e1385df3f914f@mail.gmail.com>
	<a5d587fb0909090353h5c2d059h42e66ab1efc0e86a@mail.gmail.com>
	<ca0f59980909090853h428af969u5a94f772fcf1ce95@mail.gmail.com>
	<a5d587fb0909091738u662d16a1p955b8b3942dfb962@mail.gmail.com>
	<ca0f59980909092314p32a2fc77ifd1949a9768db931@mail.gmail.com>
	<a5d587fb0909100026r4d7d3071l7ab276ec61448788@mail.gmail.com>
	<ca0f59980909100141u2cedcf09m5e12b53d0c6932be@mail.gmail.com>
Date: Thu, 10 Sep 2009 13:49:50 +0200
X-Google-Sender-Auth: 66a6274e8df15d22
Message-ID: <a5d587fb0909100449t56f12188mabe9f911ca08da8a@mail.gmail.com>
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
X-List-Received-Date: Thu, 10 Sep 2009 11:49:55 -0000

2009/9/10 Bean <bean123ch@gmail.com>:
> On Thu, Sep 10, 2009 at 3:26 PM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> I don't know why you would move or resize a window. If there is only
>> one window displayed it should get sized and placed reasonably from
>> the start. Since grub has no threading you cannot have something like
>> two applications running in parallel. At least we have nothing
>> remotely similar to that now and I do not know about any plans for
>> that either.
>
> There could be more than one window, for example, we can have a menu
> window and terminal window, user uses ctrl-tab to switch between them.
> Only one of them receives input focus, so threading is not needed. And
> it can also be used for small widgets like clock. Although some of
> feature like the mouse support is not implemented yet, so windows is
> not very useful at this point.

Why do you need two windows for that?

You can put a terminal and a menu into a single window. That's
actually what most terminal emulators do.

I don't think grub should start doing window management. It does not
share the screen with anything else, packing multiple elements loosely
so that they can be moved only wastes screen space and window
management adds complexity with no benefit.

>
>> There are two reasons to make this the basic label component:
>>
>> =C2=A0- if you need just text the image is simply omitted at no cost to =
the user
>> =C2=A0- if you want an image and there is only a component that displays=
 an
>> image and text it should hint the user to also include a description
>> =C2=A0- adding icons to boot menu items is probably going to be the most
>> common use of images so managing the compound in a single component
>> should ease writing config files
>> =C2=A0- you can probably add the image later like
>>
>> + panel {
>> class =3D main
>> =C2=A0+ label {
>> =C2=A0 class =3D grub_title
>> =C2=A0 text =3D Grub $version
>> =C2=A0}
>> =C2=A0+ panel {
>> =C2=A0class =3D boot_menu
>> =C2=A0+ label {
>> =C2=A0 class =3D linux
>> =C2=A0 action {
>> =C2=A0 =C2=A0linux /boot/vmlinuz...
>> =C2=A0...
>>
>> style (class =3D linux) {
>> =C2=A0icon =3D Tux.png
>> =C2=A0icon-position =3D left
>> }
>
> I believe we have approached this in different direction. I'm more
> inclined to create simple component first, then build complex ones
> from it, while you like component that can handle many situation. The
> end result would be the same, but I think my approach is more
> extensible:
>
> text - text only
> image - image only
> label - text plus image
>
> For normal user, label would be enough, but if he wants to create
> customized components in grub/lua script, it'd be useful to access
> lower level components like text and image.

Yes, primitive drawing functions should be available in lua for
creating custom components. But that would not be a text component but
functions to draw text, images, etc.

Perhaps it would be a good idea to implement a sample component in lua
to find out what parts of the C components can be reused and should be
exported.

Creating components in advance only to be used as part of lua
scripting may be a case of premature optimization. At this point it is
not obvious if such components are helpful and what components would
be needed.

>
>> I think that styling based on some user-defined selectors (shown as
>> class in the mockups) gives pretty much all you can get this way
>> without scripting new components in lua or something.
>>
>> Unfortunately the components written in C probably would not be very
>> extensible. If I decided I am bored with rectangular panels and wanted
>> a different shape it would be probably hard to write a new layout
>> manager for panel in lua and add it to the existing panel.
>
> The class method only works for one component, it won't work if it
> involves more than one component. For example, we can define a confirm
> dialog box with a panel, a label and the YES/NO button.

It must work.

For a dialog like

+ panel {
  class =3D mydialog
  + label {
   class =3D text
    text =3D some message
  }
  + panel {
   class =3D buttonbar
   + label {
    class =3D button,yes
    text =3D YES
    action {
    ...
    }
    + label {
     class =3D button,no
     text =3D NO
     action {
     ...
     }
   }
 }
}

CSS selector allow something like

.mydialog panel .button

to select a button inside a panel inside a mydialog element.

Similarly X resources allow syntax like

*mydialog*button

to select any buttons in mydialog.

Without a mechanism like this any styling would be hardly possible at all.

Also if the dialog is not a fixed element but rather a compound that
is written into the grub.cfg by update-grub every subelement can be
styled separately with the most flexibility.

Compound components cause great troubles when they are presented as
one opaque element because changing all aspect of such complex element
requires huge number of properties (see the problem with the Mozilla
file upload form element - edit box + button)

Thanks

Michal


