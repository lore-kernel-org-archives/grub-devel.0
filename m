Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EgBf4-00064T-SS
	for mharc-grub-devel@gnu.org; Sat, 26 Nov 2005 20:49:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EgBf3-000644-Jf
	for grub-devel@gnu.org; Sat, 26 Nov 2005 20:49:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EgBf0-000631-II
	for grub-devel@gnu.org; Sat, 26 Nov 2005 20:49:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EgBf0-00062x-E3
	for grub-devel@gnu.org; Sat, 26 Nov 2005 20:48:58 -0500
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EgBf0-0002tf-73
	for grub-devel@gnu.org; Sat, 26 Nov 2005 20:48:58 -0500
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 1E54A7006E
	for <grub-devel@gnu.org>; Sun, 27 Nov 2005 03:48:54 +0200 (EET)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 08292-08 for <grub-devel@gnu.org>;
	Sun, 27 Nov 2005 03:48:53 +0200 (EET)
Received: from [192.168.1.100] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id C4B9A7001B
	for <grub-devel@gnu.org>; Sun, 27 Nov 2005 03:48:53 +0200 (EET)
Message-ID: <43891089.1050403@nic.fi>
Date: Sun, 27 Nov 2005 03:48:57 +0200
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 1.4.1 (Windows/20051006)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <435B72E9.6070603@nic.fi>
	<200511181206.49374.okuji@enbug.org>	<43836C33.5090508@nic.fi>
	<200511252125.29459.okuji@enbug.org>	<4387AC45.20208@nic.fi>
	<20051126153624.3b4f486f@synapse>
In-Reply-To: <20051126153624.3b4f486f@synapse>
X-Enigmail-Version: 0.93.0.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: by lut.fi
Subject: Re: Video subsystem draft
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
X-List-Received-Date: Sun, 27 Nov 2005 01:49:01 -0000

Vincent Pelletier wrote:
> By the way, I think we should start a discussion on the API common to
> all architectures for framebuffer handling.

Currently there is a terminal implementation that uses video subsystem
to render screen. So basicly in every arch there must be a video driver
if you want graphical console.

You can see my current idea how to use video driver in grub wiki:
http://grub.enbug.org/VideoSubsystem

Actual implementation is currently in a bit flux, so I don't want people
to start coding until all really needed features work correctly with one
driver so others can use it as a reference when developing other video
drivers.

If you want to look at you can see current implementation in URL that I
posted day or two ago to list.


