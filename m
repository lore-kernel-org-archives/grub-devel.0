Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSvvG-0006zY-Or
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 11:36:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSvvF-0006y1-7K
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:36:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSvvE-0006wh-Ed
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:36:32 -0400
Received: from [199.232.76.173] (port=40131 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSvvD-0006wI-Sb
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:36:31 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:34710 helo=kirsi2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KSvvD-0001ds-Du
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:36:31 -0400
Received: from [127.0.0.1] (88.193.32.97) by kirsi2.inet.fi (8.5.014)
	id 488DC54E0098C40D for grub-devel@gnu.org;
	Tue, 12 Aug 2008 18:36:29 +0300
Message-ID: <48A1ADFE.8000404@nic.fi>
Date: Tue, 12 Aug 2008 18:36:30 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1218555015.1604.6.camel@fz.local>
In-Reply-To: <1218555015.1604.6.camel@fz.local>
X-Enigmail-Version: 0.95.6
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] change grub_print_error to use stderr for the utils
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
X-List-Received-Date: Tue, 12 Aug 2008 15:36:33 -0000

Felix Zielcke wrote:
> Here's now the patch Robert requested.
> grub_print_error shouldn't use stdout for the utils.

> +#ifdef GRUB_UTIL
> +	fprintf (stderr, "error: %s\n");
> +#else
>          grub_printf ("error: %s\n", grub_errmsg);
> +#endif

There is at least bug here....


