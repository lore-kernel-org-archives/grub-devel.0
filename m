Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWXZ2-0007nn-Fk
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 09:56:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWXZ0-0007n5-Mq
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:56:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWXYz-0007mE-20
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:56:46 -0500
Received: from [199.232.76.173] (port=51796 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWXYy-0007m8-RK
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:56:44 -0500
Received: from fg-out-1718.google.com ([72.14.220.152]:33274)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1LWXYy-0007Xh-Cy
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:56:44 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1174791fgb.30
	for <grub-devel@gnu.org>; Mon, 09 Feb 2009 06:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=SSMYcqd0/W9baxoimGokm86wMOlcIYzs92PmWbIi0+c=;
	b=insH0HmxgfDF/e0fMopHsirk+qVyZAozgxtyzfACWCremnlvJ7VCbiU3vatGJT60xf
	VXw6U8TW8X59f07lBCWrynQpMGSzDncvQRS7b2xnewcNSW3blkm+FXxy1g0FMTBeZxFt
	0F70CIxBOszHphBDSAzDBfLkauhgNwJZNQKSY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Y6Z0JEhae3tXOSY3o1JRNipvT2nza0d9M42S8pnKkczKP7Q8HPwrFwGP7cg34JpQRW
	02333iqS12ew4CX/gwRQnk0VhUzPK8gJxcLQS7zXM1QYqNcdmVfiMjaoKfsZLhFYlwUm
	YQuLVb3we7lJbFJf/4uUK/4XU0mw5JAFOLMXU=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.4.2 with SMTP id 2mr1556028fgd.49.1234191402301; Mon, 09 
	Feb 2009 06:56:42 -0800 (PST)
In-Reply-To: <20090209144344.GD4841@thorin>
References: <48f46e890902090424sc91d00eycceea4244d27a3b7@mail.gmail.com>
	<acc911d90902090438l4b7d5822s6ea051c4d81da131@mail.gmail.com>
	<20090209141234.GE4394@thorin>
	<acc911d90902090626h5677d9bbv7c2bfe7758b1e33f@mail.gmail.com>
	<20090209144344.GD4841@thorin>
Date: Mon, 9 Feb 2009 15:56:42 +0100
X-Google-Sender-Auth: 2b70bab5fd770c8e
Message-ID: <a5d587fb0902090656q5872c835sd8c07dd84d962d50@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.efi x86_64 on Apple 64bit efi models - status of testing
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
X-List-Received-Date: Mon, 09 Feb 2009 14:56:46 -0000

2009/2/9 Robert Millan <rmh@aybabtu.com>:
> On Mon, Feb 09, 2009 at 03:26:25PM +0100, step21 wrote:
>> Mmm, I was under the impression I should test at_keyboard.
>
> That'd be because I told you to test at_keyboard ;-)
>
> But I was wrong, as Vesa pointed out the keyboard on Mac hardware is wired
> to the USB controller.
>
>> So usb_keyboard is not loaded
>> automatically or is it?
>
> No.  First we need it to be complete / stable and add support for EHCI
> (btw, anyone feels like writing an EHCI driver?).
>

Is EHCi driver needed for keyboard support?

I was under the impression that keyboards always appear connected to
the low-full speed root hub, not the hihg-speed one.

Thanks

Michal


