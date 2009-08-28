Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh4b4-000772-CV
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 12:46:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh4b1-00075u-OL
	for grub-devel@gnu.org; Fri, 28 Aug 2009 12:46:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh4ax-000745-4L
	for grub-devel@gnu.org; Fri, 28 Aug 2009 12:46:39 -0400
Received: from [199.232.76.173] (port=46686 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh4aw-00073z-Rw
	for grub-devel@gnu.org; Fri, 28 Aug 2009 12:46:34 -0400
Received: from mx20.gnu.org ([199.232.41.8]:65452)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1Mh4aw-0001Up-Cl
	for grub-devel@gnu.org; Fri, 28 Aug 2009 12:46:34 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh4av-0006SY-FG
	for grub-devel@gnu.org; Fri, 28 Aug 2009 12:46:33 -0400
Received: by fxm26 with SMTP id 26so2040642fxm.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 09:46:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=TVcGJii1negvVJTxK9Et+W1VgGYSTa4UoMeNSUnZ7l0=;
	b=nu+C666V3DD7ICui7f07i+95C1/skTu2qb71B4RmYrfeojXDvi6XIj4WjAw5D3r5Ga
	T/5RktzglLRPPQkrEqcVLIDYJ5ARq/c9IdQg3aU7o6/p1BeY84NvG+wHllmt3idvBUjs
	YPiMRfe+ail+2LpqThac20gmI+E+LpUQsOf24=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=eusTlLhLHqkIridmsOF6wSMSlqBh2ywF2R3oGJplpTZhVop7n0vsXHxp/TFFduKDRX
	1iMXvSYGzXsKkOw17e23ccKMbCjb1U62zvgoyMjqYE9ndC/ahFqEnJWDYKWtvs70FwlM
	Z3Wi21kqzlxcFwudoiNz6hp4ZFUN0db+8ZMZc=
MIME-Version: 1.0
Received: by 10.204.10.140 with SMTP id p12mr1115991bkp.76.1251477991023; Fri, 
	28 Aug 2009 09:46:31 -0700 (PDT)
Date: Fri, 28 Aug 2009 18:46:30 +0200
Message-ID: <d7ead6de0908280946w740d454emee25e6edbc3a8b6a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: [RFC] FAT signature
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
X-List-Received-Date: Fri, 28 Aug 2009 16:46:40 -0000

Hello. Currently one on FAT* check is a check for string FAT* at
specific location. This check was added to avoid detecting some
recovery partitions as fat even if they are really FAT and previously
you could access them from GRUB. I find this approach incorrect since
even if data on this partition is considerd useless by someone it may
be useful for someone else (for recovery purposes especially).
Furthermore during LSF I met someone who had a Symbian-based phone and
wanted to install GRUB on it to be able to use phone as USB bootable
disk. The FAT was formatted by Symbian and had no FAT* string but was
otherwise correct.
May I remove this check?

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


