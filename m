Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zr2Di-00023k-0q
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2015 07:15:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51007)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zr2De-00022w-RG
	for grub-devel@gnu.org; Tue, 27 Oct 2015 07:15:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zr2Dd-0000z6-P7
	for grub-devel@gnu.org; Tue, 27 Oct 2015 07:15:10 -0400
Received: from mail-ob0-x234.google.com ([2607:f8b0:4003:c01::234]:33351)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zr2Dd-0000yv-KG
	for grub-devel@gnu.org; Tue, 27 Oct 2015 07:15:09 -0400
Received: by obbwb3 with SMTP id wb3so167831732obb.0
	for <grub-devel@gnu.org>; Tue, 27 Oct 2015 04:15:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=aDKWDDqdqC2YHrleuj+REuE5/MXAi6ZVOUfAl3rCi6E=;
	b=eMvwEez3ncdPCDUdbImQquwoLMVhpf5PJieuakQ06zbKCOgKKgZWrbMMi+8mV5AoGR
	ARFPi8Lc2TRfn6zqIHTDrgqvOpQzZqLAZdQJcMkiMCq76W0RGQKJfQWZetQn403y/POv
	XjjLv8qaQzpGanhYCFBjPMx1lzYs1mvTOKooOseCeXrgw5JYIPBMpqEtCikOcPco/FHb
	TzFoF2n48W2wWzJvSPU3zfmWDNOxMaFNvALOK55998Jss9K+DJuwSmeM0gK1YjVBjbkv
	M2CyCQuZdGuZZJ1TucOc7VW+6MIoZWHSqfBzwDFttbdNLjEcz8kU5YdBMuLHQLGSLUbt
	WnRg==
MIME-Version: 1.0
X-Received: by 10.182.131.228 with SMTP id op4mr27233824obb.3.1445944508957;
	Tue, 27 Oct 2015 04:15:08 -0700 (PDT)
Received: by 10.202.48.141 with HTTP; Tue, 27 Oct 2015 04:15:08 -0700 (PDT)
In-Reply-To: <CAEaD8JMdVXgY3qXWq8FhYQd3dNUyTsYgo4FiywbN3AXnAjsaFA@mail.gmail.com>
References: <b6cd059bd3d21b0b1bdad3ba59a0bdab@riseup.net>
	<CAEaD8JMdVXgY3qXWq8FhYQd3dNUyTsYgo4FiywbN3AXnAjsaFA@mail.gmail.com>
Date: Tue, 27 Oct 2015 14:15:08 +0300
Message-ID: <CAA91j0WBHZ5yHMsBKca59kGNZ7O-4-x645zuuDnoyu3J=hojCA@mail.gmail.com>
Subject: Re: Plain dm-crypt
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::234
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
X-List-Received-Date: Tue, 27 Oct 2015 11:15:12 -0000

On Tue, Oct 27, 2015 at 2:10 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> There are patches for it but they will not be integrated as plain dm-cryp=
t
> has no advantages compared to LUKS and cannot be configured reliably when
> device names change as they have no UUID
>

Still there is real demand. If these patches can be made as
independent module, providing them as part of grub-extra makes sense.

> Le 27 oct. 2015 8:20 AM, <christopher.toews@riseup.net> a =C3=A9crit :
>>
>> Hello;
>> I apologize if this question has already been asked. A web search didn't
>> turn anything up. Are there any plans to include plain dm-crypt support =
in a
>> future version of grub?
>>
>> Thank you.
>> Chris
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

