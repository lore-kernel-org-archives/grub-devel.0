Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LsY4q-0006WO-FF
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 03:56:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LsY4p-0006Up-C7
	for grub-devel@gnu.org; Sat, 11 Apr 2009 03:56:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LsY4k-0006LD-P6
	for grub-devel@gnu.org; Sat, 11 Apr 2009 03:56:35 -0400
Received: from [199.232.76.173] (port=35664 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LsY4k-0006Kx-Jv
	for grub-devel@gnu.org; Sat, 11 Apr 2009 03:56:30 -0400
Received: from rv-out-0708.google.com ([209.85.198.241]:42175)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LsY4k-0005kO-5n
	for grub-devel@gnu.org; Sat, 11 Apr 2009 03:56:30 -0400
Received: by rv-out-0708.google.com with SMTP id f25so1595763rvb.6
	for <grub-devel@gnu.org>; Sat, 11 Apr 2009 00:56:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=3jbtMF49Ksu0TyBPwVjbyPz0aFAojY8QNPH4o8ApGWk=;
	b=oqZ4zjOqUqaq+ciEiBYMmWMRuTKZoOHHfjJixT8QJqvpMoNTh2QOTBlJQnTPkBo0mw
	YPUp+tMWyOW2PKNlJFFyKZE3xyfOcgIIqLz8aqDfXapv0pXsxYcnvULU914ZDxmAPYRg
	rr48/uZilaM25ivL4vvOoTbqhFADYy+LbGvAg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=KnNgAtPBXzYd8NuaZ6eK2zyd8GroJuPXAfyl9+h3XE6hozz6mUI3oZv5zFmBNoVR70
	H3OW18RAdUox4CAGvBRrBkKxf5QPqLNMs0HrCQJmgMmf5C+7JcnuSKaeHcSwsZsaR96C
	4UIG0NWsO/7GstAaCuMELEwEut1jmdlUtDSSA=
MIME-Version: 1.0
Received: by 10.142.166.7 with SMTP id o7mr1702621wfe.90.1239436588222; Sat, 
	11 Apr 2009 00:56:28 -0700 (PDT)
In-Reply-To: <ca0f59980904110037y304075b7n87184e1b702bb73c@mail.gmail.com>
References: <f8b073790904101454k27ff78b1nc415c70194d8e159@mail.gmail.com>
	<ca0f59980904110037y304075b7n87184e1b702bb73c@mail.gmail.com>
Date: Sat, 11 Apr 2009 17:56:28 +1000
Message-ID: <7abf96460904110056m6452d30bnb4e0d7ce72b79ecf@mail.gmail.com>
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
X-List-Received-Date: Sat, 11 Apr 2009 07:56:35 -0000

Hello

Great, I can't wait!

Please give it a go (that is, modifying the 32-bit GRUB2 module for
FreeBSD to support 64-bit as well... or creating a separate module
based on that)

Thanks in advance,

Panarchy

On Sat, Apr 11, 2009 at 5:37 PM, Bean <bean123ch@gmail.com> wrote:
> On Sat, Apr 11, 2009 at 5:54 AM, Daniel Nebdal <dnebdal@gmail.com> wrote:
>> Bean wrote:
>>> Hi,
>>>
>>> Please try the btx loader in /boot/loader, which I believe to be
>>> 32-bit even in amd64 freebsd. The btx loader is an a.out executable,
>>> grurb2 has supported for it already.
>>
>> Ah, just noticed I replied to this before subscribing, so the copy to
>> the list bounced.
>> Let's try again.
>>
>> The BTX loader starts, yes - but the reason I'm using GRUB2 in the
>> first place is to skip it,
>> since it doesn't seem to support logical partitions.
>
> Hi,
>
> Oh, thanks for the information. The 32-bit bsd kernel is basically an
> elf image that needs a little address translation:
>
> physical address = virtual address & 0xFFFFFF
>
> I think the principle can be applied to 64-bit kernel as well, it
> shouldn't be difficult to add support for it.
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


