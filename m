Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBziy-0001hc-02
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 19:18:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBziw-0001gH-4D
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:18:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBzir-0001b3-KH
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:18:21 -0400
Received: from [199.232.76.173] (port=56015 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBzir-0001b0-E6
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:18:17 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:60059)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MBzir-0001Yg-2G
	for grub-devel@gnu.org; Wed, 03 Jun 2009 19:18:17 -0400
Received: by bwz5 with SMTP id 5so383130bwz.42
	for <grub-devel@gnu.org>; Wed, 03 Jun 2009 16:18:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=U/4i/DzDcXISU1whzqRyEJ6RSr6NwBoL7jjNRmuc04c=;
	b=AaH2gA9E8wWWOZXB9dVs+hhdB87Yal62J0os1H0hnZWkqPH19YzvuAtQmFwWkbnfqX
	8zaZQO+PXy0wjiXRCxn9T2ULSyBtHbn2T8ltInCfDLiMA8yNZ2A+0a76Pgxhdm+DMivn
	lZ8bT58X1SwJ9XQ5Rr8XuWE3Zl/UhH5dZ1QAY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=emSE8u5WK4rPLEzBggyP81I/RcqqriA9q4vpqIR/2pkYOqjkPp+KgritQy4kNDH+tj
	KjIEs4Jp7R4Kols84zmJLMul6+JTSG2IGZZGhHAob2nxTknY01lR1Db1sNIOi6x1pIs9
	pH2sJB22HEZIhKPDXK4S/TQ0xETPyb1fOMD2Q=
MIME-Version: 1.0
Received: by 10.204.112.205 with SMTP id x13mr1359771bkp.170.1244071095098; 
	Wed, 03 Jun 2009 16:18:15 -0700 (PDT)
In-Reply-To: <200906032352.51827.dron@osrc.info>
References: <200906032352.51827.dron@osrc.info>
Date: Thu, 4 Jun 2009 01:18:15 +0200
Message-ID: <d7ead6de0906031618w56856794pdabc24012964de00@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: multiboot take partial mmap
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
X-List-Received-Date: Wed, 03 Jun 2009 23:18:22 -0000

On Wed, Jun 3, 2009 at 9:52 PM, Andrey Valyaev <dron@osrc.info> wrote:
> Try create gub2 multiboot cd.
> My kernel worked fine with grub-legacy.
>
> But encounter problem.
> kernel receive mmap up to 1meg...
> lsmmap command show full mmap.
>
> multiboot fill mmap over grub_mmap_iterate,
> lsmmap get mmap over grub_machine_mmap_iterate.
>
> May be machine_mmap is better?
It's not. machine_mmap doesn't take into account possible badram and
hooks installed. Be sure to use latest svn and post your exact config
since I didn't have such a problem in my tests
>
> Sometime, kernel, loaded from console, see full mmap.
> from menu always fail.. :(
>
> Help me, please!!!
>
> PS: sorry for bad english.
>
> --
> Andrey Valyaev
> http://mdf-i.blogspot.com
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


