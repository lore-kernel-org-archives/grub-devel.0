Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UHifY-0004HE-CP
	for mharc-grub-devel@gnu.org; Mon, 18 Mar 2013 18:36:40 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47287)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UHifV-0004Gu-PI
	for grub-devel@gnu.org; Mon, 18 Mar 2013 18:36:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UHifU-0005FU-AA
	for grub-devel@gnu.org; Mon, 18 Mar 2013 18:36:37 -0400
Received: from qmta12.emeryville.ca.mail.comcast.net ([76.96.27.227]:42134)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UHifT-0005FK-VI
	for grub-devel@gnu.org; Mon, 18 Mar 2013 18:36:36 -0400
Received: from omta01.emeryville.ca.mail.comcast.net ([76.96.30.11])
	by qmta12.emeryville.ca.mail.comcast.net with comcast
	id D1851l0050EPchoACAcZbs; Mon, 18 Mar 2013 22:36:33 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta01.emeryville.ca.mail.comcast.net with comcast
	id DAcX1l00L0vQSkg8MAcYnV; Mon, 18 Mar 2013 22:36:33 +0000
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: USB3 3TB HDD boot
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <51478B44.6080208@gmail.com>
Date: Mon, 18 Mar 2013 16:36:31 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <D1F8B6D0-7DA2-4FEB-A0DA-433073DC943F@colorremedies.com>
References: <20130304191935.GF20462@csclub.uwaterloo.ca>
	<5134F71F.1040300@gmail.com>
	<20130304194307.GJ20462@csclub.uwaterloo.ca>
	<DA9F8AC9-ACE8-4028-A3C6-A699F0402B7E@colorremedies.com>
	<51359D36.1040105@gmail.com>
	<4C3F5BBE-86BD-488F-A5FE-9D834B428189@colorremedies.com>
	<20130315063812.4b84a40f@opensuse.site>
	<F2178D57-BC75-441E-A02C-7CF32A94C0FB@colorremedies.com>
	<20130315145129.GA1271@csclub.uwaterloo.ca>
	<318BCF38-E9A6-4AE3-907B-21F22CC00A4B@colorremedies.com>
	<20130315175343.GB1271@csclub.uwaterloo.ca>
	<2A9C3A6A-24A5-4E5E-B775-7A690447A875@colorremedies.com>
	<CAN+r_444KSB_dZeSd6cRjxqpfeuUWdMaTut=z0obtzBra0rTeQ@mail.gmail.com>
	<7F055B80-FE9D-4094-8415-C033C7D8778B@colorremedies.com>
	<51476E07.5030000@gmail.com>
	<451E244C-31FC-4919-B0C3-F26147DECFF1@colorremedies.com>
	<51478B44.6080208@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1363646193;
	bh=AY9Fig11ZpYBfXjPmb2mUMIjhB3y0DLcfeTtOC3hDlA=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=LzY3jDas3UskWNRpNtv/+6pB9nbVade4brGZCgXYIsijY3ziGq6vFKXyVfVtnbHEr
	zUfTSmNR5mJTFg97ESSDE+Ug+4LGBl+H8Og9DAfktgSoEdA1tzw8dISWUYvKXLPqdT
	ejyvtp7T3VXrf7gFH+79/l6BOf6MvPqz4uqUDLvtQ8ZMgKdmfcbuYBvULWsLs/d6JD
	lN2CncfYVT0lCVmgMyZ0MbWe78oZhQbP36inIobQrAAc5g2AqT/R25KyB/b2cB9wcm
	hDwTgZ/prpZjaJlaMEvTa5+ZtqiW+PM9RbgJLCDPqFhxe9jsR/jyUNgsjavsxjurdT
	SZ+3Xd7IdARaA==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 76.96.27.227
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
X-List-Received-Date: Mon, 18 Mar 2013 22:36:39 -0000


On Mar 18, 2013, at 3:46 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
>=20
> BIOS interfaces support up-to 64-bit LBA adressing so >2T is just =
issue
> of fixing bugs in BIOS.

Aha. OK good to know.

> On, the other hand problem with 4Kn is deeper as
> it doesn't seem to even be any implicit agreement of how such disks
> should be handled for booting. Nor does it seem any impmentation on
> either bootloader or BIOS side.

This is concerning. So at the moment the 4Kn drives are effectively data =
only, non-bootable. Is it the same situation for UEFI and BIOS? It seems =
the 4Kn release is premature. The 512e method has few downsides for any =
recent partitioning tool, which ensures alignment, and they are also =
bootable without concerns. I'm unaware of a downside.


Chris Murphy=

