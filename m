Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VoPwj-0000mY-61
	for mharc-grub-devel@gnu.org; Wed, 04 Dec 2013 22:49:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33093)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1VoPwh-0000m5-D5
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:49:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1VoPwg-0000vp-Ck
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:49:47 -0500
Received: from mail-pd0-x232.google.com ([2607:f8b0:400e:c02::232]:64989)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1VoPwg-0000vc-4z
	for grub-devel@gnu.org; Wed, 04 Dec 2013 22:49:46 -0500
Received: by mail-pd0-f178.google.com with SMTP id y10so23553726pdj.23
	for <grub-devel@gnu.org>; Wed, 04 Dec 2013 19:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=jCuMoExyJuloJGwtjm/tUhfC0r/jDyxz3t8e/2lbz5I=;
	b=LYscU0OJtLpcqYalmavERbRPC06j4zmGQyKTOFA25myAEvcKsg0ub6FMYFB9nO46X8
	PAXdOTxdvBbQmGboajjb0iKp8vx0SY2d9idvuY7wPzfdRetK6pY7xEzGi7Dp+lsACvKZ
	PCwyazICXy5MyjAXvm5s4PqTTAOTA9sSsYomQIQs7/6Q49fppklyZp1HBssCM+Ec0RX5
	ZCvrPdfGTsPaLgXkwM+Wsc+91A9wU3bZJluvLJ/oRKEDIQuBiwdrFkxFvyJ6UO24YUpf
	WQs+bCGIfiulzt2KZi58qysYxcXx8/1Bkaf2/aOdoTd0IRetdmPAwTg9z3C0O3ckR+V8
	Vk0Q==
MIME-Version: 1.0
X-Received: by 10.66.161.194 with SMTP id xu2mr66846230pab.120.1386215384493; 
	Wed, 04 Dec 2013 19:49:44 -0800 (PST)
Received: by 10.69.19.161 with HTTP; Wed, 4 Dec 2013 19:49:44 -0800 (PST)
In-Reply-To: <529FF74B.6090609@gmail.com>
References: <CAHRe4pO9xK8mw5_9o-ucKtwRE3zykosHRQwaFDyOBA+pDwUcww@mail.gmail.com>
	<529FF74B.6090609@gmail.com>
Date: Wed, 4 Dec 2013 22:49:44 -0500
Message-ID: <CAC5iaNFNhMQhqwkfVJauo44QwB2isZm6gO1LZsSt3FtJhT--Mg@mail.gmail.com>
Subject: Re: Built-in module
From: Gregg Levine <gregg.drwho8@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c02::232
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
X-List-Received-Date: Thu, 05 Dec 2013 03:49:48 -0000

Hello!
I quite agree. There's a setting on Google Mail for creating messages
in plain text, please for our sake do so.
-----
Gregg C Levine gregg.drwho8@gmail.com
"This signature fought the Time Wars, time and again."


On Wed, Dec 4, 2013 at 10:47 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Do not use HTML mail on mailing lists. It looks awful and increases
> traffic needlessly.
> On 05.12.2013 04:09, Trinh Van Thanh wrote:
>> Hi all,
>>
>> I see that there is many compiled modules in /boot/grub/. When
>> necessary, it can load by using "insmod" command. But I want to
>> integrate some modules into grub. Is this possible?
>>
>> --
>> *Tr=E1=BB=8Bnh V=C4=83n Th=C3=A0nh*
>>
>> Add: No.5, 64/25 Lane, Phan Dinh Giot Street, Thanh Xuan Dist, Hanoi.
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

