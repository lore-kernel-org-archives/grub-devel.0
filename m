Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UHhFN-00057t-E9
	for mharc-grub-devel@gnu.org; Mon, 18 Mar 2013 17:05:33 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48368)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UHhFJ-00056v-8v
	for grub-devel@gnu.org; Mon, 18 Mar 2013 17:05:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UHhFF-0006fz-A4
	for grub-devel@gnu.org; Mon, 18 Mar 2013 17:05:29 -0400
Received: from qmta01.emeryville.ca.mail.comcast.net
	([2001:558:fe2d:43:76:96:30:16]:54913)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UHhFF-0006cr-06
	for grub-devel@gnu.org; Mon, 18 Mar 2013 17:05:25 -0400
Received: from omta04.emeryville.ca.mail.comcast.net ([76.96.30.35])
	by qmta01.emeryville.ca.mail.comcast.net with comcast
	id D1hb1l0080lTkoCA195NBk; Mon, 18 Mar 2013 21:05:22 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta04.emeryville.ca.mail.comcast.net with comcast
	id D95L1l0080vQSkg8Q95MJj; Mon, 18 Mar 2013 21:05:21 +0000
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: USB3 3TB HDD boot
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <51476E07.5030000@gmail.com>
Date: Mon, 18 Mar 2013 15:05:20 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <451E244C-31FC-4919-B0C3-F26147DECFF1@colorremedies.com>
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
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1363640722;
	bh=vYxseV/s1GXI8iTokSVFIWplX3jyaNuimCKLXqm/s84=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=jQYdQmbQvdtQuPTbbbFXw1OY8SnCuSr4gt245+O2kBioG+TyekGhxQadmWRG8pmIl
	FkkhEVAbnUXVKB5mnBVbbfbql35URz6jmsGxn/GCCw8JaYuJzcFTfupCWf8kJMYPR3
	48QsfK2xFXIvpjYXROe9wNNX7+z+uzg1GXDJJsj5bRnHEZRYDvhIPzyWEf6DhmGOHS
	/JluZ839tK6zc77PUAnbP7xiUx7WAB3FXZX8Lbx7mTYvZsdyulvE2SnnHrsoD436q8
	Ia06JaMha9Y/jUjpVweo7JV1cpmVU2QQq5is8RerDFK7aNEiabRLnmJngJT/xKQuer
	f7Ahttkw7aJVQ==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 2001:558:fe2d:43:76:96:30:16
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
X-List-Received-Date: Mon, 18 Mar 2013 21:05:32 -0000


On Mar 18, 2013, at 1:41 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 18.03.2013 19:56, Chris Murphy wrote:
>=20
>>=20
>> On Mar 18, 2013, at 12:34 PM, Bob Lemar <forega17@gmail.com> wrote:
>>=20
>>> Guys, forget about 4K sectors. The problem is starting USB attached =
drive.
>>=20
>> Other USB drives aren't causing the reported problem, including other =
USB 3TB drives.
>>=20
>> Maybe the issue is the computer is USB 2.0 and this particular 4Kn =
drive is in a USB 3.0 enclosure, even if in theory the USB 3.0 drive =
should just fallback to 2.0.
>>=20
>=20
> It doesn't matter. I also tried with a 160GB 4Kn native disk. It =
wasn't
> bootable on any BIOS-based system either

What this user is reporting isn't an attempt to boot off the 4Kn disk. =
The EFI CSM seems to be hanging just by virtue of having the 4Kn disk =
attached (via USB). That disk has a GPT with PMBR, I had him zero first =
5 sectors so they don't contain boot loader code or other garbage.

Nevertheless what you're reporting, if its a wide spread behavior, =
obviates any value of 4Kn drives breathing life into MBR/BIOS such that =
they could support 2.2+TB boot drives. At least, short of flash updates =
for the BIOS.

Chris Murphy=

