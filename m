Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N0pNv-0008CY-En
	for mharc-grub-devel@gnu.org; Thu, 22 Oct 2009 00:34:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N0pNs-0008BP-Vb
	for grub-devel@gnu.org; Thu, 22 Oct 2009 00:34:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N0pNn-0008Ax-Af
	for grub-devel@gnu.org; Thu, 22 Oct 2009 00:34:43 -0400
Received: from [199.232.76.173] (port=34274 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N0pNn-0008Al-6h
	for grub-devel@gnu.org; Thu, 22 Oct 2009 00:34:39 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:62326)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N0pNm-0007F1-IP
	for grub-devel@gnu.org; Thu, 22 Oct 2009 00:34:38 -0400
Received: by pwj10 with SMTP id 10so1354046pwj.26
	for <grub-devel@gnu.org>; Wed, 21 Oct 2009 21:34:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=8cWthN0szVOE5y73BNFAl181+rI98jAR/6NwKepJ5F0=;
	b=OlUakw8rxEIWrsKU4hcQZyrzlkC9N0LJovRqteO/VeADmuKw0gLVr4BVARnHbrvmur
	mHCI/m6G1p7N+Ol/S9p7Z4xgSLAHblAW5gTZV83LN77JqRy8GzwH1fQTET8dKPu2FNvF
	7KnA38PyLERlNgWa+SZGLee9ywbvGRNvnmrEo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=m2S8S1zuftmw4mCjeXmY/SIABjuT9bKxTjgM9ylrGWwvUWfKZlsWztEXwaxNHQM5t8
	3UwqqLSg5yxl1pLNdwnw4ETvr3Zhs49rb1tQ6VJLH+8nQfhtKRj4qX8QNu4bY43oQQDm
	6CXQ4I8veqgXCrx147PLdZIZPOibcK7arVpX0=
MIME-Version: 1.0
Received: by 10.140.135.20 with SMTP id i20mr1728962rvd.176.1256186077594; 
	Wed, 21 Oct 2009 21:34:37 -0700 (PDT)
In-Reply-To: <a5d587fb0910211347p609f5aecj5f518d3c522557dd@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910101554v4475265le2a45465b5b9fa5d@mail.gmail.com>
	<ca0f59980910102058q367db508vb4f7b0454d3b90a@mail.gmail.com>
	<a5d587fb0910110303h6852f332r4c80d0ce3d54948f@mail.gmail.com>
	<ca0f59980910161347s34dc14c7g7f66d118bf777844@mail.gmail.com>
	<ca0f59980910171301i59c1ae9cic26c6aa1fccec550@mail.gmail.com>
	<ca0f59980910181001m2bd8b87ck11117e8cec06b847@mail.gmail.com>
	<a5d587fb0910201220o677e522bxa277afa6c034998a@mail.gmail.com>
	<ca0f59980910202045l44646f23h511567c3b5d32878@mail.gmail.com>
	<a5d587fb0910211347p609f5aecj5f518d3c522557dd@mail.gmail.com>
Date: Thu, 22 Oct 2009 12:34:37 +0800
Message-ID: <ca0f59980910212134y2c4dd2b8pc2527d898ead34a9@mail.gmail.com>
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
X-List-Received-Date: Thu, 22 Oct 2009 04:34:45 -0000

On Thu, Oct 22, 2009 at 4:47 AM, Michal Suchanek <hramrach@centrum.cz> wrot=
e:
> 2009/10/21 Bean <bean123ch@gmail.com>:
>> On Wed, Oct 21, 2009 at 3:20 AM, Michal Suchanek <hramrach@centrum.cz> w=
rote:
>>> 2009/10/18 Bean <bean123ch@gmail.com>:
>>>> Hi,
>>>>
>>>> Update:
>>>>
>>>> Add mapkey section. For example:
>>>>
>>>> mapkey {
>>>> =A0f5 =3D ctrl-x
>>>> }
>>>
>>> Does this also generate a mapkey text which you can dump into a text
>>> box so that people know what is mapped to what (and the same for the
>>> default bindings and grub version/last git commit)?
>>>
>>> Wouldn't it be more practical and transparent to just make the
>>> mappings configurable?
>>>
>>> That is write the current mappings as key->function assignments and
>>> then allow change mappings / add new mappings.
>>>
>>>>
>>>> maps f5 key to ctrl-x, this is important for platforms like EFI as
>>>> ctrl-x can't be input.
>>>>
>>>> key name should be lowercase, it can be single character, f1 to f10,
>>>> ctrl-a to ctrl-z, left, right, up, down, home, end, delete, page_up,
>>>> page_down, esc, tab, backspace and space.
>>>>
>>>> Add onkey section, which allow you to assign a function when a key is
>>>> pressed. For example ,this is the onkey section for the demo:
>>>>
>>>> onkey {
>>>> =A0c =3D "menu_popup term_window"
>>>> =A0e =3D "menu_popup edit_window edit.text=3Dcommand"
>>>> =A0f7 =3D "menu_popup layout_test"
>>>> =A0f8 =3D menu_toggle_mode
>>>> =A0f9 =3D halt
>>>> =A0f10 =3D reboot
>>>> }
>>>
>>> This should be merged with the mapkey into a single key mapping functio=
n.
>>>
>>
>> Hi,
>>
>> The difference of mapkey and onkey is when they're executed. The order
>> is as follows:
>>
>> mapkey
>> onkey function of current widget
>> key binding in onkey section
>>
>> For example in the edit widget, you use ctrl-x to finish current edit.
>> But in EFI, you can't input ctrl-x. The way to solve this is to map
>> another key as ctrl-x, which use mapkey function. Adding function in
>> onkey doesn't help, as by the time it reaches there, the edit widget
>> has finish handling.
>>
>> Also, if the key is used by widget, the binding in onkey doesn't help.
>> This is actually a good thing, for example, =A0we can add hotkey c to
>> open a terminal window. This has effect on main menu, but we certainly
>> don't want it when inside term already. But if we do need to change a
>> key used by widget, we can map it in mapkey section.
>
> Why do you need a separate mapping?
>
> The widget either handles the key or not, and it should pass it to its
> parent if it does not handle it.
>
> The function in question is either a widget specific function or not
> so you know where it should be processed.
>
> I am not sure what is the difference in mapkey and "onkey in current widg=
et".
>

