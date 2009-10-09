Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwEgC-0004TT-4j
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 08:34:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwEgA-0004Rx-GO
	for grub-devel@gnu.org; Fri, 09 Oct 2009 08:34:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwEg5-0004MI-OE
	for grub-devel@gnu.org; Fri, 09 Oct 2009 08:34:38 -0400
Received: from [199.232.76.173] (port=57198 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwEg5-0004Lw-GM
	for grub-devel@gnu.org; Fri, 09 Oct 2009 08:34:33 -0400
Received: from mail-pz0-f181.google.com ([209.85.222.181]:34450)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MwEg4-0006gz-Vx
	for grub-devel@gnu.org; Fri, 09 Oct 2009 08:34:33 -0400
Received: by pzk11 with SMTP id 11so5092522pzk.14
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 05:34:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ebc8rVQ/WNPYNi0QasnpyIfA8Fdil97l0HlXZMALgi8=;
	b=nC861Xy8j40B/ZMmoQ5tkaW72Fi4iLdAo1hfUhGbSMVIY4bhpRf/EyjFrBVxWPTQxF
	+6PxxZGN+aJ6n09MRAo6VKkmxbwcpQUOHOGF2bpgoNKo1An3Ful/ibDnLz+qkhkLlfug
	VhsC/fQBK3R14VTp/d+hzEI91dV1f324YcDMA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=RZhixHHsRbgp2fUUnCgoCcM/hE9igyRsbaFYNV/hfibhgFYlobUTbbrj+O2LF97oVm
	P2/Bpx8r2VZlZrWyNc0iRTgyKVPoW4EvNWZwGzQuYxAqmU/n3MFhaYnP/Nqvkdxp1EAG
	7pAcZ5WUhBq96KP2sF5oOOsiEWEEhy/JeWcS8=
MIME-Version: 1.0
Received: by 10.141.43.9 with SMTP id v9mr248887rvj.75.1255091671811; Fri, 09 
	Oct 2009 05:34:31 -0700 (PDT)
In-Reply-To: <a5d587fb0910090448r287fe0ffte19b0e449ee4b00a@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910070357w3fe3814ek2713d153e26d996d@mail.gmail.com>
	<a5d587fb0910070605n2257a457xb5babfafde8c6a6c@mail.gmail.com>
	<a5d587fb0910071413j36500d19h2e222f25d7edd92c@mail.gmail.com>
	<ca0f59980910072120x58315276x92e2598ec75dc7a3@mail.gmail.com>
	<a5d587fb0910080418o7cc0ed9yac8aa4dd5bb582e9@mail.gmail.com>
	<ca0f59980910080607x4c108506sa72cd34e97d998c6@mail.gmail.com>
	<a5d587fb0910081446q12a3b457qd08ad1aee9512aa@mail.gmail.com>
	<ca0f59980910082034o16eed268gae9e82ed31c1a976@mail.gmail.com>
	<a5d587fb0910090448r287fe0ffte19b0e449ee4b00a@mail.gmail.com>
Date: Fri, 9 Oct 2009 20:34:31 +0800
Message-ID: <ca0f59980910090534r4bd40e18x18d68a52983ed3ce@mail.gmail.com>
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
X-List-Received-Date: Fri, 09 Oct 2009 12:34:38 -0000

On Fri, Oct 9, 2009 at 7:48 PM, Michal Suchanek <hramrach@centrum.cz> wrote=
:
> 2009/10/9 Bean <bean123ch@gmail.com>:
>> On Fri, Oct 9, 2009 at 5:46 AM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>>> 2009/10/8 Bean <bean123ch@gmail.com>:
>>>> On Thu, Oct 8, 2009 at 7:18 PM, Michal Suchanek <hramrach@centrum.cz> =
wrote:
>>>>>> 2, You should use far position as you want to extend the widget at t=
he
>>>>>> far side (top).
>>>>>
>>>>> This dependency is a problem. The rules for creating a working layout
>>>>> are then complicated and hard to understand.
>>>>>
>>>>> Also I have no idea why I should set position on the screen, it is
>>>>> never positioned.
>>>>
>>>> Hi,
>>>>
>>>> For example, if parent width=3D10, two children, width=3D4, then the
>>>> extend property decide how to assign the extra 2 space:
>>>>
>>>> extend=3Dfirst, space is added to first widget, which is 6,4
>>>> extend=3Dall, space is distributed to alls widget, which is 5,5
>>>> extend=3Dlast, space is added to last widget, which is 4,6
>>>
>>> This should not be necessary. The default is to wrap the children with
>>> any spacing the children specify. =A0This should work nicely for layout=
s
>>> similar to the current gfxterm.
>>>
>>> If the panel is larger (because it is itself extended or fixed-width)
>>> then children are packed at the start (which is determined by
>>> direction). This should work nicely for buttons in a dialog box, for
>>> example. If a dialog has two buttons they should be placed together,
>>> placing one on each end can easily lead to situation when the user
>>> notices only one of the buttons.
>>>
>>> If you want to explicitly control which children get the available
>>> space then finer granularity is again achieved by setting properties
>>> on the chidren. Any child that has the expand property will take a
>>> share of the surplus space. If you want children to take space without
>>> growing add another property which specifies that the space should be
>>> taken without expanding the element.
>>
>> Hi,
>>
>> What if more than one children has the extend property, for example,
>> how do we handle config like this:
>>
>> panel {
>> =A0panel { halign=3D"extend" }
>> =A0panel { }
>> =A0panel { halign=3D"extend"}
>> =A0panel { }
>> }
>>
>>
>
> Then both get a share of the available space, obviously. It's similar
> to your extend=3Dall but each child can opt to get a share of the extra
> space individually.

Hi,

Ok, fine with me.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


