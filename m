Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LahUL-0004pi-SO
	for mharc-grub-devel@gnu.org; Fri, 20 Feb 2009 21:21:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LahUJ-0004oA-Ix
	for grub-devel@gnu.org; Fri, 20 Feb 2009 21:21:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LahUH-0004na-7X
	for Grub-devel@gnu.org; Fri, 20 Feb 2009 21:21:06 -0500
Received: from [199.232.76.173] (port=35738 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LahUH-0004nX-0m
	for Grub-devel@gnu.org; Fri, 20 Feb 2009 21:21:05 -0500
Received: from mail-bw0-f160.google.com ([209.85.218.160]:61526)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.besogonov@gmail.com>) id 1LahUG-0003Lh-MX
	for Grub-devel@gnu.org; Fri, 20 Feb 2009 21:21:04 -0500
Received: by bwz4 with SMTP id 4so3239131bwz.18
	for <Grub-devel@gnu.org>; Fri, 20 Feb 2009 18:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=rzIZ3B1W1CCTdl6dILHSDB0Dpuatm0KPhFo0LIZnqyk=;
	b=CJ/zGN1CgpwnCeV9wWzTQSQNl9p1O5L/Z50fwupZRU1Tquf4eJiLxk4Ev5l47AgxZP
	+6510VtW0QVOJkAfcmOtDZ7n8lbyb5uzIliCAi/ui0BQU6BPusYRKvf4iCEWdYep2oY9
	BmY5bpw5n3tvHYy6yy3ChpjPvIQkUG5j481jM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=N8Z2B4kBrcyzzZzuM6gerayP5YRc3+KWnMdUgDf5Zk7RlbbvIGr/wEfWMCcg9Cx3ht
	dpA0Nt5zuS5onV+mqjw3v6fDqR0eqwTDnR87PzC2JEz7dcKEj8N7G72wcSMl8pYnlsCX
	EWVns2ZHj1nJyq7Cbkpz1MNyyMLK01KgmW3tg=
MIME-Version: 1.0
Received: by 10.180.214.13 with SMTP id m13mr497459bkg.157.1235182862147; Fri, 
	20 Feb 2009 18:21:02 -0800 (PST)
Date: Sat, 21 Feb 2009 04:21:02 +0200
Message-ID: <f9ca530f0902201821j2f9dc93cved80e7f04f3bb601@mail.gmail.com>
From: Alex Besogonov <alex.besogonov@gmail.com>
To: grub-devel <Grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: SHA-1 MBR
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
X-List-Received-Date: Sat, 21 Feb 2009 02:21:08 -0000

T>his paranoid security talk is growing some big pink elephants which are
>being conveniently ignored: you people are trying to protect a HD within
>a computer that could be stolen, but you trust that the BIOS chip (in
>ROM and whatever you want), which performs the systems initialization
>(including RAM and the TPM) cannot be tampered with or even replaced.
The BIOS itself is checksummed and verified by the TPM. So a simple
reflashing won't work.

Please, don't think that all engineers who designed the TPM are complete id=
iots.

>When someone pointed the key-in-RAM problem the answer was "I'll just
>glue it with epoxy resin"! For crying out loud! Without taking into
>account that most epoxy resins take weeks to solidify under 100 =C2=BAC,
Uhm.. It takes about 8 hours for the resin with hardener to solidify
(speaking from experience).

>if the computer is physically stolen it could be subjected to EM-field
>analysis.
That's WAY more complex than just swapping chips.

Also, there's another small thing - I can just delete the key from my
key server, and then no amount of hacking will unlock hard drive. TPM
and other measures just buy time.


