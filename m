Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKKv7-0003PJ-0r
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 16:56:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKKv5-0003P7-Hu
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:56:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKKv2-0003OZ-S5
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:56:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKKv2-0003OU-L8
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:56:32 -0500
Received: from kollasch.net ([168.103.54.221] helo=mail.kollasch.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jakllsch@kollasch.net>) id 1JKKv2-0006oJ-4Z
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:56:32 -0500
Received: from kirkkit.kollasch.net (unknown
	[IPv6:2002:a867:36dd:1:216:3eff:fed1:27c5])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	(Authenticated sender: jakllsch@KOLLASCH.NET)
	by mail.kollasch.net (Postfix) with ESMTP id 99EE73C126
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 21:55:11 +0000 (UTC)
Date: Wed, 30 Jan 2008 15:55:59 -0600
From: jakllsch@kollasch.net
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080130215559.GC1341@kirkkit.kollasch.net>
References: <1201378308.10461.10.camel@k9.localnet>
	<20080127085650.GB11381@thorin>
	<20080129053051.GY1341@kirkkit.kollasch.net>
	<20080129134707.GF27435@thorin>
	<20080130003750.GB1341@kirkkit.kollasch.net>
	<20080130132314.GA15277@thorin>
	<1201701103.17791.9.camel@k9.localnet>
	<20080130140017.GA16576@thorin> <fnq94r$9fc$1@ger.gmane.org>
	<1201720010.27623.26.camel@k9.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1201720010.27623.26.camel@k9.localnet>
User-Agent: Mutt/1.5.16 (2007-06-09)
X-detected-kernel: by monty-python.gnu.org: NetBSD 3.0 (DF)
Subject: Re: Compiling grub2 on *BSD?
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
X-List-Received-Date: Wed, 30 Jan 2008 21:56:35 -0000

On Wed, Jan 30, 2008 at 11:06:50AM -0800, walt wrote:
> 
> You can tell I'm desperate because I'm putting -lgcc everywhere I can
> think of.  Here is the symbol in libgcc.a:

I (like I found in pkgsrc-wip/grub2) am using a fake __enable_execute_stack(),
-lgcc isn't necessary.

	Jonathan Kollasch


