Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WPFR5-0007ng-JO
	for mharc-grub-devel@gnu.org; Sun, 16 Mar 2014 14:05:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36702)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1WPFQx-0007ZZ-8g
	for grub-devel@gnu.org; Sun, 16 Mar 2014 14:05:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1WPFQr-0003l7-EP
	for grub-devel@gnu.org; Sun, 16 Mar 2014 14:05:15 -0400
Received: from mail-wg0-x232.google.com ([2a00:1450:400c:c00::232]:33476)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1WPFQr-0003l1-7v
	for grub-devel@gnu.org; Sun, 16 Mar 2014 14:05:09 -0400
Received: by mail-wg0-f50.google.com with SMTP id x13so3760103wgg.21
	for <grub-devel@gnu.org>; Sun, 16 Mar 2014 11:05:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=uKRVZk4mbanSpwm9+0ytJW0NIOmqqTOaeHbwSxl5dKw=;
	b=bjYzzIeVGWznU8+6vPCqvClLcSHHYStObZUH9Ju2Nk938IgDh20dVDGvpneAmAOOZ5
	LPE3AirjJVcZc7djGNuwrV94SCWB+Lmv2/9IPnTMkWCCD03LG95FtBbY2JSbmqQGqbvg
	YGMx3sbVcusNqdxTJ2za0zZrQfYCfpc7Gkax3Y1ywasgUyq1Vj1/XzfkgFd32cITK/3j
	EwXEraQG6Bdlgwq9zZ2/SEfYowAGi7jz4SensSA8Z1d8Ove/c89ufdbbze+uWKHzinD8
	2daikTtDymQrLXCGlN6ARpoG1OIp8hanTuupSp1SNYDmz27RF4cJCFiQFo3EwgbxYED3
	LHig==
X-Received: by 10.194.103.36 with SMTP id ft4mr139660wjb.66.1394993108402;
	Sun, 16 Mar 2014 11:05:08 -0700 (PDT)
Received: from [192.168.10.45] (136.Red-88-21-16.staticIP.rima-tde.net.
	[88.21.16.136])
	by mx.google.com with ESMTPSA id i7sm16590291wib.1.2014.03.16.11.05.06
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 16 Mar 2014 11:05:07 -0700 (PDT)
Message-ID: <5325E7D1.5020100@gmail.com>
Date: Sun, 16 Mar 2014 19:05:05 +0100
From: adrian15 <adrian15sgd@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.3.0
MIME-Version: 1.0
To: Andrey Borzenkov <arvidjaar@gmail.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: How to deal with fatal device seeks?
References: <53253618.6070702@gmail.com>	<5325CBE1.5090302@gmail.com>
	<20140316204341.46f20ebb@opensuse.site>
	<5325DC63.3070405@gmail.com>
In-Reply-To: <5325DC63.3070405@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::232
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 16 Mar 2014 18:05:22 -0000

El 16/03/14 18:16, adrian15 escribió:
> If I try:
>
> ls (hd2,msdos5)/
>
> from a 2.00-15 system mkrescue image (Super Grub2 Disk 2.00s1-beta6) I get:
>
> error: unknown filesystem.
>
> So, it's ok, because it is not a fatal error.
> It would seem that somewhere between 2.00-15 and 2.02~beta2-7 (Debian
> version) the bug arises.
>
> Or maybe the error was before because grub did actually to arise a FATAL
> error and it didn't.

2.00-22 does not have the error.

So it narrows the search between 2.00-22 and 2.02~beta2-7.

adrian15

> Thank you for any indication on how to make more tests.
>
> adrian15

-- 
Support free software. Donate to Super Grub Disk. Apoya el software 
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

