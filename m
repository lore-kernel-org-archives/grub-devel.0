Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LZiRp-0003RV-LT
	for mharc-grub-devel@gnu.org; Wed, 18 Feb 2009 04:10:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LZiRn-0003Pw-Cn
	for grub-devel@gnu.org; Wed, 18 Feb 2009 04:10:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LZiRl-0003Mx-Pv
	for grub-devel@gnu.org; Wed, 18 Feb 2009 04:10:26 -0500
Received: from [199.232.76.173] (port=39934 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LZiRl-0003Mn-Jd
	for grub-devel@gnu.org; Wed, 18 Feb 2009 04:10:25 -0500
Received: from mail-bw0-f208.google.com ([209.85.218.208]:36179)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1LZiRk-0000ez-IR
	for grub-devel@gnu.org; Wed, 18 Feb 2009 04:10:25 -0500
Received: by bwz4 with SMTP id 4so5983467bwz.18
	for <grub-devel@gnu.org>; Wed, 18 Feb 2009 01:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=WJ52gL6hJD8XVxmUUceRcVVKJZoexUQ6IykvFHm1oe0=;
	b=GfqQuu4tAUnYn77yJUQoWu9kxnjBW1SBLCniqFZpVbkb7ubpikYpNNadV+2I9SrXr0
	/3JcMfFxFY0vvxpmaY+4bvgv/Y1GRTVDvJmlVF6T9213B1z0QeCJZEAfBJetIvj3erU3
	xG0M1ZL8Wa5ijIFvFUP+NSVDVe7BJrOqjg1Aw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=ez9Cr4Iknm0+uAVCWBZeGRZyY0Dqqfo0Td5L7zeryycXRAvy9QfUOIlYSVtJt4xr3u
	GUsdKiWtyqnO5Acvj/IzFY4SvFPxAbzYNHeMM+9gBsb/Edq20vYPyzeTY3CD75EEshje
	aY0PN3Y5kbHjBrDwLZkI4VJ3lovTZNIgQtB/M=
MIME-Version: 1.0
Received: by 10.181.239.8 with SMTP id q8mr1982743bkr.109.1234948222645; Wed, 
	18 Feb 2009 01:10:22 -0800 (PST)
Date: Wed, 18 Feb 2009 11:10:22 +0200
Message-ID: <f9ca530f0902180110x3e8a0983l62947441d7129231@mail.gmail.com>
From: Alex Besogonov <alex.besogonov@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: A _good_ and valid use for TPM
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
X-List-Received-Date: Wed, 18 Feb 2009 09:10:27 -0000

I know that TPM has been mentioned several times on this list. With
absolutely inadequate knee-jerk reactions from GRUB developers :(

Currently I have a problem - I need to protect confidential private
data (we try to protect privacy of our customers) from the _physical_
theft of the server. A simple full hard drive encryption should work
just fine except for one small detail - there's nobody to enter the
password when server reboots.

I've solved this by adding an intermediate system which connects to
another server (which I consider physically secure), retrieves
decryption key and does kexec into the real OS passing this key as a
parameter. So I can just delete the key from the secure server to stop
the physically insecure sever from booting, it'll then be useless for
attackers since there's no decryption key present on it.

However, it would be fairly trivial for attacker to steal the server
and/or make a full copy of its hard drive and then modify intermediate
system to print the decryption key. Not good. And there's no way to
solve it in software, since attacker can trivially change the
bootloader.

So I've added another layer of security - I use TPM to remotely attest
that the bootloader and the intermediate system is not modified. It
requires chain of trust from BIOS to the intermediate system. So if
attacker tries to modify bootloader or intermediate system image - TPM
will not provide keys for communication with the secure server.

Please note, that if TPM chip is blocked/kicked/de-soldered/sacrificed
to GNU gods then I can still retrieve all data because the main
decryption key is NOT kept in the TPM module (TPM is only used to
attest integrity of the system). Also, this is not a DRM scheme.

So... Why not add TPM patches into the mainline GRUB2 project? GPLv3
protects nicely against the possible DRM misuse of GRUB2 and TPM. Also
I can assist in forward-porting of 'Trusted GRUB' patch.


