Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CP3EF-0005oT-Uy
	for mharc-grub-devel@gnu.org; Tue, 02 Nov 2004 13:18:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CP3EE-0005no-0u
	for grub-devel@gnu.org; Tue, 02 Nov 2004 13:17:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CP3EC-0005mp-FG
	for grub-devel@gnu.org; Tue, 02 Nov 2004 13:17:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CP3EC-0005mL-C0
	for grub-devel@gnu.org; Tue, 02 Nov 2004 13:17:56 -0500
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CP366-00025q-TO
	for grub-devel@gnu.org; Tue, 02 Nov 2004 13:09:35 -0500
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 8A03B4266; Tue,  2 Nov 2004 19:09:33 +0100 (CET)
Date: Tue, 2 Nov 2004 19:09:33 +0100
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041102180933.GA17476@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <238F4F30-2C82-11D9-8335-000A95A0560C@penguinppc.org>
	<20041102065601.GA7820@artax.karlin.mff.cuni.cz>
	<5B626A3A-2CE1-11D9-8335-000A95A0560C@penguinppc.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5B626A3A-2CE1-11D9-8335-000A95A0560C@penguinppc.org>
User-Agent: Mutt/1.5.6i
Subject: Re: partition map reorganization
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
X-List-Received-Date: Tue, 02 Nov 2004 18:17:58 -0000

> I don't understand what you mean, can you provide an example of how it 
> would be used by arch-neutral code? If you're thinking of something 
> like this:
> 	switch (p->type) {
> 		case DOS_PARTITION:
> 			name = dos_get_name(p);
> 			break;
> 		case APPLE_PARTITION:
> 			name = apple_get_name(p);
> 			break;
> 	}
> ... then that is much better handled by calling through the disk->ops 
> function pointers:
> 	name = grub_partition_get_name(p);

Ok. This was not clear to me. I saw no connection between ops and
struct. So, struct type must be "given" together with ops.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.8382375468



