Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TRQ2X-0004w1-An
	for mharc-grub-devel@gnu.org; Thu, 25 Oct 2012 12:12:13 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37812)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TRQ2R-0004uL-7H
	for grub-devel@gnu.org; Thu, 25 Oct 2012 12:12:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TRQ2P-00070g-4W
	for grub-devel@gnu.org; Thu, 25 Oct 2012 12:12:07 -0400
Received: from mail-la0-f41.google.com ([209.85.215.41]:43384)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TRQ2O-00070O-SK
	for grub-devel@gnu.org; Thu, 25 Oct 2012 12:12:05 -0400
Received: by mail-la0-f41.google.com with SMTP id p5so1966863lag.0
	for <grub-devel@gnu.org>; Thu, 25 Oct 2012 09:12:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:subject:from:to:date:in-reply-to:references:content-type
	:x-mailer:mime-version:content-transfer-encoding;
	bh=6+x5h4b2CDZsr7GHfeHnkmY26DtCCh3Z1VDcjhKW9+c=;
	b=KbGOmY5r1KDZR64m62zdHOZ9BEd7sPZwxkkfPmuh7iHpG387jRj6XYjteZi/Ss139N
	ede2XmGEzThRSTIi29ynQEBUE0OjErxhS/kSWzZ+4vgQ+IcMpxHZcFzV++WX8rRgQ0XZ
	JPOoWVAhPaNbtK+SW+QghJvhdrDQoO5ClUNsSacaFBmFOCe163SGv48pE+1HVWvF5o0/
	AmKAA9XwYFcVsmEHTLGVirxCAoUlV1RWTvNjHS1BA9rjj6OwqZO9ELKmxuG/Pwafhbd3
	KdNrBFas4DnUViUjYz9kuFpN5fZ+m/2AN/VlNypf+t6VjTj/JiQg+kIyZiFISZNsyemE
	d0yQ==
Received: by 10.152.104.107 with SMTP id gd11mr17833142lab.25.1351181523665;
	Thu, 25 Oct 2012 09:12:03 -0700 (PDT)
Received: from [192.168.10.103] (ppp83-237-3-224.pppoe.mtu-net.ru.
	[83.237.3.224])
	by mx.google.com with ESMTPS id sx3sm6028944lab.9.2012.10.25.09.12.01
	(version=SSLv3 cipher=OTHER); Thu, 25 Oct 2012 09:12:02 -0700 (PDT)
Message-ID: <1351181519.1726.0.camel@opensuse.site>
Subject: Re: Number shortcuts in boot menu?
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Thu, 25 Oct 2012 20:11:59 +0400
In-Reply-To: <50894E52.7080206@gmail.com>
References: <50894E52.7080206@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4 
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.215.41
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
X-List-Received-Date: Thu, 25 Oct 2012 16:12:11 -0000

В Чт., 25/10/2012 в 17:36 +0300, Petteri Pasila пишет:
> Hey,
> 
> Just came to my mind the other day and it doesn't seem like this has 
> already been suggested/rejected at some point.
> 

menuentry --hotkey=1 ...

> So if your example menu looked something like this (the first one 
> obviously being the active one) and your task at hand was to start up 
> Windows for some stupid stupidity that you required it for:
> 
>   => (1) Arch GNU/Linux, with Linux core repo kernel <=
>        (2) Arch GNU/Linux, with Linux core repo kernel (Fallback initramfs)
>        (3) Random OS
>        (4) Another kernel for the random OS
>        (5) Some memtest86+
>        (6) Some other memtest86+
>        (7) Windows 7 (loader) (on /dev/sda2)
> 
> ...then wouldn't it be brilliant to just type the number [7] to 
> accomplish this instead of having to move the selection aaaaall the way 
> to the end with the arrow keys and then like _all_ of that gruesomeness 
> wasn't enough you're even asked to move one of your fingers to press the 
> [Enter] key that's like *miles* away from the arrows your fingers just 
> arrived at? (Sure you can just press the right arrow but let's pretend 
> we didn't know about that, k?) You have to ask yourselves: how dare you 
> do something like this?
> 
> TORTURE IS A CRIME.
> 
>                                      Petteri and his imagination!
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



