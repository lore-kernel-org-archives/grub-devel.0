Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MsAdT-0001cF-EN
	for mharc-grub-devel@gnu.org; Mon, 28 Sep 2009 03:27:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MsAdR-0001cA-Qo
	for grub-devel@gnu.org; Mon, 28 Sep 2009 03:27:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MsAdM-0001bc-Oz
	for grub-devel@gnu.org; Mon, 28 Sep 2009 03:27:00 -0400
Received: from [199.232.76.173] (port=58893 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MsAdM-0001bX-BK
	for grub-devel@gnu.org; Mon, 28 Sep 2009 03:26:56 -0400
Received: from mx20.gnu.org ([199.232.41.8]:2887)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1MsAdL-00034I-NI
	for grub-devel@gnu.org; Mon, 28 Sep 2009 03:26:56 -0400
Received: from moutng.kundenserver.de ([212.227.17.10])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MsAdI-00069f-Hj
	for grub-devel@gnu.org; Mon, 28 Sep 2009 03:26:52 -0400
Received: from [85.180.4.214] (e180004214.adsl.alicedsl.de [85.180.4.214])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKKU2-1MtonG2fQc-0029T0; Mon, 28 Sep 2009 09:26:49 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <cbce21fb0909272342ic74e2d5s29ebc8b5b189333@mail.gmail.com>
References: <cbce21fb0909272342ic74e2d5s29ebc8b5b189333@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 28 Sep 2009 09:26:47 +0200
Message-Id: <1254122807.2872.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+0qW7OMyS1lSO4YDbJCk9ZRfZT261oTd0HgjO
	Wr11Y3jgVfOTD9aBR58QO0ftYrAuJ0rwTdzx0+kQ+BlaKlprkk
	gnr5OSwCrsGWdcsIaieTw==
X-detected-operating-system: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: load ISO from cd via grub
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
X-List-Received-Date: Mon, 28 Sep 2009 07:27:02 -0000

Am Montag, den 28.09.2009, 10:12 +0330 schrieb E.R:
> 
> I want to load ISO from cd,
> but grub couldn'n reconize cd device.
> Is there any way to find cd device via grub?
> 

With biosdisk module I think it gets only shown when you boot from a CD
But ata.mod can recognize it even when you don't boot from CD, but it's
not that well tested yet
grub-install --disk-module=ata /dev/sda


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



