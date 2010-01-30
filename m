Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nb5fr-0000Ar-1o
	for mharc-grub-devel@gnu.org; Sat, 30 Jan 2010 00:15:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nb5fo-0000Ae-Kk
	for grub-devel@gnu.org; Sat, 30 Jan 2010 00:15:08 -0500
Received: from [199.232.76.173] (port=60453 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nb5fo-0000AW-0F
	for grub-devel@gnu.org; Sat, 30 Jan 2010 00:15:08 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <bruce.dubbs@gmail.com>) id 1Nb5fn-0002S2-4b
	for grub-devel@gnu.org; Sat, 30 Jan 2010 00:15:07 -0500
Received: from mail-yx0-f186.google.com ([209.85.210.186]:62808)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1Nb5fm-0002Re-Ip
	for grub-devel@gnu.org; Sat, 30 Jan 2010 00:15:06 -0500
Received: by yxe16 with SMTP id 16so978877yxe.26
	for <grub-devel@gnu.org>; Fri, 29 Jan 2010 21:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type
	:content-transfer-encoding;
	bh=zHb3XqB74AoUty95y6jbMCkTKUni98C3s8HgLeufUeI=;
	b=S7GwDjeEzgB9CjYZbbxr2lo7E0xhCJ0ukSX2HlL4OMp3XS04fxYUt64iJEMT43Fbei
	msbM6BqQBfMwZIgEf/k0J0GcmGWBdUsP0V10KyE0MHSAU5JWJ/9qqM9Z0VL6kdo7i2Q8
	gqk4w13zYW3g8n338CGZ1+Mr3/UixS3AcNIjA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=VW5FF6hYKSODQCqbT6/y8LHeg4P1ra5oNO4UoL9TvdJXnww7QyHo3sCOeDeiLlPwKs
	L50Suvlv2hx2ZeOf6bME+n11tYTYEF2wpljpgQwvfXTl/64h6nbKqeBj3hd07SDHDsuI
	vIYybSerGpMoYrNlcZvSl4Kjj50psFf/y9qXQ=
Received: by 10.101.158.10 with SMTP id k10mr2229359ano.87.1264828505576;
	Fri, 29 Jan 2010 21:15:05 -0800 (PST)
Received: from ?192.168.0.75? (cpe-24-174-183-197.satx.res.rr.com
	[24.174.183.197])
	by mx.google.com with ESMTPS id 22sm977288ywh.30.2010.01.29.21.15.04
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 29 Jan 2010 21:15:05 -0800 (PST)
Message-ID: <4B63C058.6070901@gmail.com>
Date: Fri, 29 Jan 2010 23:15:04 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: GRUB FAQ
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
X-List-Received-Date: Sat, 30 Jan 2010 05:15:09 -0000

I'm working on updating the GRUB FAQ.  So far I've got the following 
questions.  Does anyone have any corrections or additional questions?

After I define the questions, I'll work on the answers.  :)

   -- Bruce


1.  I have questions about GRUB!
2.  Why did you need to rewrite GRUB?
3.  How does GNU GRUB differ from GRUB Legacy?
4.  Where is the documentation?
5.  Can GRUB boot my operating system from large hard disks?
6.  How are partitions specified?  It seems to be
     very different from the notation in my operating system.
7.  How can I boot Windows (or DOS) from a non-first disk?
8.  Can I install GRUB to a partition boot sector?
9.  How do I uninstall GRUB from my hard disk drive?
10. I installed GRUB, but it just hangs up.  What now?


