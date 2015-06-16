Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z4sTZ-0003Ed-Bz
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2015 11:08:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53558)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1Z4sTW-00037K-IM
	for grub-devel@gnu.org; Tue, 16 Jun 2015 11:08:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1Z4sTS-0003ta-89
	for grub-devel@gnu.org; Tue, 16 Jun 2015 11:08:30 -0400
Received: from mail-wg0-x22e.google.com ([2a00:1450:400c:c00::22e]:34564)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1Z4sTS-0003tJ-0s
	for grub-devel@gnu.org; Tue, 16 Jun 2015 11:08:26 -0400
Received: by wgv5 with SMTP id 5so14615971wgv.1
	for <grub-devel@gnu.org>; Tue, 16 Jun 2015 08:08:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=oJBqB6FCmiJpxkRasDeIh/05eALlr4Yw4smeJuT4TuE=;
	b=IziCwWk0ioOeF+jet1KI7riYNI1t3iMUZa+KkK2Miz/SJDZX/hnimlmnQxD7k4Qoch
	jIRSw8hayCXlucj2zS6DWDfngYuZZGH+ZWq1BKkD/KGPh68dRE4m8rK1K2p4iWx5Idh4
	hPjY47/HBdn1oSL66DZYSeun55o/74VcTXDRrXpHmLBJuAruwuwrQowemdTP3IRT2iHr
	+0vt5JTg1WrntbqFSkJKpgJ4LATcOaAF2mz8R1k4wbSGP7sHNRLhChAzZCkdZrwsiYPq
	17h2TBCD94sZtEUOm0LtqEDV5UstcbRNjlNdc6C+sjMQkFHN1G8SmuYOEOuTOVBxW/s6
	etLw==
MIME-Version: 1.0
X-Received: by 10.180.11.200 with SMTP id s8mr23690996wib.17.1434467304918;
	Tue, 16 Jun 2015 08:08:24 -0700 (PDT)
Received: by 10.194.188.82 with HTTP; Tue, 16 Jun 2015 08:08:24 -0700 (PDT)
In-Reply-To: <CAA91j0W6otVJ3Wo9K2urTgqWAwf8pagY2xPPVE9pZtrUwRew5w@mail.gmail.com>
References: <CAC5iaNHeZ+NZ8rfu0Y_doZi3Ot2WQpPJXsnU48FCksKa+i4ZZQ@mail.gmail.com>
	<CAEaD8JNRiMJuC4bV_sND6ptwnbbAKnqfPr+uOHT7GjKS_BGCqA@mail.gmail.com>
	<CAA91j0W6otVJ3Wo9K2urTgqWAwf8pagY2xPPVE9pZtrUwRew5w@mail.gmail.com>
Date: Tue, 16 Jun 2015 11:08:24 -0400
Message-ID: <CAC5iaNHjYO7+B9Shc-tTGi4jUXznEjAuBiOgLVECZt7aupnjuA@mail.gmail.com>
Subject: Re: Was there a Wiki on what we can do with GRUB2? And what happened
	to it?
From: Gregg Levine <gregg.drwho8@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22e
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
X-List-Received-Date: Tue, 16 Jun 2015 15:08:31 -0000

Hello!
No argument here. Currently the reason why I asked that question,
isn't asking for a response because I'm not working on that
problem....
-----
Gregg C Levine gregg.drwho8@gmail.com
"This signature fought the Time Wars, time and again."


On Tue, Jun 16, 2015 at 3:41 AM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> On Tue, May 26, 2015 at 1:05 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>> Wiki is gone because of lack of hosting. I still have last dump from it =
but
>> at that point all relevant info is probably in the manual
>>
>
> Should we remove reference to grub.enbug.org from README then?
> Currently this domain does not exist at all.
>
>> Le 12 mai 2015 05:54, "Gregg Levine" <gregg.drwho8@gmail.com> a =C3=A9cr=
it :
>>>
>>> Hello!
>>> I am revisiting an issue that surfaced on or about the beginning of
>>> November of 2008. I found the relevant messages in my Google Mail
>>> store and went over them, I also read the corresponding coreboot
>>> messages from the same period.
>>>
>>> The responding individual then mentions that what I was interested in,
>>> namely using Grub2 to bring up a payload of coreboot as an Elf file
>>> was indeed described on a Wiki. It happens I recall studying the pages
>>> then, but it seems the pages are gone now, although the Archive.org
>>> site may remember them. But I'm asking here first.
>>> -----
>>> Gregg C Levine gregg.drwho8@gmail.com
>>> "This signature fought the Time Wars, time and again."
>>>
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
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

