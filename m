Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hw0oO-0000bP-4X
	for mharc-grub-devel@gnu.org; Wed, 06 Jun 2007 15:04:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hw0oL-0000aT-Vd
	for grub-devel@gnu.org; Wed, 06 Jun 2007 15:04:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hw0oL-0000a4-A3
	for grub-devel@gnu.org; Wed, 06 Jun 2007 15:04:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hw0oL-0000Zx-4x
	for grub-devel@gnu.org; Wed, 06 Jun 2007 15:04:49 -0400
Received: from 245.red-80-24-127.staticip.rima-tde.net ([80.24.127.245]
	helo=manazas.ensanjose.net) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adrian15@raulete.net>) id 1Hw0oJ-0003gJ-Lc
	for grub-devel@gnu.org; Wed, 06 Jun 2007 15:04:48 -0400
Received: from localhost (manazas.ensanjose.net [127.0.0.1])
	by manazas.ensanjose.net (Postfix) with ESMTP id 5E80FD444E
	for <grub-devel@gnu.org>; Wed,  6 Jun 2007 21:04:45 +0200 (CEST)
Received: from manazas.ensanjose.net ([127.0.0.1])
	by localhost (manazas.ensanjose.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 21216-07 for <grub-devel@gnu.org>;
	Wed, 6 Jun 2007 21:04:45 +0200 (CEST)
Received: from [192.168.1.10] (246.Red-83-38-190.dynamicIP.rima-tde.net
	[83.38.190.246])
	by manazas.ensanjose.net (Postfix) with ESMTP id 098D0D444D
	for <grub-devel@gnu.org>; Wed,  6 Jun 2007 21:04:44 +0200 (CEST)
Message-ID: <4666F73B.5050507@raulete.net>
Date: Wed, 06 Jun 2007 20:04:43 +0200
From: adrian15 <adrian15@raulete.net>
User-Agent: Mozilla Thunderbird 1.0.7 (Windows/20050923)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6
Subject: Grub Loading Linux? kernel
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
X-List-Received-Date: Wed, 06 Jun 2007 19:04:50 -0000

When you boot Grub... it prompts something like:

Grub loading kernel

then you see:

Welcome to GRUB.

and then you see the prompt.

Let's see an irc conversation of the future.

noob> Hey My Grub loads the linux kernel but then nothing happens.
master> noob, if Grub loads the linux kernel then if it does not boot
it's usually a linux kernel problem not a grub one.
noob> What should I do then?
master> Go to #linux channel and ask there please.

The problem here is that user has seen in the screen:

Grub loading kernel
and he has thought that Grub was loading actually his linux kernel what
it isn't true at all.

So... why don't we prompt something like:

	Grub loading...
	or
	Grub loading itself

?


adrian15



