Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HzGna-0003Hj-St
	for mharc-grub-devel@gnu.org; Fri, 15 Jun 2007 14:45:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HzGnZ-0003HS-Ag
	for grub-devel@gnu.org; Fri, 15 Jun 2007 14:45:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HzGnX-0003HG-0D
	for grub-devel@gnu.org; Fri, 15 Jun 2007 14:45:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HzGnW-0003HD-Qq
	for grub-devel@gnu.org; Fri, 15 Jun 2007 14:45:26 -0400
Received: from m15-113.126.com ([220.181.15.113])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <bean123@126.com>) id 1HzGnU-00076x-8X
	for grub-devel@gnu.org; Fri, 15 Jun 2007 14:45:26 -0400
Received: from localhost (unknown [121.201.45.49])
	by smtp5 (Coremail) with SMTP id wKjJDbBbWwI93nJGjOMtBg==.38327S2;
	Sat, 16 Jun 2007 02:45:19 +0800 (CST)
Date: Sat, 16 Jun 2007 02:45:00 +0800
From: Bean <bean123@126.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070615184500.GA609@ws3.vdp.com>
References: <4668259D.9090701@raulete.net> <466D6014.7090205@raulete.net>
	<87ps3xt6w7.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87ps3xt6w7.fsf@xs4all.nl>
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Coremail-Antispam: 1U3Yxn0WfASr-VFAUDIcSsGvfJTRUUUjcCY02Avz4vE14v_Xw
	AFxVCF77xC6IxKo4kEV4ylIxAIcVC2z280aVAFwI0_Jr0_Gr1lnxkEFVAIw20F6cxK64vI
	FxWlx4CE17CEb7AF67AKxVWUJVWUXwCjxxvEw4Wle4C267I2x7xF54xIwI1lYx0E2Ix0cI
	8IcVAFwI0_Jr0_Jr4l4x8a6c8ajcxJMcIj6I8E87Iv67AKxVWUJVW8JwAFxVCaYxvI4VCI
	wcAKzIAtMxkI7II2jI8vz4vEwIxGrwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UM7AC8V
	AFwI0_Jr0_Gr1lb4IE77IF4wAFIxvE14AKwVWUJVWUGwAqx4xG64xvF2IEw4CE5I8CrVC2
	j2Wlc7Ca8VAvwVAKO7xYrVA2I41lc7Ca8VAvwVA2a4k0FcxrMxkFs20EY4vE77kJM7k0a2
	IF6F4Un29KB7ZKAUJUUUUUnxnvy29KBjDU0xZFpf9x07bBMKtUUUUU129KBjvJXoWrZF1f
	CF15WFyUCF4rWF1kGrg_yoW8Jr48p39IgFyfKryDJFW2vw1I9w40qFyFyFWkAw1DGr1Fy3
	48Zwn8Ww1avF4UKF4UuFyUur10vF1jyr4Dt343Ca43uFU==
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: map command for grub2 draft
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
X-List-Received-Date: Fri, 15 Jun 2007 18:45:29 -0000

On Fri, Jun 15, 2007 at 08:22:16PM +0200, Marco Gerards wrote:
> adrian15 <adrian15@raulete.net> writes:
> 
> > adrian15 escribió:
> >> 1st) Where to save an array?
> >> =============================
> >>
> >>     If I mimic the grub legacy map command I need to save an array with the
> >> map definitions.
> >>
> >>     static unsigned short bios_drive_map[DRIVE_MAP_SIZE + 1];
> >>         So that each time I call something like:
> >>     map (hd0) (hd1)
> >>     it modifies this vector.
> >>
> >> Any example on where should I define this vector so that I can use it
> >> from each command ?
> >
> > I ask the question again.
> 
> What is this vector supposed to do?  Do you really need it outside
> map.c?
> 
> Can you describe the design of the map command?

I happen to know something about the map command in GRUB Legacy, it works
by hooking INT 13.

It first reserves a small range of memory from the top of convensional
memory by decreasing value at 0x413, then copy its INT 13 interrupt handler
and the drive map to this area. Finally, it modifies the IVT table so that
INT 13 points to the new handler.

Inside the handler, it uses the drive map to translate the current drive
stored in %dl to the real drive, then jump to the original handler.

-- 
Bean <bean123@126.com>



