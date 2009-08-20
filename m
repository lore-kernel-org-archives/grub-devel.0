Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeDcx-0002zs-8M
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 15:48:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeDcu-0002x1-3N
	for grub-devel@gnu.org; Thu, 20 Aug 2009 15:48:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeDcp-0002pT-Df
	for grub-devel@gnu.org; Thu, 20 Aug 2009 15:48:47 -0400
Received: from [199.232.76.173] (port=33915 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeDcp-0002p7-8S
	for grub-devel@gnu.org; Thu, 20 Aug 2009 15:48:43 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:52564)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MeDco-0002kE-L3
	for grub-devel@gnu.org; Thu, 20 Aug 2009 15:48:42 -0400
Received: by bwz22 with SMTP id 22so138275bwz.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 12:48:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=2w5Mur8nV6NNlVyANDEmWHII1Z1vCqXoxFfHXjyZxXA=;
	b=FA0cVK52KqbDYMzGWWEkyHVF7gkQSzSVHcWWL57e8kximvUM3UVxl0dQi4v+7UzYp1
	L1AHq/pQr52rjIMjVv8voeTzkqgXNELHFX2rFxiq4z3uKWQjUBt7SEHkzEgKNG2Oyuru
	xE/SL0ZevLrsyCvQsXimJFQ9kmfkLO4pwOPSs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=TPYhdryzc2J6RqM2pCOzSKC7hB2TkJW1r5ritKu6BYkgTsl6l87zseBXsjEp8KTHTv
	nq4h3umJCcNfrt96L4BH76mjuiiWY8OTgqO58C3aTQIUbPPF3YBrziUtlAFBcV3G+L5M
	RKmInbGh0Lv70R/rramdiR0TW8FjErcFgqGnw=
MIME-Version: 1.0
Received: by 10.204.34.20 with SMTP id j20mr169091bkd.57.1250797720478; Thu, 
	20 Aug 2009 12:48:40 -0700 (PDT)
In-Reply-To: <4A8D9776.9030809@own-hero.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908201008.01687.michael@gorven.za.net>
	<a5d587fb0908200120u631f3ae7o8819e12fad3aa042@mail.gmail.com>
	<200908201033.21202.michael@gorven.za.net>
	<a5d587fb0908200358j1a5a279as4175b322361b261b@mail.gmail.com>
	<4A8D7A47.90704@duboucher.eu> <20090820174705.GA18371@thorin>
	<4A8D9776.9030809@own-hero.net>
Date: Thu, 20 Aug 2009 21:48:40 +0200
Message-ID: <d7ead6de0908201248s1c388d74u90faa703adb634aa@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: about smartcards (Re: TPM support status ?)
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
X-List-Received-Date: Thu, 20 Aug 2009 19:48:49 -0000

> The TPM can't modify anything either. A TPM is a _passive_ crypto module.
Even if it's so the question which was specifically discussed in
parallel thread is TCG bootpath which is a bad thing


-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


