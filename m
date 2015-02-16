Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YNC5I-0002pw-CF
	for mharc-grub-devel@gnu.org; Sun, 15 Feb 2015 22:10:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38563)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YNC5G-0002po-Du
	for grub-devel@gnu.org; Sun, 15 Feb 2015 22:10:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YNC5C-0007yp-8B
	for grub-devel@gnu.org; Sun, 15 Feb 2015 22:10:54 -0500
Received: from mail-pd0-f173.google.com ([209.85.192.173]:46295)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YNC5C-0007yl-3j
	for grub-devel@gnu.org; Sun, 15 Feb 2015 22:10:50 -0500
Received: by pdjy10 with SMTP id y10so32133275pdj.13
	for <grub-devel@gnu.org>; Sun, 15 Feb 2015 19:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=EI25tRyjKOPVP25tYKdFXXBg8YZXY4apoYO5eesA2DE=;
	b=YZJm4bkBBi5Vox8DoyHOjdGIM1c3JuYehAaFYKE8WJPFDcB0AOUoJbqfFAwjGFH8a3
	xm+zuMaf0HxRpS74IbqW8bKx5oRjWBsBHOIoHT+X5IJ7T3xiX4hTE3D9FSj96AfNh3y1
	rpVbkVtKkwAhXKzAmKniriUxhacrpblGXgnrJxiKwIY0jAcPTLqlytEzReYLGoh8J3yA
	kypTAjvAYUZCzozfEU1Z1gfSGpFyuxZqOO5Jp9oGD5z24/7xO2q/hN0ZP+O7eAJwEM58
	zB1p84eihl1mYhAyiEgsNj7Sp0Ti3M0+dqwKpUHl2nGwfkyOpMC+moHu6QldQeWixrmq
	YGgw==
MIME-Version: 1.0
X-Received: by 10.70.128.231 with SMTP id nr7mr36176938pdb.116.1424056248784; 
	Sun, 15 Feb 2015 19:10:48 -0800 (PST)
Received: by 10.70.132.97 with HTTP; Sun, 15 Feb 2015 19:10:48 -0800 (PST)
In-Reply-To: <20150211143400.7e52be2a@opensuse.site>
References: <87wq3s5j49.fsf@gmail.com> <20150211143400.7e52be2a@opensuse.site>
Date: Sun, 15 Feb 2015 22:10:48 -0500
Message-ID: <CAEvUa7mt4jc9Xj7WW2kUje2QWTD0XgJcLXGM_+-gQTAqpur8Mg@mail.gmail.com>
Subject: Re: [PATCH v2] Add a module for retrieving SMBIOS information
From: David Michael <fedora.dm0@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.192.173
Cc: Prarit Bhargava <prarit@redhat.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>,
	Rajat Jain <rajatjain@juniper.net>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Sanjay Jain <sanjayj@juniper.net>, Stu Grossman <grossman@juniper.net>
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
X-List-Received-Date: Mon, 16 Feb 2015 03:10:55 -0000

On Wed, Feb 11, 2015 at 6:34 AM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> =D0=92 Sun, 08 Feb 2015 13:54:46 -0500
> David Michael <fedora.dm0@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> +@item
>> +Specifying @option{-t} will only print entries with a matching @var{typ=
e}.  The
>> +type can be any value from 0 to 255.  Specify a value outside this rang=
e to
>> +match entries with any type.  The default is -1.
>
> I think out of range value should result in error.

Okay, but I think the user should still be able to specify a value
that can remove a previously specified type.  Maybe a separate long
option "--no-type" or a magic value like "-t any"?

>> +  /* Write the entry's mandatory four header bytes. */
>> +  length =3D ptr[1];
>> +  grub_printf ("Entry: Type=3D0x%02x Length=3D0x%02x Handle=3D0x%04x\n"=
,
>> +               ptr[0], length, *(1 + (grub_uint16_t *)ptr));
>
> Could you reverse the order in 1 + (grub_uint16_t *)ptr and in other
> places too?

I'll replace all these pointer casts+dereferences with functions that
avoid alignment issues.

>> +  /* Dump of the formatted area (including the header) in hex. */
>> +  grub_printf (" Hex Dump: ");
>> +  while (length-- > 0)
>> +    grub_printf ("%02x", *ptr++);
>> +  grub_printf ("\n");
>> +
>> +  /* Print each string found in the appended string list. */
>> +  while (ptr[0] !=3D 0 || ptr[1] !=3D 0)
>
> I wonder do we have any ad hoc way to limit it? It looks like Linux
> kernel does more sanity checks and does not blindly trust data.

The entry point structure has a two-byte field for total SMBIOS table
length, so that can put an upper limit on the string sets.

>

Thanks for the detailed review.  I hope to be able to be able to send
a new revision later in the week.

Side note: A new major version of the SMBIOS specification was posted
last week which includes 64-bit addresses and such.  I'm not planning
to try to add this at the moment, unless anyone has a need for it.

Thanks.

David

