Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5MqG-0008TC-Cp
	for mharc-grub-devel@gnu.org; Sat, 16 May 2009 12:34:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5MqE-0008SQ-O8
	for grub-devel@gnu.org; Sat, 16 May 2009 12:34:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5MqA-0008Qw-AQ
	for grub-devel@gnu.org; Sat, 16 May 2009 12:34:30 -0400
Received: from [199.232.76.173] (port=51486 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5Mq9-0008Qp-Vb
	for grub-devel@gnu.org; Sat, 16 May 2009 12:34:26 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:35656)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M5Mq9-0004mC-Jf
	for grub-devel@gnu.org; Sat, 16 May 2009 12:34:25 -0400
Received: by ewy6 with SMTP id 6so3240877ewy.42
	for <grub-devel@gnu.org>; Sat, 16 May 2009 09:34:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=UoGD32I9j99b1r/cPkGGJcD+Z3IX2C54GUQunNbo0FY=;
	b=A3jdmBcnngNWfMd2++VGhEjaj4zFUB+ooAyP2ETLPwhraqCZyh0nDm7qNCMsNKnQd7
	JZblSsB2Ul0KKNoDBKoZZldZLEDflC6tWBnqHIUg8GlgMXpcTEw41freMetg8rNqAnc9
	K7iQxu5yKpmfJjLcdCeIqGNnXKpmeEkaGxN4k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wDmGB3wPcBr6ELaTo5eni8iqsskViZKH1f41UVyZ1ne8ihUTPgmrMb+FulTqBDUmAV
	UQ1Y3k9uEpk0Pdm3vk//Z1qP07IYBVgCZ6fAZnfn+1/4W1dlTiWUOEyK/8JK9ggautZT
	2AotTVYjN+8v2jPD/yeGDW6JP5BsT1uKBQckE=
MIME-Version: 1.0
Received: by 10.210.18.18 with SMTP id 18mr2348314ebr.31.1242491663826; Sat, 
	16 May 2009 09:34:23 -0700 (PDT)
In-Reply-To: <1242490995.3701.3.camel@fz.local>
References: <1242490995.3701.3.camel@fz.local>
Date: Sat, 16 May 2009 18:34:23 +0200
Message-ID: <d7ead6de0905160934y78a897e6oe36fec51f942c371@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: can't compile r220 because of setjmp.S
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
X-List-Received-Date: Sat, 16 May 2009 16:34:30 -0000

On Sat, May 16, 2009 at 6:23 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Hi list,
>
> r2220 on amd64 fails for me with:
>
> cc -Ilib/i386 -I/tmp/buildd/grub2-1.96+20090516/lib/i386 -I. -I./include =
-I/tmp/buildd/grub2-1.96+20090516/include -Wall -W -DASM_FILE=3D1 =A0 -MD -=
c -o setjmp_mod-lib_i386_setjmp.o /tmp/buildd/grub2-1.96+20090516/lib/i386/=
setjmp.S
> setjmp.S: Assembler messages:
> setjmp.S:33: Error: suffix or operands invalid for `pop'
> setjmp.S:37: Error: suffix or operands invalid for `jmp'
> setjmp.S:55: Error: suffix or operands invalid for `jmp'
It tries to compile 32-bit version. You should say it to take 64-bit
one. I have to go to eat now. When I come back if you haven't done it
yet I'll do it
>
> Both with binutils from Debian sid and experimental
> GNU assembler version 2.19.1 (x86_64-linux-gnu) using BFD version (GNU Bi=
nutils for Debian) 2.19.1
> GNU assembler version 2.19.51 (x86_64-linux-gnu) using BFD version (GNU B=
inutils for Debian) 2.19.51.20090508
>
> I don't know any ASM at all so I can't fix this.
> --
> Felix Zielcke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


