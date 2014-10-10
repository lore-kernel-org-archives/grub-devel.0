Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XcdJL-0007ci-Rn
	for mharc-grub-devel@gnu.org; Fri, 10 Oct 2014 12:44:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44915)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rcorujo@yahoo.com>) id 1XcdJD-0007bU-Pf
	for grub-devel@gnu.org; Fri, 10 Oct 2014 12:44:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rcorujo@yahoo.com>) id 1XcdJ7-0004g8-3g
	for grub-devel@gnu.org; Fri, 10 Oct 2014 12:44:51 -0400
Received: from nm9-vm6.bullet.mail.ne1.yahoo.com ([98.138.91.102]:35741)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rcorujo@yahoo.com>) id 1XcdJ6-0004fp-SU
	for grub-devel@gnu.org; Fri, 10 Oct 2014 12:44:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
	t=1412959480; bh=mvSyTAySx7o4YoIMslmqK0UyNLvk6g3BCqdH/mWGKbQ=;
	h=Date:From:Reply-To:To:Subject:From:Subject;
	b=aQ9kO1DUMH/roshWQsaGxLznnDGsB+x3oqNm2xv2tZVEgVEvM6lRabpoSG6hCGt4pmkd/Lb9TpdrbVQvv4w0lhli2ILprY4LcmIm4dPyAOOoeTEUj0N/pfELaGp2GVUz4b+q5DY6bx1fPEst3nTRfPwpiOEe/p29CapMr9c9eureoaeq2Abwx2+WGhHPASpnzWWtYWkiEU6gGqMJYpCCYRbaE0z+aUpSuflfcV23ls+wwjoiNaw8z1f6d+2K2vpKHPGC8oIO2nCeDNX2CXmVFNfxJU3tRgtUPrPCiMziLmEd178XQr/xK5IcX3xtPFvJlSRwD79oXuPTVs8t2Gl8cg==
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s2048; d=yahoo.com;
	b=Uw3lBANHctyrsEHUkuCAbllhxlmiuAhAqSAcd9u6MrlWFg5p34Pkoy1Wj8OzwKTM1w/Tdns2l/vxZb7XfHT/URBQFC+Z6Zi/WxWs2DbxqHunQAn9S652qdaP0QytDcwx8sJAhPXZWdlAeoRO/+h3hbH6nwCNB7jVxjEX1XGJGYaoKa8ZDRGcoVrCWsbnIW94QYisk+Wc6UFh0Z7RUkXWJqwwoO2vxCDkgG0+6d/nurMlscnxRI6JPLK5zMks1fsCLMYz3mFwPPqfpEBjccRsj44jviksSTKHLQkVAT8bQ1x7+w0tAUhbFsxC3JaWWsFyBkSgitKRScQpcTBUWl9cMA==;
Received: from [98.138.226.180] by nm9.bullet.mail.ne1.yahoo.com with NNFMP;
	10 Oct 2014 16:44:40 -0000
Received: from [98.138.88.235] by tm15.bullet.mail.ne1.yahoo.com with NNFMP;
	10 Oct 2014 16:44:40 -0000
Received: from [127.0.0.1] by omp1035.mail.ne1.yahoo.com with NNFMP;
	10 Oct 2014 16:44:40 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 505648.16094.bm@omp1035.mail.ne1.yahoo.com
X-YMail-OSG: 5_JR_0AVM1k.BYWudkMESPgRQ2sBJeD40YPoGXYRGhuIM6m5t8i8nQErEQBjWCz
	zUqfYhK7ez1Ecyi3aO8aBAHli4OpDpR5Iz_84EtxXTkSGf2jygzlq9LQqYNVy0WktOx937jD9AFj
	KS6Z2DWObYgbV4yzuJ1kkSfaalP7D3axBddxiIuKd.E2bbwwcG15srplmuErFJSJ.kzFYaE74xss
	uEplXa4.VrAJlhWgTZx_Uc6RCMAR2LXhDG8_CSQDMfqNkTzo3uUiivs3HoU4IQHTA4iOjwTcoDGu
	40jnxqmoNsMjq5IV21zfTy794rVi2WhY4esp6pBZVJnjh1vVspk4vyW25mugLlqSjCoGFNZ9hk9W
	7MMPJZ0yLZW5Nsi4aU1naaENyopfqPL13X_PJelen7TfhOh3KuFe8YR.x9z08sgxn9jtGTTF1xh2
	ENf3CtxMXcUnPelDPFLvLyP0pleiiaCpSpTTELUb6lGGGJYD67wXWHZhdh7UFtNDYH..Qq4eVArP
	_dZxLlf7rJ8NJTB1JaRDYwW2cXcwawMHbG3K04Mf.2S5IakZitRG5U3K24Z0vTkDc_g5IpkQ-
Date: Fri, 10 Oct 2014 16:44:39 +0000 (UTC)
From: Rigoberto Corujo <rcorujo@yahoo.com>
To: The Development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <1695065850.111988.1412959479763.JavaMail.yahoo@jws100192.mail.ne1.yahoo.com>
Subject: How can I submit patch for bug #42944 ?
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_111987_1083872872.1412959479760"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 98.138.91.102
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
X-List-Received-Date: Fri, 10 Oct 2014 16:44:58 -0000

------=_Part_111987_1083872872.1412959479760
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,
I attached a patch to bug #42944 and would like to know how I would go about getting it committed to the source tree?
https://savannah.gnu.org/bugs/?42944
Thank you.
Rigoberto Corujo
------=_Part_111987_1083872872.1412959479760
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><body><div style=3D"color:#000; background-color:#fff; font-family:He=
lveticaNeue-Light, Helvetica Neue Light, Helvetica Neue, Helvetica, Arial, =
Lucida Grande, sans-serif;font-size:16px"><div dir=3D"ltr" id=3D"yui_3_16_0=
_1_1412959225199_9216">Hi,</div><div dir=3D"ltr" id=3D"yui_3_16_0_1_1412959=
225199_9215"><br></div><div dir=3D"ltr" id=3D"yui_3_16_0_1_1412959225199_92=
14">I attached a patch to bug #42944 and would like to know how I would go =
about getting it committed to the source tree?</div><div dir=3D"ltr" id=3D"=
yui_3_16_0_1_1412959225199_9214"><br></div><div dir=3D"ltr" id=3D"yui_3_16_=
0_1_1412959225199_9214" class=3D"" style=3D"">https://savannah.gnu.org/bugs=
/?42944</div><div class=3D"" style=3D"" id=3D"yui_3_16_0_1_1412959225199_94=
13"><br class=3D"" style=3D""></div><div class=3D"" style=3D"" id=3D"yui_3_=
16_0_1_1412959225199_9413" dir=3D"ltr">Thank you.</div><div class=3D"" styl=
e=3D"" id=3D"yui_3_16_0_1_1412959225199_9413" dir=3D"ltr"><br></div><div cl=
ass=3D"" style=3D"" id=3D"yui_3_16_0_1_1412959225199_9413" dir=3D"ltr">Rigo=
berto Corujo</div><div></div></div></body></html>
------=_Part_111987_1083872872.1412959479760--

