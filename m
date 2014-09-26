Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XXSXb-00031H-AS
	for mharc-grub-devel@gnu.org; Fri, 26 Sep 2014 06:14:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38056)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1XXSXZ-0002zH-Rf
	for grub-devel@gnu.org; Fri, 26 Sep 2014 06:14:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1XXSXZ-0002RT-4z
	for grub-devel@gnu.org; Fri, 26 Sep 2014 06:14:17 -0400
Received: from b.painless.aa.net.uk ([2001:8b0:0:30::51bb:1e34]:37418
	helo=b.b.painless.aa.net.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1XXSXY-0002R0-Vm
	for grub-devel@gnu.org; Fri, 26 Sep 2014 06:14:17 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by b.painless.aa.net.uk with esmtps (TLSv1:AES128-SHA:128)
	(Exim 4.72) (envelope-from <cjwatson@ubuntu.com>) id 1XXSXK-0006cn-O6
	for grub-devel@gnu.org; Fri, 26 Sep 2014 11:14:10 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1XXSXJ-00041C-Ov
	for grub-devel@gnu.org; Fri, 26 Sep 2014 11:14:01 +0100
Date: Fri, 26 Sep 2014 11:14:00 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Disable VSX instruction
Message-ID: <20140926101400.GA14239@riva.ucam.org>
References: <20140925223336.GA24386@beren.chocolate>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20140925223336.GA24386@beren.chocolate>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:8b0:0:30::51bb:1e34
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Sep 2014 10:14:18 -0000

On Thu, Sep 25, 2014 at 07:33:39PM -0300, Paulo Flabiano Smorigo wrote:
> @@ -28,6 +30,14 @@
>  	.globl	start, _start
>  start:
>  _start:
> + _start:
> +
> +    /* Disable VSX instruction */

Isn't the second _start: label here redundant?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

