Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhRE5-00057T-Bd
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 13:33:17 -0500
Received: from [140.186.70.92] (port=43094 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhRE3-00056c-6N
	for grub-devel@gnu.org; Mon, 24 Jan 2011 13:33:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhRE1-0008Mk-RC
	for grub-devel@gnu.org; Mon, 24 Jan 2011 13:33:14 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:34342)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1PhRE1-0008Mg-Lq
	for grub-devel@gnu.org; Mon, 24 Jan 2011 13:33:13 -0500
Received: by iwn40 with SMTP id 40so5229739iwn.0
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 10:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=C2AArOJl8R962uWSXz3SbFdKpRnvourTdTFQWbuWYW4=;
	b=wQt9Dfwr4tVu2Pv4lV40CraWf6K6SV/Mp27sHguNLOhHz7q3HQQjSZp8l2COJ4gVSH
	ZVUTDjbaCdxRMHKRE8ACGpvTXStWuJRDDLsl1WVDLepArZtXikBqZMISyMp9/UzuebOA
	T9uTPiQEYXe91r02gTPbkCK7+6QS1mhVeIQMA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BfPufGG4bkHeI3ESEfZ2SZrzd500/2U197u944nL20HMk0zt+T26ntGDEZT273Im8F
	IRpvsTSj8NBBUIjMbPUTYdQWk5fCG43xcSazshNtd1pONREXAxhtc2gGH22R51kbEpUX
	GFxAPPaPpe8hFcCoE3XFP0EKYfF+O8Ll2oUV0=
MIME-Version: 1.0
Received: by 10.231.161.15 with SMTP id p15mr5222541ibx.104.1295893993118;
	Mon, 24 Jan 2011 10:33:13 -0800 (PST)
Received: by 10.231.35.129 with HTTP; Mon, 24 Jan 2011 10:33:13 -0800 (PST)
In-Reply-To: <4D3DC48F.20906@gmail.com>
References: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>
	<4D3DB112.2000008@gmail.com>
	<AANLkTim=PT0CxvxjLXqa6BJa+SQcUp3_kFGnweBvrtiW@mail.gmail.com>
	<4D3DC48F.20906@gmail.com>
Date: Mon, 24 Jan 2011 19:33:13 +0100
Message-ID: <AANLkTim9Gv9pE27oqp0XExU9wG09Z=waJ3UqvEmLrwE+@mail.gmail.com>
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
X-List-Received-Date: Mon, 24 Jan 2011 18:33:16 -0000

now it says:
No font for gfxterm found

:(

2011/1/24 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 01/24/2011 07:00 PM, Alberich de megres wrote:
>> I try put it on 00_header and after that grub-mkconfig but nothing happe=
nd.
>>
>>
> it goes to /etc/default/grub
>>
>> 2011/1/24 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>>
>>> On 01/24/2011 04:43 PM, Alberich de megres wrote:
>>>
>>>> Hi again!
>>>>
>>>> I'm trying to set up a theme on grub 1.99
>>>> But i cannot get nothing more than the usual text baset menu.
>>>>
>>>> I tired setting GRUB_THEME, =A0set theme=3D"path_to_theme.txt", end so=
me
>>>> other but nothing happened.
>>>>
>>>>
>>> You need to activate gfxterm as well:
>>> GRUB_TERMINAL_OUTPUT=3Dgfxterm
>>>
>>>> Can anyone pointme how to load themes on grub?
>>>>
>>>> thanks!
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>>
>>>
>>> --
>>> Regards
>>> Vladimir '=F6-coder/phcoder' Serbinenko
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>>
>>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

