Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CI71B-0005GZ-HU
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2004 10:55:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CI71A-0005GR-Br
	for grub-devel@gnu.org; Thu, 14 Oct 2004 10:55:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CI719-0005GF-V1
	for grub-devel@gnu.org; Thu, 14 Oct 2004 10:55:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CI719-0005GC-R2
	for grub-devel@gnu.org; Thu, 14 Oct 2004 10:55:47 -0400
Received: from [207.217.120.253] (helo=audiogram.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CI6u2-0006KG-A8
	for grub-devel@gnu.org; Thu, 14 Oct 2004 10:48:26 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by audiogram.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1CI6u1-0006hb-M8
	for grub-devel@gnu.org; Thu, 14 Oct 2004 07:48:25 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <D718362E-1C05-11D9-AD2F-000A95A0560C@penguinppc.org>
References: <D718362E-1C05-11D9-AD2F-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <17BF93EC-1DF0-11D9-84B9-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 14 Oct 2004 09:48:21 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79399151e190de41b22386e1e4f69b01e0350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: Re: [ppc] ASFLAGS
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
X-List-Received-Date: Thu, 14 Oct 2004 14:55:48 -0000

On Oct 11, 2004, at 11:18 PM, Hollis Blanchard wrote:

> I'm noticing that COMMON_ASFLAGS in conf/powerpc-ieee1275.rmk is never 
> used (in the .mk file). crt0.S is compiled using CFLAGS just like all 
> the .c files. genmk.rb seems to have code to account for .c vs .S, but 
> it's not working.
>
> It currently reads like this:
> 	COMMON_ASFLAGS = -nostdinc -fno-builtin -D__ASSEMBLY__
>
> The first two flags are inappropriate for assembly files, and nothing 
> uses __ASSEMBLY__ at all... Should COMMON_ASFLAGS be removed entirely?

Okujisan, do you know why genmk.rb isn't using ASFLAGS? It's using 
CFLAGS even for boot/powerpc/ieee1275/crt0.S ... (search for 
"grubof-boot_powerpc_ieee1275_crt0.o:" in conf/powerpc-ieee1275.mk).

-Hollis



