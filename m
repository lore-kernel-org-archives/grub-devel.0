Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQ2mr-0003e1-35
	for mharc-grub-devel@gnu.org; Mon, 04 Aug 2008 12:19:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQ2mo-0003bW-R9
	for grub-devel@gnu.org; Mon, 04 Aug 2008 12:19:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQ2mn-0003a9-IJ
	for grub-devel@gnu.org; Mon, 04 Aug 2008 12:19:53 -0400
Received: from [199.232.76.173] (port=41494 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQ2mn-0003Zs-8g
	for grub-devel@gnu.org; Mon, 04 Aug 2008 12:19:53 -0400
Received: from qb-out-1314.google.com ([72.14.204.175]:53262)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke87@googlemail.com>) id 1KQ2mm-0000W2-VL
	for grub-devel@gnu.org; Mon, 04 Aug 2008 12:19:53 -0400
Received: by qb-out-1314.google.com with SMTP id d2so2434822qbc.30
	for <grub-devel@gnu.org>; Mon, 04 Aug 2008 09:19:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer
	:content-transfer-encoding;
	bh=ecsAZNCcDtj61KMdCrgCCrU7XVUiq9wiQHhZwMAULtM=;
	b=ph87VMa6cH78TUrS+51P9UbdO+SagR/hKE7hj/fsAfAurKqoAKH6lC6OlY4rdxPd5b
	uApfJTXi1BqVQ8EC1eVH7h+PuuPsxBCCa4DHqW5nUrx4PA87PmbqqLLbyYBkbh6V+Byn
	YUmuOmDekyKlR4Mmy4cXQpCTkTqvbL76GHJk4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer:content-transfer-encoding;
	b=mndPL2ThIYd16LxHY3M4HCF2SkfRNvyoTiBogZtusePcs9GC36mmIgiKJ2/e12j0KY
	zQD9xsKP8gkPtRpUpCWcen1QDmeswE9osA7UUXJg/NcVFyrReuGmXup2bXt2MfdQgKdx
	MyC2I7yw8ClKqL903ZLZBu00Hu/pezlt0AoF0=
Received: by 10.86.96.18 with SMTP id t18mr10499728fgb.78.1217866789934;
	Mon, 04 Aug 2008 09:19:49 -0700 (PDT)
Received: from ?85.180.39.45? ( [85.180.39.45])
	by mx.google.com with ESMTPS id l12sm65274fgb.6.2008.08.04.09.19.47
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 04 Aug 2008 09:19:49 -0700 (PDT)
From: Felix Zielcke <fzielcke87@googlemail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080719140642.GA23265@thorin>
References: <20080719140642.GA23265@thorin>
Content-Type: text/plain
Date: Mon, 04 Aug 2008 18:19:53 +0200
Message-Id: <1217866793.6758.15.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: bug-grub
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
X-List-Received-Date: Mon, 04 Aug 2008 16:19:55 -0000

Hello grub-devels,

Am Samstag, den 19.07.2008, 16:06 +0200 schrieb Robert Millan:
> Hi,
> 
> Marco and I had an interesting discussion about bug-grub today:
> 
> 15:54 < marco_g> nyu: Actually, I rarely look at the BTS
> 15:54 < marco_g> The list is a better way to process patches, IMO.
> 15:55 < nyu> marco_g: bug-grub is rotting
> 15:55 < nyu> we should really consider a list merge
> 15:55 < marco_g> nyu: What do you mean?
> 15:55 < nyu> either that, or get rid of the BTS and bug-grub
> 15:55 < marco_g> nyu: I do not oppose to the latter ;-)
> 15:55 < nyu> marco_g: a BTS *is* useful
> 15:56 < marco_g> nyu: I do not see any email when people post bugs for GRUB 2, is there a way to subscribe?
> 15:56 < marco_g> That would make it more useful to me...
> 15:57 < nyu> marco_g: they go to bug-grub
> 15:57 < marco_g> Oh, I don't read bug-grub
> 15:57 < marco_g> It's for GRUB Legacy as I see it.
> 15:59 < nyu> marco_g: then let's dislodge GRUB Legacy from it
> 16:00 < marco_g> nyu: Good idea, please propose it ;-)
> 
> So this is my lazy way of I'm proposing that :-)
> 
> What does everyone think?
> 


I'd like to bring that topic up again.
I just discovered bts-link [0], which is a nice python thingy to link
the Debian BTS with Upstream's ones, like the savanah one you use (well
better: you have ;))

I personally prefer the Debian way of dealing with bugs.
Everything is handled with Mails, but you have a Website where you can
check _fast_ if things were forgotten.
For you non Debian guys look at [1], that's the PTS (Package Tracking
System), you have a nice bug graph and if you click on the 2 numbers
behind 'All Bugs' you see all opened  and recently bugs (difference
between the 2 numbers displayed are merged and unmerged ones)

I really don't like to dig through the mailling list archives if
something happend with this bug and then needing to bring it up again on
the mailling list just that somebody of you look again at it.

I don't know the Savanah BTS but I assume with the discussion above
between Robert and Marco, I assume it can send mails too.
So please use it :)

[0] http://bts-link.alioth.debian.org/
[1] http://packages.qa.debian.org/g/grub2.html



