Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlPUC-0005W3-Ky
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2009 11:53:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlPUA-0005U6-Ea
	for grub-devel@gnu.org; Wed, 09 Sep 2009 11:53:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlPU5-0005On-DB
	for grub-devel@gnu.org; Wed, 09 Sep 2009 11:53:29 -0400
Received: from [199.232.76.173] (port=40644 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlPU5-0005Oe-86
	for grub-devel@gnu.org; Wed, 09 Sep 2009 11:53:25 -0400
Received: from mail-pz0-f199.google.com ([209.85.222.199]:64268)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MlPU4-00015E-L1
	for grub-devel@gnu.org; Wed, 09 Sep 2009 11:53:25 -0400
Received: by pzk37 with SMTP id 37so2642858pzk.26
	for <grub-devel@gnu.org>; Wed, 09 Sep 2009 08:53:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=7hmNoQ1J18oCyhZ5PCIw+sZM4hx5cag5FJ96SyVxldA=;
	b=UoqqkFgaeHLJAaGZ12C8ZVuGb3/3H48KntNJL+hzJcWCqbZfwMv/UoeP9+kHIiKrug
	jW+FtW2yHdpZuFjo1NeEAF9e51aNiiZHI83py+mjCh4Ycd0C8vEi1sE5fRY8PB69rMK4
	aBlepy4MCX1BZLaZlrF18tOpbRakOSV4pmUyw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=cTz7eArsWUz7TSROihhEbdanemqIXbP381NJAQhU5vme0EJG9f8Csa4sa4oqG9f+54
	g/4zduxOsHN+WbYZ+tccKoLXdE2SmRx4JGYMAEdLg+hNlVaIl9zvAQyzcCZN7db3+q3C
	VGsOWSYX33TPz+qz5qndohPMZrV6tg6DbZlQc=
MIME-Version: 1.0
Received: by 10.140.225.15 with SMTP id x15mr161762rvg.220.1252511602206; Wed, 
	09 Sep 2009 08:53:22 -0700 (PDT)
In-Reply-To: <a5d587fb0909090353h5c2d059h42e66ab1efc0e86a@mail.gmail.com>
References: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>
	<a5d587fb0909080114s3f914652va09dfec47df50101@mail.gmail.com>
	<ca0f59980909080414y7b8fc815i6ad8a685af839af7@mail.gmail.com>
	<ca0f59980909080737y862a847w229e1385df3f914f@mail.gmail.com>
	<a5d587fb0909090353h5c2d059h42e66ab1efc0e86a@mail.gmail.com>
Date: Wed, 9 Sep 2009 23:53:22 +0800
Message-ID: <ca0f59980909090853h428af969u5a94f772fcf1ce95@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Wed, 09 Sep 2009 15:53:30 -0000

On Wed, Sep 9, 2009 at 6:53 PM, Michal Suchanek<hramrach@centrum.cz> wrote:
> 2009/9/8 Bean <bean123ch@gmail.com>:
>> Hi,
>>
>> After more consideration, perhaps we should use the following
>> component structure:
>>
>> frame - window border
>> panel - layout manager with scroll bar support
>> window - frame + panel
>
> What has window that frame+panel does no have?
>
> I think it is reasonable to just put two elements when this
> functionality is wanted.

Hi,

Windows can also has a title bar. Although this function may not be
implemented in the first version, it's better to keep the component
there. And the frame+panel combo is often used, so having a window
component would make the config file cleaner.

>
> On the other hand, implementing a frame separately from panel has the
> disadvantage that the frame cannot be drawn between the panel
> children. Why not just add a frame to every element and make it
> optional so that it is shown only for elements where it is wanted? If
> somebody wants multiple frames (ie double frame) they can just stack
> multiple panes with frames and padding.
>

This sounds good, perhaps frame should be renamed border to reflect
its function. Border could also be use to implement 3D looks of
component.

>> label - text
>> image - image
>
> I don't think that image is a useful user-acessible component. Even if
> images are internally rendered differently from text there is no
> reason for image to be a separate component. Grub has no means of
> converting images to ascii art for displaying in text mode. Even if it
> did there is no guarantee that two images that looked distinct
> originally are converted to ascii art blobs that can be told apart.
>
> If you envision using ascii art a lot in grub then perhaps it should
> be implemented as a special graphics format that can be also displayed
> in text console. Still ascii art does not work on dumb terminals,
> braille terminals, etc.
>
> IMHO we should not encourage components that have only graphical (or
> semi-graphical) representation that cannot be represented as plain
> text. If an icon or image is wanted it should be packed into a label
> with a plaintext description. It is possible to hide the description
> when the element is shown on display that can render graphics (or use
> an empty description) but there should be no image-only component.
>

Originally, I  add image so that component only implement one
function, for example, if we merge label and image, we need to use
switch statement on the attributes to know if it's a label or image.

But on the other hand, I believe background image is quite common and
could be used by other component, so why not just make background
image an optional parameter for all components. To have a plain image,
we can use a panel with the specific background.

>> button - button
>
> What's the difference between label and button?
> What would the button typically do?

Button is a panel with text in the middle, it's quite common in dialog
boxes such as YES/NO/CANCE, so I guess it deserves its own component.

On second through, this component should not be implemented in C,
perhaps we can add component tree so that users can write customized
component in config file, something like this:

+ component
{
  + button
  {
    + panel
    {
      + text
      {
        valign =3D "center"
        halign =3D "center"
        text =3D "$text"
      }
    }
  }

Then we can create buttons like this:

+ button
{
  text =3D "hello"
}

Although implementation is not trivial, so this may be come up in a
later version.

>
>> list - list box
>
> What's the difference between panel containing multiple labels and a list=
 box?
>

List box has actions like select an item, jump to next item. And it
could scroll the panel if we jump to items outside the viewport.

>> edit - multi-line edit box
>
> Yes, this is actually useful compound element. A multiline edit is
> more that a bunch of single line edits stacked inside a panel.
>
> I guess it should be possible to have a single-line edit or password
> edit. Currently grub does not have passwords in gfxterm so no such
> thing is used but they are in planning.
> This is probably also possible by limiting the multiline edit to single l=
ine.
>
>> term - terminal emulator =A0(extends edit component)
>> menu - menu list (extends list box)
>
> How does it differ from a listbox?

Menu has specific actions like reading the menu items from environment
variable, boot menu item, edit menu item.

> I would rather have as few elements as possible.
>
> This way the implementation of the elements should be smaller and
> easier to maintain.
>
> Styling the menu should be easier with fewer elements with fewer
> baroque properties and obscure limitations.

Yep, perhaps some of the above component can be implemented as user
defined component in config file. The UI is quite straightforward,
just stack the components together, but action are a little tricky,
each component should have a set of default handler. Perhaps we need
to export some of the component functions to be used in config
scripts.

>
> You would need to use some IDs or names for the elements and selectors
> like CSS selectors or X properties so that styles do not break if
> somebody adds a new label above the menu.
>
> The menuentry command could be removed altogether and the grub.d
> scripts updated accordingly or if you want to keep it for
> compatibility perhaps this command should just add labels to a panel
> identified by an environment variable.
>

Ok.

>>
>> We should be able to construct more powerful component using the above
>> simple ones, I'm considering adding a dialog tree:
>>
>> + dialog
>> {
>> =A0+ edit
>> =A0{
>> =A0 =A0+ window
>> =A0 =A0{
>> =A0 =A0 =A0class =3D "edit"
>> =A0 =A0 =A0+ edit
>> =A0 =A0 =A0{
>> =A0 =A0 =A0}
>> =A0 =A0}
>> =A0}
>> =A0+ message
>> =A0{
>> =A0 =A0+ window
>> =A0 =A0 {
>> =A0 =A0 =A0 class =3D "message"
>> =A0 =A0 =A0 + label
>> =A0 =A0 =A0 {
>> =A0 =A0 =A0 =A0 text =3D $1
>> =A0 =A0 =A0 }
>> =A0 =A0 }
>> =A0}
>> }
>
> Couldn't this be done as a function in the support shell scripts that
> are used for generating the grub.cfg?
>
>>
>> Then we can use something like this to show a popup message dialog:
>>
>> popup message "Hello World"
>
> What would you report in these popups?
>
> Currently grub messages only happen outside of the menu while booting.
>

For example, when user press F1, we can show a help box. Or if
something goes wrong, we popup a error message box to indicate what
happen.

> It can possibly change but at best you could probably designate a log
> output element that gets the printf messages and displays them as
> multiline text.
>

Right, that could be useful.

>>
>> And for components with input focus, we can add hotkey node to add actio=
ns:
>
> I think this could be also useful for components without focus.
>
> However, these keys (and especially key combinations with a modifier)
> might not work on some limited or broken key inputs (serial, efi).

I'm thinking about more generic names like onkey. Components without
input focus can have other type of event handlers, like ontimer,
oncreate, etc.

As for key limitation, we can load different config sctipt for
different platform, this shouldn't be difficult to implement using if
statement in grub.cfg.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


