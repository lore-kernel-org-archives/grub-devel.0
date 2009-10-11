Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwvHF-00027o-E5
	for mharc-grub-devel@gnu.org; Sun, 11 Oct 2009 06:03:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwvHC-00024L-Ts
	for grub-devel@gnu.org; Sun, 11 Oct 2009 06:03:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwvHB-00021z-Iu
	for grub-devel@gnu.org; Sun, 11 Oct 2009 06:03:42 -0400
Received: from [199.232.76.173] (port=52852 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwvHB-00021o-Dx
	for grub-devel@gnu.org; Sun, 11 Oct 2009 06:03:41 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:20887)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MwvHA-0004vi-In
	for grub-devel@gnu.org; Sun, 11 Oct 2009 06:03:40 -0400
Received: by fg-out-1718.google.com with SMTP id 19so47552fgg.12
	for <grub-devel@gnu.org>; Sun, 11 Oct 2009 03:03:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=9SfnaM1CqokyPpkA+hTmowa+/9GxiSd4TbMg05tE770=;
	b=XZkSLQ32bmE6CkM1fCwsAC0ZXdvxlhkEC7ewa+scRjKxgGPec/Afuwzsf4leaTOHx8
	AACrkhM2i476gRC42hJo5G1k/ZvklkA8JldF404lWrBfI1CrqEh61uR/DJVmM9VVQM8Y
	9FN53Zrg1GHTQ8TI4TK20VOkE1J+H9OKGk31c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=JkUC5L38615tPcbF4NZzE+cjVIJ3t4XsJdKB0Cqh5RbwiOr2eoZiiknH6QkeWKVe/A
	9SOtT8Uw50PjhTrh81p0xYRhEPddRkuKttLg1rp1hvulZpVpQ/rrPnts5ieOrFECtMZa
	7QQvzbQpTsDQEHjh600UkLLUmB45e6w9RujWg=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.12.2 with SMTP id 2mr4214361fgl.12.1255255418992; Sun, 11 
	Oct 2009 03:03:38 -0700 (PDT)
In-Reply-To: <ca0f59980910102058q367db508vb4f7b0454d3b90a@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980910090948y7a3a179cjfc165ec49d19b767@mail.gmail.com>
	<a5d587fb0910091027k3744e2e7wd6944b9c10197614@mail.gmail.com>
	<ca0f59980910091132q5df64f9clcbd3f8aa3d709d34@mail.gmail.com>
	<a5d587fb0910091341v1b1f96ddwa4b6262972a16e8e@mail.gmail.com>
	<ca0f59980910092043u6cf7568dl37129a7bd58b0c33@mail.gmail.com>
	<a5d587fb0910100422p1b6e9d4bh7a8f2de181726b32@mail.gmail.com>
	<ca0f59980910101221o79b203f8o792c2b4c31e63c5f@mail.gmail.com>
	<a5d587fb0910101554v4475265le2a45465b5b9fa5d@mail.gmail.com>
	<ca0f59980910102058q367db508vb4f7b0454d3b90a@mail.gmail.com>
Date: Sun, 11 Oct 2009 12:03:37 +0200
X-Google-Sender-Auth: cb912e73b7268df3
Message-ID: <a5d587fb0910110303h6852f332r4c80d0ce3d54948f@mail.gmail.com>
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
X-List-Received-Date: Sun, 11 Oct 2009 10:03:43 -0000

2009/10/11 Bean <bean123ch@gmail.com>:
> On Sun, Oct 11, 2009 at 6:54 AM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> Hello
>>
>> 2009/10/10 Bean <bean123ch@gmail.com>:
>>> Hi,
>>>
>>> Update:
>>>
>>> Add command menu_start, menu_popup, menu_toggle_mode and menu_refresh.
>>
>> This is very good, it's possible to run something with the menu now.
>>
>>
>> I wonder why the popup menu shows on the same screen as the main menu.
>> AFAIK it is impossible to return to the main menu without closing the
>> popup first. There does not seem to be any protection from the popup
>> overlapping the main menu (which would be ugly) and if there were the
>> main menu would needlessly occupy space in case the popup contained
>> more content (think the long help texts that distributions include in
>> syslinux).
>>
>> I suggest that the popup should replace the "screen" element and when
>> it is closed the previous screen should be restored. It might be nice
>> to include the command line as the first screen under the main menu.
>
> Hi,
>
> Sometimes it's desired to place the popup alongside the current
> screen. For example, we can use this to implement the submenu, which

It's not because then you have to manually ensure that it does not
overlap any previous or future popup and does not fall off the screen
edge either. We don't have window management because there is no
concurrency and we don't have overlap support so no multiple windows,
please.

> is pop near the current menu. Anyway, to replace screen, you can use a
> non transparent panel as the top widget of popup:
>
> panel
> {
> =C2=A0width =3D 100%
> =C2=A0height =3D 100%
> =C2=A0background =3D ",,black,#0"
> }
>
>>
>>
>> Is it possible to include the menu in the main config file?
>>
>> I am not sure this would be that much useful because a font is
>> required for menu in graphics mode anyway so there are very few cases
>> when a single file would be enough. It might be nice for people who do
>> have text mode, though.
>>
>>
>> The terminal is somewhat odd.
>>
>> The tab character does not seem to work in the terminal. When I write
>> "ls (" and press tab nothing happens.
>
> The tab completion function from normal.mod yet haven't been integrated y=
et.
>
>>
>> Pressing space (or any other key) in text mode seems to draw the
>> terminal cursor all over the terminal area momentarily.
>
> Right, I should hide the cursor while updating the screen.

The other point is it need not be repainted. What happened to the
"repaint only changed parts of the screen" feature?

>>
>> Pressing backspace at the prompt (when there is nothing typed or
>> everything is already deleted) seems to break the terminal.
>
> The term would execute the line only if it starts with prompt "grub>
> ", otherwise it's just an editor, this means you can use UP/PAGEUP to
> go back to previous content easier. when you use backspace at prompt,
> the prompt is changed so it can't be identified anymore, you can use
> DOWN to start a new line and a new prompt would be printed.

This is interesting but people don't expect that a prompt can be
removed so this is quite confusing.
If this terminal is supposed to be usable this issue should be resolved.

Thanks

Michal


