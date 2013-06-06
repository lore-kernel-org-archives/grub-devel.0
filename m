Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UkcCB-0007E7-Rr
	for mharc-grub-devel@gnu.org; Thu, 06 Jun 2013 11:33:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46277)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1UkcC9-0007Da-GA
	for grub-devel@gnu.org; Thu, 06 Jun 2013 11:33:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1UkcC8-0003qX-8J
	for grub-devel@gnu.org; Thu, 06 Jun 2013 11:33:45 -0400
Received: from nm6.bullet.mail.ird.yahoo.com ([77.238.189.63]:30425)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <tomdavies04@yahoo.co.uk>) id 1UkcC7-0003pP-O7
	for grub-devel@gnu.org; Thu, 06 Jun 2013 11:33:44 -0400
Received: from [77.238.189.231] by nm6.bullet.mail.ird.yahoo.com with NNFMP;
	06 Jun 2013 15:33:42 -0000
Received: from [212.82.98.106] by tm12.bullet.mail.ird.yahoo.com with NNFMP;
	06 Jun 2013 15:33:42 -0000
Received: from [127.0.0.1] by omp1043.mail.ir2.yahoo.com with NNFMP;
	06 Jun 2013 15:33:42 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 189314.8195.bm@omp1043.mail.ir2.yahoo.com
Received: (qmail 73111 invoked by uid 60001); 6 Jun 2013 15:33:41 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s1024;
	t=1370532821; bh=TDGluceTarRIorgFiLxvJ2lpVejVfsM+bIUOPlwUJ9g=;
	h=X-YMail-OSG:Received:X-Rocket-MIMEInfo:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=b7DYMhyclKFre3hwyuW7oHHVCXKIpAuHCUvG2G/YaAT29cliRDjwRmqiDxzY0EzrSmCv+HdHOCpCXw04MG0ywbkvOatwKjCM/lqXcC1+xzHDwjklFXYdU2aWIq8laGq74Oh6HzHNm+P7OfdTlq/lLisQ9G8jdLs38jZISTkHiHg=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.co.uk;
	h=X-YMail-OSG:Received:X-Rocket-MIMEInfo:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=C4EGb4AuV2ZY+nmaddmpwCbHzL8uD7zMYdwso9sd9qHPbK72swHEOgrEqmjEmMbuASRVg8Wh5BwLEkBIUyQABDdZqY0b7VMmjcGoZflfqI5HFxfgL0MSOC9T/pzQV2d7cFkT0vSAKkv0V9hnFkxr0Kh5zZIYx5sJsAg/jD2x0Pc=;
X-YMail-OSG: 5FqIcRUVM1lczW8dZ.pxxAWUG1XFWzd45qsNT.fd55YAQtS
	JaXc5KgJ4aPFsf1EC3V7l3Dr1PxQbAIxVWFs5K8nk5t.rTJ8.GF_lcOCzxd0
	MHUUHb8hkTU44vtkhrA1J2Dmbgfl12Snw_vMygQ2hwx_NLwh9ondJk6Xo895
	f5WKb8gBsKiH4I87WacpXuiqACh7H_M6PkapQKWpvNV.ZF837yhuObILLkIu
	T7cVpe4wiCGd2QxtCaDZ2lG.HGoBXKUcoGtRAnpcxrSB6dObR_xF23JFEQH2
	yi4eFOMly.iG74bKUgYx3vZCsisscMkghjkRNNKCDWtLZl2XK8AcXZKxCLch
	BZJq9TF1U_GENRcHoVCTy1N85KjUXxl0bG8jDcwVar0lKwIhtwfNGZnt3Wd8
	cvxLGxZWzYtYCjQxPeYOxwIBaZoNri6s3gYHbe3nnYnBPG4hyJG0PbggLAYH
	.6PGV4WGnCFVetULzoARE87QskCNNOJvR.nHvIrvNqRyH408Nn_uwuv6hRbV
	ZkjSZ1W9VGvH9p1Fq5qilj6m9sNJc4.zrehOVMw3JiMtr
Received: from [78.105.201.166] by web28903.mail.ir2.yahoo.com via HTTP;
	Thu, 06 Jun 2013 16:33:41 BST
X-Rocket-MIMEInfo: 002.001,
	SGkgOikKRnJvbSBhIHVzZXJzIHBvdi7CoCAKCgpUaGUgdGhpbmcgaSBsaWtlIGFib3V0IHRoZSBjdXJyZW50IHN5c3RlbSBpcyB0aGF0IGl0IG5vdyBzdWNjZXNzZnVsbHkgcGlja3MtdXAgdGhlIHZhcmlvdXMgIlJlY292ZXJ5IiBwYXJ0aXRpb25zIGNyZWF0ZWQgYnkgT0VNcyBvciBieSBXaW5kb3dzIDcgKHByb2JhYmx5IG90aGVycyB0b28pCgpJZGVhbGx5IGkgd291bGQgbGlrZSB0aGUgbWFpbiBXaW5kb3dzIHBhcnRpdGlvbnMgbmVhciB0aGUgdG9wIG9mIHRoZSBtZW51IGFuZCB0aG9zZSAiUmVjb3ZlcnkBMAEBAQE-
