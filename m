Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1cPq-0000mP-4T
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 04:56:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1cPn-0000kx-Vi
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:55:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1cPj-0000kJ-7A
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:55:59 -0400
Received: from [199.232.76.173] (port=33747 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1cPj-0000kB-3f
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:55:55 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:46686)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N1cPi-0002Yn-MT
	for grub-devel@gnu.org; Sat, 24 Oct 2009 04:55:54 -0400
Received: by pwj10 with SMTP id 10so2524814pwj.26
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 01:55:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=YWFGG60Ee8ANmFa6VxtCvirWL+gTZtEZbuIBRG2rZp4=;
	b=h/mmG3eInYYcoOdt7uycGjDRrIV1mGWtD5od/g9ESU/irRuDEFa3kCXwOCXm2cKlBW
	lrVSUijkyZXE30TqKqW1HULTy8KdfImv/7UTyu2xgi7yPTZAru37+cgDqCMngUAhDshZ
	k84yT9/+ult0dTHgG3lP7lwzh9be3ImpnhVPk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=SmuY3x6QEIA4ha9jKkSCj5tjdAQf5CoMm1dCVvAdweDzdAIx6cFyZVYeLcQe6MbyEs
	aN32MA+iQ89pAZqU9o9HiKrWjk7cwwcCjYbLSw6CORgCKp5hVtN7GMoP6vTwOGzsivB3
	pDzqSocIXmhBTnu321UfmIi4fGm2kyfCAP9Ts=
MIME-Version: 1.0
Received: by 10.141.48.9 with SMTP id a9mr1868490rvk.249.1256374552281; Sat, 
	24 Oct 2009 01:55:52 -0700 (PDT)
In-Reply-To: <4116f8730910240142l35f0c204t1c6d5dcb0ca7bcd6@mail.gmail.com>
References: <4116f8730910220433ga7d2237q8a72589713c13d94@mail.gmail.com>
	<4AE0475F.2050107@gmail.com>
	<4116f8730910230653s5f7e2bfatb17668ce91716ec@mail.gmail.com>
	<4AE1C0E3.1090506@gmail.com>
	<4116f8730910240142l35f0c204t1c6d5dcb0ca7bcd6@mail.gmail.com>
Date: Sat, 24 Oct 2009 16:55:52 +0800
Message-ID: <ca0f59980910240155w7561db25mc0dd1a288f352ba3@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Feature Request: 32-bit mem write and 'setpci -s' type command
	in menu.lst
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
X-List-Received-Date: Sat, 24 Oct 2009 08:56:00 -0000

On Sat, Oct 24, 2009 at 4:42 PM, Nando <nando4eva@gmail.com> wrote:
> Hi Vlad,
>
>> > able to do the equivalent of setpci by calculating the addresses
>> > needing memory writes.
>>
>> Except pciconf space
>
> Are you saying that write_dword will not write to pciconf space?

Hi,

write_dword can write to MMIO space. In fact, my initial reason to add
this command is to adjust the video card gart address for EFI.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


