Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ipwj7-00084Z-ER
	for mharc-grub-devel@gnu.org; Wed, 07 Nov 2007 21:02:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ipwj5-00081n-S5
	for grub-devel@gnu.org; Wed, 07 Nov 2007 21:02:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ipwj1-0007vC-SE
	for grub-devel@gnu.org; Wed, 07 Nov 2007 21:02:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ipwj1-0007v2-OO
	for grub-devel@gnu.org; Wed, 07 Nov 2007 21:02:31 -0500
Received: from fk-out-0910.google.com ([209.85.128.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1Ipwj0-0003w1-Q2
	for grub-devel@gnu.org; Wed, 07 Nov 2007 21:02:31 -0500
Received: by fk-out-0910.google.com with SMTP id 19so6725fkr
	for <grub-devel@gnu.org>; Wed, 07 Nov 2007 18:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=843M+G3/nx1LhzODbwENLVMIv8atz0v7TFbuxDK7ndI=;
	b=sHRuOxj6z/cc9/MN0BDDBQAXvlyjdOlcT7UKjp8AQ74zjCJNeF4IX/1LYB1ZR3g0BRTA7zWcKf3BUYsRHPkEE9oMXiAZlKjBkUWRaKoCxY4VlPZET5flYAq/MCtNxfUtknaKnE0A0I6C7k/+WdSBAbMFZL97q/Bi0zK4ZXw26rU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=uAh+3FULoKQue6swXaIPWPgbh2NC8Eury6beWbycB0Dg69ZsIMjnEgvjZIPvrOHhKdyy4EEpoDQ42YgEGg4C24zN6AHQRYyN+aJ5gYXci/Tjdpfj7jULVEQkw0QUQd0FIgwptXQiyd2X5ZuyUd5mLAjIV9SsaxP69yVEanYdhvk=
Received: by 10.82.175.17 with SMTP id x17mr53732bue.1194487348243;
	Wed, 07 Nov 2007 18:02:28 -0800 (PST)
Received: by 10.82.181.5 with HTTP; Wed, 7 Nov 2007 18:02:28 -0800 (PST)
Message-ID: <9f50a7a00711071802j2854e42fq300f8ed380317716@mail.gmail.com>
Date: Wed, 7 Nov 2007 20:02:28 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071107205340.GA16687@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20071107205340.GA16687@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix serial console on LinuxBIOS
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
X-List-Received-Date: Thu, 08 Nov 2007 02:02:36 -0000

Does Linux bios only allow for two serial ports? Are theres ports
addresses hard coded into
Linux BIOS?

I also creating all the machine.h for one ifdef is a little much. But
it may be needed. The
ifdef in serial.c should be changed to

#ifdef GRUB_MACHINE_LINUXBIOS
<then do this>
#else
<do what everyone else does>

Also what I don't understand about the current code is that it only
allows for serial ports
that have address 0x0400 and above (I'm guessing that is the c
trickery that is going on
here) when using addr[unit]. And you declare addr is 0x0400.


On Nov 7, 2007 2:53 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
> This patch fixes serial console on LinuxBIOS.
>
> I'd appreciate comments (specially on the <grub/machine/machine.h> addition).
>
> --
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call, if you are unable to speak?
> (as seen on /.)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


