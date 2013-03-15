Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UGZWs-0000zY-9j
	for mharc-grub-devel@gnu.org; Fri, 15 Mar 2013 14:38:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42690)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGZWp-0000yP-Tl
	for grub-devel@gnu.org; Fri, 15 Mar 2013 14:38:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGZWo-0005LW-II
	for grub-devel@gnu.org; Fri, 15 Mar 2013 14:38:55 -0400
Received: from qmta01.emeryville.ca.mail.comcast.net
	([2001:558:fe2d:43:76:96:30:16]:52994)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UGZWo-0005L4-AD
	for grub-devel@gnu.org; Fri, 15 Mar 2013 14:38:54 -0400
Received: from omta09.emeryville.ca.mail.comcast.net ([76.96.30.20])
	by qmta01.emeryville.ca.mail.comcast.net with comcast
	id Bs4z1l02c0S2fkCA1uerCe; Fri, 15 Mar 2013 18:38:51 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta09.emeryville.ca.mail.comcast.net with comcast
	id Buep1l00h0vQSkg8Vueqx2; Fri, 15 Mar 2013 18:38:51 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: USB3 3TB HDD boot
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20130315175343.GB1271@csclub.uwaterloo.ca>
Date: Fri, 15 Mar 2013 12:38:49 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <2A9C3A6A-24A5-4E5E-B775-7A690447A875@colorremedies.com>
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
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1363372731;
	bh=RT2ipK1SbaxAy4uLPR0UQnI5ri2XEEQcDhad5yNLGKg=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=IvvD80K05YjJ8oCTQHUjFx2cicc6jgT2TzqY3qdUCZviBa63/vJlq/Pcf+uuuC89Z
	BlyuS7hFym5lIOm2OCWiErmtCPwghJR5eVdmw92wTpAbiAerUQmBZPsCAmqQ/3OR/n
	S/pOirkEXYIjsBTfrSQgFuqyL+X1oOvp2oG1PJwTHZ4VAYpoxTuNuzGA40DIXMXy0C
	FJT2eDtYVjxy1wvblSumGUtA6nSWCxHkF3tMbYuFJwxrBbHEAWQ09ji4l2maLKpy6h
	/uadtnEh8kCDsIiQXxAbpM00eHugmsCLRz+fL6zRebidXe8qJAw/GbqMTM9Ytxq6+a
	/dMAtYFTLoJ7g==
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
X-List-Received-Date: Fri, 15 Mar 2013 18:38:57 -0000


On Mar 15, 2013, at 11:53 AM, Lennart Sorensen =
<lsorense@csclub.uwaterloo.ca> wrote:

> On Fri, Mar 15, 2013 at 09:59:22AM -0600, Chris Murphy wrote:
>=20
>> If I want to see just the GPT header, which while only ~92 bytes, by =
spec it gets its own sector, there's far less superfluous information =
using a bs of 512 bytes than 4096 bytes.
>=20
> True, although the drive has to read 4096 bytes no matter how much you
> ask for.

OK.

In any case, these drives are floating around, and with at least one =
company's firmware (of unknown affected models) it causes a hang when =
trying to boot Windows. If the CSM-BIOS method is used to install Linux, =
I'd expect that to hang as well when such a drive is attached. I think =
it's reasonable to expect more strange behaviors as a result of these =
drives.

Chris Murphy=

