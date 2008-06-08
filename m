Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5PCP-0007GA-Di
	for mharc-grub-devel@gnu.org; Sun, 08 Jun 2008 14:01:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5PCM-0007D8-Iu
	for grub-devel@gnu.org; Sun, 08 Jun 2008 14:00:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5PCK-0007B8-Rr
	for grub-devel@gnu.org; Sun, 08 Jun 2008 14:00:58 -0400
Received: from [199.232.76.173] (port=46652 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5PCK-0007At-MN
	for grub-devel@gnu.org; Sun, 08 Jun 2008 14:00:56 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:37207)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K5PCK-00025d-82
	for grub-devel@gnu.org; Sun, 08 Jun 2008 14:00:56 -0400
Received: by ti-out-0910.google.com with SMTP id u5so508251tia.10
	for <grub-devel@gnu.org>; Sun, 08 Jun 2008 11:00:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Gos+5waPk66GmgNiUPPQAcCiSDiVs07K0Z/Wx9WDaYQ=;
	b=DDIElcnzB94Hjd4UEKiRrJ8xQHse0BcVqA2DQA3P9BafFzNl4SMiQmiKGzDn5CoFio
	Vz2Ez203BsKT8n03NmJjeiSsbwJs7F27oMQS9pCX8E93Rpwzv8dQ9JbaahmBul+2HDbu
	jTMeWy69dstzRnX1nD9CZ8HSDr5+VgO3Tp60I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=RfxDq4vqtBjHYqIsJscVv7YYPtg+FftM5Cj204OFBPsuU6S1F3I1X2/GC2oOaV951F
	mZYFjxXLlryfpx8WVUvgWYghaLXSpZJOiBSrPVoXI3LzZfWxkyeZjU0l7ihY1FMaPRC8
	Gxlzgy7h1h/plWrOXJifp6gbEEEQKQ0JAvk7Q=
Received: by 10.110.84.3 with SMTP id h3mr570910tib.48.1212948054195;
	Sun, 08 Jun 2008 11:00:54 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 8 Jun 2008 11:00:54 -0700 (PDT)
Message-ID: <ca0f59980806081100y220d6a75o758e581f466eba54@mail.gmail.com>
Date: Mon, 9 Jun 2008 02:00:54 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <484C1C05.3030005@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980806071138s51f4ffb3hf1526c7f244c0311@mail.gmail.com>
	<ca0f59980806081008u2c30c544n62ef9d26b878504f@mail.gmail.com>
	<484C1429.4090803@nic.fi>
	<ca0f59980806081035t66eeffa7tbd6c55fb933712ca@mail.gmail.com>
	<484C1C05.3030005@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Can we get video card information in EFI environment ?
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
X-List-Received-Date: Sun, 08 Jun 2008 18:00:59 -0000

On Mon, Jun 9, 2008 at 1:51 AM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrot=
e:
> Bean wrote:
>>
>> I think the vbe driver need to call bios, is there a way to do it direct=
ly
>> ?
>
> Yes, it uses BIOS to determine frame buffer address and setup video mode.
>
>> EFI have uga draw protocol that can do bitblt, but they don't have a
>> method to query low level information like frame buffer address and
>> line length easily.
>
> In EFI you should use this protocol to do drawing to screen. And you do n=
ot
> basicly need that low level information (in GRUB 2).

Yes, I don't need such information to draw in grub2. But I need to
pass them to the linux kernel, otherwise its frame buffer don't work
and you can only seen a scramble screen. Technically, this isn't
grub's fault, but I want to make it work better.

--=20
Bean


