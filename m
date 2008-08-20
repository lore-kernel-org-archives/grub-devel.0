Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KVjxa-0005ba-NS
	for mharc-grub-devel@gnu.org; Wed, 20 Aug 2008 05:26:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KVjxY-0005Xz-Bi
	for grub-devel@gnu.org; Wed, 20 Aug 2008 05:26:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KVjxW-0005WF-EJ
	for grub-devel@gnu.org; Wed, 20 Aug 2008 05:26:31 -0400
Received: from [199.232.76.173] (port=41413 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KVjxW-0005Vw-8a
	for grub-devel@gnu.org; Wed, 20 Aug 2008 05:26:30 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:57041
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KVjxV-0006U8-Qi
	for grub-devel@gnu.org; Wed, 20 Aug 2008 05:26:30 -0400
Received: from pinux (86.81.221.87.dynamic.jazztel.es [87.221.81.86])
	by mail.pina.cat (Postfix) with ESMTP id 5D6A0288FBA35
	for <grub-devel@gnu.org>; Wed, 20 Aug 2008 11:26:28 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id A31C55474; Wed, 20 Aug 2008 11:26:25 +0200 (CEST)
Date: Wed, 20 Aug 2008 11:26:25 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080820092625.GA7999@pina.cat>
References: <20080817130119.GA22343@pina.cat> <877iaf20jx.fsf@xs4all.nl>
	<20080817142916.GB28198@pina.cat>
	<20080817153719.GC9696@thorin> <20080817191129.GA4789@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080817191129.GA4789@pina.cat>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Replace magic numbers by constants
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
X-List-Received-Date: Wed, 20 Aug 2008 09:26:32 -0000


Hola,

On Aug/17/2008, Carles Pina i Estany wrote:


> > When reading the subject I thought it was the other way around.  Would
> > something like:
> > 
> >   "replace hardcoded numbers with macros"
> > 
> > or
> > 
> >   "macroify numbers"
> 
> Ok:
> 
> --------
> 2008-08-17  Carles Pina i Estany  <carles@pina.cat>
> 
>         * menu/normal.c (run_menu): Replace hardcoded numbers with macros
> 	(16 for GRUB_TERM_UP and 14 for GRUB_TERM_DOWN)
> --------
> 
> > etc, make it more clear?
> 
> An English note: In my previous mail I've confused "change ... by" 
> with "change ... for" :-)

any other change is needed? (patch or changelog) or patch is not needed
and then i will forget about it :-)

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


