Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VhLsq-00054u-2D
	for mharc-grub-devel@gnu.org; Fri, 15 Nov 2013 11:04:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54778)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1VhLsh-00053L-S1
	for grub-devel@gnu.org; Fri, 15 Nov 2013 11:04:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1VhLsY-00069K-2q
	for grub-devel@gnu.org; Fri, 15 Nov 2013 11:04:27 -0500
Received: from mail-ob0-x22c.google.com ([2607:f8b0:4003:c01::22c]:54295)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1VhLsX-00068D-Ta
	for grub-devel@gnu.org; Fri, 15 Nov 2013 11:04:18 -0500
Received: by mail-ob0-f172.google.com with SMTP id wm4so4001617obc.17
	for <grub-devel@gnu.org>; Fri, 15 Nov 2013 08:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	bh=aYnHPIip5Z47u9e6DuP1SJLsSPn/CqBlq1uES4cISzM=;
	b=PxxVGPeRifWA+LgOpN0+j2z6NNiYeA8zv+9nu9kzYCgC1uom7WyCUyndIh7vETGi0C
	dbBgPsfvowWp2n7Qfr+Z+F604SqUUu0d31AXtMqiSOCzR2qwz4rUYFuwCVAfQPUZRI3N
	lJrC6B4QUAezwtOckFtKMQNKkmlLNPmN1nV0Yb5oFlW1MUc/TQ2zgUErXicr4PyiY4DP
	7gCL0Kp/VoqwqbwVKygSOsD/VUCWFxVVLr+rKtzKOI4FED/4qM4Su3k1QjT0IMQN5ERr
	nER+KSwIQuFjcSoWgP1PYwHNef+Hxqj4ukCrLLTVu9xV9H0HSLXJL8xNhlaWssMaPv+c
	0sYQ==
X-Received: by 10.182.29.33 with SMTP id g1mr7421920obh.59.1384531457220;
	Fri, 15 Nov 2013 08:04:17 -0800 (PST)
Received: from [192.168.0.75] (cpe-72-178-123-130.satx.res.rr.com.
	[72.178.123.130])
	by mx.google.com with ESMTPSA id rl1sm418355oeb.7.2013.11.15.08.04.15
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 15 Nov 2013 08:04:16 -0800 (PST)
Message-ID: <528645FF.6080702@gmail.com>
Date: Fri, 15 Nov 2013 10:04:15 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:13.0) Gecko/20120628 Firefox/13.0.1 SeaMonkey/2.10.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: GRUB Manual Broken Link
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22c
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
X-List-Received-Date: Fri, 15 Nov 2013 16:04:34 -0000

I was notified by the GNU webmaster that he is getting complaints about 
the manual at http://www.gnu.org/software/grub/manual/grub.html having a 
broken link:

http://www.gnu.org/software/grub/manual/multiboot.html#Top

It should be

http://www.gnu.org/software/grub/manual/multiboot/multiboot.html

Although I do update the web information pages, I don't have a way to 
update the main GRUB manual.  I'm not sure, but I think Colin updated 
the current manual (which is still listed as Manual 2.00~rc1).

Can we get this manual updated?

   -- Bruce

