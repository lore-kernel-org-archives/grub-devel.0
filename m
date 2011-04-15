Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QAc60-0007Qm-O1
	for mharc-grub-devel@gnu.org; Fri, 15 Apr 2011 02:01:32 -0400
Received: from eggs.gnu.org ([140.186.70.92]:59815)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1QAc5z-0007Qg-9i
	for grub-devel@gnu.org; Fri, 15 Apr 2011 02:01:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1QAc5y-0004yV-G6
	for grub-devel@gnu.org; Fri, 15 Apr 2011 02:01:31 -0400
Received: from web24103.mail.ird.yahoo.com ([87.248.114.167]:39039)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1QAc5y-0004yJ-8D
	for grub-devel@gnu.org; Fri, 15 Apr 2011 02:01:30 -0400
Received: (qmail 66908 invoked by uid 60001); 15 Apr 2011 06:01:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s1024;
	t=1302847287; bh=fODXTVmhT2E1n9MQ/bWgDGBHsLlDTzxt6m7LOsQu5H8=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=pz2Cd85N+4VR7mbm6r3G7VSn58cNMaqL9z3AN7J2QcMGfEBWZ6UpEG0BdLGofU7IP9qnqupOSQCF/sQtOS9nbpUDydoG6tDgCqy1QWxshNf5ONE2ulCWDYVS6EIJQBFaFFhwJzW4SkklbeNIDEcQaB/NdwP77m3gxuMc9wTyRkA=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.co.uk;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=ZMpxWZWxE62BjavV/dZ475UlR9RAfYDxo+6UkpqVU7tIkZIX84nGOGb/BHikoQc+rhRVB+J5s65BaU35y+Rz67ur0oV84+FwNj1linW1s26wrBQF5XEzDhirxmQHM81NE3dyE5o3cuAkpM0pTTmZxr8BW3mL6YBK6i1GaTYXlb0=;
Message-ID: <900682.51580.qm@web24103.mail.ird.yahoo.com>
X-YMail-OSG: PqRpPDkVM1nHUet7dqmX3ZZ3yE51KqS07wGTAAVNimRPMIf
	CQLPQ43FCGaRDAG33ZgrqmRSlFua6GzXHmT.qR4dze5fV0_nYs4g4CG5wx_z
	AC9caDKGNvnEXeelbkzMVG6t32CI1LCZWmZaJ.onoALBWYaV3ywh07T6Bkdl
	Xfuu.Mgvzw3her6IMPPEh2OI2E0i0lId7kRSbj9RjTEk43j2FTuYvdBPMq9.
	OjuLXTxHAFPx_ip5fAq70GsFeZra2ijqq5aGIYSaGuvN1QbJzwDDi4eLrDOV
	bdnJQlECEqjS9F92Xn0a_x94XQKdnTCQ70Re70Ur6GkLw9xU.x2k_DlevbLA
	sbT0dRzTyNOi8baQywtIttOtLU1CXdw--
Received: from [78.105.201.166] by web24103.mail.ird.yahoo.com via HTTP;
	Fri, 15 Apr 2011 07:01:27 BST
X-Mailer: YahooMailRC/559 YahooMailWebService/0.8.109.295617
References: <mailman.154.1302710422.11976.grub-devel@gnu.org>
Date: Fri, 15 Apr 2011 07:01:27 +0100 (BST)
From: Tom Davies <tomdavies04@yahoo.co.uk>
Subject: Recovery Partitions
To: grub-devel@gnu.org
In-Reply-To: <mailman.154.1302710422.11976.grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1216463157-1302847287=:51580"
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
X-Received-From: 87.248.114.167
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Apr 2011 06:01:32 -0000

--0-1216463157-1302847287=:51580
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi :)=0ACould grub2 give a menu item for Recovery Partitions?  It finds Win=
dows on sda2 =0Aon Ntfs but not the Windows Recovery Partition on sda1 on F=
at16?  Could i edit =0Athe menu "on the fly" as i might have done with grub=
 legacy or would the prober =0Athing need editing?=0AApols for the broken w=
ay Yahoo sends emails btw.  I have tried complaining to =0Athem and once fo=
und an obscure way of breaking my emails to everyone else except =0Amailing=
 lists but it was not viable.=0ASo, apols and regards from=0ATom :)=0A
--0-1216463157-1302847287=:51580
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:times new roman,new york,times,serif;fon=
t-size:12pt">Hi :)<br>Could grub2 give a menu item for Recovery Partitions?=
&nbsp; It finds Windows on sda2 on Ntfs but not the Windows Recovery Partit=
ion on sda1 on Fat16?&nbsp; Could i edit the menu "on the fly" as i might h=
ave done with grub legacy or would the prober thing need editing?<br>Apols =
for the broken way Yahoo sends emails btw.&nbsp; I have tried complaining t=
o them and once found an obscure way of breaking my emails to everyone else=
 except mailing lists but it was not viable.<br>So, apols and regards from<=
br>Tom :)<br></div></body></html>
--0-1216463157-1302847287=:51580--

