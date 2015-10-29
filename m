Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zrfh5-0002EF-Ac
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2015 01:24:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43293)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <christopher.toews@riseup.net>) id 1Zrfh2-0002E8-Vp
	for grub-devel@gnu.org; Thu, 29 Oct 2015 01:24:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <christopher.toews@riseup.net>) id 1Zrfh1-0001X7-VZ
	for grub-devel@gnu.org; Thu, 29 Oct 2015 01:24:09 -0400
Received: from mx1.riseup.net ([198.252.153.129]:37048)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <christopher.toews@riseup.net>)
	id 1Zrfgw-0001WI-C1; Thu, 29 Oct 2015 01:24:02 -0400
Received: from cotinga.riseup.net (unknown [10.0.1.164])
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
	(Client CN "*.riseup.net",
	Issuer "COMODO RSA Domain Validation Secure Server CA" (verified OK))
	by mx1.riseup.net (Postfix) with ESMTPS id C3E271A21AD;
	Wed, 28 Oct 2015 22:24:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=riseup.net; s=squak;
	t=1446096241; bh=FfXkdtT4Vf5Snxh/k9iatRNOeNrvd/7rgdxXEp4XXgw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=c+t4HmeOa53uPhtUnd1qku7ZbxT04W3gKZxp8yOGCVievh/xkFP7p3EIgu5bsdJfN
	AEjCsVwxEi4iNIjpd3WqO1HlKdbDX4/rFZMfIifVhs+LzHFWkMDxSlZE25b/WIHfDg
	98Fxp3lTPwZDm6VQrJ0mN8/pGIiniQS1599a0rQg=
Received: from [127.0.0.1] (localhost [127.0.0.1])
	(Authenticated sender: christopher.toews) with ESMTPSA id ABAC7403AA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Date: Thu, 29 Oct 2015 05:24:00 +0000
From: christopher.toews@riseup.net
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Plain dm-crypt
In-Reply-To: <CAEaD8JMdVXgY3qXWq8FhYQd3dNUyTsYgo4FiywbN3AXnAjsaFA@mail.gmail.com>
References: <b6cd059bd3d21b0b1bdad3ba59a0bdab@riseup.net>
	<CAEaD8JMdVXgY3qXWq8FhYQd3dNUyTsYgo4FiywbN3AXnAjsaFA@mail.gmail.com>
Message-ID: <7ab66cbf8914b180e21f424fdffbf24b@riseup.net>
X-Sender: christopher.toews@riseup.net
User-Agent: Riseup mail
X-Virus-Scanned: clamav-milter 0.98.7 at mx1.riseup.net
X-Virus-Status: Clean
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 198.252.153.129
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
	grub-devel-bounces+christopher.toews=riseup.net@gnu.org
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
X-List-Received-Date: Thu, 29 Oct 2015 05:24:10 -0000

Actually, plain dm-crypt has one distinct advantage to LUKS, and that is=20
one of plausible deniability. In some countries, you can be=20
court-ordered to decrypt the contents of a device if it can be proven=20
that encrypted contents exist. With LUKS, there is no denying it; with=20
plain dm-crypt and its lack of an encryption header, the device could=20
just as well have been overwritten with random data.

I boot my OS off of an encrypted thumb drive in libreboot using=20
"cryptomount -a (usb0)", so UUIDs don't matter to me at all. I=20
understand that for most users, this will not be the case, but I'm sure=20
that there are enough of us out there who could really make use of this=20
feature.

Also, for those like myself who want this feature for reasons of=20
plausible deniabilty, patching it ourselves is not an option, as going=20
to that length to include the feature would indicate that we are most=20
likely using it, thus throwing plausible deniability out the window. In=20
other words, to keep it plausible, it would have to be a stock feature=20
across the board.

Chris

On 2015-10-27 11:10, Vladimir 'phcoder' Serbinenko wrote:
> There are patches for it but they will not be integrated as plain=20
> dm-crypt
> has no advantages compared to LUKS and cannot be configured reliably=20
> when
> device names change as they have no UUID
> Le 27 oct. 2015 8:20 AM, <christopher.toews@riseup.net> a =C3=A9crit :
>=20
>> Hello;
>> I apologize if this question has already been asked. A web search=20
>> didn't
>> turn anything up. Are there any plans to include plain dm-crypt=20
>> support in
>> a future version of grub?
>>=20
>> Thank you.
>> Chris
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


