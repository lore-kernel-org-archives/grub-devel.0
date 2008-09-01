Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ka3XD-0007zE-B4
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 03:09:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ka3XB-0007xf-JL
	for grub-devel@gnu.org; Mon, 01 Sep 2008 03:09:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ka3XA-0007up-9S
	for grub-devel@gnu.org; Mon, 01 Sep 2008 03:09:08 -0400
Received: from [199.232.76.173] (port=58657 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ka3XA-0007uc-6G
	for grub-devel@gnu.org; Mon, 01 Sep 2008 03:09:08 -0400
Received: from mx20.gnu.org ([199.232.41.8]:8057)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1Ka3XA-0007X4-36
	for grub-devel@gnu.org; Mon, 01 Sep 2008 03:09:08 -0400
Received: from moutng.kundenserver.de ([212.227.126.177])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Ka3Wx-0005ze-FK
	for grub-devel@gnu.org; Mon, 01 Sep 2008 03:08:55 -0400
Received: from [85.180.11.64] (e180011064.adsl.alicedsl.de [85.180.11.64])
	by mrelayeu.kundenserver.de (node=mrelayeu6) with ESMTP (Nemesis)
	id 0ML29c-1Ka3Wp2R45-0001bd; Mon, 01 Sep 2008 09:08:47 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1219072615.4569.59.camel@fz.local>
References: <20080808202337.3440.57502.reportbug@sylvester.jejik.com.jejik.com>
	<1218277583.9301.6.camel@fz.local> <489EEAC5.4080209@jejik.com>
	<1218471512.6939.19.camel@fz.local> <1218735245.8950.10.camel@fz.local>
	<20080814180353.GC5614@thorin> <1218742324.10393.8.camel@fz.local>
	<20080814203856.GA23307@thorin>  <1218748505.10393.13.camel@fz.local>
	<1219071926.4569.57.camel@fz.local> <1219072615.4569.59.camel@fz.local>
Content-Type: text/plain
Date: Mon, 01 Sep 2008 09:08:46 +0200
Message-Id: <1220252926.4181.2.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX187T2dID65yG89v9R/ylEiKQFdbBV85uaHPdaR
	+nwLfpyMRKiwqU4NoystTVS4UtRsSk+8LDrMibyl1EFjXa6s+H
	17DhlDyo2PFryzU9fRNHsW5vH6e88DQ
X-detected-kernel: by mx20.gnu.org: Linux 2.6? (barebone, rare!)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Grub2 cannot find LVM volume groups with a dash (-) in
	the name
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
X-List-Received-Date: Mon, 01 Sep 2008 07:09:09 -0000

Am Montag, den 18.08.2008, 17:16 +0200 schrieb Felix Zielcke:

> Well attached is now the right one.

I want to bring the topic up again, so that this hopefully, so that this
hopefully won't get forgotten for a while again.

I have just noticed that we have a regression in our new debian
experimental upload, i.e. this /dev/md/N and LVM dash thing isn't
included there because I just hoped that it will be commited first
upstream before we do the upload :(

-- 
Felix Zielcke



