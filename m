Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HwybH-0000WM-4z
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2007 06:55:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HwybD-0000UD-62
	for grub-devel@gnu.org; Sat, 09 Jun 2007 06:55:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HwybA-0000TX-Ik
	for grub-devel@gnu.org; Sat, 09 Jun 2007 06:55:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hwyb9-0000TS-CZ
	for grub-devel@gnu.org; Sat, 09 Jun 2007 06:55:11 -0400
Received: from m5-143.126.com ([202.108.5.143])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <bean123@126.com>) id 1Hwyb8-0003uY-HC
	for grub-devel@gnu.org; Sat, 09 Jun 2007 06:55:11 -0400
Received: from localhost (unknown [123.49.203.45])
	by smtp6 (Coremail) with SMTP id wKjSj7ALZgIHh2pGrEkeAg==.48452S2;
	Sat, 09 Jun 2007 18:55:03 +0800 (CST)
Date: Sat, 9 Jun 2007 18:54:49 +0800
From: Bean <bean123@126.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070609105449.GA603@ws3.vdp.com>
References: <20070608040212.GA2257@ws3.vdp.com>
	<20070609053747.GA9868@ws3.vdp.com>
	<8c0c43de0706090001p58ec6fb4nf5d6ed14da6dd4a1@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8c0c43de0706090001p58ec6fb4nf5d6ed14da6dd4a1@mail.gmail.com>
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Coremail-Antispam: 1U3Yxn0WfASr-VFAUDIcSsGvfJTg7C26xCjj4IEI4klw4CSww
	Aac4AC62xK8xCEY4vEwIxC4wC2zVAF1VAY17CE14v26r1j6r15Mx02cVAKzwASzI0EjI02
	j7AqF2xKxwAv7VC0I7IYx2IY67AKxVWUJVWUGwCF72vE52k0Y41lYx0Ex4A2jsIE14v26r
	1j6r4UM7C26IkvcIIF6IxKo4kEV4ylc2IjII80xcxEwVAKI48JM7AC8VAFwI0_Jr0_Gr1l
	b4IE77IF4wAFIxvE14AKwVWUJVWUGwAqx4xG64xvF2IEw4CE5I8CrVC2j2Wlb7Iv0xC_Cr
	UanT9S1TB71UUUUUUa7-sFnT9fnUUI43ZEXa7IUeUCztUUUUUFnT9fnUU==
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Variable assignment not working as expected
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
X-List-Received-Date: Sat, 09 Jun 2007 10:55:16 -0000

On Sat, Jun 09, 2007 at 03:01:12AM -0400, Alex Roman wrote:
> >BTW, i notice that echo.c exists, but no echo.mod is generated.
> 
> Because echo is such a "core" command it is built right into the kernel 
> AFAIK...
> 

But when i try to use it in the grub console, it says unknown command:

grub> echo Hello
error: unknown command `echo'



