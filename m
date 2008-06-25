Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBRzJ-0006Gq-OR
	for mharc-grub-devel@gnu.org; Wed, 25 Jun 2008 06:12:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBRzF-0006Fo-KA
	for grub-devel@gnu.org; Wed, 25 Jun 2008 06:12:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBRzB-0006Eb-CR
	for grub-devel@gnu.org; Wed, 25 Jun 2008 06:12:23 -0400
Received: from [199.232.76.173] (port=43560 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBRzA-0006ES-8h
	for grub-devel@gnu.org; Wed, 25 Jun 2008 06:12:20 -0400
Received: from smtp-vbr5.xs4all.nl ([194.109.24.25]:4056)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KBRz9-0002LG-6N
	for grub-devel@gnu.org; Wed, 25 Jun 2008 06:12:19 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr5.xs4all.nl (8.13.8/8.13.8) with ESMTP id m5PACAxo044438
	for <grub-devel@gnu.org>; Wed, 25 Jun 2008 12:12:13 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<1214339916.16792.1.camel@localhost>
	<ca0f59980806242205u7c58c8b7oab2ebe1bebf5238c@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 25 Jun 2008 12:19:29 +0200
In-Reply-To: <ca0f59980806242205u7c58c8b7oab2ebe1bebf5238c@mail.gmail.com>
	(bean123ch@gmail.com's message of "Wed, 25 Jun 2008 13:05:12 +0800")
Message-ID: <87lk0t7r66.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Wed, 25 Jun 2008 10:12:26 -0000

Bean <bean123ch@gmail.com> writes:

> On Wed, Jun 25, 2008 at 4:38 AM, Javier Mart=EDn <lordhabbit@gmail.com> w=
rote:
>> El mi=E9, 25-06-2008 a las 04:11 +0800, Bean escribi=F3:
>>> 2. Macbook will halt if we disable a20, so I add a new option
>>> --keep-a20 to keep the a20 gate open.
>> Does any OS fail to boot if it has A20 enabled when it is jumped to?
>> AFAIK some BIOS even had an option to enable it at POST time, so I think
>> we should make this new option the default and have an option called
>> "--reset-a20" or something like that.
>
> I don't know of any os that would fail if a20 is enabled. Normally,
> they try to enable it as soon as possible as they need to access upper
> memory. So making it default is not a bad idea.

It's disabled for legacy reasons.  Some old DOS applications expect
addresses to wrap around.  And thus a20 gate should be disabled.

--
Marco



