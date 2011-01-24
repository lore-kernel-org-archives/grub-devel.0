Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhV0U-0008Ot-4a
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 17:35:30 -0500
Received: from [140.186.70.92] (port=45076 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhV0Q-0008At-HQ
	for grub-devel@gnu.org; Mon, 24 Jan 2011 17:35:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhUwG-0005eI-V7
	for grub-devel@gnu.org; Mon, 24 Jan 2011 17:31:09 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:45814)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhUwG-0005eC-Qf
	for grub-devel@gnu.org; Mon, 24 Jan 2011 17:31:08 -0500
Received: by iwn40 with SMTP id 40so5490767iwn.0
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 14:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=wZIXRiCkaX9cB3RBqGzXGHTYpwalRVicr7XJTQN1IuE=;
	b=HN/gAieBiueA/YR0I8l1lkpqBmG8C5STzqJFgIVKesnsBMjRymwwgsxdZ8gbKISxEW
	P7300pa3d1JMGyvJwyHdxykLkdjo8t03yVnu6xoJQ301dkqHACxqc2c33SYXStaLxpbo
	pS4PfKD7ceyNy4Bssg5KhVJTnvFWs5zdWE31c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=MbV4b2Dn5o8G9ddjGijKRt0UzVic3uNejY8aafNJ6wumzKvyI+E6ah+V9u54gg+4j0
	1k8bUZaUUybyfpIHq2LkE95QDOtKIkeFsBgmLM25rdIjqnLzPGURql1Mo+vs3kUjfIma
	jDZC2hj/tnt1RxdcXVm8vnTCD0BIPk0ipRiCI=
MIME-Version: 1.0
Received: by 10.231.16.132 with SMTP id o4mr5536704iba.154.1295908268050; Mon,
	24 Jan 2011 14:31:08 -0800 (PST)
Received: by 10.231.35.129 with HTTP; Mon, 24 Jan 2011 14:31:08 -0800 (PST)
In-Reply-To: <AANLkTim9Gv9pE27oqp0XExU9wG09Z=waJ3UqvEmLrwE+@mail.gmail.com>
References: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>
	<4D3DB112.2000008@gmail.com>
	<AANLkTim=PT0CxvxjLXqa6BJa+SQcUp3_kFGnweBvrtiW@mail.gmail.com>
	<4D3DC48F.20906@gmail.com>
	<AANLkTim9Gv9pE27oqp0XExU9wG09Z=waJ3UqvEmLrwE+@mail.gmail.com>
Date: Mon, 24 Jan 2011 23:31:08 +0100
Message-ID: <AANLkTinbYuH4UapeAH0LsoxS12oaEL125DGb+zB4E1Fr@mail.gmail.com>
From: Alberich de megres <alberich2k5@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB_THEME
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Jan 2011 22:35:27 -0000

One thing that i just noticed:
how about to configure gfxmenu? isn't it supposed to allow me to
change menu position on the screen and its size?

thanks!

2011/1/24 Alberich de megres <alberich2k5@gmail.com>:
> now it says:
> No font for gfxterm found
>
> :(
>
> 2011/1/24 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>> On 01/24/2011 07:00 PM, Alberich de megres wrote:
>>> I try put it on 00_header and after that grub-mkconfig but nothing happ=
end.
>>>
>>>
>> it goes to /etc/default/grub
>>>
>>> 2011/1/24 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>>>
>>>> On 01/24/2011 04:43 PM, Alberich de megres wrote:
>>>>
>>>>> Hi again!
>>>>>
>>>>> I'm trying to set up a theme on grub 1.99
>>>>> But i cannot get nothing more than the usual text baset menu.
>>>>>
>>>>> I tired setting GRUB_THEME, =A0set theme=3D"path_to_theme.txt", end s=
ome
>>>>> other but nothing happened.
>>>>>
>>>>>
>>>> You need to activate gfxterm as well:
>>>> GRUB_TERMINAL_OUTPUT=3Dgfxterm
>>>>
>>>>> Can anyone pointme how to load themes on grub?
>>>>>
>>>>> thanks!
>>>>>
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>
>>>>>
>>>>>
>>>>
>>>> --
>>>> Regards
>>>> Vladimir '=F6-coder/phcoder' Serbinenko
>>>>
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>
>>
>> --
>> Regards
>> Vladimir '=F6-coder/phcoder' Serbinenko
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>

