Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LmsKw-0002WZ-C2
	for mharc-grub-devel@gnu.org; Thu, 26 Mar 2009 12:21:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LmsKt-0002Vf-TM
	for grub-devel@gnu.org; Thu, 26 Mar 2009 12:21:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LmsKp-0002Tj-74
	for grub-devel@gnu.org; Thu, 26 Mar 2009 12:21:43 -0400
Received: from [199.232.76.173] (port=51719 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LmsKp-0002Td-1n
	for grub-devel@gnu.org; Thu, 26 Mar 2009 12:21:39 -0400
Received: from mx20.gnu.org ([199.232.41.8]:35038)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1LmsKo-000381-Ke
	for grub-devel@gnu.org; Thu, 26 Mar 2009 12:21:38 -0400
Received: from ti-out-0910.google.com ([209.85.142.190])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LmsKn-0004MF-J4
	for grub-devel@gnu.org; Thu, 26 Mar 2009 12:21:37 -0400
Received: by ti-out-0910.google.com with SMTP id y8so353175tia.10
	for <grub-devel@gnu.org>; Thu, 26 Mar 2009 09:21:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=4Q14Ypa05O7Z6BSoz6JFjyaDdSWV3UWRiygSD5IpA9s=;
	b=PKwXp2yKl57NOfv5y7oa7PGvrMPlewqoG3fCi53q1QkEgKQedSsGsAa7pE9hyXZJa1
	dywwDiIPKHTbqdyQNo52Y14LeCdVmgNSPh2wznU9W3qx61xqqKj51g/luw3j2MVeEBGf
	rFt4BAl8iBPwJwlrOEFjUS2Bo64Uc3BEB1iJs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=eHCnjFFyKfPseOKIUm/R6NQzFKZskymjL8zX8gVAjgf/r4PxQlvUxxKQJSpYAuwR2I
	JAhCxi7f6fNFOhmcV4TWAY2xapxIrlLoCjGHM71i1kvLCygcMwGUaJyx2KbM3Cn9LKG5
	sMjSLGUG8vpUI2zRP7B+G1xEud9/9K3hXB8dw=
MIME-Version: 1.0
Received: by 10.110.40.8 with SMTP id n8mr1341089tin.41.1238084495359; Thu, 26 
	Mar 2009 09:21:35 -0700 (PDT)
In-Reply-To: <acc911d90903260909v32628808q2ca057e520050d3@mail.gmail.com>
References: <ca0f59980903210338t7e479dhf2ce69207c450c62@mail.gmail.com>
	<48f46e890903240716x4aec7666i6c256865934dee6e@mail.gmail.com>
	<ca0f59980903250842h658bde1ei15ae90de2c18193c@mail.gmail.com>
	<ca0f59980903252356h38e34110tfb67603ee42a69bf@mail.gmail.com>
	<acc911d90903260909v32628808q2ca057e520050d3@mail.gmail.com>
Date: Fri, 27 Mar 2009 00:21:35 +0800
Message-ID: <ca0f59980903260921n37e73a65g56a0f2f32d7cc265@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] New frame buffer detection algorithm and loadrom
	command for efi platform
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
X-List-Received-Date: Thu, 26 Mar 2009 16:21:44 -0000

On Fri, Mar 27, 2009 at 12:09 AM, step21 <flo@terrorpop.de> wrote:
> hi,
> why did you scrap ivt.bin loading ... seems much more complicated now.
> I'm not sure if I remeber right, but I think ivt.bin worked best for me ...

Hi,

The latest patch support loading file again, but only int10.bin, not
the whole ivt. In fact, I add a shell script grub-dumpbios that does
the job:

sudo grub-dumpbios -o /boot/

It would then save vbios.bin and int10.bin to /boot/ directory, in grub2:

loadbios /boot/vbios.bin /boot/int10.bin

-- 
Bean


