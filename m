Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LaCwC-0008OZ-Uc
	for mharc-grub-devel@gnu.org; Thu, 19 Feb 2009 12:43:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LaCwA-0008Nf-Oj
	for grub-devel@gnu.org; Thu, 19 Feb 2009 12:43:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LaCw8-0008Mq-T2
	for Grub-devel@gnu.org; Thu, 19 Feb 2009 12:43:50 -0500
Received: from [199.232.76.173] (port=43180 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LaCw8-0008Ml-Mj
	for Grub-devel@gnu.org; Thu, 19 Feb 2009 12:43:48 -0500
Received: from mail-bw0-f160.google.com ([209.85.218.160]:50764)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1LaCw7-0005ys-Uu
	for Grub-devel@gnu.org; Thu, 19 Feb 2009 12:43:48 -0500
Received: by bwz4 with SMTP id 4so1458766bwz.18
	for <Grub-devel@gnu.org>; Thu, 19 Feb 2009 09:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:cc:content-type:content-transfer-encoding;
	bh=ESPr/FsG/qqG5wdGeyjk1CSBDD2h/1FAg2zNNfJrf3A=;
	b=iqlab92FLNlaewlaJuTtYkFtoAgpBWPYoF5tp9ILLscMSOOW3VdpRhmWobX2aMmArX
	9OnqS/kRdBATyCz6PSgwfoUu5xPuD1VHalfms5xc4Gjhzo3U4ojB+a8yJpCBh5ORj+cg
	hqvQUfUl4odC5eMZYMCcKSqzmtPm9DwSXZB5Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	b=Zt73Q77bXvfyPnuxrreIAsArXWEoMW6elx13SxFbMQNt2i+WwY6/aibCr3AaRyb4UN
	YvDEUl3zLalZomoGXWZBV2JthiQt8wgo4xmXB0M41sJDe3MbQsWpbFwM2G30C+pisIlt
	J2vieT3TTFPXfo0qkHcquvl0h4GWgCSVN8nb8=
MIME-Version: 1.0
Received: by 10.181.208.11 with SMTP id k11mr3288302bkq.19.1235065426406; Thu, 
	19 Feb 2009 09:43:46 -0800 (PST)
Date: Thu, 19 Feb 2009 19:43:46 +0200
Message-ID: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
From: Alex Besogonov <alex.besogonov@gmail.com>
To: grub-devel <Grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: phcoder@gmail.com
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
X-List-Received-Date: Thu, 19 Feb 2009 17:43:51 -0000

>First of all your system is still totally vulnerable to emanation and
>power analysis or hw tampering.
Yes, but that's way too hard.

>By reflashing bios one can bypass all
>tpm protections (don't say it's difficult because it's closed source and
>so on. Look at all closed source obfuscations/pseudo-protections that
>get cracked every day)
That's possible, but again I consider this not critical. BIOS itself
is checksummed and checked by the root of trust.

>Personally if tpm support is merged into mainline grub2 I'll stop using
>it.
Why?

>However what you request doesn't need tpm. Authenticity of modules,
>configuration files and so on can be verified by one of 4 methods:
>1) internal signatures
>2) file in signed gpg container
>3) detached signatures
>4) signed hash file
Won't work.

For example, attacker can run everything inside a hypervisor and then
just dump memory and extract decryption keys. You have no reliable
ways to detect hypervisor from inside the running OS. You can pile
layers upon layers of integrity checks, but they are useless if
hardware itself is not trusted.  TPM allows me to establish this
trust.

Actually, I can probably even formally prove this assumption.

>First advantage is that you can override it manually supplying grub password
Administrator can manually override TPM by supplying the decryption
key directly instead of fetching them from my key server.

[skipped because this scheme just won't work]

>I personally would be interested in implementing security features in
>grub2 as long as tpm stays away
Then that's a religion, not engineering.

PS: please, can you CC me when you answer my posts?


