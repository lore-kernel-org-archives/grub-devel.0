Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me4tR-0005Cc-Lx
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 06:29:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me4tQ-0005CT-25
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:29:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me4tL-0005BJ-Je
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:29:15 -0400
Received: from [199.232.76.173] (port=43678 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me4tL-0005BG-A7
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:29:11 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:63895)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Me4tK-00014I-Ul
	for grub-devel@gnu.org; Thu, 20 Aug 2009 06:29:11 -0400
Received: by bwz22 with SMTP id 22so4624823bwz.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 03:29:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PgGfIHXS3LGth50KQpi4nMlqibwey5U69DYhfz8EtMA=;
	b=frpYni5P4Q9MmEOojtqGIiWIeoQeCYGgeXnkHI6kOx6wAarWfXGWs4cbTNQshlH4WK
	Nsgm1wUvDmoL1sRxJ0NhTEHEEYLsfg1poCPFc+w6Ybai48A8fSpYzq6nhY2h+CncMvSv
	LwCOOJpoBwjGPxlIOkBeSUevelB9ovu/eZdPc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZGhfBeP5bL9RU7lKlf9oWcCxAGoUyagx0EO/xMX25FSEVU2LdwppZ8hBmwGYDd9iL1
	3y9IOFUO3qyKxyvghqvB0uCbupLVBTAVf8L1YghQil+P6ncPusFbKmWKJIhl155hdzCS
	tK6qG9cvZ7FVkx3+66M+g59qOkJsH8CEC2isg=
MIME-Version: 1.0
Received: by 10.204.23.77 with SMTP id q13mr5867201bkb.14.1250764149919; Thu, 
	20 Aug 2009 03:29:09 -0700 (PDT)
In-Reply-To: <200908201222.49118.michael@gorven.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908200938.26095.michael@gorven.za.net>
	<d7ead6de0908200315w75fb7e48wf95786f446f2976d@mail.gmail.com>
	<200908201222.49118.michael@gorven.za.net>
Date: Thu, 20 Aug 2009 12:29:09 +0200
Message-ID: <d7ead6de0908200329t425eafei1c2eb804b1ffcfa8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Thu, 20 Aug 2009 10:29:16 -0000

>>
>> It's also what I meant. Most sysadmins just need someone to blame if
>> it goes wrong.
>
> Oh great, so all we need to provide is someone to blame! Problem solved!
Unfortunately in some cases it's really so. Sometimes it leads to
sysadmins choosing proprietary software not because they believe in
its security but because if something goes wrong they have someone to
sue.

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


