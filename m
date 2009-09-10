Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlXfv-00077P-9D
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2009 20:38:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlXfr-00076Y-PW
	for grub-devel@gnu.org; Wed, 09 Sep 2009 20:38:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlXfq-000767-Tt
	for grub-devel@gnu.org; Wed, 09 Sep 2009 20:38:07 -0400
Received: from [199.232.76.173] (port=44930 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlXfq-000764-PE
	for grub-devel@gnu.org; Wed, 09 Sep 2009 20:38:06 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:41024)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MlXfp-0006lt-Ve
	for grub-devel@gnu.org; Wed, 09 Sep 2009 20:38:06 -0400
Received: by fg-out-1718.google.com with SMTP id 22so2148254fge.12
	for <grub-devel@gnu.org>; Wed, 09 Sep 2009 17:38:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=1nTM8DKOMKIF1mEvQZqDo3n6FpFw/RjmkDlrEwAZvnc=;
	b=JePr7+LwUANAAc8+68ZfpNPGsnmsIRV8eqBCGC9juFvQ1Pq2ciAiSo/pWtu/C72LCX
	qTKwHyThAgwx1NNeMWNRrE9SwAlvi81tpEcOB8w7huVDtN8XLoF5/P9SlDcnddgeHi1U
	aOrviYWpBC/UUzBPwSWRddVK+6sarTvNScG6Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=cqbMi7ToSbSRLqhsXHO/256kgNrd7Ll9lEgwLeYvGQKzCCuCc1HnWKaEaH4n6nDOpT
	nYzL4+es5zRe805A6tJ5SDdFBWOQ03b85EUoDLg9z76tL34pcti4/iDyGa4YeH76sDyY
	5yJWHVdZekoWKIfyI83OC/Q9SYmANrrxdzvzk=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.184.35 with SMTP id h35mr653409fgf.18.1252543084813; Wed, 
	09 Sep 2009 17:38:04 -0700 (PDT)
In-Reply-To: <ca0f59980909090853h428af969u5a94f772fcf1ce95@mail.gmail.com>
References: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>
	<a5d587fb0909080114s3f914652va09dfec47df50101@mail.gmail.com>
	<ca0f59980909080414y7b8fc815i6ad8a685af839af7@mail.gmail.com>
	<ca0f59980909080737y862a847w229e1385df3f914f@mail.gmail.com>
	<a5d587fb0909090353h5c2d059h42e66ab1efc0e86a@mail.gmail.com>
	<ca0f59980909090853h428af969u5a94f772fcf1ce95@mail.gmail.com>
Date: Thu, 10 Sep 2009 02:38:04 +0200
X-Google-Sender-Auth: 1f97938cbb973ce9
Message-ID: <a5d587fb0909091738u662d16a1p955b8b3942dfb962@mail.gmail.com>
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
X-List-Received-Date: Thu, 10 Sep 2009 00:38:08 -0000

hello

2009/9/9 Bean <bean123ch@gmail.com>:
> On Wed, Sep 9, 2009 at 6:53 PM, Michal Suchanek<hramrach@centrum.cz> wrot=
e:
>> 2009/9/8 Bean <bean123ch@gmail.com>:
>>> Hi,
>>>
>>> After more consideration, perhaps we should use the following
>>> component structure:
>>>
>>> frame - window border
>>> panel - layout manager with scroll bar support
>>> window - frame + panel
>>
>> What has window that frame+panel does no have?
>>
>> I think it is reasonable to just put two elements when this
>> functionality is wanted.
>
> Hi,
>
> Windows can also has a title bar. Although this function may not be
> implemented in the first version, it's better to keep the component

What for? It's of some use in complex multiwindow environments where
users are hopelessly lost. We do not wan  to get there with grub (and
cannot for lack of threading) so it is quite pointless to have a title
bar.

And in case you do want a titlebar for your window you can add a panel
around it with a text label. With the added flexibility that you can
change the directions in which elements are packed in the panel at
whim even in a theme so you can get the title next to the window
content (perhaps to stuff more menu items into a small widescreen).

> there. And the frame+panel combo is often used, so having a window
> component would make the config file cleaner.

If you add a panel border there is much less need for yet another one.

And the config is going to be repetitive whatever you do. Adding a
keyword and a pair of bracers somewhere is nothing compared to the
long kernel argument lists.

>
>>> label - text
>>> image - image
>>
>> I don't think that image is a useful user-acessible component. Even if
>> images are internally rendered differently from text there is no
>> reason for image to be a separate component. Grub has no means of
>> converting images to ascii art for displaying in text mode. Even if it
>> did there is no guarantee that two images that looked distinct
>> originally are converted to ascii art blobs that can be told apart.
>>
>> If you envision using ascii art a lot in grub then perhaps it should
>> be implemented as a special graphics format that can be also displayed
>> in text console. Still ascii art does not work on dumb terminals,
>> braille terminals, etc.
>>
>> IMHO we should not encourage components that have only graphical (or
>> semi-graphical) representation that cannot be represented as plain
>> text. If an icon or image is wanted it should be packed into a label
>> with a plaintext description. It is possible to hide the description
>> when the element is shown on display that can render graphics (or use
>> an empty description) but there should be no image-only component.
>>
>
> Originally, I =C2=A0add image so that component only implement one
> function, for example, if we merge label and image, we need to use
> switch statement on the attributes to know if it's a label or image.

