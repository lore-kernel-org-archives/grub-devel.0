Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdo72-00011v-IA
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 12:34:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdo70-0000yK-7c
	for grub-devel@gnu.org; Wed, 19 Aug 2009 12:34:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdo6v-0000wr-Dw
	for grub-devel@gnu.org; Wed, 19 Aug 2009 12:34:09 -0400
Received: from [199.232.76.173] (port=54411 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdo6v-0000wn-9J
	for grub-devel@gnu.org; Wed, 19 Aug 2009 12:34:05 -0400
Received: from mx20.gnu.org ([199.232.41.8]:57591)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <thomas@duboucher.eu>) id 1Mdo6u-0005YE-Jo
	for grub-devel@gnu.org; Wed, 19 Aug 2009 12:34:04 -0400
Received: from vader.rez-gif.supelec.fr ([160.228.154.1])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1Mdo6t-0004b3-3A
	for grub-devel@gnu.org; Wed, 19 Aug 2009 12:34:03 -0400
Received: from localhost (localhost [127.0.0.1])
	by vader.rez-gif.supelec.fr (Postfix) with ESMTP id 4E3A02C6A63
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 18:33:57 +0200 (CEST)
X-Virus-Scanned: amavisd-new at rez-gif.supelec.fr
Received: from vader.rez-gif.supelec.fr ([127.0.0.1])
	by localhost (vader.rez-gif.supelec.fr [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id oXYiRFlyyR44 for <grub-devel@gnu.org>;
	Wed, 19 Aug 2009 18:33:54 +0200 (CEST)
Received: from [127.0.0.1] (duboucher2.rez-gif.supelec.fr [160.228.159.225])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by vader.rez-gif.supelec.fr (Postfix) with ESMTPS id 007DA2C6A5C
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 18:33:53 +0200 (CEST)
Message-ID: <4A8C2970.5070200@duboucher.eu>
Date: Wed, 19 Aug 2009 18:33:52 +0200
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.22 (Windows/20090605)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4A8BDB5B.5000407@labri.fr>
In-Reply-To: <4A8BDB5B.5000407@labri.fr>
X-Enigmail-Version: 0.95.7
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Wed, 19 Aug 2009 16:34:10 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1


> 1) Technical Aspects
> ====================
> 
>>From a purely technical point of view, the TPM support in GRUB is about
> the "Trusted Boot" with a partial support and a full one.
> 
> Partial support means that GRUB is able to (TPM commands are taken from
> "Part 3 - Commands", see further for references):
> 
> 1) Perform a SHA-1 digest (TPM_SHA1Start and TPM_SHA1Update commands) of
> the kernel that is intended to be loaded.
> 
> 2) Extend the PCR register (TPM_SHA1CompleteExtend command) with the
> SHA-1 digest.
> 
I advise you to read the documents named "PC Client Implementation for
BIOS" and "TCG EFI Protocol Specification" which defines how these
functions are to be implemented on an IBM/PC compatible hardware that
supports the TCG specifications. ;)
All of the functions defined there can be easily made using functions in
the BIOS or EFI (i.e. BIOS INT TCG_CompactHashLogExtendEvent). You can
also have a look at the Trusted Grub and/or Grub IMA project for an
insight with an older TCG specification.

> 3) Read the PCR (TPM_PCRRead command) and compare it to a recorded value
> of a previous (safe) boot. We assume that the previous link of the chain
> of trust (BIOS?) has already checked that GRUB hasn't been tampered
> before starting it.
> 
No, no, no and no! :)
This is a typical hen/egg problem: If you compare the PCR value with a
previously reccorded value, then this value must be part of the chain of
trust (if not, then you have no chain of trust and your TPM is useless);
If it is part of the chain of trust, it must be measured into one of the
PCR and it will modifiy the PCR values.
Try to think about a file that stores its own md5 sum, it'll give you a
headache.

> If this part fail, GRUB should stop here and tell the user that the
> kernel has been tampered. If everything went ok, GRUB get back to the
> usual way...
> 
True, but the TPM doesn't only check the kernel, it also works when
someone changed the MBR for instance (or less trivial, a PCI ROM).

> A full support of TPM means that GRUB should also be able to ask to a
> remote authority if the content of the PCR is still ok... Technically,
> it would be stupid to include a full TCP/IP stack (or whatever network
> protocol) into GRUB, so it would be much more realistic to just leave it
> to the OS and only pass the needed data to it.
> 
I've found no public implementation of remote authentication using TPM,
except from a proof of concept that makes use of a Java-based servlet.

> [Note: I have to admit that I don't see how to deal properly with this
> full support as you somehow need to rely on some links of the chain of
> trust that may have been tampered. Implementing this step may require
> quite a lot of thinking (and personally, I don't think it worth it...
> but it's only my humble opinion).]
> 
You can achieve this using TPM_Quote iirc, but I haven't studied this.
However, this is a very specific support for very specific applications
(like MTM), and I don't think it's usefull to see this in a bootloader
... This is highlighted by the fact that BIOS and EFI specifications
only stick to the SRTM and does not implement complex operations, only
leaving pass-through capabilities.

> 2) Ethical Aspects
> ==================
> 
Every technology has its evil uses, so does TPM. However, there's a very
large gap between currently implemented solutions and what you suggest.
Of course, someone may use TPM in a software suite that completly lock
down your computer. However, I don't think that it's the TPM's fault;
its just a technology. I would rather consider it's the fault of
countries with laws that tolerates these behaviours ...

The goal of TPM is to be used in broader security schemes. Its use is
only to make sure that the integrity of the system was preserved. This
would prevent an attacker from inserting a stealth PCI device which can
leaks data using SMM.

As an ending note, I am much more less confident in Intel's processor
microcode that is patented than in a chip I can deactivate and live
without it.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iEYEARECAAYFAkqMKXAACgkQBV7eXqefhqgLiwCgnQf3/vAS05SaFQhFm8op44y7
9+oAoIzZouLxPa16A2d+L8VTFNPlZit6
=zq07
-----END PGP SIGNATURE-----


