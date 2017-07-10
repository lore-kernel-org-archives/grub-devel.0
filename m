Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dUVf0-0001Ll-90
	for mharc-grub-devel@gnu.org; Mon, 10 Jul 2017 06:11:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57317)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1dUVex-0001LU-Ro
	for grub-devel@gnu.org; Mon, 10 Jul 2017 06:11:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1dUVeu-0004mV-NK
	for grub-devel@gnu.org; Mon, 10 Jul 2017 06:11:19 -0400
Received: from smtp.nue.novell.com ([195.135.221.5]:50420)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mchang@suse.com>) id 1dUVeu-0004l5-Bu
	for grub-devel@gnu.org; Mon, 10 Jul 2017 06:11:16 -0400
Received: from emea4-mta.ukb.novell.com ([10.120.13.87])
	by smtp.nue.novell.com with ESMTP (TLS encrypted);
	Mon, 10 Jul 2017 12:11:13 +0200
Received: from linux-9gqx.suse.de (nwb-a10-snat.microfocus.com [10.120.13.201])
	by emea4-mta.ukb.novell.com with ESMTP (TLS encrypted);
	Mon, 10 Jul 2017 11:10:41 +0100
Date: Mon, 10 Jul 2017 18:10:34 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "Knippers, Linda" <linda.knippers@hpe.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"phcoder@gmail.com" <phcoder@gmail.com>,
	"Chang, Clay (HPS OE-Linux TDC)" <clayc@hpe.com>,
	"Ruan, Michael (HPS OE-Linux/VMware TDC)" <michael.ruan@hpe.com>
Subject: Re: [PATCH v2 0/9] Add UEFI HTTP Boot support for IPv4 and IPv6
Message-ID: <20170710101034.GE26571@linux-9gqx.suse.de>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>,
	"Knippers, Linda" <linda.knippers@hpe.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"phcoder@gmail.com" <phcoder@gmail.com>,
	"Chang, Clay (HPS OE-Linux TDC)" <clayc@hpe.com>,
	"Ruan, Michael (HPS OE-Linux/VMware TDC)" <michael.ruan@hpe.com>
References: <1482483252-8710-1-git-send-email-kengyu@hpe.com>
	<TU4PR84MB0254541DEC7F767D9244282BAB7D0@TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM>
	<20170116101219.GO23864@olila.local.net-space.pl>
	<DF4PR84MB010625ECFDF493D2B8AD4559ABD50@DF4PR84MB0106.NAMPRD84.PROD.OUTLOOK.COM>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DF4PR84MB010625ECFDF493D2B8AD4559ABD50@DF4PR84MB0106.NAMPRD84.PROD.OUTLOOK.COM>
User-Agent: Mutt/1.5.24 (2015-08-30)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 195.135.221.5
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 10 Jul 2017 10:11:21 -0000

On Thu, Jul 06, 2017 at 06:52:02AM +0000, Lin, Keng-Yu wrote:
> > Hi Keng-Yu,
> >
> > Sorry for late reply but I clearing my backlog after long vacation.
> >
> >
> > Thank you for doing the work. Unfortunately it is too late to put it into 2.02 release (I hope it will happen at the end of February or at beginning of March). I am adding this patch set to review > after release.
> > Please be patient.
> >
> > Daniel
> 
> Hi Daniel:
>   Wonder if there is any chance to get this patchset moving on.
>   This patchset was well tested on both Qemu/EDK2 and some real HPE ProLiant Gen10 machines.
>   (check the cover letter for more details.)

How many test case did you perform on this patch. More specifically, did you
verify how does it work with existing network commands

 https://www.gnu.org/software/grub/manual/grub.html#Networking-commands

And also environment variables related to network

  https://www.gnu.org/software/grub/manual/grub.html#Network

I think the patch is good at running grub booted directly by UEFI http load
file protocol, assuming the UEFI Handle has configured network protocol down
the road before handing over to grub. But that may not satisfied the user as
they get used to have more than that already.
 
Practically grub can work out more (sophisticated) scenario by exercising the
network commands to configure the network interface one way or the other, and
obviously the patch did not route the same commands to UEFI network stack,
which is regarded as functional regression as it did not apply on UEFI
protocol.

Thanks,
Michael

> 	
>   Let me know if there is anything further I can help. :-)
> 
>   Thanks,
> -kengyu
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

