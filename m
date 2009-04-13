Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtCHt-0007ad-AX
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2009 22:52:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtCHr-0007aY-O6
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:52:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtCHm-0007a3-OY
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:52:42 -0400
Received: from [199.232.76.173] (port=49762 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtCHm-0007a0-L9
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:52:38 -0400
Received: from wf-out-1314.google.com ([209.85.200.173]:63476)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LtCHm-0004u8-3w
	for grub-devel@gnu.org; Sun, 12 Apr 2009 22:52:38 -0400
Received: by wf-out-1314.google.com with SMTP id 23so1798356wfg.24
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 19:52:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=bxrF53KWAU+eWSNin6oGlckeytoTp/XIdKmlRYd8+g0=;
	b=e70RqKvfLwLWhpe9gVBAUdBy/y0wAamSO3fZPNlmbDoI6e4iW1qXzMjZ01C5g811Vn
	+lY3HjOEhf05fVLQ5pKYE3G4Abbwp+cNPkzQsLJIIBhHaVZt4XBOZ9/L6/zK+IgxFjto
	LgZ91vy7srhorNtuR/eD8lvRJC7tX3MKfmXD8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=FDwiDDrvKsPCys43YLtT6Co94VumAmf/GXo7fWBt+dADbYnzj2PnYif1ZixNXo2ThD
	fpgZmPz1Cyt23vRlPPo0ht3wfqGhhml3iNhDFuDXwtoe6AvqfOmWlZ6yWqMhohfvXqKT
	KF5amqYxpm3f0pOCjNuE04V6EE0R6nWiyXxlw=
MIME-Version: 1.0
Received: by 10.143.31.4 with SMTP id i4mr2409766wfj.247.1239591157331; Sun, 
	12 Apr 2009 19:52:37 -0700 (PDT)
In-Reply-To: <49E1C4CD.7050406@gmail.com>
References: <1239486733.3685.3.camel@fz.local>
	<7abf96460904111645l6580df86g6de72eb71f291258@mail.gmail.com>
	<1239520116.3724.0.camel@fz.local>
	<7abf96460904120012j6b28e053h506cca451fe7f50@mail.gmail.com>
	<49E1C4CD.7050406@gmail.com>
Date: Mon, 13 Apr 2009 12:52:37 +1000
Message-ID: <7abf96460904121952qbe12a6ave502fb067454d9d1@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] remove BSD partition number from
	install_drive/grub_drive in grub-install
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
X-List-Received-Date: Mon, 13 Apr 2009 02:52:44 -0000

You're right.

Once I have all my operating systems installed, working correctly,
have successfully created my 2 Linux distributions, have some time off
(starting work tomorrow!), then I will learn some C++, and help with
the development of software like GRUB2.

In the meantime, I will have to leech of others... as it were.

Sorry if I am/have sounded rude, that was not my intention.

Please continue helping me out PHcoder.

Thanks in advance,

Panarchy

On Sun, Apr 12, 2009 at 8:39 PM, phcoder <phcoder@gmail.com> wrote:
> Please, don't bother developers with same request in multiple threads. Not
> only it doesn't help to promote your suggestion but is also annoying. I feel
> it is actually unnice how you push your suggestions hardly without offering
> any help in developement
> Chip Panarchy wrote:
>>
>> Hi
>>
>> Ah, interesting.
>>
>> I've been trying to get a feature added to GRUB2 to do with
>> FreeBSD-amd64. That is to give GRUB2 the feature which allows for
>> direct 'calling' of the 64-bit FreeBSD kernel. GRUB2 currently
>> supports only the 32-bit version.
>>
>> If you have the skill, and the time, can you please give a go
>> implementing the above feature(s)?
>>
>> Thanks in advance,
>>
>> Panarchy
>>
>> On Sun, Apr 12, 2009 at 5:08 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
>>>
>>> Am Sonntag, den 12.04.2009, 09:45 +1000 schrieb Chip Panarchy:
>>>>
>>>> Which BSD?
>>>>
>>> Debian GNU/kFreeBSD-amd64
>>> --
>>> Felix Zielcke
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


