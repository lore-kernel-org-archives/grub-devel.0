Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdqCr-0007Dr-H4
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 14:48:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdqCq-0007DU-2A
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:48:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdqCl-00079K-Ik
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:48:19 -0400
Received: from [199.232.76.173] (port=57277 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdqCl-00079H-F0
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:48:15 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:39939)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdqCk-0002n8-UH
	for grub-devel@gnu.org; Wed, 19 Aug 2009 14:48:15 -0400
Received: by bwz22 with SMTP id 22so4202206bwz.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 11:48:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=sLSlKJPGTqEa0ps6V6JNuAEk7Pz12vlpEdbKOgC+pqg=;
	b=HI298yG2/FQZloLbpTp74OfuUDP7FeVqVlCF4fGDnNybEbefXTeYf2EfKrpAYRGQk+
	uAUwUnd7dGJoS9DBaTfnXLXArOp/s4KVgWvQSVZNEjdZnNpoWbe/DT7+QT7oDh226uTA
	O5kMikAqTgBihUVr9DzFuYHR6uxCew2arMzOc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=cBtwtH69xfcjjHtuIknJqhf2b97AW6J3H8AZFQlv5BclrgGY8hUYmpbFr13KD87yv6
	RXY1/7FQZThJ9QZ4fDE4Z5i7BHORmQVky5L+cB+kP2T+X4YkOaReiJ4Pjuee/K2q+IA9
	ilHdArTYuh5pzrVSzlUVwjbJTAW0VCGCciW9Q=
MIME-Version: 1.0
Received: by 10.204.161.197 with SMTP id s5mr5219857bkx.8.1250707693829; Wed, 
	19 Aug 2009 11:48:13 -0700 (PDT)
In-Reply-To: <4A8C4645.1040301@duboucher.eu>
References: <4A8BDB5B.5000407@labri.fr>
	<200908191425.29202.michael@gorven.za.net>
	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>
	<200908191524.42432.michael@gorven.za.net>
	<4A8C1DED.7030501@isaac.cedarswampstudios.org>
	<4A8C3577.2060104@duboucher.eu>
	<d7ead6de0908191101t2960f683lf960673228263378@mail.gmail.com>
	<4A8C4645.1040301@duboucher.eu>
Date: Wed, 19 Aug 2009 20:48:13 +0200
Message-ID: <d7ead6de0908191148vf8b02dese1fd323c8ff4add3@mail.gmail.com>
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
X-List-Received-Date: Wed, 19 Aug 2009 18:48:20 -0000

> Since the BIOS can be "easily" replaced, it cannot be trusted, hence you
> can't build a chain of trust starting from your BIOS. It is a "little"
> more difficult to replace a TPM, even more if it's holding a shared
> secret. :)
Write wire? Concrete around the chip? Concrete is more resistant than
silicon as last studies have shown.
>>
> I completly agree with the first part, but you twisted the ending. :'(
> I trust an open-source software, because I can see the source code (uh,
> wait! what if I can't trust the compiler!).
It's a known attack (and there are ways to detect it).
> I keep trusting it because
> the TPM tells me it hasn't been altered on my computer by nasty people.
>
Suppose even that TPM or XYZ can ensure software isn't tampered at
all. Attacker can alter your hardware instead. It just changes the way
your computer is attacked, not the result. As a matter of fact
hardware attacks are now more widespread in these considerations.
>> TPM claims to e.g. protect your hd encryption keys. But what a hacker
>> would do is to boot computer, wait that it retrieves the keys and then
>> execute cold boot attack (in most cases it's enough to just cool RAM
>> down and reboot with a USB key which will dump the memory). I don't
>> spend my time on implementing a "security" which increases hacking
>> cost by $15, claims to be unbreakable and can be used for evil
>> purposes (in which case it's more difficult to crack)
>
> Uh, wait! There's something I don't understand there. What's the point
> in puting the whole secret in the TPM? It's like writing your passphrase
> on a paper and put it under your keyboard. A clever implementation would
> be using the ownership capabilities of the TPM so that the secret can be
> protected by system integrity _and_ password.
Then I wait that you enter you password and leave machine unattended
and execute my cold boot attack. If you never left machine unattended
you don't need a chip to ensure the integrity.
>>> This chain of trust is useful for people that have to work with a
>>> computer and data in an untrusted environnement, and that's how and what
>>> it was designed for.
>> Then this design is fundamentaly flawed. You just can't trust hardware
>> in untrusted environment.
>
> This is what the TCPA is trying to solve. Not an easy question, but TPM
> is a good begining imho (invalid the Stoned attack scheme for example)
>
When they provide a way to do so I would like to look at it. The only
way I'm aware of is to put computer in 10^n tones (n being a security
parameter) of concrete but it's pretty much a "safe" environment. Till
they don't I consider it a non-security. And even if they do freedom
concerns remain.


-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


