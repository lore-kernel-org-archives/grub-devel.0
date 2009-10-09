Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwMH5-0003Rj-IG
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 16:41:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwMH1-0003OV-65
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:41:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwMGx-0003M3-Ty
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:41:08 -0400
Received: from [199.232.76.173] (port=45879 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwMGx-0003Lm-IY
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:41:07 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:52450)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MwMGw-0002pX-TG
	for grub-devel@gnu.org; Fri, 09 Oct 2009 16:41:07 -0400
Received: by fg-out-1718.google.com with SMTP id 22so2320220fge.12
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 13:41:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=dlak8pKQkfWp2ycJ9OkzpmUeOnUDFSJHEG0f6JzjEwI=;
	b=sqff1dd20ZfehBwYG7Ta57pfwjg3QKHFIhXc28E/3zhYuUgTl4Y+leFdvbaoMZEj0j
	7pbsT4o8pSmaf98J9CpHO0K3P1xenRlwaui5YiC+3zOZQ7el9XeVc1JLlAoZaeQn+nuN
	NAmbyGkvDGwXxzlpoHXZ6ywe/MloFqws20AhU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=APx8tc4OA09/+yXIzPwbRx1BQX5YBtVyaEH4jktLUvr/DdTV8o52izQq5fg1ceG0RP
	ksyhaMK1f8l9tT5OJgZtKKxQx0L14JYjvRiV+p52WcrNL7we/ESGYEYt0HaFoeBvPZJa
	SSljPoZ5vHzyAqmes/OWnhy8bVJgb/dN0Op1E=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.164.6 with SMTP id m6mr2835972fge.42.1255120865771; Fri, 09 
	Oct 2009 13:41:05 -0700 (PDT)
In-Reply-To: <ca0f59980910091132q5df64f9clcbd3f8aa3d709d34@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910090548o16dd337cjf6b50212fa1e36e@mail.gmail.com>
	<a5d587fb0910090720p51839490j69145593a02e55d2@mail.gmail.com>
	<ca0f59980910090754n5dee715cxc6fa90c483ce49bb@mail.gmail.com>
	<a5d587fb0910090857n3c3fe936jb83d2b4549896c3b@mail.gmail.com>
	<ca0f59980910090917l5ad9ddeey23184d4f1f2ecb12@mail.gmail.com>
	<a5d587fb0910090929h31e816fj35766f5b1917b5c6@mail.gmail.com>
	<ca0f59980910090948y7a3a179cjfc165ec49d19b767@mail.gmail.com>
	<a5d587fb0910091027k3744e2e7wd6944b9c10197614@mail.gmail.com>
	<ca0f59980910091132q5df64f9clcbd3f8aa3d709d34@mail.gmail.com>
Date: Fri, 9 Oct 2009 22:41:05 +0200
X-Google-Sender-Auth: d1a22df8d5423e92
Message-ID: <a5d587fb0910091341v1b1f96ddwa4b6262972a16e8e@mail.gmail.com>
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
X-List-Received-Date: Fri, 09 Oct 2009 20:41:14 -0000

2009/10/9 Bean <bean123ch@gmail.com>:
> On Sat, Oct 10, 2009 at 1:27 AM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> 2009/10/9 Bean <bean123ch@gmail.com>:
>>> On Sat, Oct 10, 2009 at 12:29 AM, Michal Suchanek <hramrach@centrum.cz>=
 wrote:
