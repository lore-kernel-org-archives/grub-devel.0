Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G9tXN-00080b-W5
	for mharc-grub-devel@gnu.org; Sun, 06 Aug 2006 21:04:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G9tXM-0007x3-Fx
	for grub-devel@gnu.org; Sun, 06 Aug 2006 21:04:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G9tXK-0007v9-SL
	for grub-devel@gnu.org; Sun, 06 Aug 2006 21:04:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G9tXK-0007uv-NI
	for grub-devel@gnu.org; Sun, 06 Aug 2006 21:04:06 -0400
Received: from [207.69.195.64] (helo=pop-knobcone.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1G9tbS-0003IR-Gb
	for grub-devel@gnu.org; Sun, 06 Aug 2006 21:08:22 -0400
Received: from user-0vvde2g.cable.mindspring.com ([63.246.184.80]
	helo=[192.168.0.103])
	by pop-knobcone.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1G9tXJ-0001zG-00
	for grub-devel@gnu.org; Sun, 06 Aug 2006 21:04:06 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20060805123700.GB15721@titanium.v3.ca>
References: <20060805123700.GB15721@titanium.v3.ca>
Content-Type: text/plain
Date: Sun, 06 Aug 2006 20:04:04 -0500
Message-Id: <1154912644.27074.122.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.2 (2.6.2-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: Port to hppa-ipl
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
X-List-Received-Date: Mon, 07 Aug 2006 01:04:08 -0000

On Sat, 2006-08-05 at 05:37 -0700, Jeff Bailey wrote:
> 
> +        fstd,ma %fr12,8(%r19)
> +        fstd,ma %fr13,8(%r19)
> +        fstd,ma %fr14,8(%r19)
> +        fstd,ma %fr15,8(%r19)
> +        fstd,ma %fr16,8(%r19)
> +        fstd,ma %fr17,8(%r19)
> +        fstd,ma %fr18,8(%r19)
> +        fstd,ma %fr19,8(%r19)
> +        fstd,ma %fr20,8(%r19)
> +        fstd     %fr21,0(%r19) 

Are those floating point stores? Is that really needed?

For reference, the PowerPC port builds with -msoft-float, for a couple
reasons:
- there are some PPC without FPUs (though admittedly none that run GRUB
right now)
- on PPC with FPUs, with some firmwares you need to go out of your way
to enable it via assembly in _start

In general it doesn't seem like there's any need for FPU in GRUB, so we
just don't use it.

-Hollis



