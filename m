Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MKOq3-0003Nr-Bo
	for mharc-grub-devel@gnu.org; Fri, 26 Jun 2009 23:44:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MKOq1-0003MI-TS
	for grub-devel@gnu.org; Fri, 26 Jun 2009 23:44:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MKOpu-0003AE-QX
	for grub-devel@gnu.org; Fri, 26 Jun 2009 23:44:24 -0400
Received: from [199.232.76.173] (port=41239 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MKOpu-00039t-KC
	for grub-devel@gnu.org; Fri, 26 Jun 2009 23:44:18 -0400
Received: from mail-px0-f176.google.com ([209.85.216.176]:43762)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MKOpu-0000Vm-6b
	for grub-devel@gnu.org; Fri, 26 Jun 2009 23:44:18 -0400
Received: by pxi6 with SMTP id 6so2357578pxi.14
	for <grub-devel@gnu.org>; Fri, 26 Jun 2009 20:44:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=wxbKbQmYJzLoWCiHevaHYWXoAcLOCYKdw3pbhgx2xj4=;
	b=KsALzLFm3L9LnO9zRRZpoooNaH62ioJc3VanCx6JL1unDZV7LHXv4Br1W1ElIHGwd3
	WW02Syx9t1gz53o9X5UrzVyLp5uhtASJZsbwtITMYv1JjC+4uz3YHt2lQzr6D4Pb6eLc
	8K0FsyURebzs9GEdtqDjxDXkaWsmEe40vlZdk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=enRXah/DB2m4CeOp8PtPXdXV9Dlw8F3IsWDbf2ksaKbte2q6eenIp2CutrCSUxZIm8
	Z7wNf7UjA5ZrJCWMjXmsWGcWGXYRke7ZdCO1XQW/9ANoEh+jmL0QAHhfGyYLCdbE2vFl
	iYqpmMzNfr/he3hH/qvl55aP0S7ukS7ynGkAU=
MIME-Version: 1.0
Received: by 10.114.53.3 with SMTP id b3mr6930226waa.112.1246074256603; Fri, 
	26 Jun 2009 20:44:16 -0700 (PDT)
In-Reply-To: <1246055521.20234.30.camel@mj>
References: <ca0f59980906240152h161ee8e7y49f0745715e6ff7b@mail.gmail.com>
	<20090624120651.GB1429@thorin>
	<ca0f59980906240513p129ec56ckf5e5e0cc3649a787@mail.gmail.com>
	<1245958276.18261.53.camel@mj>
	<ca0f59980906252013v3e6ff6ffm83ad961be6b9394e@mail.gmail.com>
	<1246055521.20234.30.camel@mj>
Date: Sat, 27 Jun 2009 11:44:16 +0800
Message-ID: <ca0f59980906262044saed2de4y3fbd925ad2bd7dd9@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support splitting SOURCE in multiple rmk files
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
X-List-Received-Date: Sat, 27 Jun 2009 03:44:26 -0000

On Sat, Jun 27, 2009 at 6:32 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Fri, 2009-06-26 at 11:13 +0800, Bean wrote:
>> On Fri, Jun 26, 2009 at 3:31 AM, Pavel Roskin<proski@gnu.org> wrote:
>
>> > While at that, it would be nice to use a special notation for the
>> > partial dependencies.
>> >
>> > Something like:
>> >
>> > aa:+ aa.o
>> > aa:+ bb.o
>>
>> Hi,
>>
>> Is this new syntax for GNU make ? My version report error when using :+ =
.
>
> No. =A0I suggested syntax that would indicate that it's not a complete
> make rule.
>
> If we use Ruby to join the rules, we can replace ":+" with ":" in the
> result.

Hi,

Oh, actually aa: aa.o is already a ruby generated rule, it doesn't
exist in rmk file. The original line from rmk would be something like
this:

aa_SOURCES +=3D aa.c


--=20
Bean


