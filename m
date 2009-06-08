Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDZQQ-0006JM-CW
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2009 03:37:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDZQO-0006FG-AD
	for grub-devel@gnu.org; Mon, 08 Jun 2009 03:37:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDZQJ-00065b-PW
	for grub-devel@gnu.org; Mon, 08 Jun 2009 03:37:44 -0400
Received: from [199.232.76.173] (port=59308 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDZQJ-00065V-Mv
	for grub-devel@gnu.org; Mon, 08 Jun 2009 03:37:39 -0400
Received: from mail-px0-f172.google.com ([209.85.216.172]:57557)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MDZQJ-0002zW-By
	for grub-devel@gnu.org; Mon, 08 Jun 2009 03:37:39 -0400
Received: by pxi2 with SMTP id 2so9110pxi.14
	for <grub-devel@gnu.org>; Mon, 08 Jun 2009 00:37:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=py4mEzlu8Wzric3RXklqmbUZ2N+VzWViuHcD7fqUQNM=;
	b=q0XGSoovOLt7WFzOvZ+jiubjUdkdzHcGXIMEreuT5d7ngm31PuJ2dt9t310p0Xf9Bv
	qQwYIbFDxEdmbayrU3lWEyiyeQwcsVE1rkczmYvQsEXbhiHco/38znF8hgR6PA8Lju9R
	r0WS13PCmH7xXhE+Z5Dq/Z9nKJVDuAU9Hcafg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=PYtfnGn6xyzttKaJ7xHfOu7KHjaRAH7aB/nCp3earb1pqSwNfl9PRengEZNO8g+0rl
	IIj9cPJw/ouqvxZL3DGenNCgVTZtADHJogr8kiRdwPEnrqhqA4HRy0dMiJNAiGlZKTDK
	boCbNKkQ7myxTF6CNP/6G7JTB01UkRv8UtjJw=
MIME-Version: 1.0
Received: by 10.115.14.15 with SMTP id r15mr10895648wai.107.1244446658242; 
	Mon, 08 Jun 2009 00:37:38 -0700 (PDT)
In-Reply-To: <d7ead6de0906070751j4559925ak4dd15f4946fbf86f@mail.gmail.com>
References: <d7ead6de0906010348n404e046o207766ba3554ac1f@mail.gmail.com>
	<ca0f59980906070235m35aa714ei8560b93d4e6b7181@mail.gmail.com>
	<d7ead6de0906070751j4559925ak4dd15f4946fbf86f@mail.gmail.com>
Date: Mon, 8 Jun 2009 15:37:38 +0800
Message-ID: <ca0f59980906080037p183921d0t610e22f77c1a6f0d@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] savedefault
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
X-List-Received-Date: Mon, 08 Jun 2009 07:37:44 -0000

On Sun, Jun 7, 2009 at 10:51 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> Hello. Welcome back
>
> On Sun, Jun 7, 2009 at 11:35 AM, Bean<bean123ch@gmail.com> wrote:
>> Hi,
>>
>> Actually, I'm thinking about a more generic method to implement this
>> feature with events. The menu viewer fire events at certain
>> circumstance, and we can configure the commands to execute. For
>> example, we could have a menu.select event fire when a menu item is
>> selected, and use something like this in grub.cfg:
>>
>> event add menu.select save_env saved_entry
>>
>> Command "save_env saved_entry" would be run automatically, no need to
>> patch up the menu items.
> Often user doesn't want some entries to be saved as default. E.g.
> "single user" entries. I know that it's easy to revert to other method
> but if nearly everyone does your work will be effort for nothing

Hi,

Now the menuitem support attributes, perhaps we could utilize it to
store parameters for the event handler, for example, "save/nosave" for
savedefault, "lock/unlock" for password, etc.

>>
>> One advantage with the event model is that it can handle password at
>> the same time, for example, we could write something like this:
>>
>> event add menu.select_check password
>> event add menu.commandline_check password
>>
>> password command is run when user tries to select the menu item or
>> enter command line.
>>
>> On Mon, Jun 1, 2009 at 6:48 PM, Vladimir 'phcoder'
>> Serbinenko<phcoder@gmail.com> wrote:
>>> Hello. Here is a long-awaited savedefault patch. Works correctly only
>>> if my scripting fix is applied
>>>
>>> --
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
>>
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Bean


