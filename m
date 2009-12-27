Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NOqgh-0006UK-GO
	for mharc-grub-devel@gnu.org; Sun, 27 Dec 2009 05:49:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NOqgf-0006Qg-2i
	for grub-devel@gnu.org; Sun, 27 Dec 2009 05:49:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NOqgZ-0006IX-TG
	for grub-devel@gnu.org; Sun, 27 Dec 2009 05:49:24 -0500
Received: from [199.232.76.173] (port=43046 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NOqgZ-0006I8-MF
	for grub-devel@gnu.org; Sun, 27 Dec 2009 05:49:19 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:34679
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NOqgZ-0001gw-8W
	for grub-devel@gnu.org; Sun, 27 Dec 2009 05:49:19 -0500
Received: from pinux (unknown [192.168.0.108])
	by mail.pina.cat (Postfix) with ESMTPA id 294A62894B244
	for <grub-devel@gnu.org>; Sun, 27 Dec 2009 11:49:16 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 68B0E56395; Sun, 27 Dec 2009 10:49:37 +0000 (GMT)
Date: Sun, 27 Dec 2009 11:49:37 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091227104937.GA25228@pina.cat>
References: <20091227001742.GA22136@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091227001742.GA22136@pina.cat>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: lib/arg.c: dynamic newline in help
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
X-List-Received-Date: Sun, 27 Dec 2009 10:49:25 -0000


Hi,

On Dec/27/2009, Carles Pina i Estany wrote:

> Until now the options for the commands has been splitted (using a \n) by
> the developer.

if you want to test the patch, check the output of:
insmod acpi
help acpi

before and after the patch.

Before (at least with the standard terminal text): there are some lines
that doesn't fit in one line and appears not very nice formatted (e.g.
no-ebda). 

With the patch appears like it should appear.

-- 
Carles Pina i Estany
	http://pinux.info


