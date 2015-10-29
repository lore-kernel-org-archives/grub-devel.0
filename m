Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZrrHn-0000Dk-CM
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2015 13:46:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53687)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <christopher.toews@riseup.net>) id 1ZrrHj-00008v-TK
	for grub-devel@gnu.org; Thu, 29 Oct 2015 13:46:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <christopher.toews@riseup.net>) id 1ZrrHf-0004Lu-Er
	for grub-devel@gnu.org; Thu, 29 Oct 2015 13:46:47 -0400
Received: from mx1.riseup.net ([198.252.153.129]:39260)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <christopher.toews@riseup.net>) id 1ZrrHf-0004LX-6N
	for grub-devel@gnu.org; Thu, 29 Oct 2015 13:46:43 -0400
Received: from cotinga.riseup.net (unknown [10.0.1.164])
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
	(Client CN "*.riseup.net",
	Issuer "COMODO RSA Domain Validation Secure Server CA" (verified OK))
	by mx1.riseup.net (Postfix) with ESMTPS id A74481A1A09
	for <grub-devel@gnu.org>; Thu, 29 Oct 2015 10:46:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=riseup.net; s=squak;
	t=1446140802; bh=l3DmQc6tWH/mJrYzDuw6CZukCJc0ngit+ENKdMAFhuk=;
	h=Date:From:To:Subject:In-Reply-To:References:From;
	b=GVQjfWNFlCx7+/RBx15cF45wRtgunHFLzHl11kes0vwYr/5s3/5fel2k1tRMDBQKs
	01zWoYU6ojYVNPAF0AzIYBFFM2VCmtBTSBhU+5bLB2cKwST8Mt1SvwX7amhdAa25ds
	bDnT5Bstx1ns+fqURgW3ylM3uVm7zkH3qQy9cyvk=
Received: from [127.0.0.1] (localhost [127.0.0.1])
	(Authenticated sender: christopher.toews) with ESMTPSA id 8F3A44087A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Date: Thu, 29 Oct 2015 17:46:42 +0000
From: christopher.toews@riseup.net
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Plain dm-crypt
In-Reply-To: <CAEaD8JNPRca4wnFxKPbB7o=D7VBpQ37FYdiQ9XBwYfU+EBvDiA@mail.gmail.com>
References: <b6cd059bd3d21b0b1bdad3ba59a0bdab@riseup.net>
	<CAEaD8JMdVXgY3qXWq8FhYQd3dNUyTsYgo4FiywbN3AXnAjsaFA@mail.gmail.com>
	<7ab66cbf8914b180e21f424fdffbf24b@riseup.net>
	<CAEaD8JNPRca4wnFxKPbB7o=D7VBpQ37FYdiQ9XBwYfU+EBvDiA@mail.gmail.com>
Message-ID: <996b0a0c9f2dba16b7bc6a7eb1414c2c@riseup.net>
X-Sender: christopher.toews@riseup.net
User-Agent: Riseup mail
X-Virus-Scanned: clamav-milter 0.98.7 at mx1.riseup.net
X-Virus-Status: Clean
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 198.252.153.129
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
X-List-Received-Date: Thu, 29 Oct 2015 17:46:49 -0000

On 2015-10-29 08:49, Vladimir 'phcoder' Serbinenko wrote:
> -a already means "all". Having to indicate usb0 manually is already a
> proof that you have an unmarked cryptocontainer. Moreover this line
> exactly illustrates my point: what is usb0 depends on other plugged
> device and even his fast they are and may vary from boot to boot. I'm
> not quite convinced you can deny this line plausibly

No, since I type the line in manually every time, it is not located=20
anywhere for it to be discovered and need denying. I know my system very=20
well. I know if I put one USB drive into a slot, it will be named=20
(USB0). If I plug more than one USB drive into the system, I know what=20
they will be named based on their physical locations.

Look, you can't presume to know my setup better than I do and then try=20
to convince me that I don't require this feature. I understand if it=20
won't be included, but don't hold it out because you think people are=20
too stupid to know how to use it, or worse, because you think people are=20
too stupid to know that they don't need it. There are people who want=20
this feature for good reasons and have the know-how to be able to=20
utilize it. Why can't you just accept that?

Chris

>>=20
>>=20
>> On 2015-10-27 11:10, Vladimir 'phcoder' Serbinenko wrote:
>>>=20
>>> There are patches for it but they will not be integrated as plain
> dm-crypt
>>> has no advantages compared to LUKS and cannot be configured
> reliably when
>>> device names change as they have no UUID
>>> Le 27 oct. 2015 8:20 AM, <christopher.toews@riseup.net> a =C3=A9crit =
:
>>>=20
>>>> Hello;
>>>> I apologize if this question has already been asked. A web search
> didn't
>>>> turn anything up. Are there any plans to include plain dm-crypt
> support in
>>>> a future version of grub?
>>>>=20
>>>> Thank you.
>>>> Chris
>>>>=20
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>=20
>>>=20
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>=20
>>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