It's not a label or image, it's a label with an image (both optional,
you can have anonymous items if you really want I guess). And this
will be much more common than a frame with a panel once yous start
with images. Putting a Tux (or Mandriva star logo) image next to each
Linux kernel menu item would require either an element that can
display an image with description or a three element combo panel {
image{} text{} } for each item.

>
> But on the other hand, I believe background image is quite common and
> could be used by other component, so why not just make background
> image an optional parameter for all components. To have a plain image,
> we can use a panel with the specific background.

Yes, people will certainly want background images and decorations.

>
>>> button - button
>>
>> What's the difference between label and button?
>> What would the button typically do?
>
> Button is a panel with text in the middle, it's quite common in dialog
> boxes such as YES/NO/CANCE, so I guess it deserves its own component.

I don't think so.

>
> On second through, this component should not be implemented in C,
> perhaps we can add component tree so that users can write customized
> component in config file, something like this:
>
> + component
> {
> =C2=A0+ button
> =C2=A0{
> =C2=A0 =C2=A0+ panel
> =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0+ text
> =C2=A0 =C2=A0 =C2=A0{
> =C2=A0 =C2=A0 =C2=A0 =C2=A0valign =3D "center"
> =C2=A0 =C2=A0 =C2=A0 =C2=A0halign =3D "center"
> =C2=A0 =C2=A0 =C2=A0 =C2=A0text =3D "$text"
> =C2=A0 =C2=A0 =C2=A0}
> =C2=A0 =C2=A0}
> =C2=A0}
>
> Then we can create buttons like this:
>
> + button
> {
> =C2=A0text =3D "hello"
> }
>
> Although implementation is not trivial, so this may be come up in a
> later version.


Why not just

label {
class =3D button
text =3D YES
}

style (class =3D button) {
>        valign =3D "center"
>        halign =3D "center"
}

>
>>
>>> list - list box
>>
>> What's the difference between panel containing multiple labels and a lis=
t box?
>>
>
> List box has actions like select an item, jump to next item. And it
> could scroll the panel if we jump to items outside the viewport.

This should be part of any panel. It should allow selecting any child
that can get focus (is or contains a label with a bound action)

If you get unexpectedly small screen space you should be able to
scroll any panel that does not fit.

>
>>> edit - multi-line edit box
>>
>> Yes, this is actually useful compound element. A multiline edit is
>> more that a bunch of single line edits stacked inside a panel.
>>
>> I guess it should be possible to have a single-line edit or password
>> edit. Currently grub does not have passwords in gfxterm so no such
>> thing is used but they are in planning.
>> This is probably also possible by limiting the multiline edit to single =
line.
>>
>>> term - terminal emulator =C2=A0(extends edit component)
>>> menu - menu list (extends list box)
>>
>> How does it differ from a listbox?
>
> Menu has specific actions like reading the menu items from environment

When this would be used?

> variable, boot menu item, edit menu item.

It should be possible to bind an action ( arbitrary editable list of
grub commands ) to any label.

It may be desirable to disable editing of some actions or have editing
(or even starting) the action protected by password.

>
>> I would rather have as few elements as possible.
>>
>> This way the implementation of the elements should be smaller and
>> easier to maintain.
>>
>> Styling the menu should be easier with fewer elements with fewer
>> baroque properties and obscure limitations.
>
> Yep, perhaps some of the above component can be implemented as user
> defined component in config file. The UI is quite straightforward,
> just stack the components together, but action are a little tricky,
> each component should have a set of default handler. Perhaps we need
> to export some of the component functions to be used in config
> scripts.

What the default handler should be?

In a GUI with panel and label elements (or similar) the panels should
be able to switch between their children that can get focus, and the
labels execute their bound action (if any).

This means that a handler for executing, editing, and password
protecting an action is needed for labels.

Getting focus somewhere without a mouse can be tricky so I suggest
replicating the functionality present in gfxterm at first: one menu
that has focus initially and can be used to select boot commands.

Either the menu that gets focus can be specified explicitly (and will
be the only element usable except for hotkeys) or a more general
solution that determines the correct item automatically can be
implemented.

To this end first the system should determine which elements can get
focus when they are created. Labels without actions do not get focus.
Labels with action and a hotkey normally do not need focus so they
should not get it unless explicitly specified.

If a panel contains a focusable label it can get focus, If it contains
only one it cannot switch focus which is somewhat important.

A vertically stacked panel (like the menu in gfxterm) that contains
only elements that cannot switch focus (labels and single label
panels) can handle up and down arrow keys (and perhaps pgup/pgdn) or
equivalent by switching focus between its children. Optionally if a
vertical panel that only contains horizontal panels it can still use
the keys for vertical movement. And the other way around.

A panel that contains multiple elements that can switch focus should
handle tab key by switching to the next element if it is not on the
last element (in which case it will let the parent panel to handle the
key). If it also contains an element that cannot switch focus and
focus is in that element it can handle directional keys but this
situation is generally not desirable and should be prevented by
building balanced element structure.

