Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwGrX-000300-70
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 10:54:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwGrV-0002xh-7m
	for grub-devel@gnu.org; Fri, 09 Oct 2009 10:54:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwGrQ-0002rG-23
	for grub-devel@gnu.org; Fri, 09 Oct 2009 10:54:28 -0400
Received: from [199.232.76.173] (port=35595 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwGrP-0002r7-SU
	for grub-devel@gnu.org; Fri, 09 Oct 2009 10:54:23 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:34350)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MwGrP-0001Lu-98
	for grub-devel@gnu.org; Fri, 09 Oct 2009 10:54:23 -0400
Received: by pxi40 with SMTP id 40so7357834pxi.24
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 07:54:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PE/sbhiyP3kN6o/hKRhJ69IMn/7gIjnkeFyW7wWlWfc=;
	b=RQlzvFn2QGTkJxD9Q8FQSdxX9VjHQFzhiEk4sfXJuy3aST79HeVuy4GZkxpS51Fa8w
	zvdB8s0XMOv3OgwiIgXZduNUwnZjEFQYBHgODx2W4mSaenjjidgzhqvj1c6dwvVGziHO
	qgBfqmtGyA/hMUQ8k/k/b4I9DfkJDxwZ90lQo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=yEt91sJ4q1v2kQ2PwKqcpYBV7QBC9llS0CvRthLM+YV7tKjaAP6FtPgQhyDtP0Lui8
	rrtq0qgGTSucb9l++IPLJjAfOBvyAsvSrgDS3AyG01INz5qYzhmEWcnB56XvmOpuQP7u
	47uMGYRvxTVEvFIh9KoM1BfhmvJRJszEiAag8=
MIME-Version: 1.0
Received: by 10.140.178.2 with SMTP id a2mr250845rvf.274.1255100061531; Fri, 
	09 Oct 2009 07:54:21 -0700 (PDT)
In-Reply-To: <a5d587fb0910090720p51839490j69145593a02e55d2@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910072120x58315276x92e2598ec75dc7a3@mail.gmail.com>
	<ca0f59980910072221r73db3b7dq5a91c08a0e1b7fe0@mail.gmail.com>
	<a5d587fb0910080426x767345cdtdc4d6ec37e0a9ae9@mail.gmail.com>
	<ca0f59980910080626o30578ba8v319344963107dbfb@mail.gmail.com>
	<a5d587fb0910081434s17144c62p258e1aa5cb1b06ee@mail.gmail.com>
	<ca0f59980910082045y5d955d28j7b0088bc23b119a1@mail.gmail.com>
	<a5d587fb0910090452s436070bamae9da3f8afdbcf3b@mail.gmail.com>
	<ca0f59980910090548o16dd337cjf6b50212fa1e36e@mail.gmail.com>
	<a5d587fb0910090720p51839490j69145593a02e55d2@mail.gmail.com>
Date: Fri, 9 Oct 2009 22:54:21 +0800
Message-ID: <ca0f59980910090754n5dee715cxc6fa90c483ce49bb@mail.gmail.com>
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
X-List-Received-Date: Fri, 09 Oct 2009 14:54:29 -0000

On Fri, Oct 9, 2009 at 10:20 PM, Michal Suchanek <hramrach@centrum.cz> wrot=
e:
> 2009/10/9 Bean <bean123ch@gmail.com>:
>> On Fri, Oct 9, 2009 at 7:52 PM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>>> Yes, that's nice to name the dialog so that it can be styled more easil=
y.
>>>
>>> However, the text has no style assigned. Still the user should be able
>>> to do something like
>>>
>>> popup text { font-face: sans }
>>>
>>> or
>>>
>>> =A0.dialog.mesasge text { font-face: sans }
>>>
>>> to override the font used in the dialog although the text element is
>>> not explicitly linked to any style.
>>
>> Hi,
>>
>> Oh, perhaps the name style is not very appropriate here, class may be
>> a better one. As for the sub element, it can be handle it like this:
>>
>> panel { class=3Ddialog.message text { text=3D"Hello" }}
>>
>> class
>> {
>> =A0dialog.message
>> =A0{
>> =A0 =A0background =3D "/back.png"
>> =A0 =A0color=3D"blue"
>> =A0}
>> }
>>
>> All widgets under the panel would looks in the dialog.message section
>> for default property, this is similar to Xterm*color in Xresource.
>> This method also make it easier to define a menu item:
>>
>> panel { class=3Dmenu.debian image {} text {}}
>>
>> class
>> {
>> =A0menu.debian
>> =A0{
>> =A0 =A0image =3D "/debian.png"
>> =A0 =A0text =3D "Boot debian"
>> =A0}
>> }
>>
>
> I don't understand what is what in this example. Which part is the style =
here?
>
> In my mind there are two separate parts of the menu.
>
> 1) the content - text and icons separated into logical groups
>
> 2) style which specifies how these logical groups are rendered
>
> By now we have enough styling properties that adding a style to bare
> widget tree should not require meaningless elements. The unit of user
> visible focus focus is a panel and the unit of content is an edit,
> text or bitmap.
>
> It is natural then that a panel is used to group several content
> elements (text and edit or bitmap) that represent aspects of a single
> action into a single panel and group related panels (such as the boot
> menu items in current gfxterm) into a larger panel.
>
>
> The widget properties that relate to content (text, the image for
> bitmap element, command/action, key shortcut) should not be affected
> by style. Even if it is possible right now we should forbid it for
> consistency and security reasons. Localization should be applied while
> generating the layout, possibly by generating the layout in multiple
> languages and allowing to switch between languages.
>
> A style should be generally applicable to any layout (mostly) without
> any help from the layout author. You can add user styles to your
> browser to fix style problems on existing sites, for example. I think
> in grub we do not need this level of control, it's fine if loading a
> new style completely replaces (rather than amends) the previous style.
>
> Still applying a style should not rely on every element having a class
> wherever the style is to change.
>
> For example, it is not possible to identify a toplevel panel of a
> dialog without setting a class on it. On the other hand, setting a
> class on the toplevel window should suffice for styling each and every
> element of the dialog separately without any further support from the
> dialog author. Sure, marking some elements with the intended use (ie
> marking all buttons in the default layouts with the same class) would
> make the styling easier but it should not be a requirement.
> Inheritance (=3D cascading) might be a nice thing but it is not required
> when you can selectively apply style to anonymous elements.
>
> Powerful selectors make it possible to amend omissions in the layout
> you style so that you can download a style, apply it, and it just
> works on the default layout in your distribution even if it styles the
> layout differently than originally intended. =A0Relying on support in
> the layout is error prone and limits style flexibility.

Hi,

I'm not sure what interface you're suggesting. Currently, class
property is optional, if it's not set, it would use the class name to
scan for default property, like:

panel {}
panel { class=3Dmenu }

class
{
  panel {}
  menu {}
}

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


