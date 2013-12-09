Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vq3Q2-0005FC-U3
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 11:10:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42951)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vq3Pw-0005EA-Rf
	for grub-devel@gnu.org; Mon, 09 Dec 2013 11:10:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vq3Pr-0000Ym-QH
	for grub-devel@gnu.org; Mon, 09 Dec 2013 11:10:44 -0500
Received: from mail-la0-x22b.google.com ([2a00:1450:4010:c03::22b]:62934)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vq3Pr-0000YZ-Au
	for grub-devel@gnu.org; Mon, 09 Dec 2013 11:10:39 -0500
Received: by mail-la0-f43.google.com with SMTP id n7so1738849lam.16
	for <grub-devel@gnu.org>; Mon, 09 Dec 2013 08:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=zFeKdedGwLvyn3HsiAXhv24qv3ITln/T0Gz6zOfVuHg=;
	b=FK/p6kJ1AbpOe3Q6H+XUyKRSfeKmfh0cY5mEw2UftoPubtdTS/O1/Rc98ahVOwJf96
	twxi7dlji3EKsC9ZxDJAWFP6ZjP2FFjPmszV/IEZYY/B77Dzeqfe3iBbLqWyyG0O1mAg
	NIGMpNpjVm78WxZGPZvaQfDP0KdiMck3hqb0HwJcwcZ6Snvsh0cbXOxMO03KI05VWa+b
	0ILOg4GFGHjzgW13zFxQC6Fj00uFk5l0P6yMnf67ENx+j49joK6ESBvh7spH8gioFzcM
	S2Z8oEJGU3pJ9C4pBFTlLLsFw/wckQwAXELEWAuy+gzyrRIJbQo1cH0RCPYUqsQY/MnS
	F4aA==
X-Received: by 10.152.170.199 with SMTP id ao7mr2780208lac.40.1386605438265;
	Mon, 09 Dec 2013 08:10:38 -0800 (PST)
Received: from opensuse.site (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134]) by mx.google.com with ESMTPSA id
	di11sm15465259lac.0.2013.12.09.08.10.37 for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Mon, 09 Dec 2013 08:10:37 -0800 (PST)
Date: Mon, 9 Dec 2013 20:10:36 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Quick question?
Message-ID: <20131209201036.17dc5a34@opensuse.site>
In-Reply-To: <67BFA875989E5748A862DFF55409F2A21B14004F@IRSMSX104.ger.corp.intel.com>
References: <67BFA875989E5748A862DFF55409F2A21B14004F@IRSMSX104.ger.corp.intel.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22b
Cc: zoran.stojsavljevic@intel.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Dec 2013 16:10:49 -0000

В Mon, 9 Dec 2013 15:59:19 +0000
"Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com> пишет:

> Hello,
> 
> I see that grub-devel changed from bzr to git.
> 
> What will be the equivalent of: http://bzr.savannah.gnu.org/lh/grub/trunk/grub/changes ? This link does not work anymore.
> 

I think http://git.savannah.gnu.org/cgit/grub.git/log/ comes close.

> How to find what is the GRUB version, from the current snapshot taken from git (git clone git://git.savannah.gnu.org/grub.git)?
> 

Could you really do it from bzr checkout? Usually it is "git describe
HEAD" as long as project maintains release tags.

> Thank you,
> Zoran
> _______
> Most of The Time you should be "intel inside" to be capable to think "out of the box".
> 
> Intel GmbH
> Dornacher Strasse 1
> 85622 Feldkirchen/Muenchen, Deutschland
> Sitz der Gesellschaft: Feldkirchen bei Muenchen
> Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
> Registergericht: Muenchen HRB 47456
> Ust.-IdNr./VAT Registration No.: DE129385895
> Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