X-Mailer: YahooMailWebService/0.8.144.546
References: <mailman.26139.1370458399.22519.grub-devel@gnu.org>
Message-ID: <1370532821.69103.YahooMailNeo@web28903.mail.ir2.yahoo.com>
Date: Thu, 6 Jun 2013 16:33:41 +0100 (BST)
From: Tom Davies <tomdavies04@yahoo.co.uk>
Subject: Re: [RFC] Support for UEFI ESP in os-prober
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
In-Reply-To: <mailman.26139.1370458399.22519.grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="1089906027-355911882-1370532821=:69103"
X-detected-operating-system: by eggs.gnu.org: FreeBSD 8.x
X-Received-From: 77.238.189.63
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
X-List-Received-Date: Thu, 06 Jun 2013 15:33:46 -0000

--1089906027-355911882-1370532821=:69103
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

Hi :)=0AFrom a users pov.=A0 =0A=0A=0AThe thing i like about the current sy=
stem is that it now successfully picks-up the various "Recovery" partitions=
 created by OEMs or by Windows 7 (probably others too)=0A=0AIdeally i would=
 like the main Windows partitions near the top of the menu and those "Recov=
ery" ones near the bottom along with options to test memory and stuff.=A0 =
=0A=0A=0AI still find it frustrating that older kernels don't get hidden aw=
ay but i gather that is dealt with by a more recent version than the one i =
am using.=A0 =0A=0A=0AHowever, Grub2 is pretty fantastic as it is.=A0 It se=
ems a lot more robust and sophisticated than Grub-legacy and Lilo.=A0 Even =
those 2 were far more robust and advanced than the Windows ones.=A0 So, goo=
d work all!=A0 =0A=0AMany thanks and regards from =0A=0ATom :)=A0 =0A
--1089906027-355911882-1370532821=:69103
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

<html><body><div style=3D"color:#000; background-color:#fff; font-family:ve=
rdana, helvetica, sans-serif;font-size:10pt"><div>Hi :)</div><div>From a us=
ers pov.&nbsp; <br></div><div style=3D"color: rgb(0, 0, 0); font-size: 13.3=
333px; font-family: verdana,helvetica,sans-serif; background-color: transpa=
rent; font-style: normal;"><br></div><div style=3D"color: rgb(0, 0, 0); fon=
t-size: 13.3333px; font-family: verdana,helvetica,sans-serif; background-co=
lor: transparent; font-style: normal;"><span>The thing i like about the cur=
rent system is that it now successfully picks-up the various "Recovery" par=
titions created by OEMs or by Windows 7 (probably others too)</span></div><=
div style=3D"color: rgb(0, 0, 0); font-size: 13.3333px; font-family: verdan=
a,helvetica,sans-serif; background-color: transparent; font-style: normal;"=
><br><span></span></div><div style=3D"color: rgb(0, 0, 0); font-size: 13.33=
33px; font-family: verdana,helvetica,sans-serif; background-color:
 transparent; font-style: normal;"><span>Ideally i would like the main Wind=
ows partitions near the top of the menu and those "Recovery" ones near the =
bottom along with options to test memory and stuff.&nbsp; <br></span></div>=
<div style=3D"color: rgb(0, 0, 0); font-size: 13.3333px; font-family: verda=
na,helvetica,sans-serif; background-color: transparent; font-style: normal;=
"><span><br></span></div><div style=3D"color: rgb(0, 0, 0); font-size: 13.3=
333px; font-family: verdana,helvetica,sans-serif; background-color: transpa=
rent; font-style: normal;"><span>I still find it frustrating that older ker=
nels don't get hidden away but i gather that is dealt with by a more recent=
 version than the one i am using.&nbsp; <br></span></div><div style=3D"colo=
r: rgb(0, 0, 0); font-size: 13.3333px; font-family: verdana,helvetica,sans-=
serif; background-color: transparent; font-style: normal;"><br><span></span=
></div><div style=3D"color: rgb(0, 0, 0); font-size: 13.3333px; font-family=
:
 verdana,helvetica,sans-serif; background-color: transparent; font-style: n=
ormal;">However, Grub2 is pretty fantastic as it is.&nbsp; It seems a lot m=
ore robust and sophisticated than Grub-legacy and Lilo.&nbsp; Even those 2 =
were far more robust and advanced than the Windows ones.&nbsp; <span>So, go=
od work all!&nbsp; <br></span></div><div style=3D"color: rgb(0, 0, 0); font=
-size: 13.3333px; font-family: verdana,helvetica,sans-serif; background-col=
or: transparent; font-style: normal;"><span>Many thanks and regards from <b=
r></span></div><div style=3D"color: rgb(0, 0, 0); font-size: 13.3333px; fon=
t-family: verdana,helvetica,sans-serif; background-color: transparent; font=
-style: normal;"><span>Tom :)&nbsp; </span></div></div></body></html>
--1089906027-355911882-1370532821=:69103--