Hi,

Here, function means C function. In config file, all configurable
command is grub command, no command is specific to certain widget.
Widget have a onkey callback function which gives it the chance to
handle the current key press, if it doesn't handle it, it would be
passed to system.

So, you can use mapkey to map a key to the one interested by the
widget. For example, edit control use ctrl-x key to indicate the
finish of edit. If ctrl-x can't be input, you map F5 to it so that you
can finish the edit.

This is similar to the vim style of key handling, that's, each key
defines a specific function. I guess it's possible to use emacs style,
where each function is named with string. But I think that system is a
little overkill, you need to bind every function to some key before
you have a working system, while the current method works out of the
box, you just change the mapping you need.

>>>>
>>>> c open a terminal window, e open a edit box to edit the current
>>>> command, use ctrl-x to save it. f7 runs the layout demo test, f8
>>>> toggle between text and graphic mode, f9 shutdown, f10 reboot.
>>>>
>>>> Data binding for popup windows, for example, in the above example,
>>>>
>>>> menu_popup edit_window edit.text=3Dcommand
>>>>
>>>> property text in the edit widget in the popup dialog binds to the
>>>> command property of current node, this is used to implement the edit
>>>> function.
>>>>
>>>> Add two property attach_hcenter and attach_vcenter for layout manager.
>>>
>>> What is the actual use case for windows which are not managed in the
>>> layout and thus potentially overlap other windows in a system where
>>> window overlapping is not handled?
>>
>> Popup window. For example, the e hotkey popup a edit box to edit
>> current command. The top window of popup is placed in screen directly
>> and not controlled by layout manger.
>
> In gfxterm the edit box is fullscreen and some lines still wrap for me
> so I think it is the right way to handle these edits. They should get
> as much space as possible, there can be (and typically is) quite a bit
> of text.
>
> You can add the title of the edited item as a label at the top of the
> edit screen perhaps.
>

I'm not sure showing a edit with only one or two lines full screen
have the best look, especially when screen is very large. Although you
can certainly config it that way. The choice is in the theme writer.

>>
>>>
>>>> The top widget of popup window must use absolute position, as widget
>>>> are already placed in screen and can't be moved without refresh. But
>>>> it's not easy to put the widget in the middle of screen using
>>>> attach_left/right/top/bottom, the new property attach_hcenter and
>>>> attach_vcenter defines the offset from the center of screen.
>>>
>>> Can't you just make the popup fullscreen?
>>>
>>> IMHO it rids us of quite a few things =A0that allow people to shoot
>>> themselves in the foot and require documentation and maintenance while
>>> not removing anything particularly useful.
>>
>> You can configure the sub menu to pop up full screen. But I like it
>> alongside the parent menu. IMO, this is the most common way to display
>> a submenu.
>
> What's the advantage of having submenu alongside the parent menu?
>
> The disadvantage is complex, error-prone and inefficient layout
> algorithm. How do you handle submenus that are larger than the screen
> and would not fit in any case, for example. Or submenus that would
> just fit if there wasn't any parent menu alongside the submenu. Or
> submenus that are as wide/large as the screen but pop up from an item
> in the middle of the screen.
>
> Another disadvantage is cluttered screen. Many distributions present
> timezone and/or language selection as menus. These are large
> multilevel selections because putting all the options into one list is
> quite useless, you could navigate all day just to find your timezone
> and language. Imagine drawing these with the alongside-menu.
>
> I see no advantage. For clarity you can put the name of the parent
> item as a title of the menu screen so you know exactly where you are,
> what are your choices, and the screen is not cluttered with other
> inaccessible distracting rubbish.
>
> I know that submenus displayed at some random point near the menu item
> from which they were activated are often used in GUI toolkits but this
> does not make the practice good or desirable. There are many corner
> cases which are likely experienced on small screens (and grub may
> often use small resolution for compatibility) which are quite
> confusing. When there are multiple levels of such menus it gets very
> messy and it is getting hard to find a sensible placing for new
> submenus. It does not add to readability or anything, you still have
> to walk the submenus to see which options are available.
>
> An advantage of a simple menu it it can be also presented as a list of
> choices on a dumb terminal (see Debian reportbug as a sample of such
> interface or the difference between dpkg dialog and readline
> frontends). No need to write a separate menu for that case, new
> visualization should suffice.

Actually the handling is very simple, by adding -r or --relative
option to menu_popup, it moves the widget in relates to parent using
attach_left/attach_right/attach_top/attach_bottom, instead of the
default location of top left corner. The problem you describe, sub
menu grows out of screen, this can happen even when full screen. It's
the job of scroller, which would scroll the widget into view when
selected. If you insist, I can just add a option to skip -r.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


