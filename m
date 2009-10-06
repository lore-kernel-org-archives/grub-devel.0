Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mv3Fd-0007gR-Ci
	for mharc-grub-devel@gnu.org; Tue, 06 Oct 2009 02:10:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mv3Fb-0007fh-PM
	for grub-devel@gnu.org; Tue, 06 Oct 2009 02:10:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mv3FX-0007cL-S8
	for grub-devel@gnu.org; Tue, 06 Oct 2009 02:10:19 -0400
Received: from [199.232.76.173] (port=36040 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mv3FX-0007cF-Mp
	for grub-devel@gnu.org; Tue, 06 Oct 2009 02:10:15 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:64561)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mv3FX-00011p-79
	for grub-devel@gnu.org; Tue, 06 Oct 2009 02:10:15 -0400
Received: by pxi40 with SMTP id 40so3923215pxi.24
	for <grub-devel@gnu.org>; Mon, 05 Oct 2009 23:10:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ceO5zamIGSHBdsas8ldN/DMaaPhn+gV91QWDhGEBTKE=;
	b=OZRGUFzudZjCl1lr3n3XAp+DNSWwWVd/O+LYBkF4FaOXtGOnjNtksqsXwe33np6xTA
	xC1QxAK4J0heBRiRZJ+kHNFSUhhoQXXj8T8md2dwJtRAChcJWQHv13xU0g7Eknl2pv1G
	JZNsD3KxaQZuuYigsXkiM3meWSceboMUd9cKM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qf+f4RIayjs6ewnnhLL6FlQQLOyqe7G+CvMVdzDPe+3CaRMuErPaRFwy51qbbQ+wqZ
	19crIDhCzvLO8BifZQto8fBUQOLahMiX0AByE6j5fGJRDGD38mL6RbqMaN8LeEMa2i5n
	ktlO4fA3Un8MuOJ4JN0tat1cLrqXwNsyP326k=
MIME-Version: 1.0
Received: by 10.140.177.16 with SMTP id z16mr115794rve.128.1254809414163; Mon, 
	05 Oct 2009 23:10:14 -0700 (PDT)
In-Reply-To: <a5d587fb0910050640p2d925492vc584b5919e20a232@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<2e59e6970910040906o4cd536bancb2655c7301d69ec@mail.gmail.com>
	<ca0f59980910040916x6b7dff4ewb0d7d46a0975a36a@mail.gmail.com>
	<ca0f59980910041305r5a5a7a37r34d67bdbcff3b1a@mail.gmail.com>
	<ca0f59980910041316j5fe482aej1e05ef1a154ee4f2@mail.gmail.com>
	<a5d587fb0910041520p5de4c426k7261e9b91066702d@mail.gmail.com>
	<ca0f59980910042145p4c491601v6dfc5d4ec182732c@mail.gmail.com>
	<a5d587fb0910050207k7a2b0529l7ca61b3923179c78@mail.gmail.com>
	<ca0f59980910050335i1b74a8dcn551073708acb675d@mail.gmail.com>
	<a5d587fb0910050640p2d925492vc584b5919e20a232@mail.gmail.com>
Date: Tue, 6 Oct 2009 14:10:14 +0800
Message-ID: <ca0f59980910052310o5906558dha8252dacc030ebd8@mail.gmail.com>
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
X-List-Received-Date: Tue, 06 Oct 2009 06:10:20 -0000

