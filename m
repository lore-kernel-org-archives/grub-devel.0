Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zw3in-0002bv-Bm
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2015 02:52:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60401)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zw3ik-0002aw-Ce
	for grub-devel@gnu.org; Tue, 10 Nov 2015 02:52:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zw3ij-0003hK-8m
	for grub-devel@gnu.org; Tue, 10 Nov 2015 02:52:02 -0500
Received: from mail-ob0-x231.google.com ([2607:f8b0:4003:c01::231]:34789)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zw3ij-0003gr-2q
	for grub-devel@gnu.org; Tue, 10 Nov 2015 02:52:01 -0500
Received: by obbza9 with SMTP id za9so159239626obb.1
	for <grub-devel@gnu.org>; Mon, 09 Nov 2015 23:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=lJ6QsiGRDM5a0KaXq/NKK1mAZ6GKj9c76xvx2jPNGiU=;
	b=S8sB2yV1tbSYVOCeecCIb3V6bl5tfvHyXZJT1mZsG+JgairMaaIIwmOV5eudzoZikz
	zto57wosxDqz/a/pSZyoiqgdhVe3VhwQE+sgIHdwWgRbTuLPFFY2uzWnH5XOkFbaw5Oh
	evZaeLP5BurM+cV2HH0vWeLAU3wta+wva7Qd4ePBfTxlL10a0CUYvDTVOOXVpw5W/bqF
	mQGDxqfbkHjlXMOd/sUTFlzVa5xgd7KQf/81kiJmXsSJvwSsyTDQ22/e5WOB6RVkPeZn
	TP4OhqAbzI7rxqBqKbGN+rAmGBwTF58efXLVgel5GVWW8BZHWAduLq4r7fgBRYsyPHqS
	VJ4Q==
MIME-Version: 1.0
X-Received: by 10.182.126.169 with SMTP id mz9mr992995obb.63.1447141920148;
	Mon, 09 Nov 2015 23:52:00 -0800 (PST)
Received: by 10.202.102.151 with HTTP; Mon, 9 Nov 2015 23:52:00 -0800 (PST)
In-Reply-To: <563FB6C4.1010609@gmail.com>
References: <201506101829.59882.florian_kaiser@genua.de>
	<20150610223152.1c2f2564@opensuse.site>
	<CAEaD8JOEUtinnkiSDnYDwzZ75D3egqnN+DG5yJ+WGR+YAdVhrg@mail.gmail.com>
	<20150611065531.47ffab1f@opensuse.site>
	<563FB6C4.1010609@gmail.com>
Date: Tue, 10 Nov 2015 10:52:00 +0300
Message-ID: <CAA91j0WABMQARRw7hK3+39OtYnUh0nmwuk7PfCfLppV_r40WQg@mail.gmail.com>
Subject: Re: [PATCH] broken ESC navigation if authentication is used
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 10 Nov 2015 07:52:03 -0000

On Sun, Nov 8, 2015 at 11:55 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 11.06.2015 05:55, Andrei Borzenkov wrote:
>> =D0=92 Wed, 10 Jun 2015 21:35:51 +0200
>> "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> =D0=BF=D0=B8=D1=88=
=D0=B5=D1=82:
>>
>>> This patch may allow to escape to shell if menu was called from context
>>> without menu entries. This may happen inadvertently I.a. when using
>>> configfile. You need to add an additional parameter to indicate whether
>>> it's OK to break from menu
>>
>> Could you explain? Grub does
>>
>> grub_enter_normal
>>   grub_normal_execute
>>     grub_show_menu
>>   grub_cmdline_run
>>
>> if after processing config file there are no menu entries we do not
>> even call grub_show_menu. And even if we do, after return from it there
>> is mandatory authentication in grub_cmdline_run.
>>
> Imagine something like following:
> grub.cfg:
> # Use another config file
> configfile grub2.cfg
> grub2.cfg:
> superusers=3Droot
> ....
> Then pressing escape would lead you to the parent context where there is
> no password protection.
> Question is whether this is a misconfiguration on grub.cfg side (i.a.
> should have been source, not configfile) or something to deal on code sid=
e.

We already have "nested" argument. We probably can convert this into
enum or bit field to differentiate between new scope
(normal/configfile) or submenu. Does it sound sane?

>> I see how it could happen in original commit when authentication was
>> added, but I miss code path that cause it now.
>>
>>> Le 10 juin 2015 21:32, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=
=A9crit :
>>>
>>>> =D0=92 Wed, 10 Jun 2015 18:29:59 +0200
>>>> Florian Kaiser <florian_kaiser@genua.de> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
>>>>
>>>>> Hi,
>>>>>
>>>>> we are using grub2 with authentication enabled and multiple submenus.
>>>>> Unfortunately it is not possible to return to a previous menu with ES=
C
>>>> without
>>>>> triggering a superuser password prompt. This is not the desired behav=
ior
>>>> in
>>>>> my opinion.
>>>>> I attached a patch to this email, which removes the password prompt w=
hen
>>>>> pressing escape.
>>>>>
>>>>
>>>> Looks OK; I'm not sure why this was needed in the first place - it doe=
s
>>>> not look like it is even possible to exit primary menu.
>>>>
>>>> Vladimir, OK to commit?
>>>>

