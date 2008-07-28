Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KNXt7-0002cH-RV
	for mharc-grub-devel@gnu.org; Mon, 28 Jul 2008 14:56:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KNXt4-0002aJ-Ve
	for grub-devel@gnu.org; Mon, 28 Jul 2008 14:56:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KNXt1-0002Y8-9h
	for grub-devel@gnu.org; Mon, 28 Jul 2008 14:56:02 -0400
Received: from [199.232.76.173] (port=52617 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KNXt1-0002Y3-2p
	for grub-devel@gnu.org; Mon, 28 Jul 2008 14:55:59 -0400
Received: from moutng.kundenserver.de ([212.227.126.179]:53479)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KNXt0-0001ZF-GK
	for grub-devel@gnu.org; Mon, 28 Jul 2008 14:55:58 -0400
Received: from [85.180.47.73] (e180047073.adsl.alicedsl.de [85.180.47.73])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1KNXso25ze-0000pW; Mon, 28 Jul 2008 20:55:46 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200807281441.29191.Chris.Knadle@coredump.us>
References: <200804131734.50447.Chris.Knadle@coredump.us>
	<200807251909.34724.Chris.Knadle@coredump.us>
	<1217188425.15683.17.camel@fz-deb.local>
	<200807281441.29191.Chris.Knadle@coredump.us>
Content-Type: text/plain
Date: Mon, 28 Jul 2008 20:55:48 +0200
Message-Id: <1217271348.4016.80.camel@fz-deb.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+w5cFIBCIauUoe5/MrVMKfPIe5DYy9FZ6EEDT
	d0tVaKCzkxRKagYEUkvxX/WwNfMizU0KS5kwMgqGBdV0B4X4LX
	RjsBZNSwShJqqnqA46gyCJkB0278pT7
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: grub-probe fails to find PC partition due to Apple disklabel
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
X-List-Received-Date: Mon, 28 Jul 2008 18:56:03 -0000

Am Montag, den 28.07.2008, 14:41 -0400 schrieb Chris Knadle:

> 
>    However on the last test I did make an error and left out the -d option to 
> grub-probe, and that's required for the grub-probe to succeed, so 
> unfortunately the output I posted is erroneous.
>    A new one is attached which has Robert's patch applied -- it does succeed 
> in finding the partition, but unfortunately we can't fix the problem this way 
> because I believe it makes Apple partition detection *always* fail.
> 
Urgs, yeah didn't see that.
You have to use -d if you give a device.
Why do you think that with this it will always fail?
Maybe you can try this out? :)




