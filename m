Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LsmsW-0005p1-OI
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 19:44:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LsmsU-0005nb-Cm
	for grub-devel@gnu.org; Sat, 11 Apr 2009 19:44:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LsmsP-0005j1-Kt
	for grub-devel@gnu.org; Sat, 11 Apr 2009 19:44:49 -0400
Received: from [199.232.76.173] (port=45969 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LsmsP-0005iq-Ax
	for grub-devel@gnu.org; Sat, 11 Apr 2009 19:44:45 -0400
Received: from rv-out-0708.google.com ([209.85.198.242]:20130)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LsmsO-0007zK-Q3
	for grub-devel@gnu.org; Sat, 11 Apr 2009 19:44:45 -0400
Received: by rv-out-0708.google.com with SMTP id k29so1295741rvb.2
	for <grub-devel@gnu.org>; Sat, 11 Apr 2009 16:44:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=SESHWMoGdCC4ELRWZlfxXe4TROdlceWirKgtoHs4gmI=;
	b=kHepSkVRrckFHMbFsUf0WALYBsvZINXdXG8T4n0BXESZAG9+WC75EMqwlMvDft2GBP
	3KD56DmICqxhglWDolAbhFvR08y8eByB/8Qub0AveIQsS6Nvkqs+8OZowio1/bAhbw3T
	hLgDOcU4L2TrG3DeRsuOZ/q8vaNk92UdObMU0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=YjqBvm8zGNsUj+uulYobf3mkL98Epv8VQaWrJ5huhjGvaWWQDXoZwXxb8OXyNdYwCS
	UZTRTS/BznOOpfPGN3SdkJIVU8HEz0TugMKZMC1uwMfTll37fU92+t5BV6ppS+8TgmIG
	LdRbZxC+yxv9TcZXNBERQunbzqGxO37BqkNaM=
MIME-Version: 1.0
Received: by 10.143.35.4 with SMTP id n4mr1958033wfj.133.1239493483887; Sat, 
	11 Apr 2009 16:44:43 -0700 (PDT)
In-Reply-To: <49E08411.70306@gmail.com>
References: <f8b073790904101454k27ff78b1nc415c70194d8e159@mail.gmail.com>
	<ca0f59980904110037y304075b7n87184e1b702bb73c@mail.gmail.com>
	<49E08411.70306@gmail.com>
Date: Sun, 12 Apr 2009 09:44:43 +1000
Message-ID: <7abf96460904111644l2bc12bacl9b949bf1b1ec9918@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 - Please add support for 64-bit FreeBSD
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
X-List-Received-Date: Sat, 11 Apr 2009 23:44:50 -0000

Hello

Okay, well I'm not really that well versed to understand what you are saying.

However, I'd be eternally grateful if you were able to 'port' 32-bit
FreeBSD for GRUB to 64-bit FreeBSD (for GRUB).

Thanks in advance,

Panarchy

On Sat, Apr 11, 2009 at 9:50 PM, phcoder <phcoder@gmail.com> wrote:
> I haven't looked in depth yet, but it's a bit more. the loader switches to
> amd64 and sets preliminary page translation
> Bean wrote:
>>
>> On Sat, Apr 11, 2009 at 5:54 AM, Daniel Nebdal <dnebdal@gmail.com> wrote:
>>>
>>> Bean wrote:
>>>>
>>>> Hi,
>>>>
>>>> Please try the btx loader in /boot/loader, which I believe to be
>>>> 32-bit even in amd64 freebsd. The btx loader is an a.out executable,
>>>> grurb2 has supported for it already.
>>>
>>> Ah, just noticed I replied to this before subscribing, so the copy to
>>> the list bounced.
>>> Let's try again.
>>>
>>> The BTX loader starts, yes - but the reason I'm using GRUB2 in the
>>> first place is to skip it,
>>> since it doesn't seem to support logical partitions.
>>
>> Hi,
>>
>> Oh, thanks for the information. The 32-bit bsd kernel is basically an
>> elf image that needs a little address translation:
>>
>> physical address = virtual address & 0xFFFFFF
>>
>> I think the principle can be applied to 64-bit kernel as well, it
>> shouldn't be difficult to add support for it.
>>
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


