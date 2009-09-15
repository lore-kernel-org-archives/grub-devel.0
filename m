Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MnT8k-00065f-1k
	for mharc-grub-devel@gnu.org; Tue, 15 Sep 2009 04:11:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MnT8g-00064X-7Y
	for grub-devel@gnu.org; Tue, 15 Sep 2009 04:11:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MnT8e-000643-M6
	for grub-devel@gnu.org; Tue, 15 Sep 2009 04:11:49 -0400
Received: from [199.232.76.173] (port=33701 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MnT8e-00063u-ID
	for grub-devel@gnu.org; Tue, 15 Sep 2009 04:11:48 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:61321)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MnT8e-0002wI-4C
	for grub-devel@gnu.org; Tue, 15 Sep 2009 04:11:48 -0400
Received: by fg-out-1718.google.com with SMTP id e21so676882fga.12
	for <grub-devel@gnu.org>; Tue, 15 Sep 2009 01:11:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=cumglrW4DxCTrgnTeSym0m2cSqQFk0rB8iLVIGd/TSY=;
	b=pFtv+eNc8kmQ96n4BF5YikO8EaIeTZB3FB6DaKZ71AerxgR0AgNHnC5b4lbbd8SGEA
	9VW8Duzd3eVYfsP4e79H8PB53OeTEBcgDnXctKpv7+fpx28uJCmAO5VWF5WyA2E//3EE
	LpnIwogwajrDVzOE9gvICqzDhpodCUlScrzsY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=TFldDOMCclGtcR9lvaxnik1rA3dk+dapssDlVrUwljKyRJjtVdeZOWl8hURejDx1CF
	DPqDnlvx/8f/RbpBCJcZgYEQBZDdjGHBl6L8bErdCT27vlWfvri7eBQ3QVt0eAEKVFS3
	zwxxbLEIdAz9oZXCfDbpTAVtYmwtswdt9aGpc=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.227.1 with SMTP id z1mr5898623fgg.56.1253002306994; Tue, 15 
	Sep 2009 01:11:46 -0700 (PDT)
In-Reply-To: <ca0f59980909142105ifef54b1tb0e2c0e549806ba6@mail.gmail.com>
References: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>
	<a5d587fb0909100026r4d7d3071l7ab276ec61448788@mail.gmail.com>
	<ca0f59980909100141u2cedcf09m5e12b53d0c6932be@mail.gmail.com>
	<a5d587fb0909100449t56f12188mabe9f911ca08da8a@mail.gmail.com>
	<a5d587fb0909130426j5e8b9d1bh64112f9a307fdde1@mail.gmail.com>
	<ca0f59980909132116h54f50a68m8260debbddf19f5f@mail.gmail.com>
	<a5d587fb0909140256q504138dby72ce4ba4e4621dda@mail.gmail.com>
	<ca0f59980909140703m6381a4d5md4c021b8196189c@mail.gmail.com>
	<a5d587fb0909141114w347a9c66s7f4bca795755ff79@mail.gmail.com>
	<ca0f59980909142105ifef54b1tb0e2c0e549806ba6@mail.gmail.com>
Date: Tue, 15 Sep 2009 10:11:46 +0200
X-Google-Sender-Auth: 020ef0b68407ffc9
Message-ID: <a5d587fb0909150111k77184e49i241f6cb2dd5758a8@mail.gmail.com>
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
X-List-Received-Date: Tue, 15 Sep 2009 08:11:52 -0000