>>>> 2009/10/9 Bean <bean123ch@gmail.com>:
>>>>> On Fri, Oct 9, 2009 at 11:57 PM, Michal Suchanek <hramrach@centrum.cz=
> wrote:
>>>>>> I am suggesting an interface that allows style commands like
>>>>>>
>>>>>> style {
>>>>>>
>>>>>> (class=3D=3Dbutton).(text=3D=3DOK) { <style> }
>>>>>>
>>>>>> (class=3D=3Ddialog).<nothing here>.(class=3Dbutton) { <style> }
>>>>>>
>>>>>> (class=3D=3Dbuttonbar) { direction =3D right_to_left }
>>>>>>
>>>>>> (class=3D=3Dbutton) {
>>>>>> =C3=A1border_top =3D button_top
>>>>>> =C3=A1border_left =3D button_left
>>>>>> =C3=A1...
>>>>>> }
>>>>>>
>>>>>> }
>>>>>>
>>>>>> for
>>>>>>
>>>>>> panel { class =3D dialog ; direction =3D top_to_bottom
>>>>>> =C3=A1panel {
>>>>>> =C3=A1 scroll =3D auto
>>>>>> =C3=A1 =C3=A1text { Blah blah blah... }
>>>>>> =C3=A1}
>>>>>> =C3=A1panel { class =3D buttonbar ;
>>>>>> =C3=A1panel { class =3D button ; img { check.png } ;text { OK } ; co=
mmand =3D
>>>>>> <something> }
>>>>>> =C3=A1panel { class =3D button ; img { cross.png } ;text { Cancel } =
;
>>>>>> command =3D <something>}
>>>>>> =C3=A1}
>>>>>> }
>>>>>>
>>>>>> The exact syntax and semantic of the selectors it to be defined.
>>>>>>
>>>>>> They may be imperative commands that are applied immediately to all
>>>>>> widgets currently in existence or they may be stored in a style
>>>>>> database that widgets consult each time they are drawn or some
>>>>>> combination of the above (for example the style commands affect a
>>>>>> style database in order of appearance but do not affect widgets
>>>>>> directly).
>>>>>>
>>>>>> I guess the styles that appear in the main config (grub.cfg or loade=
d
>>>>>> by loadcfg) should be added together so that scripts that generate
>>>>>> different parts of the file can add style bits for their widgets.
>>>>>>
>>>>>> loadstyle command should reset all widget style properties to defaul=
t
>>>>>> (either widget default or the state after loading config) and then
>>>>>> interpret the content of the file as if it was enclosed in style {}.
>>>>>>
>>>>>> When loadstyle is repeated the widgets should be reset again so that
>>>>>> previous style cannot affect the newly loaded style.
>>>>>
>>>>> Hi,
>>>>>
>>>>> Perhaps it can be written like this:
>>>>>
>>>>> class {
>>>>
>>>> perhaps this should be
>>>>
>>>> style {
>>>>
>>>>> =C3=A1button.text_OK { <style>}
>>>>
>>>> text_OK is quite ugly for a selector that specifies that the property
>>>> text should be equal OK.
>>>>
>>>> What if the text contains a space or underscore or the property
>>>> contains underscore?
>>>>
>>>>> =C3=A1dialog.*button { <style> }
>>>>
>>>> perhaps this should be
>>>>
>>>> dialog.*.button
>>>>
>>>> meaning there is one element in between or
>>>>
>>>> dialog.**.button
>>>>
>>>> meaning there can be zero or more elements in between {which is sorely
>>>> missing from CSS}
>>>
>>> Hi,
>>>
>>> Do we need to distinguish the situation that exactly one element is in
>>> between ?
>>>
>>>>
>>>>> =C3=A1buttonbar { direction =3D right_to_left }
>>>>> =C3=A1button { =C3=A1border_top =3D button_top =C3=A1border_left =3D =
button_left }
>>>>> }
>>>>>
>>>>> panel { class =3D dialog ; direction =3D top_to_bottom
>>>>> =C3=A1panel {
>>>>> =C3=A1 scroll =3D auto
>>>>> =C3=A1 =C3=A1text { Blah blah blah... }
>>>>> =C3=A1}
>>>>> =C3=A1panel { class =3D buttonbar ;
>>>>> =C3=A1panel { class =3D button ; img { check.png } ;text { class=3Dte=
xt_OK } ;
>>>>> command =3D<something> }
>>>>> =C3=A1panel { class =3D button ; img { cross.png } ;text { class=3Dte=
xt_Cancel
>>>>> } ; command =3D <something>}
>>>>> =C3=A1}
>>>>> =C3=A1}
>>>>>
>>>>
>>>> This resolves the syntax issue somewhat but there is still problem
>>>> with the order in which the rules are applied.
>>>
>>> We can first try parent*class format, from near to far, then class
>>> itself. If class is not set, use the widget name, for example, in the
>>> following config:
>>>
>>> panel
>>> {
>>> =C3=A1class =3D aa
>>> =C3=A1panel {
>>> =C3=A1class =3D bb
>>> =C3=A1panel {
>>> =C3=A1 =C3=A1text { class=3Dcc id=3Dtext1 }
>>> =C3=A1}
>>> =C3=A1text { id=3Dtext2}
>>> }
>>>
>>> We scan the following section in order:
>>>
>>> text1:
>>> bb.cc
>>> bb.**.cc:
>>> aa.*.cc
>>> aa.**.cc
>>> cc
>>
>> I would guess it should be
>>
>> * /* everything */
>> text /* =3D **.text */
>> cc /* class specified */
>> aa.**.text
>> aa.**.cc
>> bb.**.text /* nearer start*/
>> bb.**.cc
>> aa.*.text /* less starry */
>> aa.*,cc
>> bb.text
>> bb.cc
>> aa.bb..text /* more elements specified in the path */
>> aa.bb.cc
>>
>> meaning that a property can be set by any of the above but the later
>> styles (lower in the list) can override properties set earlier.
>>
>> This is similar to what X props or CSS would do - the resulting
>> properties do not depend on the order of styling in text but on how
>> "specific" the selector is.
>>
>> This requires a style store separate from the widgets but likely
>> results in somewhat tidier and better predicatble behaviour than
>> setting the properties directly on the widgets. The separate style
>> store also means that you can save the state before loading a style
>> and reset it later quite easily.
>>
>> Overriding styles in this system is problematic, that's why the
>> properties should be reset when a different style is loaded.
>>
>> The properties set directly on the widgets should be probably
>> consulted first, before the * style, and it should be possible to
>> restore them when the style is changed.
>
> Hi,
>
> Currently, the menu system don't store class property in widget, this
> make it easier to change theme, we just reload the class tree and
> reinit the screen. It checks local properties first, if not found,
> check the class tree for default value, so the scan order should be
> reversed, it quits as soon as one match is found.
>
> For starters, we can just implement two level pattern parent*class, as
> each property would need to scan the tree for matches, deep level
> would mean a lot of iteration and could have a impact on performance.

I don't think this is too much of a problem. How deep a typical layout
will be? Ten levels? Do ten pointer dereferences slow down grub? There
are components in the current system that are much slower (ie fonts
and drawing) so we should not really care.

Even if this becomes problem in the future given a reasonable
interface to the style resolver the matching can be optimized later.

It seems that the paths are in fact very simple:

 - there is a list of zero or more classes. A class may be either one
that is explicitly specified on a panel or "" (anonymous panel)
 - at the end there is an element type (panel, edit, text, image, ...)
and an optional class

So the interface to the style resolver should accept this list of
classes in some form and information on the final element and the
resolver should return back the properties it knows about for this
path (return a structure holding these or set them directly on the
final element if passed to it or something).

Thanks

Michal


