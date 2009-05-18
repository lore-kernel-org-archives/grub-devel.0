Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M677X-0006b7-Id
	for mharc-grub-devel@gnu.org; Mon, 18 May 2009 13:59:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M677V-0006X4-EF
	for grub-devel@gnu.org; Mon, 18 May 2009 13:59:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M677Q-0006Mu-Ll
	for grub-devel@gnu.org; Mon, 18 May 2009 13:59:24 -0400
Received: from [199.232.76.173] (port=44118 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M677Q-0006MS-FP
	for grub-devel@gnu.org; Mon, 18 May 2009 13:59:20 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:47283)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M677Q-0004yp-2G
	for grub-devel@gnu.org; Mon, 18 May 2009 13:59:20 -0400
Received: by fxm17 with SMTP id 17so3626300fxm.42
	for <grub-devel@gnu.org>; Mon, 18 May 2009 10:59:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=O+UZeD1wCqD+PWsFRz3AEzm/7bWcMaxBi4H7OASLUCw=;
	b=SFUELX0V3Wr/l1maqilLqAz27hpOBphYG8+K7QcCujufIMZMZcz6vrdRflb5nHeWw1
	Itfrr49EGM2qm/n5+qhpAypSTKTVO4Jk2wsQ2AgomkNx4RNmg0DIb2wcXpXcDHYFeFd0
	pMzZx684vpt6HFJnKAWr76y7Ehd2+zl+qNXso=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=MFyCFO0vdIiRi9uCc5G3w4hdE9ia080hfmGurz6Hf/4I9vILqH2lnDbyHoziGLCHLh
	FGkRCpqz84aTtQ/VEg9qcJ4QNDhxkDRHhqDduL0kbFKTdB50Zi7oEkpQnMPi3bzln11b
	VulytmurNfzuQe8JE9O0UXmpA1d5cZNjZehWY=
MIME-Version: 1.0
Received: by 10.204.66.195 with SMTP id o3mr7005990bki.201.1242669557181; Mon, 
	18 May 2009 10:59:17 -0700 (PDT)
Date: Mon, 18 May 2009 19:59:17 +0200
Message-ID: <d7ead6de0905181059i52f33c0fs40c48fb08e13f23b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] ata.mod under qemu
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
X-List-Received-Date: Mon, 18 May 2009 17:59:25 -0000

Hello. While experimenting with ata.mod on qemu I noticed it doesn't
see the CD when it wasn't already initialised by bios. Just putting
the status check after identify check solves the problem. However I'm
not familiar with ata so I would like someone to have a look at it

-- 
Regards
Vladimir 'phcoder' Serbinenko


