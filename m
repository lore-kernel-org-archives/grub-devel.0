Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1McqcP-0007Ob-Dv
	for mharc-grub-devel@gnu.org; Sun, 16 Aug 2009 21:02:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1McqcL-0007OH-Mz
	for grub-devel@gnu.org; Sun, 16 Aug 2009 21:02:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1McqcG-0007Nx-Lu
	for grub-devel@gnu.org; Sun, 16 Aug 2009 21:02:32 -0400
Received: from [199.232.76.173] (port=53072 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1McqcG-0007Nt-HX
	for grub-devel@gnu.org; Sun, 16 Aug 2009 21:02:28 -0400
Received: from mail-ew0-f207.google.com ([209.85.219.207]:60096)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <xiphmont@gmail.com>) id 1McqcF-0002dU-Ug
	for grub-devel@gnu.org; Sun, 16 Aug 2009 21:02:28 -0400
Received: by ewy3 with SMTP id 3so476032ewy.42
	for <grub-devel@gnu.org>; Sun, 16 Aug 2009 18:02:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=0G9K33ojwREzNKLjvBUg67MA195gQlTmH9SynoNhy5c=;
	b=qGP36B/sFFYA/Vw+6L0ow6M9qgMep5sDqPrc3CRiY44K/4UK2SUDrSKma6SPRpRHBJ
	d3mfsEoJ4ADSqWvBUB52LMhzkEhSO5+yPRfRdyNyShD+op4wn1fpxQ/WalN6lw8UH1IH
	NbUL+ZMRxLk2YJEir+5Hxu425lq9KRvA2JiQU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=V/ziAm8pB94iprpxg0VVH9zu0CLxYqk2+OvgPbUGTdzlt+4/A3scnCiNEHu7zum4yk
	zjnPIAgy91uNSJgZp3uPxgtEZJg2cMmNKJP1TnqQL0onkOf/zbI+eUDg/76CQkct3hgX
	9Dqip55hUnF+weq5AF6NRalQ8y3n3pWDdx/pI=
MIME-Version: 1.0
Received: by 10.210.141.9 with SMTP id o9mr2499863ebd.59.1250470946311; Sun, 
	16 Aug 2009 18:02:26 -0700 (PDT)
Date: Sun, 16 Aug 2009 21:02:26 -0400
Message-ID: <806dafc20908161802y58934067jf2ebdffa753af403@mail.gmail.com>
From: Monty Montgomery <xiphmont@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Large disk support for XFS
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
X-List-Received-Date: Mon, 17 Aug 2009 01:02:33 -0000

After applying the patch, "grub-probe -v -t fs /" and "grub-install
/dev/sda" both succeed without incident on the 6TB XFS volume.
However, upon reboot:

GRUB loading.
Welcome to GRUB!

Entering rescue mode....
error: out of disk
grub rescue>

At this point I tried 'help' and was told:

Unknown command 'help'
Try 'help' for usage
grub rescue>

...so something still appears to be wrong (perhaps between chair and monitor?)

Thanks for the help thusfar,
Monty


