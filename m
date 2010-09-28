Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0hzm-0003lj-J3
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 17:45:54 -0400
Received: from [140.186.70.92] (port=51625 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0hzj-0003le-SX
	for grub-devel@gnu.org; Tue, 28 Sep 2010 17:45:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <idv1985@mail.ru>) id 1P0hzi-0004h7-OH
	for grub-devel@gnu.org; Tue, 28 Sep 2010 17:45:51 -0400
Received: from f217.mail.ru ([217.69.128.151]:52340)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <idv1985@mail.ru>) id 1P0hzi-0004gx-D9
	for grub-devel@gnu.org; Tue, 28 Sep 2010 17:45:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail; 
	h=Message-Id:Content-Transfer-Encoding:Content-Type:Reply-To:In-Reply-To:References:Date:Mime-Version:Subject:Cc:To:From;
	bh=0gV4r2Ge4F9BDozMTVWl5dk6NX48bI5zCDxMbh/N/tc=; 
	b=wktspKwJzgGFxtzirkcd4tjc6q/6vg7NftKCsh0F800R/wo3hjx0vsawnItyVKzy5YLCLpdlQ3J2NQ485nWjoF/Gy9qJQ0q4SNrc+PmxGdEvo0fqfqBQBaoplYo93zED;
Received: from mail by f217.mail.ru with local 
	id 1P0hzf-0006iu-00; Wed, 29 Sep 2010 01:45:47 +0400
Received: from [109.188.12.134] by win.mail.ru with HTTP;
	Wed, 29 Sep 2010 01:45:47 +0400
From: Dmitry Ilyin <idv1985@mail.ru>
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0
X-Mailer: mPOP Web-Mail 2.19
X-Originating-IP: [109.188.12.134]
Date: Wed, 29 Sep 2010 01:45:47 +0400
References: <AEF680E6-B645-4290-B447-F381C79D479E@netscape.net>
In-Reply-To: <AEF680E6-B645-4290-B447-F381C79D479E@netscape.net>
Content-Type: text/plain; charset=koi8-r
Content-Transfer-Encoding: 8bit
Message-Id: <E1P0hzf-0006iu-00.idv1985-mail-ru@f217.mail.ru>
X-Spam: Not detected
X-Mras: Ok
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Cc: demetrioussharpe@netscape.net
Subject: Re: Grub2 Install Image
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Sep 2010 21:45:53 -0000


> 
> Hello all,
> Is there an install disk image for Grub2 as there was for Grub Legacy? I find
> it hard to install Grub2 onto a VMWare partition. If not, is there another way
> to do this? I'm doing this from a machine running Win7.

It's very easy, just boot your virtual machine from cd image. You need to boot into OS that can install 
grub2. Prepare your disk, mount on /mnt, run grub-install --root-directory=/mnt /your/disk.

You can use this:
http://www.supergrubdisk.org/ Very helpful with grub
http://rip.7bf.de/current/ RIP Linux best linux rescue system ever! Boots into RAM and you can do any disk 
related stuff with it, including grub2 install.

Any other linux live cd with grub will do the job.

