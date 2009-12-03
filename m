Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGL0V-0005Z4-03
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 18:22:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGL0S-0005Y4-TH
	for grub-devel@gnu.org; Thu, 03 Dec 2009 18:22:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGL0O-0005Vx-BU
	for grub-devel@gnu.org; Thu, 03 Dec 2009 18:22:40 -0500
Received: from [199.232.76.173] (port=35653 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGL0N-0005Vo-Rl
	for grub-devel@gnu.org; Thu, 03 Dec 2009 18:22:35 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:43342
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NGL0N-0007ge-JF
	for grub-devel@gnu.org; Thu, 03 Dec 2009 18:22:35 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 9A61C28415525
	for <grub-devel@gnu.org>; Fri,  4 Dec 2009 00:22:34 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 39B2D43CBA; Thu,  3 Dec 2009 23:22:43 +0000 (GMT)
Date: Thu, 3 Dec 2009 23:22:43 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091203232243.GB25552@pina.cat>
References: <20091128000948.GA2764@pina.cat> <20091128012417.GA8530@pina.cat>
	<20091128014705.GA9726@pina.cat> <20091128122128.GA18747@pina.cat>
	<20091128190945.GD25683@thorin> <20091129010454.GA10367@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091129010454.GA10367@pina.cat>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: normal_menu.c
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
X-List-Received-Date: Thu, 03 Dec 2009 23:22:41 -0000


Hello,

On Nov/29/2009, Carles Pina i Estany wrote:

> +  grub_printf (_("Failed to boot default entries."));
> +  grub_putchar ('\n');

This is the only string that I've spotted that it's "String\n"
other ones are:
"\nString"
"String\n  "

Up to the discussion in the grub_printfnl I would change it to
grub_printfnl(_("Failed to boot default entries.")); or grub_printf
("Failed to boot default entries.");

Any feedback for the rest of the patch?

Thanks,

-- 
Carles Pina i Estany
	http://pinux.info


