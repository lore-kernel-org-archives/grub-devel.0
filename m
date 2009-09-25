Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrIIB-0004Sd-Hv
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 17:25:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrII9-0004SY-Jk
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:25:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrII4-0004Pu-9V
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:25:24 -0400
Received: from [199.232.76.173] (port=46968 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrII4-0004Pr-4Y
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:25:20 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:38979)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1MrII3-0005Vf-OY
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:25:19 -0400
Received: by bwz20 with SMTP id 20so2513579bwz.42
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 14:25:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=vzxg83cVCRbeXIiqEGFV17sp3hRdEl2XNJGgHT7ARTQ=;
	b=qdmrEI74ukcSesBWdohDhEhQ/0+m+AHxCEOd7zJAj14gQGHabwKLRw0Nbj1uAgMHw8
	ec4QUon1R7pXdebY72IOLz6+RtD2z5uKH5/oYKqpQ+F5899Cb+uCJIw4V7qqMMFJ8AAM
	E49GFbLSwdpq8XD8h6KL8ZXMkawCrRMuRzm8E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=e9hcMsTu8V8bPCSkYYGf76FlhfEPO3VBBzdvkYxx8t8JWKhtElPrcUa1eJFJvYHlC3
	AXL8E/vwa6owYIYAQv034vZ/MhOhwSytn2pJOSBy7DR7teXmhA3cGNWQZV4Z5we3IUhT
	dixIO8TUEok4WJlCaXKXdnecLINV71wRyikTQ=
MIME-Version: 1.0
Received: by 10.86.243.15 with SMTP id q15mr1369160fgh.21.1253913918731; Fri, 
	25 Sep 2009 14:25:18 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.0909251410330.1162@oretfbsg.Jrfg.Fha.PBZ>
References: <ad2655cb0909251407tfa31a95sd5c05f07b6b6aa04@mail.gmail.com>
	<alpine.GSO.2.00.0909251410330.1162@oretfbsg.Jrfg.Fha.PBZ>
Date: Fri, 25 Sep 2009 22:25:18 +0100
Message-ID: <ad2655cb0909251425p5cce9ca1s9c1d3e526c673796@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: 16bit x86 assembler/disassembler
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
X-List-Received-Date: Fri, 25 Sep 2009 21:25:25 -0000

2009/9/25 Seth Goldberg <Seth.Goldberg@sun.com>:
> Hi,
>
> =A0gas supports 16-bit code with .code16 directives. =A0What are you tryi=
ng to
> do?
>

I would like to have some .c code, compile it into 16-bit x86 code. I
then want to look at the resulting 16-bit x86 code with a
disassembler.


