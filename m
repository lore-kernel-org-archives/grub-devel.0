Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CIqHO-0003NU-JW
	for mharc-grub-devel@gnu.org; Sat, 16 Oct 2004 11:15:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CIqHM-0003Mh-Ka
	for grub-devel@gnu.org; Sat, 16 Oct 2004 11:15:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CIqHM-0003MN-1D
	for grub-devel@gnu.org; Sat, 16 Oct 2004 11:15:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CIqHL-0003MD-SZ
	for grub-devel@gnu.org; Sat, 16 Oct 2004 11:15:31 -0400
Received: from [207.217.120.133] (helo=asmtp-a063f31.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CIqA6-0007vh-8o
	for grub-devel@gnu.org; Sat, 16 Oct 2004 11:08:02 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by asmtp-a063f31.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1CIqA4-0005kn-Ro
	for grub-devel@gnu.org; Sat, 16 Oct 2004 08:08:00 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87mzynj9ak.fsf@marco.marco-g.com>
References: <20041016004802.GA13232@miracle> <87mzynj9ak.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <28ED5A02-1F85-11D9-8A15-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 16 Oct 2004 10:07:56 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec795850b35331f21431c1da02a3ed7744ab350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [ppc patch] ASFLAGS and CFLAGS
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
X-List-Received-Date: Sat, 16 Oct 2004 15:15:33 -0000

On Oct 16, 2004, at 4:34 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> I haven't yet resolved the genmk.rb issues with listing grubof in
>> sbin_UTILITIES. We don't want grubof to be an "IMAGE", as that does an
>> objcopy -O binary. So I think a new class is required in genmk.rb...
>> perhaps called pkgdata_ELF or so.
>
> Perhaps you can prevent that when using the proper LDFLAGS for grubof
> only.  I prefer that over what you did in this patch, if that also
> fixes the problem.

I don't understand. There are a few problems:
- -msoft-float is missing from COMMON_CFLAGS
- COMMON_ASFLAGS contains C-specific flags (-nostdinc -fno-builtin)
- COMMON_CFLAGS contains assmebly-specific flags (-D__ASSEMBLY__)

My patch addresses all three problems, with the caveat that 
COMMON_ASFLAGS is not actually used yet. To use COMMON_ASFLAGS, we need 
to fix genmk.rb. Changing LDFLAGS would have no effect on the problems 
listed above.

-Hollis



