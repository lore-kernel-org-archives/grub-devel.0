Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRLhS-0002fD-NY
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2015 09:15:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56684)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YRLhP-0002aV-J3
	for grub-devel@gnu.org; Fri, 27 Feb 2015 09:15:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YRLhO-0007K6-HZ
	for grub-devel@gnu.org; Fri, 27 Feb 2015 09:15:27 -0500
Received: from mail-qa0-x236.google.com ([2607:f8b0:400d:c00::236]:34934)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YRLhO-0007K2-DI
	for grub-devel@gnu.org; Fri, 27 Feb 2015 09:15:26 -0500
Received: by mail-qa0-f54.google.com with SMTP id x12so12805425qac.13
	for <grub-devel@gnu.org>; Fri, 27 Feb 2015 06:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=Oz4ZuEblP9fdAeWTTLZXTrqFHOrIMngiwBr40IqKwtc=;
	b=wLs5npcu+dviV3kgxWd6o0qL22v9oS0XLNPur97AqcugTdm3UvsjIOUSgv18k47rol
	bcZR6se4uoazKLgmNfVvjBggv7oVwlfsCDdDY+rgErYT1zdpKF8xwmCx3c61GmKELQ7g
	okxLsZYT5uCrtaULKslNN85CdK5LWxFJQv+cIodZ6NNxH3wM71xmleCcnZyPbP0+dQ55
	55Pes7wEjIh+yNmwk5lXza5dcl5CABalDiaxV9nAkQMy4HlWrTlMQQiknc7fYM+v3H87
	GNrWqfoz10k00ylD4nAdeuZHd7Rd49PeJmts3gkME8urFR5G8W3wC9Bl+Xva9QV8/ebM
	s+VA==
MIME-Version: 1.0
X-Received: by 10.140.239.150 with SMTP id k144mr29671621qhc.77.1425046526063; 
	Fri, 27 Feb 2015 06:15:26 -0800 (PST)
Received: by 10.140.142.207 with HTTP; Fri, 27 Feb 2015 06:15:25 -0800 (PST)
In-Reply-To: <54F062D0.6060007@gmail.com>
References: <CAG1y0sfR63XLP5dxoZjiBxFLEnoqv+-6HKAh-0G40TF21=y_qA@mail.gmail.com>
	<54F05B72.3060503@gmail.com>
	<CAA91j0WpL3WUvu3gfiu=qZYrn3v08Mk=VvvMY1A9K3nS0FqMEA@mail.gmail.com>
	<54F062D0.6060007@gmail.com>
Date: Fri, 27 Feb 2015 17:15:25 +0300
Message-ID: <CAA91j0U9xLv1g652Tm8LjfLsK1ZenE480wz1t__z9cYw4KFbAA@mail.gmail.com>
Subject: Re: [PATCH] grub-extras/lua: add fs label to grub.enum_device
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::236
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
X-List-Received-Date: Fri, 27 Feb 2015 14:15:28 -0000

On Fri, Feb 27, 2015 at 3:28 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 27.02.2015 13:06, Andrei Borzenkov wrote:
>>
>> On Fri, Feb 27, 2015 at 2:56 PM, Vladimir '=CF=86-coder/phcoder' Serbine=
nko
>> <phcoder@gmail.com> wrote:
>>>
>>> On 27.02.2015 12:47, Fajar A. Nugraha wrote:
>>>>
>>>>
>>>> +  lua_pushstring (state, label);
>>>
>>>
>>> What happens if label is NULL?
>>>
>>
>> In all cases if grub could mount filesystem it returns strdup(label).
>> Is it possible that mount fails without setting grub_errno? If yes, it
>> is probably a bug.
>>
> Nope. If filesystem has no label (rather than just empty label), it will
> have *label =3D=3D NULL and return no error which is correct.

If filesystem has no label it should not define fs->label. Which
filesystem defines fs->label but returns NULL label?

>                                                                          =
            Same for UUID. So
> unless lua_pushstring has special handling for NULL, this code needs to b=
e
> fixed.
>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

