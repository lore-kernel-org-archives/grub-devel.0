Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QWDjX-0001AG-6x
	for mharc-grub-devel@gnu.org; Mon, 13 Jun 2011 16:27:39 -0400
Received: from eggs.gnu.org ([140.186.70.92]:44116)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sx9_account@yahoo.de>) id 1QWDjT-00019d-0Z
	for grub-devel@gnu.org; Mon, 13 Jun 2011 16:27:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sx9_account@yahoo.de>) id 1QWDjR-0007cP-HO
	for grub-devel@gnu.org; Mon, 13 Jun 2011 16:27:34 -0400
Received: from smtp102-mob.biz.mail.ukl.yahoo.com ([212.82.96.169]:38412)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <sx9_account@yahoo.de>) id 1QWDjR-0007cH-3Y
	for grub-devel@gnu.org; Mon, 13 Jun 2011 16:27:33 -0400
Received: (qmail 10269 invoked from network); 13 Jun 2011 20:27:31 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.de;
	h=DKIM-Signature:Received:X-Yahoo-SMTP:X-YMail-OSG:X-Yahoo-Newman-Property:References:In-Reply-To:X-Apple-Yahoo-Original-Message-Folder:Mime-Version:Content-Type:Content-Transfer-Encoding:Message-Id:X-Mailer:From:X-Apple-Yahoo-Replied-Msgid:Subject:Date:To;
	b=5C1O3mQOBy++82l8JQpQAIyfKtmesiFKO2fVNKbNXRRkr7WShvL7jOH18uZVl2jXi3XyMYGPucVwG+BaLx7TPkeE6deGo3Q8bWd+VGaAssjOuTtods+FDNbHni6VuY1uR9oupGTFk2SLfD1r/GwNhDirTnMeC7iMeezwH3bVLJA=
	; 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.de; s=s1024;
	t=1307996851; bh=SGo/N7zJZYrmshx71TaP4Ofbh+bAHYv3Df9hm19Q1wc=;
	h=Received:X-Yahoo-SMTP:X-YMail-OSG:X-Yahoo-Newman-Property:References:In-Reply-To:X-Apple-Yahoo-Original-Message-Folder:Mime-Version:Content-Type:Content-Transfer-Encoding:Message-Id:X-Mailer:From:X-Apple-Yahoo-Replied-Msgid:Subject:Date:To;
	b=lzw7M6fsSDaqBFipEY1sxTM3qTu6h4O1bH7GuJRWJRjJmk600PFceRHcWZiO3imz/lXPNXZhDO6ErF3n+2r7MVK8iwzLOsXJTMfipb8kITkPXgdoGjEoLl1/8EBHlrmtaLvhvwN9ePjB5Yvy8UOxyZWA5FQPh7O1ZpJk3sHLssw=
Received: from [192.168.2.100] (sx9_account@84.58.103.85 with xymcookie)
	by smtp102-mob.biz.mail.ukl.yahoo.com with SMTP;
	13 Jun 2011 20:27:30 +0000 GMT
X-Yahoo-SMTP: v.Mz_2GswBCby49MqCFABpOflVHjx66h
X-YMail-OSG: nSQJJCAVM1kZ5Q3NtoN2_dG9u7UzGf8IVg2o58yyvSAe4kb
	7jEpA1GNbtP.186Lpdwx25xx.ah3vb2jh3JwU2UkPZnz3SMahd4hwO4KCdyv
	tvEYlPKvDaU4Padoc0w0UgZJCiGP3t98WWudc.nGecqMn90h9pUs3zHloKjV
	hf4R.ntCSc2a2drcYBHqWzEIhe3UgEw2EoE8jmwPQEp.vENFmHr13u9tdW.u
	._ZvMouse9Bm3_C38Lfvzml_iQ_BuoH81.9Mr1eNnSrKvfWxKUS9B.ehmEGE
	XCgePVQ6ONp8aVfzjrL1qh1IhGTcawCXymeWNsoofrAlVq__fmz0vk4yYdWR
	z.G25yY3_p8XE96M3ikbla05gnM60IlWVZaIAbpmi3624e5kT0gX6LIoZDKX
	0MQ8kwH_ZDO5d
X-Yahoo-Newman-Property: ymail-3
References: <mailman.110.1307980830.24685.grub-devel@gnu.org>
In-Reply-To: <mailman.110.1307980830.24685.grub-devel@gnu.org>
X-Apple-Yahoo-Original-Message-Folder: Inbox
Mime-Version: 1.0 (iPod Mail 8G4)
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Message-Id: <AFFF3E11-513E-4354-94BF-C3621AD95F9F@yahoo.de>
X-Mailer: iPod Mail (8G4)
From: Erik Heller <sx9_account@yahoo.de>
X-Apple-Yahoo-Replied-Msgid: 1_56263_AC5uUtQAAHtlTfY17AAGdVAjtc8
Subject: Re: os-prober
Date: Mon, 13 Jun 2011 22:28:25 +0200
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 212.82.96.169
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
X-List-Received-Date: Mon, 13 Jun 2011 20:27:37 -0000

Hi all,

I have experienced the same problem for a while on Debian Sid (aptosid) with=
 the latest GRUB 1.99.
OS-prober can detect my Windows Recovery partition (FAT32) but it doesn't de=
tect my partition where Win Vista is installed on.
So it still seems to be unfixed.

Greetings
Erik



>   1. os-prober does not detect Windows if there is a /boot folder
>      in the    Windows partition (yannubuntu@gmail.com)
> Dear all,
>=20
> do you know if this bug has been corrected in GRUB 1.99 ?
> https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/796531
>=20
> Regards
> ~Yann

