Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nq3Hz-0005HJ-6P
	for mharc-grub-devel@gnu.org; Fri, 12 Mar 2010 06:44:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nq3Hw-0005G1-6C
	for grub-devel@gnu.org; Fri, 12 Mar 2010 06:44:20 -0500
Received: from [140.186.70.92] (port=43133 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nq3Hu-0005FA-Bp
	for grub-devel@gnu.org; Fri, 12 Mar 2010 06:44:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Nq3Ht-0001kM-BN
	for grub-devel@gnu.org; Fri, 12 Mar 2010 06:44:18 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:60857)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Nq3Ht-0001kB-4N
	for grub-devel@gnu.org; Fri, 12 Mar 2010 06:44:17 -0500
Received: by bwz19 with SMTP id 19so994434bwz.26
	for <grub-devel@gnu.org>; Fri, 12 Mar 2010 03:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=1p18v5REphiPe+kMcA8GElIV4HHnLUxKIQWrFbm9KpM=;
	b=jQx4gtejPoVLhMn8CyIhpOGCmg7GxOf58Q7WW/pORgAb9/Z0N/tfHhN5XacyzaVxK0
	etME6segf1Ofa3yxY/AOHI9M5IRchVEgmhdZshoYcgNYN8HiO9+SU6KBUS1PiWi8FztT
	lcIPiR8PZb1jsKvImah6NhdJP+Ivehgn6WoqI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=YMoLIkYgEqzJrUQ6rAkmgsZRokY7xeTZAgbAuH9m01/t+lfSxSq/wdpbXBkaE5yxJA
	sBFaFgAQmRRv3nUnZI0+G0dEQ4k6GODHugAq3bJUe6fcha7wXM5iqsXjdvhc/sxHljrN
	SSi/hWDpUzN9cIV08D+KuFZjthN3oG/3tRJ9Y=
MIME-Version: 1.0
Received: by 10.204.33.16 with SMTP id f16mr1174578bkd.11.1268394255775; Fri, 
	12 Mar 2010 03:44:15 -0800 (PST)
Date: Fri, 12 Mar 2010 17:14:15 +0530
Message-ID: <3c6a49541003120344w6afebd17v7bc3869e3933805@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [patch] search for partition using GPT GUID
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Mar 2010 11:44:20 -0000

My mail is actually a reply to the request for a use case from grub2
developers for for the gpt_guid.diff patch ( patch -
http://lists.gnu.org/archive/html/grub-devel/2010-02/msg00094.html and
question - http://lists.gnu.org/archive/html/grub-devel/2010-02/msg00175.html
). This is a very nice feature and should definitely be integrated
into grub2 trunk.

If FS-UUIDs are sufficient then why does Microsoft use the Unique GUID
of a GPT partition in its Boot Configuration Data (equivalent to
grub.cfg, for Windows Boot Manager) instead of the part's NTFS
filesystem UUID for booting Windows (for example)?