Finally a focused label can handle Enter or Space or similar by
executing its action (or asking a password first if required) and some
hotkey like E by opening action editor.

This way you should never notice any trickery with a simple menu like
the one in gfxterm but should be able to get to any focusable element
of any structure.

>>>
>>> We should be able to construct more powerful component using the above
>>> simple ones, I'm considering adding a dialog tree:
>>>
>>> + dialog
>>> {
>>> =C2=A0+ edit
>>> =C2=A0{
>>> =C2=A0 =C2=A0+ window
>>> =C2=A0 =C2=A0{
>>> =C2=A0 =C2=A0 =C2=A0class =3D "edit"
>>> =C2=A0 =C2=A0 =C2=A0+ edit
>>> =C2=A0 =C2=A0 =C2=A0{
>>> =C2=A0 =C2=A0 =C2=A0}
>>> =C2=A0 =C2=A0}
>>> =C2=A0}
>>> =C2=A0+ message
>>> =C2=A0{
>>> =C2=A0 =C2=A0+ window
>>> =C2=A0 =C2=A0 {
>>> =C2=A0 =C2=A0 =C2=A0 class =3D "message"
>>> =C2=A0 =C2=A0 =C2=A0 + label
>>> =C2=A0 =C2=A0 =C2=A0 {
>>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 text =3D $1
>>> =C2=A0 =C2=A0 =C2=A0 }
>>> =C2=A0 =C2=A0 }
>>> =C2=A0}
>>> }
>>
>> Couldn't this be done as a function in the support shell scripts that
>> are used for generating the grub.cfg?
>>
>>>
>>> Then we can use something like this to show a popup message dialog:
>>>
>>> popup message "Hello World"
>>
>> What would you report in these popups?
>>
>> Currently grub messages only happen outside of the menu while booting.
>>
>
> For example, when user press F1, we can show a help box. Or if

That sounds useful but I would probably make it a shell function in
the library of functions that are used in grub.d like

message ()
{
cat <<END
+ panel {
 class =3D message
  + label {
   class =3D message_text
   text =3D $1
  }
 + panel {
  class =3D buttonbar
  + label {
   class =3D button,ok
   text=3DOK
  }
 }
}
END
}

style (class =3D message) { direction =3D bottom }
style (class =3D buttonbar) { direction =3D left } #stack buttons from the =
right

> something goes wrong, we popup a error message box to indicate what
> happen.

This would likely require quite a bit of changes in how errors are reported=
.



2009/9/9 Bean <bean123ch@gmail.com>:
> On Wed, Sep 9, 2009 at 10:50 PM, Michal Suchanek<hramrach@centrum.cz> wro=
te:
>> 2009/9/8 Bean <bean123ch@gmail.com>:
>>> Hi,
>>>
>>> After more consideration, perhaps we should use the following
>>> component structure:
>>>
>>> frame - window border
>>> panel - layout manager with scroll bar support
>>> window - frame + panel
>>> label - text
>>> image - image
>>> button - button
>>> list - list box
>>> edit - multi-line edit box
>>> term - terminal emulator  (extends edit component)
>>> menu - menu list (extends list box)
>>
>> Also how is the menu shown?
>>
>> Currently the menu is implicitly shown if defined but with this
>> extended menu system you can create multiple "windows".
>>
>> There could be a menu with some magic ID that is shown automatically
>> if defined after config parsing ends.
>>
>> Another approach is adding a show command that shows a particular
>> element (with its subelements) as the main window on the screen, This
>> would be likely implicitly present in the edit command for the menu
>> items that have some action bound to them.
>>
>> To make the window management simple every time only a single window
>> would be shown - they could be pushed onto a window stack so that if a
>> popup (such as the action edit popup) is closed the previous window is
>> restored.
>
> Hi,
>
> We can have a menu tree like this:
>
> + menu
> {
>  + main
>  {
>    + item
>    {
>      class =3D "chainloader"
>      name =3D "Chainloader"
>      command =3D "chainloader +1\nboot"
>    }
>  }
>  + tools
>  {
>  }
> }
>
> The menuitem command adds to the main menu by default, but it could be
> overwritten with a option. In menu component, we uses an attribute to
> set the menu name.

This looks like one of us is speaking Chinese .. how does the answer
relate to the quoted text?

I mean in gfxterm you have a boot menu with items and stuff and if you
press the E key this is replaced with an editor, and if you press ESC
the editor is closed and the menu is restored, and if you press C it's
pretty much same as E except you do not get a window border .. so this
can be modeled as

 - grub opens a menu (a panel element either specified explicitly or
having a particular main menu id) after reading the config
 - the hotkey ( C or E ) opens a new window (terminal or text editor)
which is pushed on window stack becoming the top =3D displayed window
 - the ESC hotkey closes the window previously opened by C or E so the
previous window on the stack =3D the main menu becomes the top =3D
displayed window

There is nothing stopping you from opening menus other than the main
menu or putting two columns instead of one, ...

Thanks

Michal


