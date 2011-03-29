Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4gcb-0002Wd-P1
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2011 17:38:41 -0400
Received: from [140.186.70.92] (port=48512 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4gcX-0002PB-Mk
	for grub-devel@gnu.org; Tue, 29 Mar 2011 17:38:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1Q4gcS-00067O-Vn
	for grub-devel@gnu.org; Tue, 29 Mar 2011 17:38:34 -0400
Received: from web63503.mail.re1.yahoo.com ([69.147.97.58]:32809)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1Q4gcS-00067C-TX
	for grub-devel@gnu.org; Tue, 29 Mar 2011 17:38:32 -0400
Received: (qmail 34181 invoked by uid 60001); 29 Mar 2011 21:38:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1301434712; bh=thO8SN5yfqaDyZIXQMQAccKV5ss5J7OGtZR2oAnCMmU=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:Cc:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=IUqPp3arnWT/nAcWlH8FJQJvUssN1f0OwJcPqmzVnPXZgdVE6KUITuVeq0XqFK7OiNjvAlHwG+hn+Pl/TpXA9BZUjxoixoHjnBMmIGzPtXBEClLwY6lWijW0CXgSn8xiULOhQuTYJBwKzaNtVDHPkcctnlxUjZuJ+9TO3yo/eAo=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:Cc:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=tTB7tBslJ63nXKD0qM9atsAHIfmx/HuAXK2jWz18Lh5j6NmUbmUjvhJtzF2asmAQuj6tC9coe/n8G1Qo8jjGNejXiutQaGOnr1FeJ1z2qFTAiPpgizaBRDwbYALAxztTxlFzLPdEsrvAvc+5vk+AGOvJadoPBssyu7qr/YH3CRM=;
Message-ID: <152220.20849.qm@web63503.mail.re1.yahoo.com>
X-YMail-OSG: l2Bq..kVM1mreNjXuM8Bcp6Rby_Ipl78JDouEYmw.TrxKi.
	_sgI5wBj_7wcwmuJ21eNuok1vW7pNJNLOXoPUZhF8gsSal6hoKL__jmRpdj3
	H6Ik03qbboa1g2fMoL1yPRFtDFd2TiIuZXdGUSdhY4iUYjdBVZ8GlvBzT69D
	gLD.acv1aIGHuIjvOIUtVDPC1BPNNDydUsR.zl8RW2WPoQQPKePF8wKcWsiE
	IEcVsuH6Vh_nzMxI2aGJS6Cl1kmZWQVfNC15dA7oX2iTaZl.GzZbIvLsYGYM
	ZjumTaZzj_gpaBh_obUlerTxDJEkpN5275GeUrwWnbxjZRooyU5CmVyr9yQ0
	LbBOnb.2V9RErxAExkOzPHOaqY6YsZVoeJJMfFy28hIPE5w--
Received: from [189.163.80.134] by web63503.mail.re1.yahoo.com via HTTP;
	Tue, 29 Mar 2011 14:38:32 PDT
X-Mailer: YahooMailClassic/12.0.2 YahooMailWebService/0.8.109.295617
Date: Tue, 29 Mar 2011 14:38:32 -0700 (PDT)
From: Gus Zernial <gus_zernial@yahoo.com>
To: grub-devel@gnu.org
In-Reply-To: <4D913069.4040300@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
X-Received-From: 69.147.97.58
Cc: =?utf-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: Out of Memory Error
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
X-List-Received-Date: Tue, 29 Mar 2011 21:38:39 -0000

Thanks for your reply. First of all, the error is "Out of disk", not =0A"Ou=
t of memory", my bad=0A=0A> Are you able to see the devices needed for boot=
 if you type=0A> "ls" ?=0A> Also adding --debug-image=3Dall to grub-install=
 would enable=0A> extra debug messages=0A> Regards Vladimir '=CF=86-coder/p=
hcoder' Serbinenko=0A=0AYes I can see the devices needed to boot, when typi=
ng ls.=0A=0AAfter adding --debug-image=3Dall here's what I get=0A=0Akern/di=
sk.c: 245: Opening 'hd0,msdos1' ...=0Apartmap/msdos.c: 101: partition 0: fl=
ag 0x0, type 0x83, start 0x3f, len 0x75286e0  =0Akern/fs.c: 54: Detecting e=
xt2 ...=0Akern/disk.c: 397: Read out of range: sector 0x440013f (out of dis=
k).=0Akern/disk.c: 330: Closing 'hd0'=0Aerror: out of disk=0AEntering rescu=
e mode ...=0Agrub rescue>

