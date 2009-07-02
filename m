Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMTQk-0001sd-21
	for mharc-grub-devel@gnu.org; Thu, 02 Jul 2009 17:02:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMTQi-0001p5-93
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:02:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMTQd-0001ft-QR
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:02:51 -0400
Received: from [199.232.76.173] (port=60018 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMTQd-0001fV-Io
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:02:47 -0400
Received: from mail-ew0-f208.google.com ([209.85.219.208]:43507)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MMTQd-0001Bz-2N
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:02:47 -0400
Received: by ewy4 with SMTP id 4so2441548ewy.42
	for <grub-devel@gnu.org>; Thu, 02 Jul 2009 14:02:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=rAucRjFDLLvBQPDZjo2uk6NRhPk/7BPOwdb5Swe011M=;
	b=iE6et4a/aFxANvv93Ytf12WO4+cwnpXUVOFfRwxMBgWECzGVuPJY2hqwYl4HSwO3Xd
	/59AENIdnTG37DTFtLIE53uhq87iGLIBvnOfVlyu6xXpwWWPbpfjQ3rbtVogSQLEtgPD
	aIJXzJNzfgwoWiSPcAKlKILH3f/MwQmVGCcTk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=hhZQfJUTjKXrBZy38yaUP/XFwweLBQB8az4Fk0xYMV1KDISMZ/ijdFgQt/ZFiDDzsw
	AnBf1ZYgAJmJwwMm5C74Bo6W+zrcZvjaykPlOzHYHPuvnxK7+jFLCG3zPqRx7las8w3F
	0ZyN2D6Lv4RC9c0rmCMIR5f5wNDxpWPlido9I=
MIME-Version: 1.0
Received: by 10.210.39.2 with SMTP id m2mr592831ebm.44.1246568564138; Thu, 02 
	Jul 2009 14:02:44 -0700 (PDT)
Date: Thu, 2 Jul 2009 23:02:44 +0200
Message-ID: <d7ead6de0907021402w47d48021w13e72fa59d8ecd2f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Absence notice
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
X-List-Received-Date: Thu, 02 Jul 2009 21:02:52 -0000

Hello. Tomorrow I go on my travel to France (RMLL) and won't be active
till 14 July. I'll stay in contact but will not be able to review
patches. I know that it doesn't change my status a lot right now -
last week was pretty busy too. When I come back I'll catch up with the
progress. If someone needs any of my patches in the trunk feel free to
commit.
Could someone review nested partition patch? It changes sufficiently a
lot to need a peer review and I need for clear network naming support
(I plan to use a syntax like (ftp,192.168.1.1,21,user,pass)/grub.cfg )
@Pavel: thank you very much for being so active and pushing project
forward.Keep up with the good work

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


