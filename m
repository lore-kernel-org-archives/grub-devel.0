Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEpAJ-0003lz-KZ
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 14:38:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEpAH-0003fV-FU
	for grub-devel@gnu.org; Thu, 11 Jun 2009 14:38:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEpAC-0003RN-5c
	for grub-devel@gnu.org; Thu, 11 Jun 2009 14:38:16 -0400
Received: from [199.232.76.173] (port=38051 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEpAC-0003R1-0w
	for grub-devel@gnu.org; Thu, 11 Jun 2009 14:38:12 -0400
Received: from mail-bw0-f211.google.com ([209.85.218.211]:53782)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MEpAB-0005Pk-IL
	for grub-devel@gnu.org; Thu, 11 Jun 2009 14:38:11 -0400
Received: by bwz7 with SMTP id 7so32647bwz.42
	for <grub-devel@gnu.org>; Thu, 11 Jun 2009 11:38:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=aLFAdrHNKGNTGj1DI20mxPCZWCVDLABcOSBp2Z1TDTc=;
	b=CJe/pN8Ik5ISbmxzj45W+Mnl8dtm5f2axfirUNtvTF//Y4NFUYWWOzTpjipwBLxrag
	9dhwfmnYdxe5WWsSiKOBfnZG4Wc2/To8p+P1qKWzG82AVv/bh2dpe9KkU09M/L2av7E1
	co0seCJ4rPbMkC4WRMEWvI1Aw3wOF7brp3T2A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=JXyZOh/oblSAjsmuAR2BRCDnoyHL6IXUHSQa9xjvOVEtLxvFGm2lQLoYQh1ywoDNx3
	0Qmc16VCepHUpoCkyLPWuMCPGNHqsmohtirkrG4zPp9i8xq13vahoEg8bcsoV7yJVJmi
	K7Uj7G1E3L+1hiyv5umgIZohdhf4y274pj6D4=
MIME-Version: 1.0
Received: by 10.204.57.81 with SMTP id b17mr2723423bkh.212.1244745489970; Thu, 
	11 Jun 2009 11:38:09 -0700 (PDT)
In-Reply-To: <ca0f59980906080037p183921d0t610e22f77c1a6f0d@mail.gmail.com>
References: <d7ead6de0906010348n404e046o207766ba3554ac1f@mail.gmail.com>
	<ca0f59980906070235m35aa714ei8560b93d4e6b7181@mail.gmail.com>
	<d7ead6de0906070751j4559925ak4dd15f4946fbf86f@mail.gmail.com>
	<ca0f59980906080037p183921d0t610e22f77c1a6f0d@mail.gmail.com>
Date: Thu, 11 Jun 2009 20:38:09 +0200
Message-ID: <d7ead6de0906111138u7c5438e8j1b90628760fd0845@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Bean <bean123ch@gmail.com>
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
X-List-Received-Date: Thu, 11 Jun 2009 18:38:17 -0000

Hello

On Mon, Jun 8, 2009 at 9:37 AM, Bean<bean123ch@gmail.com> wrote:
> On Sun, Jun 7, 2009 at 10:51 PM, Vladimir 'phcoder'
> Serbinenko<phcoder@gmail.com> wrote:
>> Hello. Welcome back
>>
>> On Sun, Jun 7, 2009 at 11:35 AM, Bean<bean123ch@gmail.com> wrote:
>>> Hi,
>>>
>>> Actually, I'm thinking about a more generic method to implement this
>>> feature with events. The menu viewer fire events at certain
>>> circumstance, and we can configure the commands to execute. For
>>> example, we could have a menu.select event fire when a menu item is
>>> selected, and use something like this in grub.cfg:
>>>
>>> event add menu.select save_env saved_entry
>>>
>>> Command "save_env saved_entry" would be run automatically, no need to
>>> patch up the menu items.
>> Often user doesn't want some entries to be saved as default. E.g.
>> "single user" entries. I know that it's easy to revert to other method
>> but if nearly everyone does your work will be effort for nothing
>
> Hi,
>
> Now the menuitem support attributes, perhaps we could utilize it to
> store parameters for the event handler, for example, "save/nosave" for
> savedefault, "lock/unlock" for password, etc.
>
Difficult to say whether such addition would be useful. I feel like
it's over-engineering. I may be wrong however. Fell free to expose
what you have in your head about this idea.
Meanwhile could we merge my patch? We can add fancy handlers later
>>>
>>> One advantage with the event model is that it can handle password at
>>> the same time, for example, we could write something like this:
>>>
>>> event add menu.select_check password
>>> event add menu.commandline_check password
>>>
>>> password command is run when user tries to select the menu item or
>>> enter command line.
>>>
>>> On Mon, Jun 1, 2009 at 6:48 PM, Vladimir 'phcoder'
>>> Serbinenko<phcoder@gmail.com> wrote:
>>>> Hello. Here is a long-awaited savedefault patch. Works correctly only
>>>> if my scripting fix is applied
>>>>
>>>> --
>>>> Regards
>>>> Vladimir 'phcoder' Serbinenko
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>
>>>
>>>
>>> --
>>> Bean
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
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
> Bean
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


