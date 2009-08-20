Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me7Lo-0002Hv-KB
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 09:06:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me7Lm-0002HT-Ve
	for grub-devel@gnu.org; Thu, 20 Aug 2009 09:06:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me7Li-0002Ff-7H
	for grub-devel@gnu.org; Thu, 20 Aug 2009 09:06:42 -0400
Received: from [199.232.76.173] (port=46485 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me7Lh-0002FY-Pf
	for grub-devel@gnu.org; Thu, 20 Aug 2009 09:06:37 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:42895)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Me7Lh-00030X-3n
	for grub-devel@gnu.org; Thu, 20 Aug 2009 09:06:37 -0400
Received: by fxm26 with SMTP id 26so4200931fxm.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 06:06:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=N3xd/W7fgI4ote98ObbnbFHFXbM8nC7xlK2FaYvXzBU=;
	b=UbpAL26vU9qp0Ak4y3gpsiT4PQXLsZLI87gWx/l6Dk9q+Eb9zpY7DJBIJjFA+VPpYn
	GMy2xxweZBHWLR9e7KQHKAq3iRQaPUR4muwswFIdf9Upi7ha74Rcy+CY6mmfw+167VzQ
	OWeSJvC6Ve0QWfM7GWTMIl3AneQO2t6CBsi8g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=IF2jlLjmAXnl0O3s+rv3YXa4dPxKKKtf7Uc/mJ/ItdI5I3nkMqPDjb66i0CbPnhgtG
	olWtJp+l1i/U5t/T2CE6Ok/qGmYz65dqLK/xMPdnhIB98JRBhgc+oPqZtAKXd9DcygN8
	kqDllBaUUiyyJ3pW2NRsvKsRb/bDabC8E/Iag=
MIME-Version: 1.0
Received: by 10.204.11.9 with SMTP id r9mr5990709bkr.34.1250773595938; Thu, 20 
	Aug 2009 06:06:35 -0700 (PDT)
In-Reply-To: <a5d587fb0908200438u17d04028qf2c833de11005227@mail.gmail.com>
References: <4A8BDB5B.5000407@labri.fr>
	<200908201033.21202.michael@gorven.za.net>
	<a5d587fb0908200358j1a5a279as4175b322361b261b@mail.gmail.com>
	<200908201315.13428.michael@gorven.za.net>
	<d7ead6de0908200424t1014cw94f9b989c1648dd3@mail.gmail.com>
	<a5d587fb0908200438u17d04028qf2c833de11005227@mail.gmail.com>
Date: Thu, 20 Aug 2009 15:06:35 +0200
Message-ID: <d7ead6de0908200606u4df92071x7cf7a2e9658d852d@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Thu, 20 Aug 2009 13:06:43 -0000

>> Proven? As any chip it can only know what's on its pins. High-tech
>> electric lab equipment can fool any chip. Asking nicely at university
>> most students can gain access to one.
>
> I doubt this is even necessary. What's the real difference between
> mounting the chip on the mainboard and plugging one into an external
> port (besides the inability to use content encrypted by the chip on
> different machine if you wanted to)?
I also doubt that it's necessary - perhaps an adapter can be soldered
from parts without big difficulty. I just say that it's possible and
even if it's complicated it's not impossible and once it's published
exactly how to do it it will be much easier. Nothing can make
general-purpose computer tamper-resistant - it's simply not designed
this way. Smartcards can be tamper-resistant because they are designed
to be such (and even they sometimes fail this goal). Making system
tamper-resistant means that every component must be tamper-resistant
and all the connections.
As you see I deliberately avoided word "tamperproof" because I don't
believe in this being anything more as an idealisation similar to hash
being random oracle except that no real hash is one and in some cases
even the smallest difference between real hash and random oracle makes
whole system insecure.
No chip can make laptop or server tamper-resistant. I acknowledge that
tamperproveness can be an useful cryptographical property but no
realisation of it should be locked by manufacturer for consumer
devices. It's fine for e.g. medical equipment or flight guidance
system to be tamper-resistant but a consumer who bought a device has
right to use it for whatever use he likes to no matter what
manufacturer wants. No baker sells the bread with conditions like "you
can eat it only evening" or "you can't give it with your neighbour"
and so on. Why would consumer electronics manufacturer be allowed to
do so?
>
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


