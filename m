Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LaG0M-0007be-1Z
	for mharc-grub-devel@gnu.org; Thu, 19 Feb 2009 16:00:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LaG0K-0007af-MP
	for grub-devel@gnu.org; Thu, 19 Feb 2009 16:00:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LaG0I-0007YQ-Ij
	for Grub-devel@gnu.org; Thu, 19 Feb 2009 16:00:18 -0500
Received: from [199.232.76.173] (port=40098 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LaG0I-0007YJ-5f
	for Grub-devel@gnu.org; Thu, 19 Feb 2009 16:00:18 -0500
Received: from mail-bw0-f160.google.com ([209.85.218.160]:54081)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1LaG0H-0000qI-I8
	for Grub-devel@gnu.org; Thu, 19 Feb 2009 16:00:17 -0500
Received: by bwz4 with SMTP id 4so1704536bwz.18
	for <Grub-devel@gnu.org>; Thu, 19 Feb 2009 13:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=WBB7dk37pKsIw7mNkLdALddAEwfy+AytGX5vUxWzOwU=;
	b=kjRudSwfweExGyZFYUoibc4snnoEM84/wP9Q5BX92HJNl3mcuIrM6I+i9svpXIhxW+
	guhX6rU6eKQ8l5ZdYVxN4q3Lp+HL3K2iQja8cSMVMZc9yQG9YTeK5CswldwdRDRNFkNG
	8IkNEK2/kLRVlv5IrLyrd8CcVMP3tvNhVMbFs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=oqM/skjFzJYOOdb1DIgCfTdvM9bAv2VnJ3v0q+IEcafr8TBdf7RrMpTZykiAcq9hky
	Jf21QGcCdjBlk4C5RSAntjvG2mahqrOHrwFWEjGpPupykSJ6Ub1d89icapwW2dr4WBGP
	r+HR7BLHl1ulXMnHqQdVN+P+Fez2TigNVkR5I=
MIME-Version: 1.0
Received: by 10.181.240.10 with SMTP id s10mr425915bkr.108.1235077216326; Thu, 
	19 Feb 2009 13:00:16 -0800 (PST)
In-Reply-To: <499DB343.9020301@gmail.com>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
	<499DB343.9020301@gmail.com>
Date: Thu, 19 Feb 2009 23:00:16 +0200
Message-ID: <f9ca530f0902191300m8b742cahd691f038ffd7ff89@mail.gmail.com>
From: Alex Besogonov <alex.besogonov@gmail.com>
To: phcoder <phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel <Grub-devel@gnu.org>
Subject: Re: A _good_ and valid use for TPM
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
X-List-Received-Date: Thu, 19 Feb 2009 21:00:21 -0000

On Thu, Feb 19, 2009 at 9:30 PM, phcoder <phcoder@gmail.com> wrote:
>> Yes, but that's way too hard.
> Sure? There was a demonstration when rsa key was recovered just by plotting
> variations on powerline of usb port
TPM performs encoding/decoding, and I consider it secure.

I don't think it's possible to recover the symmetric key used later
during normal system operation.

> And what about cache attack?
You mean frozen memory chip attack?

>> That's possible, but again I consider this not critical. BIOS itself
>> is checksummed and checked by the root of trust.
> Isn't bios (or part of it) the root of "trust"
As far as I understand - no.

>> Why?
> Because I don't want support this technology. TPM=obfuscation=unsecurity.
No. TPM is just a secure way to store keys, nothing more. It can be
used for good and bad.

> And as an opensource and open security fan I can't claim to have solved an
> impossible problem. But if you want to use obfuscation schemes it's your
> right
I want a reasonably secure scheme that DOESN'T use obfuscation.

> You assume that noone will develop hypervisor able to fool tpm bios. One
> could powercut the tpm chip (similar to how a resistor is remove to avoid
> burning efuses in xbox) then power would be reestablished to it and bios
> would be executed on hypervisor which will retrieve the keys.
Would not work. Or rather it'll require uber-precise timing, a lot of
soldering and access to private data of the mainboard developer.

> Actually you
> can trust tpm only as much as you trust in obfuscation power of bios. Only
> obfuscation prevents attacker from disconnecting tpm and reading keys from
> it. And there are only few types of tpm. Sooner or later someone will figure
> their interface. Then it can be read by special usb adapter
TPMs are fairly well engineered, it requires several magnitudes more
time to crack it than any pure software security system.

>> Actually, I can probably even formally prove this assumption.
> I really don't see you point. With my proposition mbr still can be verified
> by tpm but grub2 needs to know nothing about tpm as long as it ensures it
> doesn't load any unsigned modules.
First, I don't think it's possible to implement SHA-1 hashing in MBR -
there's probably just not enough space left in 512-byte code segment
for that.

Second, the only safe action non TPM-aware MBR can perform if it
detects tampering is just shutting down hard. Everything else is
dangerous.

Third, it would be nice to be able to measure (attest integrity) of
other files, but that's just nice and not really necessary.

> This approach is more versatile. It can
> be used also for e.g. checking that debian install is really from debian.
> And having experience with manufacturers supplying buggy hw and sw  tend to
> avoid solutions directly relying on hardware when another implementation is
> possible
TPM will be used in the most minimalistic way possible. I'll even add
pure software signature checking support (which can be useful for
another purposes like checking that kernel is not damaged, etc.).

> Which collaboration other than not loading anything unchecked does your
> scheme need from grub?
Mainly, communicating with TPM in MBR to tell it that the next stage
has passed checks.

> From readme of trustedgrub the only thing it does is checking integrity
Yes.

>> PS: please, can you CC me when you answer my posts?
> Could you come to irc channel or meet me at jabber/gtalk?
Feel free to contact me on Alex.Besogonov _atttttttt___ gmail.com in Jabber.


