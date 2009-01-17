Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LNzbg-0001Nw-6w
	for mharc-grub-devel@gnu.org; Fri, 16 Jan 2009 20:04:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LNzbe-0001Na-K6
	for grub-devel@gnu.org; Fri, 16 Jan 2009 20:04:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LNzbd-0001NH-Uy
	for grub-devel@gnu.org; Fri, 16 Jan 2009 20:04:10 -0500
Received: from [199.232.76.173] (port=54308 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LNzbd-0001ND-N4
	for grub-devel@gnu.org; Fri, 16 Jan 2009 20:04:09 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:56631
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1LNzbd-0003UG-4H
	for grub-devel@gnu.org; Fri, 16 Jan 2009 20:04:09 -0500
Received: from pinux (unknown [192.168.0.78])
	by mail.pina.cat (Postfix) with ESMTP id 37D00288FBA35
	for <grub-devel@gnu.org>; Sat, 17 Jan 2009 02:04:08 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 7B88069C9; Sat, 17 Jan 2009 02:04:06 +0100 (CET)
Date: Sat, 17 Jan 2009 02:04:06 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20090117010406.GA886@pina.cat>
References: <20090116212812.GA14507@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090116212812.GA14507@pina.cat>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: changing a function pointer in a module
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
X-List-Received-Date: Sat, 17 Jan 2009 01:04:10 -0000


Hello,

On Jan/16/2009, Carles Pina i Estany wrote:

> I'm doing some more gettext stuff. Right now I have (relevant code for
> the problem):

printing &grub_gettext in normal/cmdline.c and gettext/gettext.c shows
that it has a different address, even when I've declared only one time.

I've also tried extern in gettext.c

I will do some more checks (e.g. trying with a simple variable, and
checking if it should be in symlist.c (it's not there because
gensymlist.sh is not copying symbols with * in the name)

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


