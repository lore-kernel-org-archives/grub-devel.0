Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtKP2-0004Yk-B7
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 07:32:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtKP1-0004Yf-27
	for grub-devel@gnu.org; Mon, 13 Apr 2009 07:32:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtKOw-0004WK-Ab
	for grub-devel@gnu.org; Mon, 13 Apr 2009 07:32:38 -0400
Received: from [199.232.76.173] (port=44647 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtKOw-0004WC-4h
	for grub-devel@gnu.org; Mon, 13 Apr 2009 07:32:34 -0400
Received: from wf-out-1314.google.com ([209.85.200.170]:11074)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LtKOv-0003vf-Jm
	for grub-devel@gnu.org; Mon, 13 Apr 2009 07:32:33 -0400
Received: by wf-out-1314.google.com with SMTP id 23so1953510wfg.24
	for <grub-devel@gnu.org>; Mon, 13 Apr 2009 04:32:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=GVsKyztSk1+R9NWo+X/f3EoGnVBYADwa/xYzjgfQF9M=;
	b=pq1kBR9olNh6xsV1F+Ih6DMrOuJemFRYFe2AmlJF3d6GNqgs6l7pFJ2S1++W6DQNih
	x5Y0s5bpZGU13XdIkvNZ/15Np4VHOOKBYnJvyi1iMTj0ewI8eRZew9PUlSSP5BKPDuz9
	bW9J4ybf/v1akOVzshwMhiRu56/jy/pj4Is04=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=NX9k3QttF/WgttbuDW6VIPR95fie9dZ/DHdG4xvAj1d1Dzp6fZwUZHBZUjqZFE2I8E
	VYHQBUuGegj4K/Uuf9tuGY/MDW2bancdigVXGD5L5Z55Pl3eaMBnvfHTY+ic3v5tXO/3
	44PNcOnfrLEqaojGWIMjrVAQd6z1LIlSd0FYg=
MIME-Version: 1.0
Received: by 10.142.157.9 with SMTP id f9mr2590930wfe.341.1239622352627; Mon, 
	13 Apr 2009 04:32:32 -0700 (PDT)
In-Reply-To: <49E3011C.3080608@gmail.com>
References: <1239486733.3685.3.camel@fz.local>
	<7abf96460904111645l6580df86g6de72eb71f291258@mail.gmail.com>
	<1239520116.3724.0.camel@fz.local>
	<7abf96460904120012j6b28e053h506cca451fe7f50@mail.gmail.com>
	<49E1C4CD.7050406@gmail.com>
	<7abf96460904121952qbe12a6ave502fb067454d9d1@mail.gmail.com>
	<49E3011C.3080608@gmail.com>
Date: Mon, 13 Apr 2009 21:32:32 +1000
Message-ID: <7abf96460904130432r7f831571vaf6096a38189972@mail.gmail.com>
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
X-List-Received-Date: Mon, 13 Apr 2009 11:32:39 -0000

Hello

Great, looking forward to its completion.

Panarchy

On Mon, Apr 13, 2009 at 7:08 PM, phcoder <phcoder@gmail.com> wrote:
> Hello, I'm sorry if my responses have been a bit rude too.
> Chip Panarchy wrote:
>>
>> You're right.
>>
>> Once I have all my operating systems installed, working correctly,
>> have successfully created my 2 Linux distributions, have some time off
>> (starting work tomorrow!), then I will learn some C++, and help with
>> the development of software like GRUB2.
>>
> grub2 doesn't use any C++, only pure C
>>
>> Please continue helping me out PHcoder.
>
> You once spoke about xnu code for grub2. I'm happy to announce that this
> code is near its completion. I have some strange bugs in it and some
> incompletenesses but code itself already works
>>
>> Thanks in advance,
>>
>> Panarchy
>>
>> On Sun, Apr 12, 2009 at 8:39 PM, phcoder <phcoder@gmail.com> wrote:
>>>
>>> Please, don't bother developers with same request in multiple threads.
>>> Not
>>> only it doesn't help to promote your suggestion but is also annoying. I
>>> feel
>>> it is actually unnice how you push your suggestions hardly without
>>> offering
>>> any help in developement
>>> Chip Panarchy wrote:
>>>>
>>>> Hi
>>>>
>>>> Ah, interesting.
>>>>
>>>> I've been trying to get a feature added to GRUB2 to do with
>>>> FreeBSD-amd64. That is to give GRUB2 the feature which allows for
>>>> direct 'calling' of the 64-bit FreeBSD kernel. GRUB2 currently
>>>> supports only the 32-bit version.
>>>>
>>>> If you have the skill, and the time, can you please give a go
>>>> implementing the above feature(s)?
>>>>
>>>> Thanks in advance,
>>>>
>>>> Panarchy
>>>>
>>>> On Sun, Apr 12, 2009 at 5:08 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
>>>>>
>>>>> Am Sonntag, den 12.04.2009, 09:45 +1000 schrieb Chip Panarchy:
>>>>>>
>>>>>> Which BSD?
>>>>>>
>>>>> Debian GNU/kFreeBSD-amd64
>>>>> --
>>>>> Felix Zielcke
>>>>>
>>>>>
>>>>>
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>> --
>>>
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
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


