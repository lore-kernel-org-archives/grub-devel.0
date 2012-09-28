Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THgk1-0007Wd-2W
	for mharc-grub-devel@gnu.org; Fri, 28 Sep 2012 16:00:53 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41780)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1THgjy-0007WS-9J
	for grub-devel@gnu.org; Fri, 28 Sep 2012 16:00:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1THgjx-0003qK-CW
	for grub-devel@gnu.org; Fri, 28 Sep 2012 16:00:50 -0400
Received: from nm24-vm7.bullet.mail.ird.yahoo.com ([212.82.109.198]:31423)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1THgjx-0003pz-10
	for grub-devel@gnu.org; Fri, 28 Sep 2012 16:00:49 -0400
Received: from [212.82.105.247] by nm24.bullet.mail.ird.yahoo.com with NNFMP;
	28 Sep 2012 20:00:48 -0000
Received: from [212.82.108.249] by tm19.bullet.mail.ird.yahoo.com with NNFMP;
	28 Sep 2012 20:00:47 -0000
Received: from [127.0.0.1] by omp1014.mail.ird.yahoo.com with NNFMP;
	28 Sep 2012 20:00:47 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 986667.50671.bm@omp1014.mail.ird.yahoo.com
Received: (qmail 94706 invoked by uid 60001); 28 Sep 2012 20:00:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s1024;
	t=1348862447; bh=DhcU4dnG0NCyQQePOnjwomMBtdrMVWqkfy8AoSeod1k=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=caJOboTOYvV01LKAaVr7L8jFT8A8pyZSSednkv6OHslXCH+P79v8kw/EQ/gRymIkuZ/m9y1DemT/F+7+rHca9+MK78CeyaHck243p5sZZ4ZchoTHuqXupcy9x9aPj7lEZq+6iRgVuPKOfPcTRi21aGIXGZb+LT5thR2osmHAvh4=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.co.uk;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=EgXZkMsB88+gG1OhYlxzHwwdlU60+DPudwR4xBYZ/xxj+qxYbSYxLVP7+p7CtfrYEMKop9J5hywzC3N8AiSiSVJ3uO+ddznPnsyLz3kB21E37fVbwEZ5ThXpmvbC1eS/9yx3rztgkhTyGtp+lxZP7ZEAPJZ92TWs7+txm32hMRc=;
X-YMail-OSG: _B.txCkVM1mgZwygcuCCUDmcjrEztd5UxT_M4QnLqvl92Nv
	yWdKkillsYhklX7HjRQa_losR50a9xR03_jDJxnS6c4V6Pvq3adgLv3GBn0W
	cX6GKivz6FCQm7pui.yXKZDfPrMFtfx0tSddXAfMaGSY3LZCzxNdZyDT3ZTb
	NsK6bU4lP3acsF0tIEI7hdcHumD7nIo_dF2nrL1ypGOfqaXPdWR7C74jhCjb
	Ve5aArrLAaRHeLnjYX52Hiqa9Dvb9oC1lB4KH2C9z1CnJ.e2cY93.0e2Bmb6
	5VAPAY7S6U2Aw5ps9GV91tS.cd1VfpXBObixPfW4CjIqiYRpxk3KuxVHfJkB
	U9gh_AMMEBoPAzGoYtUWAp7aY2uIpZRffAbbjvY1UfvSNS6f8ZMdtaGZHh_F
	U2dCg4jN5O_6sZDZfhAaQzpgXQCi0kfcbwGBzyy35ozJUwZ_8uCOyOw--
Received: from [81.133.5.94] by web28902.mail.ir2.yahoo.com via HTTP;
	Fri, 28 Sep 2012 21:00:46 BST
X-Mailer: YahooMailWebService/0.8.121.434
References: <mailman.48.1348848013.25404.grub-devel@gnu.org>
	<1348862242.71078.YahooMailNeo@web28904.mail.ir2.yahoo.com>
Message-ID: <1348862446.71070.YahooMailNeo@web28902.mail.ir2.yahoo.com>
Date: Fri, 28 Sep 2012 21:00:46 +0100 (BST)
From: Tom Davies <tomdavies04@yahoo.co.uk>
Subject: 2. Re: [2.00] grub-install use on UEFI system? (Andrey Borzenkov)
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
In-Reply-To: <1348862242.71078.YahooMailNeo@web28904.mail.ir2.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 212.82.109.198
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
X-List-Received-Date: Fri, 28 Sep 2012 20:00:51 -0000

Grrrr, sorry!!=A0 My last reply was meant to have subject-line =3D=0A=0A2. =
Re: [2.00] grub-install use on UEFI system? (Andrey Borzenkov)=0A=0Abut i s=
tuffed-up :(=0AApols and regards from=0ATom :)=0A

