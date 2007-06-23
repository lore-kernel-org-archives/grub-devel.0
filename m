Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I2822-0001v8-28
	for mharc-grub-devel@gnu.org; Sat, 23 Jun 2007 12:00:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I2820-0001uJ-TW
	for grub-devel@gnu.org; Sat, 23 Jun 2007 12:00:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I281y-0001tF-Sg
	for grub-devel@gnu.org; Sat, 23 Jun 2007 12:00:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I281y-0001tC-IE
	for grub-devel@gnu.org; Sat, 23 Jun 2007 12:00:10 -0400
Received: from m15-111.126.com ([220.181.15.111])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <bean123@126.com>) id 1I281x-000411-7n
	for grub-devel@gnu.org; Sat, 23 Jun 2007 12:00:10 -0400
Received: from localhost (unknown [121.201.44.219])
	by smtp1 (Coremail) with SMTP id wKjJCyXAGBuDQ31G1kGKAg==.47304S2;
	Sun, 24 Jun 2007 00:00:05 +0800 (CST)
Date: Sat, 23 Jun 2007 23:59:36 +0800
From: Bean <bean123@126.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070623155936.GA2417@ws3.vdp.com>
References: <46752D5B.1000001@nic.fi> <87abuqomkl.fsf@xs4all.nl>
	<20070623143127.GA2433@ws3.vdp.com> <871wg2oh8t.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <871wg2oh8t.fsf@xs4all.nl>
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Coremail-Antispam: 1U3Yxn0WfASr-VFAUDIcSsGvfJTg7C26xCjj4IEI4klw4CSww
	Aac4AC62xK8xCEY4vEwIxC4wC2zVAF1VAY17CE14v26r1j6r15Mx02cVAKzwASzI0EjI02
	j7AqF2xKxwAv7VC0I7IYx2IY67AKxVWUJVWUGwCF72vE52k0Y41lYx0Ex4A2jsIE14v26r
	1j6r4UM7C26IkvcIIF6IxKo4kEV4ylc2IjII80xcxEwVAKI48JM7AC8VAFwI0_Jr0_Gr1l
	b4IE77IF4wAFIxvE14AKwVWUJVWUGwAqx4xG64xvF2IEw4CE5I8CrVC2j2Wlb7Iv0xC_Ar
	UanT9S1TB71UUUUUUa7-sFnT9fnUUI43ZEXa7IUjomh5UUUUUFnT9fnsW5prW3Kr15Ww1r
	Kr17Gr18KrWkXoXrpFykXoW5WrZrZ3W7KF92k3WvgF4DGrZayF95Gw18KryUXry8Ka43Xr
	W2vw4rC34vya43XasxG34rX3s7t3yUX3Z7Was8=
X-detected-kernel: Linux 2.4-2.6
Subject: Re: status update for grub 2 developments?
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
X-List-Received-Date: Sat, 23 Jun 2007 16:00:13 -0000

On Sat, Jun 23, 2007 at 04:52:34PM +0200, Marco Gerards wrote:
> Bean <bean123@126.com> writes:
> 
> > On Sat, Jun 23, 2007 at 02:57:30PM +0200, Marco Gerards wrote:
> >> Something I think is important for GRUB 2 is regression testing.  So
> >> we can make sure things like scripting works, filesystems work
> >> correctly, etc.
> >
> > I can't agree more. I think major bug should be fixed as soon as possible,
> > otherwise grub2 wouldn't be that useful.
> 
> BTW, did you notice any major bugs?  Please document them on the
> wiki.  It's not ideal for this, but it is at least something.

I didn't find any major bug, just a few minor ones. For example, the
blocklist command seems to generate messy result when compared to GRUB
Legacy.

btw, I think the wiki is not very convenient, something like a forum would
be much better.

-- 
Bean <bean123@126.com>