2009/9/15 Bean <bean123ch@gmail.com>:
> On Tue, Sep 15, 2009 at 2:14 AM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> 2009/9/14 Bean <bean123ch@gmail.com>:
>>> On Mon, Sep 14, 2009 at 5:56 PM, Michal Suchanek <hramrach@centrum.cz> =
wrote:
>>>> 2009/9/14 Bean <bean123ch@gmail.com>:
>>
>>>>>
>>>>> About edit boxes, I'd prefer to use a command like popup to open a ne=
w
>>>>> window, perhaps something like:
>>>>>
>>>>> popup "+ term { class=3Dgfxterm }"
>>>>>
>>>>> Then we can bind it to specific keys using onkey event:
>>>>>
>>>>> +onkey
>>>>> {
>>>>> =C3=A1key =3D "e"
>>>>> =C3=A1command =3D "popup \"+ edit { class=3Dedit_box text=3D\\\"$CURI=
TEM\\\" }\""
>>>>> }
>>>>
>>>> I thought that the editbox should be able to actually edit something
>>>> but currently it is not so, it loads a list of commands from the item
>>>> and either the list is executed (possibly after modifications) or it
>>>> is thrown away so this would probably work.
>>>>
>>>> But it is still somewhat problematic because this does not tie the
>>>> edit the the particular label which is going to be edited.
>>>>
>>>> If the label was special in some way (ie linux kernel versus other
>>>> kernel) and it was somehow reflected in its properties (which is easy
>>>> because linux kernels are done with 10_linux in grub.d while others
>>>> are done elsewhere) or it was the single user variant this information
>>>> is lost now. What I have in mind here is that people might want the
>>>> edit dialog for a red menu item to have red border or something like
>>>> that.
>>>>
>>>> This also makes password protection somewhat hard to hook in. If
>>>> editing the item is password protected and this key is bound globally
>>>> then this seems to bypass the password unless special measures are
>>>> taken.
>>>>
>>>> Also there is not only "edit action" but also "execute action" key
>>>> binding that applies to labels with an action. This should be also
>>>> globally(?) customizable,but possibly password protected.
>>>>
>>>> It's not like the "onkey" handler cannot check the password protection
>>>> properties but it's more natural (and probably easier to understand in
>>>> the code) if this is handled in the component itself.
>>>>
>>>
>>> Hi,
>>>
>>> Right, the previous example doesn't cover the data binding between
>>> edit box and popup window, perhaps we can write something like this:
>>> (text is the attribute name).
>>>
>>> popup " + edit { src=3Dtext }"
>>>
>>> We could have multiple edit box, for example, one to edit label,
>>> another to edit content.
>>>
>>> As for password protection, we could just use a attribute, for example:
>>>
>>> + onkey
>>> {
>>> =C3=A1key =3D "F1"
>>> =C3=A1password =3D "true"
>>> =C3=A1command =3D "..."
>>> }
>>>
>>> We could also put the password attribute in css. With this, we can
>>> fine tune which command needs protection.
>>>
>>>>>
>>>>> + onkey
>>>>> {
>>>>> =C3=A1key =3D "c"
>>>>> =C3=A1command =3D "popup \"+ term { class=3Dterm_box }\""
>>>>> }
>>>>
>>>> This is fine, it opens a terminal which is just a new toplevel window.
>>>> I would prefer the keyword was "show" instead of "popup" because it
>>>> should hide the current window and show the one specified instead.
>>>> Popup typically refers to a small additional window in windowing
>>>> systems (and we don't really need a windowing system, only
>>>> single-window system should be fine).
>>>>
>>>> The other thing with onkey is that if you want to make the key known
>>>> you have to replicate the information somewhere in a label.
>>>> It might be better to have an element that reacts to a hotkey and also
>>>> displays it.
>>>>
>>>> ie
>>>>
>>>> + label {
>>>> =C3=A1text =3D Help
>>>> =C3=A1hotkey =3D F1,h
>>>> =C3=A1action {
>>>> =C3=A1show {
>>>>
>>>> <message box with text generated in grub.d scripts>
>>>> }}}
>>>>
>>>> or if this is easier
>>>>
>>>> + hotkey {
>>>> =C3=A1key =3D F1,h
>>>> =C3=A1+ label {
>>>> =C3=A1text =3D Help
>>>> ....
>>>>
>>>> # problematic keys
>>>> key =3D space,comma
>>>
>>> Each label can have associated hotkey, but onkey is different, it's
>>> the event dispatcher, for example:
>>>
>>> + menu
>>> {
>>> =C3=A1+ onkey
>>> =C3=A1{
>>> =C3=A1 =C3=A1key =3D "c"
>>> =C3=A1 =C3=A1password =3D "true"
>>> =C3=A1 =C3=A1command =3D ""
>>> =C3=A1}
>>
>> This is a severe regression from grub legacy which allows protecting
>> each item with a specific password or have some items protected but
>> not others. It also does not allow implementing the more advanced
>> password protection that has each item accessible and editable by
>> specific set of users (who then have their passwords).
>
> Hi,
>
> If we set password=3Dtrue in onkey, password is checked every time we
> pressed 'c'. If we only wants to protect some item, just remove
> password attribute from onkey and set it in the specific label, just
> like the "1. Boot Windows" item. This is quite flexible, we can
> protect onkey event and/or individual item. The password attribute is
> just an example, a more advanced scheme may use attributes like
> allow_users for fine tune control.

That sounds fine. However, if the key just activates a label we don't
need this handling twice. And we probably would want all the keys that
can be used described somewhere.

>
>>
>>> =C3=A1+ onkey
>>> =C3=A1{
>>> =C3=A1 =C3=A1key =3D "e"
>>> =C3=A1 =C3=A1password =3D "true"
>>> =C3=A1 =C3=A1command =3D ""
>>> =C3=A1}
>>> =C3=A1+ label
>>> =C3=A1{
>>> =C3=A1 =C3=A1text =3D "help"
>>> =C3=A1 =C3=A1hotkey =3D "F1"
>>> =C3=A1}
>>> =C3=A1+ label
>>> =C3=A1{
>>> =C3=A1 =C3=A1text =3D "1. Boot Windows"
>>> =C3=A1 =C3=A1password =3D "true"
>>> =C3=A1 =C3=A1hotkey =3D "1"
>>> =C3=A1}
>>> }
>>>
>>> Pressing F1 or 1 select the item, while pressing c or e laugh specific
>>> command, regardless of which item is currently selected.
>>
>> The hotkey should directly activate the item, no need for the middle
>> step. Normally if you press F1 to get help you do not press Enter
>> after pressing F1 to actually get help.
>
> Yep, of course.
>
>>
>> Menu accelerators that move to a specific item in the menu are
>> somewhat useful in menus with various items but the typical grub boot
>> menu will have a list of kernels which are almost the same so there is
>> no logical choice of accelerator.
>>
>> You could perhaps get "L" accelerator for Linux and "W" for windows
>> but then windows typically do not have multiple kernels so you could
>> just install a "W" hotkey which boots windows directly and have the
>> first Linux kernel as the default.
>>
>> If you have Gentoo and Debian Linux and you boot both of them often
>> then this might be handy. On the other hand, you can also use submenus
>> or two menus side by side, one for each distribution.
>
> This can be implemented using onkey event handler, perhaps something like=
 this:
>
> + onkey
> {
> =C2=A0key =3D "W"
> =C2=A0command =3D "boot_class windows"
> }
>
> command boot_class search items with specific class and boot them.
>

I guess this is quite dodgy. We have no specific boot component, only
components that execute commands. This makes it quite non-obvious what
boot_class is. And again, it would be nicer if this was related to the
actual label which is activated so that the key can be displayed next
to the label.

Thanks

Michal


