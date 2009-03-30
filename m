Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoKSb-000432-Dn
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2009 12:35:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoKSa-00041z-Ge
	for grub-devel@gnu.org; Mon, 30 Mar 2009 12:35:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoKSV-0003vp-GL
	for grub-devel@gnu.org; Mon, 30 Mar 2009 12:35:39 -0400
Received: from [199.232.76.173] (port=51555 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoKSV-0003vQ-44
	for grub-devel@gnu.org; Mon, 30 Mar 2009 12:35:35 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:38235 helo=kirsi1.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1LoKSU-0000LI-HN
	for grub-devel@gnu.org; Mon, 30 Mar 2009 12:35:34 -0400
Received: from [192.168.1.102] (84.248.105.254) by kirsi1.inet.fi (8.5.014)
	id 49CA1E730035B5F4 for grub-devel@gnu.org;
	Mon, 30 Mar 2009 19:35:30 +0300
Message-ID: <49D0F4CA.9050008@nic.fi>
Date: Mon, 30 Mar 2009 19:35:22 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.21 (Windows/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200903292029.26967.okuji@enbug.org>	<20090329.044017.240977477.davem@davemloft.net>	<200903292155.34578.okuji@enbug.org>	<20090329.132416.79693875.davem@davemloft.net>	<49CFDC60.3060706@gmail.com>
	<ca0f59980903300843k3bad3dc2h4dcb3a33bf08ac2f@mail.gmail.com>
In-Reply-To: <ca0f59980903300843k3bad3dc2h4dcb3a33bf08ac2f@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Split of the normal mode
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
X-List-Received-Date: Mon, 30 Mar 2009 16:35:41 -0000

Bean wrote:
> Also, some thoughts about grub2 authority. I do understand the needs
> to keep source clean and safe for a boot loader, but sometimes the
> process just seems too slow. For example, Colin's graphic menu patch
> has been pending for almost half a year. IMO, if a patch implement a
> generally useful feature, have no serious design faults, and don't
> conflict with other parts of grub2, then it's safe to commit. For
> small issues, we could fix it later.

Most of the patches has been already approved with minor changes. Colin
has his commit rights to the repository. If he do not feel like
committing the code in (no time to cleanup or what ever the reason is),
who is anyone else having any say to commit them in?

Of course there is really old version that needs some rewriting after
GSoC there, but other than that it is in my opinion really Colin's
responsibility to contribute/commit the code in.


