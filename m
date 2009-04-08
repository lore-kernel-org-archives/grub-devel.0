Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrRsj-0007JY-5M
	for mharc-grub-devel@gnu.org; Wed, 08 Apr 2009 03:07:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrRsg-0007JO-TW
	for grub-devel@gnu.org; Wed, 08 Apr 2009 03:07:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrRsb-0007J5-Hp
	for grub-devel@gnu.org; Wed, 08 Apr 2009 03:07:29 -0400
Received: from [199.232.76.173] (port=50360 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrRsb-0007J2-Ba
	for grub-devel@gnu.org; Wed, 08 Apr 2009 03:07:25 -0400
Received: from mx20.gnu.org ([199.232.41.8]:53730)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1LrRsa-0001fY-O6
	for grub-devel@gnu.org; Wed, 08 Apr 2009 03:07:24 -0400
Received: from ti-out-0910.google.com ([209.85.142.190])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LrRsZ-0005ZW-1i
	for grub-devel@gnu.org; Wed, 08 Apr 2009 03:07:23 -0400
Received: by ti-out-0910.google.com with SMTP id y8so2439525tia.10
	for <grub-devel@gnu.org>; Wed, 08 Apr 2009 00:07:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=HLE75UcSDO4duYPLiLLRFiGECQO0llo7uWFHEJ+lXeo=;
	b=klGHl/1Nbjac2KETpp/sAT5IYfNviyFdaiALn97INiwMDrDuZdUG42Cy4rqed8SNW2
	JrSkd60OyNybicFTRmSdgZbDqDJgaBA0OBNGyHPkN9HJZofrVYLxM7qBLd3gHLr68PpE
	yNjGcXVoHpRHVSrl9SZ0kUQ6VEI4QUpx7da2A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=yGMJjSuciA1wigx2FtABxhwn0Kt5RUFMVzZEbxQgUIVezSAWG2WLn51RncMGjC7tgz
	plUYEeArd0WBcFtupzj1yo7x8eZj2XOQcq4XYufgtpgNCqY9YBhMOKqULltS4hsYuWM8
	8d7W/o16EiL/kiivy+AJrOVkJEuvwYTDxtiuE=
MIME-Version: 1.0
Received: by 10.110.28.15 with SMTP id b15mr1368780tib.4.1239174439224; Wed, 
	08 Apr 2009 00:07:19 -0700 (PDT)
In-Reply-To: <7abf96460904072108g4f682722xd441a8cffad4a8ad@mail.gmail.com>
References: <7abf96460904072108g4f682722xd441a8cffad4a8ad@mail.gmail.com>
Date: Wed, 8 Apr 2009 15:07:19 +0800
Message-ID: <ca0f59980904080007mbf6559docdfea248309cad5c@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: GRUB2 - Please add support for 64-bit FreeBSD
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
X-List-Received-Date: Wed, 08 Apr 2009 07:07:31 -0000

On Wed, Apr 8, 2009 at 12:08 PM, Chip Panarchy <forumanarchy@gmail.com> wrote:
> Hello
>
> I've been working out, with Djn (another member of the forum) how to
> install, then subsequently boot to Logical Partitions running FreeBSD.
>
> http://forums.freebsd.org/showthread.php?t=3194&page=2
>
> He has so far worked out that he can add FreeBSD 32-bit to the GRUB
> menu, but he can't seem to add 64-bit FreeBSD to GRUB.
>
> Please add support for 64-bit FreeBSD.

Hi,

grub2 can also load the 4th btx loader, perhaps that's 32-bit ?

-- 
Bean


