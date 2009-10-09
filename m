Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mw6QK-0006gt-K3
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2009 23:45:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mw6QJ-0006gg-Ct
	for grub-devel@gnu.org; Thu, 08 Oct 2009 23:45:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mw6QE-0006fV-Lk
	for grub-devel@gnu.org; Thu, 08 Oct 2009 23:45:43 -0400
Received: from [199.232.76.173] (port=51340 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mw6QE-0006fQ-Hb
	for grub-devel@gnu.org; Thu, 08 Oct 2009 23:45:38 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192]:39097)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mw6QD-0001s9-F5
	for grub-devel@gnu.org; Thu, 08 Oct 2009 23:45:37 -0400
Received: by pzk30 with SMTP id 30so2624384pzk.24
	for <grub-devel@gnu.org>; Thu, 08 Oct 2009 20:45:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=62o7i3OCEYep1SH/XZlpkS3hlcn4BjZmKFsz+fr34dk=;
	b=Iy7h5NcjQ7H/0XPdc2vHgaWomRY54nLMZgXLleM+m45iGkxQpXrSFz0PA2NjamxQD4
	O73tFfshMLcPc1KHmlnBBrQOPvVEHa02ZeqtK2CabTKOX6yVz0KCFr71hFDSunLTJJGx
	IJ+6lQay0PZNnYfisCT7YKXX+49HGQF1BCeak=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=aKB65EnOKapD+/o/OKh/2jvgIFq4/O9d8v4RdHqjE1VglWcRnN2axulwh/BgqB9GD9
	ba8juIEwOgBy4LeAvkheZeAaCmB0rompAnXkiLv9H2/Up/HU4uH+iaC4RuyLzayQV1ll
	4UIwW8Q4ZfCDz9HvibD88EZIKWe3PBWOZp7Kc=
MIME-Version: 1.0
Received: by 10.140.165.8 with SMTP id n8mr209946rve.289.1255059932811; Thu, 
	08 Oct 2009 20:45:32 -0700 (PDT)
In-Reply-To: <a5d587fb0910081434s17144c62p258e1aa5cb1b06ee@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910070154o4f91a7efl23b036bb53e561e2@mail.gmail.com>
	<ca0f59980910070357w3fe3814ek2713d153e26d996d@mail.gmail.com>
	<a5d587fb0910070605n2257a457xb5babfafde8c6a6c@mail.gmail.com>
	<a5d587fb0910071413j36500d19h2e222f25d7edd92c@mail.gmail.com>
	<ca0f59980910072120x58315276x92e2598ec75dc7a3@mail.gmail.com>
	<ca0f59980910072221r73db3b7dq5a91c08a0e1b7fe0@mail.gmail.com>
	<a5d587fb0910080426x767345cdtdc4d6ec37e0a9ae9@mail.gmail.com>
	<ca0f59980910080626o30578ba8v319344963107dbfb@mail.gmail.com>
	<a5d587fb0910081434s17144c62p258e1aa5cb1b06ee@mail.gmail.com>
Date: Fri, 9 Oct 2009 11:45:32 +0800
Message-ID: <ca0f59980910082045y5d955d28j7b0088bc23b119a1@mail.gmail.com>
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
X-List-Received-Date: Fri, 09 Oct 2009 03:45:43 -0000

On Fri, Oct 9, 2009 at 5:34 AM, Michal Suchanek <hramrach@centrum.cz> wrote=
:
> 2009/10/8 Bean <bean123ch@gmail.com>:
>> On Thu, Oct 8, 2009 at 7:26 PM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>>> I am not sure this is the right approach.
>>>
>>> Style writers should be free to style any widget without special
>>> support in the widget.
>>
>> Hi,
>>
>> The style property is parsed by the menu system, no special handling
>> for individual widgets.
>>
>>>
>>> If there is special styling property it should not refer to a
>>> particular visual representation. They should specify the purpose of
>>> the widget and the style should decide how widgets of that type are
>>> visually realized.
>>
>> In order to support this, I can just add recursive handling to the
>> style section, something like this:
>>
>> screen { panel { style=3Ddialog }}
>>
>> style
>> {
>> =A0frame {
>> =A0}
>> =A0padding {
>> =A0}
>> =A0dialog {
>> =A0 =A0style=3Dframe,padding
>> =A0}
>> }
>>
>
> This is backwards. At first you want some separation of model and view
> and now you want to apply style only to elements that are explicitly
> styled.
>
> Every element should have its default style which can be further
> modified by changing its properties through styling.
>
> There should be no need for the element to have any additional
> property for it to be affected by styles.
> There should be a way to assign additional identification to elements
> so that they can be affected by more specific style.
>
> In X *foreground: yellow and *background: MidnightBlue changes the
> color on each and every element for which there is no more specific
> color declaration. Similarly in CSS * { color: black ; background:
> white ;} changes the properties of all elements.
>
> The class is used only to target some elements more specifically.
> For example, in gfxterm it would be probably useful to add specific
> class (or similar property) to menu items that correspond =A0to linux
> kernels so that they can be styled differently from the other menu
> items.
>
> The problem with splitting text and image into separate widgets is
> that the image cannot be attached as icon property in =A0this case but I
> guess bitmap borders will work equally well.

Hi,

The main reason for style is to customized ui independent of code, for
example, to show a message box, we might use something like this in
code:

popup { style=3Ddialog.message text { text=3D"Hello" }}

Users can write a dialog.message section to customize the look of
dialog box without changing the code.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


