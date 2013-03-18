Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UHfEm-00045v-U7
	for mharc-grub-devel@gnu.org; Mon, 18 Mar 2013 14:56:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43055)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UHfEj-0003yH-G6
	for grub-devel@gnu.org; Mon, 18 Mar 2013 14:56:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UHfEi-0001Z8-7g
	for grub-devel@gnu.org; Mon, 18 Mar 2013 14:56:45 -0400
Received: from qmta02.emeryville.ca.mail.comcast.net ([76.96.30.24]:54361)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UHfEh-0001Yd-TU
	for grub-devel@gnu.org; Mon, 18 Mar 2013 14:56:44 -0400
Received: from omta18.emeryville.ca.mail.comcast.net ([76.96.30.74])
	by qmta02.emeryville.ca.mail.comcast.net with comcast
	id D1YY1l0021bwxycA26wgFl; Mon, 18 Mar 2013 18:56:40 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta18.emeryville.ca.mail.comcast.net with comcast
	id D6we1l00C0vQSkg8e6wfYe; Mon, 18 Mar 2013 18:56:39 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: USB3 3TB HDD boot
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAN+r_444KSB_dZeSd6cRjxqpfeuUWdMaTut=z0obtzBra0rTeQ@mail.gmail.com>
Date: Mon, 18 Mar 2013 12:56:38 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <7F055B80-FE9D-4094-8415-C033C7D8778B@colorremedies.com>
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
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1363633000;
	bh=0t47EKT08OoF3M3AYLCEwDcjHTwPgPBqnRzeVzQp5K0=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=BdELTLsGYjRIzgulUCrvKquJ52WWuJzb+qKjePfW4CTSHOaBh7alGIzj5J5El04Wl
	JdHWZEnogZMou4d364NY9xEgLcAWuFF29FE2K7zRBwBnvX9KiIarL8BhnVlVy2nM/A
	Uc+FwXqZGCl+TlIzQtb1GLpgRvpM4PY5HTGeIGZps4w1wZYVTzMs7taWt0fXNgMNnp
	SSFa5gRnTWJhDNVKkqpLOgMUbdDjM8bN/ROduQu1Pv1CZ1S2ZAwJn2wMcug835LtpC
	YYI2KATf/B7OjxI8dwjwaJW96ZpcIJ1kcg0VoihoLAEaoVMwPUYIy/g6brmEGS76hH
	NeARDe2/EEMSQ==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 76.96.30.24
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
X-List-Received-Date: Mon, 18 Mar 2013 18:56:47 -0000


On Mar 18, 2013, at 12:34 PM, Bob Lemar <forega17@gmail.com> wrote:

> Guys, forget about 4K sectors. The problem is starting USB attached =
drive.

Other USB drives aren't causing the reported problem, including other =
USB 3TB drives.

Maybe the issue is the computer is USB 2.0 and this particular 4Kn drive =
is in a USB 3.0 enclosure, even if in theory the USB 3.0 drive should =
just fallback to 2.0.


Chris Murphy=

