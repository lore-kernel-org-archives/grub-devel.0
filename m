Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OAj1O-00071o-JE
	for mharc-grub-devel@gnu.org; Sat, 08 May 2010 08:20:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1OAj1N-00071b-2W
	for grub-devel@gnu.org; Sat, 08 May 2010 08:20:41 -0400
Received: from [140.186.70.92] (port=59147 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OAj1K-00071T-Qm
	for grub-devel@gnu.org; Sat, 08 May 2010 08:20:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jarno.ilari.suni@gmail.com>) id 1OAj1J-0000WG-Ap
	for grub-devel@gnu.org; Sat, 08 May 2010 08:20:38 -0400
Received: from mail-ew0-f214.google.com ([209.85.219.214]:43636)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jarno.ilari.suni@gmail.com>) id 1OAj1J-0000W2-5G
	for grub-devel@gnu.org; Sat, 08 May 2010 08:20:37 -0400
Received: by ewy6 with SMTP id 6so671529ewy.32
	for <grub-devel@gnu.org>; Sat, 08 May 2010 05:20:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=7sBc59b48tpzM5tSqdEeUOKQCZJVUc+eQDc0p9tn1l8=;
	b=wXul7TGuqx6PhaMCq1rbo1VgQaV/7pCUOvWJMuVQkXyh8t3cNMQclhKLBQiwchzdFU
	VhaIpQkF3UTIR/yi6dhrvOE03ATlawaXGKasYLWxXsELXT1kLxGG+6ZQuo5H4gplMrWk
	Plrz24Vc7AaBE2Jn+MVH+n41BtuxVo27c7ywQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=iNbgb4XoGm0UtXjvQo84kW5Mf8l0zbtoY5tv0CqJ5oxQV8qPw+BL+e7yjjTBasD/4d
	oocOmXGYW70my1bJARg+LllH02SELkzARVJicNR9bG2lKiPd31ybpuaEu2MH65Ks+pNh
	xfl6mY2ds1Dn4s8+crSAmLEJciiLgqUZAc6RQ=
MIME-Version: 1.0
Received: by 10.213.76.12 with SMTP id a12mr599173ebk.55.1273321235474; Sat, 
	08 May 2010 05:20:35 -0700 (PDT)
Received: by 10.213.27.129 with HTTP; Sat, 8 May 2010 05:20:35 -0700 (PDT)
Date: Sat, 8 May 2010 15:20:35 +0300
Message-ID: <AANLkTina5mpGyO4qAFYYbWR6x2hGD8t8pa2PIxOquGOJ@mail.gmail.com>
From: Jarno Suni <jarno.ilari.suni@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Adding support for top grub menu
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
X-List-Received-Date: Sat, 08 May 2010 12:20:41 -0000

I have many operating systems in my computer and I use a top grub menu
in a separate partition to chainload boot loaders of  operating
systems. I think that practice is not supported well. I have made the
top menu by editing the grub.cfg of the dedicated partition manually.
I could avoid manual editing of grub.cfg, if I could give the custom
locations of what is currently read from /etc/grub.d/ and
/etc/default/grub to grub-mkconfig as command line arguments. (I think
I could use "mount --bind" already.)

-- 
http://www.iki.fi/8/


