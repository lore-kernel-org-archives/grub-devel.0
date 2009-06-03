Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBmrG-0000FJ-Mb
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 05:34:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBmrC-0000Ej-Bk
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:34:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBmr7-0000EG-Nu
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:34:01 -0400
Received: from [199.232.76.173] (port=50533 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBmr7-0000ED-FI
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:33:57 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:51856)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MBmr7-0001Ts-2Y
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:33:57 -0400
Received: by bwz5 with SMTP id 5so9504108bwz.42
	for <grub-devel@gnu.org>; Wed, 03 Jun 2009 02:33:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Y1cqJSNLSAo9dJDPLvsLaxUslDw61LixrOeOJwc+K2Q=;
	b=HoYJ9dCpy/iWUe7mwS7kQXw6k3+g8fCx9ktDVSE30Vq/nfrR7IFK29kN4h/QQHuSVs
	Tg1dOkBrxaoG0Rvpq0RAgFK610meV3HEkINuNnP3+oyqdY5WK9lLBQR+LsaCEheVIAeX
	0zO+0eF/MIt1CpaK6F1gJT8hHVrSHYiPqUjwE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=RMTMxcRqOm3nFKktPpV0mb269h/zpUrj3C7ko7zZzOjmRUA1pqvN4CY6i/5kFL5IPf
	w+ZALF9NDO9XajLf5H2H9hGmknWJI/n5zq4tHau5ZMuPr/KpVrVFXUnEkx8TRrd5kRtO
	6MRoku00j1DZepLMcjzCsxl13qIzeQmn2nfpM=
MIME-Version: 1.0
Received: by 10.204.31.78 with SMTP id x14mr724750bkc.3.1244021635901; Wed, 03 
	Jun 2009 02:33:55 -0700 (PDT)
In-Reply-To: <87zld9l1il.fsf@tac.ki.iif.hu>
References: <87ab5ap7wr.fsf@tac.ki.iif.hu>
	<d7ead6de0905181236wf533e40l860506e79c8b765c@mail.gmail.com>
	<87zld9l1il.fsf@tac.ki.iif.hu>
Date: Wed, 3 Jun 2009 11:33:55 +0200
Message-ID: <d7ead6de0906030233s33354e8esbe8bb0a2bbe73a34@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: porting Grub to Xen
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
X-List-Received-Date: Wed, 03 Jun 2009 09:34:03 -0000

>
> Neither have I, but xen-devel says MiniOS is BSD, and should be
> acceptable for Grub.
If it's under MIT or new BSD license it is. However no code with
unclear licensing can be used in grub2
>
>> Also it's much better in licensing and technical point of view to do
>> it from scratch: it usually results in a much cleaner code and it's
>> not encumbered by additional clauses
>
> Like I said, realistically I'm rather far from being able to implement
> this from scratch.  Unless a low-level expert lays down the
> groundwork, I'll have to go back bolting the "kexec" code unto
> grub-emu and running that.
>
> Actually, I wonder if Grub could do any better booting paravirtual
> domains: you said Grub already knows how to boot Linux, it's even
> multiboot compliant, but I'm not sure that really helps much in this
> situation, where it has to replace a PV image with another.
It really depends on how much xen is similar to normal environment.
Unfortunately I have no deep knowledge of xen
> --
> Thanks,
> Feri.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


