Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HxQPJ-00032J-PW
	for mharc-grub-devel@gnu.org; Sun, 10 Jun 2007 12:36:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HxQPH-00031Y-LU
	for grub-devel@gnu.org; Sun, 10 Jun 2007 12:36:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HxQPF-00030Y-NT
	for grub-devel@gnu.org; Sun, 10 Jun 2007 12:36:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HxQPF-00030T-Ic
	for grub-devel@gnu.org; Sun, 10 Jun 2007 12:36:45 -0400
Received: from m15-113.126.com ([220.181.15.113])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <bean123@126.com>) id 1HxQPE-00024h-Bu
	for grub-devel@gnu.org; Sun, 10 Jun 2007 12:36:45 -0400
Received: from localhost (unknown [121.51.43.242])
	by smtp5 (Coremail) with SMTP id wKjJDbALCwKUKGxGXumdAg==.35109S2;
	Mon, 11 Jun 2007 00:36:37 +0800 (CST)
Date: Mon, 11 Jun 2007 00:36:20 +0800
From: Bean <bean123@126.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070610163620.GA598@ws3.vdp.com>
References: <20070609045616.GA9839@ws3.vdp.com> <87645x2ebq.fsf@xs4all.nl>
	<20070610034253.GA617@ws3.vdp.com> <87y7is1bt3.fsf@xs4all.nl>
	<20070610120329.GA782@ws3.vdp.com> <20070610151553.GA2640@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070610151553.GA2640@aragorn>
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Coremail-Antispam: 1U3Yxn0WfASr-VFAUDIcSsGvfJTg7C26xCjj4IEI4klw4CSww
	Aac4AC62xK8xCEY4vEwIxC4wC2zVAF1VAY17CE14v26r1j6r15Mx02cVAKzwASzI0EjI02
	j7AqF2xKxwAv7VC0I7IYx2IY67AKxVWUJVWUGwCF72vE52k0Y41lYx0Ex4A2jsIE14v26r
	1j6r4UM7C26IkvcIIF6IxKo4kEV4ylc2IjII80xcxEwVAKI48JM7AC8VAFwI0_Jr0_Gr1l
	b4IE77IF4wAFIxvE14AKwVWUJVWUGwAqx4xG64xvF2IEw4CE5I8CrVC2j2Wlb7Iv0xC_Ar
	UanT9S1TB71UUUUUUa7-sFnT9fnUUI43ZEXa7IUbomh7UUUUUFnT9fnsW5prWkZFyDKw1D
	tw45Zw13XrWrZoXrpFy7GoZ0y392vwn7twn0k3Z2kFW7CFW8K3WFk34rJr1UWanYya17Zr
	Wjkr47uas7GFWkXryFkrWxJF92qw1UArsIvFWr=
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Update for NTFS file system driver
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
X-List-Received-Date: Sun, 10 Jun 2007 16:36:47 -0000

On Sun, Jun 10, 2007 at 05:15:53PM +0200, Robert Millan wrote:
> 
> I noticed that your patch isn't adding ntfs to the utils (grub-probe, etc).
> 
> I'm attaching a fix for that.  ChangeLog entries:
> 
> 	* conf/powerpc-ieee1275.rmk: Add fs/ntfs.c to grub-probe and grub-emu.
> 
> 	* conf/i386-efi.rmk: Likewise. Also remove unused grub-setup definition.
> 
> 	* conf/i386-pc.rmk: Add fs/ntfs.c to grub-probe, grub-emu and
> 	grub-setup.
> 

Thanks for pointing out. I'm still learning about the grub2 architecture, 
sometimes I miss a spot.

Another thing I notice, the blocklist command generate messy result when
compared to GRUB Legacy, is it supposed to be so ?

BTW, is it possible for me to join the GRUB2 development term ? I really
want to help out.

-- 
Bean <bean123@126.com>



