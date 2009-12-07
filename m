Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHnRg-0006EY-SG
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 18:56:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHnRf-0006DK-3v
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:56:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHnRa-0006CY-BD
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:56:46 -0500
Received: from [199.232.76.173] (port=50928 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHnRa-0006CV-5Z
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:56:42 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:56746)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHnRa-00068E-0T
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:56:42 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NHnRY-0001jN-Uw
	for grub-devel@gnu.org; Mon, 07 Dec 2009 23:56:41 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NHnRY-00037g-00; Mon, 07 Dec 2009 23:56:40 +0000
Date: Mon, 7 Dec 2009 23:56:40 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20091207235640.GM6439@riva.ucam.org>
References: <20091207211100.GA30400@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091207211100.GA30400@pina.cat>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: grub_printf_ and N_
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Dec 2009 23:56:47 -0000

On Mon, Dec 07, 2009 at 09:11:00PM +0000, Carles Pina i Estany wrote:
> +int
> +grub_printf_ (const char *fmt, ...)
> +{
> +  va_list ap;
> +  int ret;
> +
> +  va_start (ap, fmt);
> +  ret = grub_printf (_(fmt), ap);

Doesn't this need to be grub_vprintf?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


