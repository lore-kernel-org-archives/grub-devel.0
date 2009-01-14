Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LNESK-0007SX-GA
	for mharc-grub-devel@gnu.org; Wed, 14 Jan 2009 17:43:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LNESI-0007Ru-Hg
	for grub-devel@gnu.org; Wed, 14 Jan 2009 17:43:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LNESG-0007RD-Qo
	for grub-devel@gnu.org; Wed, 14 Jan 2009 17:43:22 -0500
Received: from [199.232.76.173] (port=52684 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LNESG-0007R8-Mm
	for grub-devel@gnu.org; Wed, 14 Jan 2009 17:43:20 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:54147
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1LNESG-0001y6-8b
	for grub-devel@gnu.org; Wed, 14 Jan 2009 17:43:20 -0500
Received: from pinux (13.60.221.87.dynamic.jazztel.es [87.221.60.13])
	by mail.pina.cat (Postfix) with ESMTP id 82DC328904CA0
	for <grub-devel@gnu.org>; Wed, 14 Jan 2009 23:43:17 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 5C42A4E3D; Wed, 14 Jan 2009 23:43:16 +0100 (CET)
Date: Wed, 14 Jan 2009 23:43:16 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20090114224316.GB19800@pina.cat>
References: <20090113221156.GA23534@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090113221156.GA23534@pina.cat>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext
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
X-List-Received-Date: Wed, 14 Jan 2009 22:43:22 -0000


Hello,

On Jan/13/2009, Carles Pina i Estany wrote:

> I have done a "draft" program (working, not shareable -needs some
> clenaup-, in standalone C) that getting a .mo file and string translates
> the string.

I'm happy to say that I have ported my mo reader to Grub2 (has been
quite easy). I hope that on weekend (Friday evening or Saturday) I will
send the first patch and we can improve it...

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


