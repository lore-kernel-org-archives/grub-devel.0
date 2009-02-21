Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LahaZ-0007vo-CO
	for mharc-grub-devel@gnu.org; Fri, 20 Feb 2009 21:27:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LahaY-0007vj-7A
	for grub-devel@gnu.org; Fri, 20 Feb 2009 21:27:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LahaW-0007vX-74
	for Grub-devel@gnu.org; Fri, 20 Feb 2009 21:27:32 -0500
Received: from [199.232.76.173] (port=32795 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LahaW-0007vU-3T
	for Grub-devel@gnu.org; Fri, 20 Feb 2009 21:27:32 -0500
Received: from mail-fx0-f174.google.com ([209.85.220.174]:38797)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1LahaV-0004Ks-Pu
	for Grub-devel@gnu.org; Fri, 20 Feb 2009 21:27:31 -0500
Received: by fxm22 with SMTP id 22so525578fxm.18
	for <Grub-devel@gnu.org>; Fri, 20 Feb 2009 18:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=V9gnfcUD/hOgTIpqX+sPTXXpw1v++O9S8bb3F5iGEPU=;
	b=bq9v3m9g3g8CLdN4sc3mXkLXvDXygCOIRAZ/lI4ii047bVfwUQvVx7ubvj7CmGfaOk
	bSBJA33S0BfH92iCgrSPq2kDnhWlqskXaSCGwaQGfT1tc0rUZKJjuT869FEAZdwkHuPh
	ruVCw3UnrQ3P/IST9sy94KU0lThVK56MBtKf4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=ZJH4su2+0QjMe8n2MYYWKeduGzqBH/0zAETWuvxrIgPH/Zn55KKE77vCQH8+jQBcRX
	G64+Nfk+qqBqiH9ZtZt/UNK9syffWYVZDH3si/BW57koOwCPm7NZBIUZQdrSb95fGH8J
	f0hZNQYGiubTfky90/4muCWVc0Nf0dL2EDf+k=
MIME-Version: 1.0
Received: by 10.180.250.7 with SMTP id x7mr499306bkh.175.1235183250571; Fri, 
	20 Feb 2009 18:27:30 -0800 (PST)
Date: Sat, 21 Feb 2009 04:27:30 +0200
Message-ID: <f9ca530f0902201827m20e3c0f5k47545390da178546@mail.gmail.com>
From: Alex Besogonov <alex.besogonov@gmail.com>
To: grub-devel <Grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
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
X-List-Received-Date: Sat, 21 Feb 2009 02:27:34 -0000

>> The hard part is initializing the hardware without the use of the
>> original BIOS - the specifics of initializing various chips are not
>> public, and probably depend on companion hardware and/or trace length
>> on the particular board as well.
>It's not actually needed. If one can nop tpm code in bios then he can
>boot from anything and read tpm keys. You don't need to understand the
>whole bios to do it. Of course it's obfuscated but obfuscation isn't a
>security in any way. Also if you write completely different code to
>flash bios you don't need to be able to initialise the whole hardware
>all you need is being able to read tpm and write to serial port. Then
>you can simply read the key at your serial console. Actually bios isn't
>protected. It's just obfuscated.
It won't work. BIOS itself is checksummed by the TPM. And TPM by
design gains control even _before_ BIOS.


