Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hy7I1-0005Sl-VE
	for mharc-grub-devel@gnu.org; Tue, 12 Jun 2007 10:24:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hy7I0-0005S2-Ey
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:24:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hy7Hx-0005Po-RA
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:24:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hy7Hx-0005Pk-Hr
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:24:05 -0400
Received: from wr-out-0506.google.com ([64.233.184.235])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1Hy7Hx-0002eg-6x
	for grub-devel@gnu.org; Tue, 12 Jun 2007 10:24:05 -0400
Received: by wr-out-0506.google.com with SMTP id 55so1269912wri
	for <grub-devel@gnu.org>; Tue, 12 Jun 2007 07:24:04 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=uFDqqfQfYL03DM1lAa9gb8WjIsEvRCUOj6IaQbg5T8YMB/UDaU6ehezjpuyQz1Ykf3N53S50lRT31IRcUCqTRtNscgnW2b3DwCdoO16zDJ7cY5Nwwv2wTOhh1/owvwyk4tgWeaIVHkTOSWITCx6bW/6QM0MrJ1qoFtNvDtBuG1I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=HlR8o/OI4TYmL56J8e/xeYUcuaBVXsOdpZg1sy9I7X+/8LrrM6m2ue/Yipi0PlQPAH2DuzuVgodKQFX/nUUgZW0ny4Epu0ANJvUOvY3DpvDKXKS0mT1izgCVnlJz2N2ltvalyn9GQKO6FNOvqkMhvnTDK5kF/mQ5Fb0v9hM6A2Y=
Received: by 10.78.156.6 with SMTP id d6mr2702981hue.1181658242182;
	Tue, 12 Jun 2007 07:24:02 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Tue, 12 Jun 2007 07:24:02 -0700 (PDT)
Message-ID: <8c0c43de0706120724s346583a8m6ac16cdd2a190992@mail.gmail.com>
Date: Tue, 12 Jun 2007 10:24:02 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <466E8A04.5060904@raulete.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <466E8A04.5060904@raulete.net>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: how to add a new command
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
X-List-Received-Date: Tue, 12 Jun 2007 14:24:08 -0000

On 12/06/07, adrian15 <adrian15@raulete.net> wrote:
>         Once I write a new command like map.c or pause.c how am I supposed to
> add it to the standard grub?
>         Should I write the makefiles manually?! or should I use some of the .sh
> files at the grub2 source code root folder?

I've been editing the .rmk files in conf/ which should cause the .mk
files to get updated (at least that's my understanding of it, so far).

Make sure the command is placed in the right Makefile... I had the
problem where I was including the command in both grub-emu and
grub/i386-pc and grub-emu didn't link due to undefined symbols
(because those didn't exist in grub-emu).


Cheers!

-- 
Alex Roman <alex.roman@gmail.com>


