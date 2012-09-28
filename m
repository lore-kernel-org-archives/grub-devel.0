Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THggj-0006tH-E9
	for mharc-grub-devel@gnu.org; Fri, 28 Sep 2012 15:57:29 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37756)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1THggh-0006rT-Uf
	for grub-devel@gnu.org; Fri, 28 Sep 2012 15:57:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1THggh-0002i9-1E
	for grub-devel@gnu.org; Fri, 28 Sep 2012 15:57:27 -0400
Received: from nm23-vm0.bullet.mail.ird.yahoo.com ([212.82.109.229]:32024)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1THggg-0002gU-LZ
	for grub-devel@gnu.org; Fri, 28 Sep 2012 15:57:26 -0400
Received: from [212.82.105.246] by nm23.bullet.mail.ird.yahoo.com with NNFMP;
	28 Sep 2012 19:57:25 -0000
Received: from [212.82.108.123] by tm18.bullet.mail.ird.yahoo.com with NNFMP;
	28 Sep 2012 19:57:25 -0000
Received: from [127.0.0.1] by omp1032.mail.ird.yahoo.com with NNFMP;
	28 Sep 2012 19:57:25 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 100696.198.bm@omp1032.mail.ird.yahoo.com
Received: (qmail 5436 invoked by uid 60001); 28 Sep 2012 19:57:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s1024;
	t=1348862243; bh=U3XzWiNfUlBKwnMT7xzOSVgIJiFqSyfv3LzSHtjTUmw=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=l2sWLPumoJ1GPYsADyxJU4POmUJaCnFDOfDicAVhkU+fB/IUqUYvIPnyDBqeX0CTiyz4MphlW8qkxD7DnlNQ0mG9kX++l5KhUGGI0hLKkzt8/NHPASleFGgvmgHNDTcEk2Z8kjbPi96whV3zZrT/f3InfRIyk561EqKsh2d5vgY=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.co.uk;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=LAq4T7lLCCSIUt9SChYpDs6cLXKxJQ50phDndiDbd0TRRKZIZMxnjUbahr42HSnpm8bawSDwZP889x2FQ1Tm/x+01+YnTayLCG1i0jO7qVASFmhrr741tSOnlzkOxyEqPy36z2ps3pOgja3IeyG31BZwoEdsD3q6rsxRJAejZbk=;
X-YMail-OSG: rrhTc5kVM1lehe8G79leL6JCRB.zc0ByJF9PQqdLDhFJDLs
 wSwjemDIG
Received: from [81.133.5.94] by web28904.mail.ir2.yahoo.com via HTTP;
	Fri, 28 Sep 2012 20:57:22 BST
X-Mailer: YahooMailWebService/0.8.121.434
References: <mailman.48.1348848013.25404.grub-devel@gnu.org>
Message-ID: <1348862242.71078.YahooMailNeo@web28904.mail.ir2.yahoo.com>
Date: Fri, 28 Sep 2012 20:57:22 +0100 (BST)
From: Tom Davies <tomdavies04@yahoo.co.uk>
Subject: Re: Grub-devel Digest, Vol 103, Issue 29
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
In-Reply-To: <mailman.48.1348848013.25404.grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 212.82.109.229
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
X-List-Received-Date: Fri, 28 Sep 2012 19:57:28 -0000

=0A=0A=0ADoes it require being sworn in on a crossroad under full moon? I h=
ope=0A>no virgin sacrifice is needed, I have aversion to it ...=0A>=0A>But =
seriously, I am not native English speaker so I definitely expect=0A>someon=
e who is to review any documentation submission that goes beyond=0A>obvious=
 typo correction.=0A>=0A>And BTW, policy that any new command must be accom=
panied by respective=0A>documentation snippet would if not reduce, but at l=
east prevent=0A>further growth of GRUB2 undocumented features.=0A>=0A>-andr=
ey=0A>=0A>=0A>=0A=0A=0AHi :)=0AI think your English is mostly good enough.=
=A0 Hopefully the team is large enough for someone to proof-read your work =
but your extremely rare mistakes are large enough for most people to spot e=
ven at long-range on a dark night with a bad limp.=A0 You muddled-up "preve=
nt" with "reduce" but your meaning was clear and it's the type of thing a n=
ative English-speaker might do by mistake anyway.=A0 =0A=0ARegards from=0AT=
om :)=0A

