Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CAF6z-0001Vs-TE
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2004 17:57:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CAF6x-0001Vl-VP
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:57:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CAF6w-0001VL-UW
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:57:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CAF6w-0001VB-Qr
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:57:14 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CAF0v-00042Q-G1
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:51:01 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 4650F3FDE; Wed, 22 Sep 2004 23:48:43 +0200 (CEST)
Date: Wed, 22 Sep 2004 23:48:43 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040922214843.GA20249@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040922204335.GA13571@artax.karlin.mff.cuni.cz>
	<20040922232541.1548e7ee.jrydberg@night.trouble.net>
	<87pt4em1ge.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87pt4em1ge.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.6i
Subject: Re: hostfs patch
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
X-List-Received-Date: Wed, 22 Sep 2004 21:57:16 -0000

> Johan Rydberg <jrydberg@night.trouble.net> writes:
> 
> > Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> wrote:
> >
> > : So here is the promised hosfs patch.
> >
> > One idea: What about adding support from hostfs to, say Bochs, or 
> > a PCC simulator? Then you can run GRUB in its "correct" environment,
> > and still access the host file system.
> 
> That would be really nice and not too hard to do, I guess.
> 
> In that case it should be possible to access fakedisk from outside
> grub-emu in some cases.

Yes, but I have no idea how to do this without hacking the emulators.
That is what I dont want to.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.72674993043