On Mon, Oct 5, 2009 at 9:40 PM, Michal Suchanek <hramrach@centrum.cz> wrote=
:
> 2009/10/5 Bean <bean123ch@gmail.com>:
>> On Mon, Oct 5, 2009 at 5:07 PM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>>> 2009/10/5 Bean <bean123ch@gmail.com>:
>>>> On Mon, Oct 5, 2009 at 6:20 AM, Michal Suchanek <hramrach@centrum.cz> =
wrote:
>>>>> Hello
>>>>>
>>>>> I tried to get some borders into the previous demo but I got overlapp=
ing panels.
>>>>>
>>>>> This should not happen because it is not supported. That's what the
>>>>> layout manager is for.
>>>>
>>>> Hi,
>>>>
>>>> I think you misunderstand the meaning of margin_* properties. It means
>>>> that the widget is always at a constant distance from parent widget.
>>>> Once it's set, their position is fixed, it's not subject to the layout
>>>> manger. This is used to create sticky panels like docks. For example:
>>>>
>>>> panel
>>>> {
>>>> =A0panel { id=3D"aa" margin_bottom=3D0 }
>>>> =A0panel { id=3D"bb" }
>>>> =A0panel { id=3D"cc" }
>>>> =A0panel { id=3D"dd"}
>>>> }
>>>>
>>>> aa's location is fixed, bb, cc and dd's location is calculated by the
>>>> panel, they can overlap with aa.
>>>>
>>>> The sticky panel also doesn't move when view port is scrolled to
>>>> display active item.
>>>
>>> No, dock is easily created like
>>>
>>> panel
>>> {
>>> =A0panel { id=3D"aa" margin_bottom=3D0 }
>>> =A0panel {
>>> =A0panel { id=3D"bb" }
>>> =A0panel { id=3D"cc" }
>>> =A0panel { id=3D"dd"}
>>> =A0}
>>> }
>>>
>>> A panel should never be removed from layout management, it then
>>> becomes pointless.
>>
>> Hi,
>>
>> Sometimes it's useful to have absolute address, for example to adjust
>> the window according to the background image, it's quite tricky to do
>> this with dynamic positioning. If you want everything to be controlled
>
> How is it hard to measure the place where you want to place the
> element on the background bitmap and use that place as the margin (or
> outer space as you call it) and then align the element to the border
> from which you measured (as in valign =3D bottom)?
>
> You measure and enter the exact same value as you do with fixed
> positioning but the layout manages makes sure that another element
> does not cover your precisely positioned element.
>
>> by the layout manger, just don't use the property and wrap panels
>> around widgets.
>
> That does not work because I want to insert spacing which the layout
> manager does not do automatically.
>
>>
>> From your previous description, I think your meaning of margin is some
>> kind of space left around the border of panel, I think that could be
>> useful as well, but perhaps with a different name, I'm considering the
>> following properties:
>>
>> inner_left, inner_right, inner_top, inner_bottom: space reserved
>> inside the border
>> outer_left, outer_right, outer_top, outer_bottom: space reserved
>> outside the border
>>
>> Perhaps the naming of margin_* property is a little misleading,
>> perhaps I can rename them distance_* to remind it they're used as
>> fixed distance to borders of parent.
>
> Yes. margin is normally used for spacing, not absolute positioning.
> However, spacing and alignment can be used together to force an
> absolute position without the need for yet another property.

Hi,

I think you've overlooked a detail about grub's menu layout. The
smallest elements, text and image, both have fixed size, The largest
element, the screen, also have fixed size, therefore, we need to
adjust the middle layers to fit both ends, it's not as simple as it
seems.

There are two method to calculate the size of window. It can be
calculate using children widget, with auto layout, or parent widget,
with x,y,width,height coordinate, as the smallest and largest element
are fixed, we need to switch from children determined size to parent
determined size at some point during the walk of ui tree.

For operation system, the switch is at the window boundary. Consider
web browser. Inside the browser, elements are placed with layout
manager, no coordinate is needed, but the browser itself is placed on
the screen using x,y,width,height coordinate by the OS. For some OS
like chrome, it seems to incorporate the concept of using the whole
screen as browser. The menu system support both method, it's just a
matter of how you define the border, that's, when to switch from
x,y,width,height positioning to layout manager positioning.

Therefore, it needs to have two set of margin properties:

inner_*, outer_* : calculate from children to parent
attach_* : calculate from parent to children

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


