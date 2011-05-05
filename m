Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QHmVG-0001eg-UH
	for mharc-grub-devel@gnu.org; Wed, 04 May 2011 20:33:14 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33122)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aravind_s_873@yahoo.com>) id 1QHmVD-0001ea-M9
	for grub-devel@gnu.org; Wed, 04 May 2011 20:33:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aravind_s_873@yahoo.com>) id 1QHmVC-0007fj-H9
	for grub-devel@gnu.org; Wed, 04 May 2011 20:33:11 -0400
Received: from nm7-vm2.bullet.mail.ne1.yahoo.com ([98.138.90.155]:38130)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <aravind_s_873@yahoo.com>) id 1QHmVC-0007ff-A8
	for grub-devel@gnu.org; Wed, 04 May 2011 20:33:10 -0400
Received: from [98.138.90.51] by nm7.bullet.mail.ne1.yahoo.com with NNFMP;
	05 May 2011 00:33:09 -0000
Received: from [98.138.89.245] by tm4.bullet.mail.ne1.yahoo.com with NNFMP;
	05 May 2011 00:33:09 -0000
Received: from [127.0.0.1] by omp1059.mail.ne1.yahoo.com with NNFMP;
	05 May 2011 00:33:09 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 604146.87441.bm@omp1059.mail.ne1.yahoo.com
Received: (qmail 71744 invoked by uid 60001); 5 May 2011 00:33:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1304555589; bh=6qIwCGpsO5SNXZjQQGxm8HxnejagZ8ozuw21Y5KtpS8=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=jwVXu7F+kKopkduXiFxb+sFi30JQptzc5oERfmztBhXomJFDYz6WCIrPmyzYLE1yJ4xxkQr7gYqEc1rSdFf7Jj3XzXspqqsfZgBnQOJo0lPMfcAcjmCpRmzIk8rPLLvIjhkUbR65EdPoeOnWtkyZO1FU9qqbJdNThN8r/humw4U=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=05cTfMVPWawTynoyHvGIfiR+A7b+3DDeV7BLXO/0trH17UP0m/PVzT8xXdagzIvBCC8D3P2645DxWPo+7Ie8awaJifNoi1Tx+GT/ZFCcEVzdVvD3TN27zkUMNU6lnue3LG0FPNv47aZLo+vYukNbksWVTYCCDiUN74eiGFOArUQ=;
Message-ID: <437556.26437.qm@web120003.mail.ne1.yahoo.com>
X-YMail-OSG: TsG7.MUVM1m9JijvIf.rpYshq0QC6UZIb5sFHHaiDKF7Lba
	8vj_Uk0Ez4owO992kNWxreb3n91.FPflgNitMlaEfLGR7LEg87VQo9kB6GNI
	WCZxmUWhyA2EhcG_LTdhnnGq1iqP3Gu.5wPtlYGCM84z9d9rGeOV1EZM5CD7
	bIGxQxcVLMc_Gb159dgky_vUFE08vQEL7QGj1Lwa6FfY.HCRUsrgwd0IBx18
	qAgs40TeHJ5E_ilvHXjf19dDu14vdOKrPXR6XsWc0xjZ_PhU5Qszn4JK0zTN
	wL4yVo3Vm7TA70MGjALspY3HqHAoaBvwq.NMmI_u1DT0U4_45UdRfQUJpY_I
	OxxCX7OxfCDiQQXn1OJsJJJ6NZ8rteQ8BWMW.6buJ7yjU8dZiwUO4IQ--
Received: from [128.107.239.233] by web120003.mail.ne1.yahoo.com via HTTP;
	Wed, 04 May 2011 17:33:09 PDT
X-Mailer: YahooMailWebService/0.8.110.299900
References: <330565.20832.qm@web120015.mail.ne1.yahoo.com>
	<4DC1D2AF.8080109@gmail.com>
Date: Wed, 4 May 2011 17:33:09 -0700 (PDT)
From: Aravind Srinivasan <aravind_s_873@yahoo.com>
Subject: Re: How to UEFI PXE boot with Grub2 ?
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4DC1D2AF.8080109@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.138.90.155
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
X-List-Received-Date: Thu, 05 May 2011 00:33:12 -0000

=0A=0A> a) Don't use HTML mail=0AOk..Dint realize yahoo! used HTML.=0A=0A> =
b) Not implemented yet.=0AThanks for the info. Something that might happen =
in near future ?=0A=0A-Aravind=0A=0A=0A=0A________________________________=
=0AFrom: Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=0AT=
o: grub-devel@gnu.org=0ASent: Wednesday, May 4, 2011 3:26 PM=0ASubject: Re:=
 How to UEFI PXE boot with Grub2 ?=0A=0AOn 05.05.2011 00:09, Aravind Sriniv=
asan wrote:=0A> Hi,=0A>=0A> I am trying to boot using UEFI PXE. Grub2 is bu=
ilt as an EFI image.=0A> UEFI PXE stack is able to download Grub2 image fro=
m the tftp server,=0A> but the Grub2 itself doesnt seem to be able to find =
the config file=0A> (which is on the tftp server in the same directory). I =
couldnt find=0A> any documentation related to this. Appreciate any pointers=
 on this.=0A>=0Aa) Don't use HTML mail=0Ab) Not implemented yet.=0A> Thanks=
,=0A> Aravind=0A>=0A>=0A> _______________________________________________=
=0A> Grub-devel mailing list=0A> Grub-devel@gnu.org=0A> https://lists.gnu.o=
rg/mailman/listinfo/grub-devel=0A=0A=0A-- =0ARegards=0AVladimir '=CF=86-cod=
er/phcoder' Serbinenko=0A=0A=0A=0A_________________________________________=
______=0AGrub-devel mailing list=0AGrub-devel@gnu.org=0Ahttps://lists.gnu.o=
rg/mailman/listinfo/grub-devel

