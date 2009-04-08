Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrP5T-00078i-2M
	for mharc-grub-devel@gnu.org; Wed, 08 Apr 2009 00:08:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrP5R-00077o-5I
	for grub-devel@gnu.org; Wed, 08 Apr 2009 00:08:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrP5M-00073N-MP
	for Grub-devel@gnu.org; Wed, 08 Apr 2009 00:08:28 -0400
Received: from [199.232.76.173] (port=56962 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrP5M-00073K-JV
	for Grub-devel@gnu.org; Wed, 08 Apr 2009 00:08:24 -0400
Received: from wf-out-1314.google.com ([209.85.200.173]:53343)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LrP5M-0002Ns-8w
	for Grub-devel@gnu.org; Wed, 08 Apr 2009 00:08:24 -0400
Received: by wf-out-1314.google.com with SMTP id 23so2995400wfg.24
	for <Grub-devel@gnu.org>; Tue, 07 Apr 2009 21:08:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=pcWeJD4axOhwjLPaPGYWim2Io0Rf4860lDgvQf54bsM=;
	b=GmjOc9n2BlbgpccT04WP15UWbmyB0kO/SYkZUXZijKvFZVGstzrLtbd0VZzkHKVlxL
	dBCqB3wEU+2+XHP1MXJQWa7pJIghqFLeyP5VUqUEHDpAr7NfEmKKkYazDZ3+0GXCeBOP
	Su9seBWA3nrutpUAG30QZFR+806XUixscwy84=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=coDFHT8OLLmOrZs8XIMK3QH0jbGxvduyDUgHJYpt5zN389M/VvMWenHUMdVHBrvyrY
	6og7Ugk4ChKZHvEMakqXqwcKl4CAL1Rk5K1S5/b145zBFxdhpf1Nv0Nu1bWY8BWftiRO
	pcKw/MYzv0WomDA3R2xRrH0Tmo9m/Ak2+zfrI=
MIME-Version: 1.0
Received: by 10.142.154.9 with SMTP id b9mr270797wfe.327.1239163702403; Tue, 
	07 Apr 2009 21:08:22 -0700 (PDT)
Date: Wed, 8 Apr 2009 14:08:22 +1000
Message-ID: <7abf96460904072108g4f682722xd441a8cffad4a8ad@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: Grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: GRUB2 - Please add support for 64-bit FreeBSD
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
X-List-Received-Date: Wed, 08 Apr 2009 04:08:29 -0000

Hello

I've been working out, with Djn (another member of the forum) how to
install, then subsequently boot to Logical Partitions running FreeBSD.

http://forums.freebsd.org/showthread.php?t=3194&page=2

He has so far worked out that he can add FreeBSD 32-bit to the GRUB
menu, but he can't seem to add 64-bit FreeBSD to GRUB.

Please add support for 64-bit FreeBSD.

Thanks in advance,

Panarchy


