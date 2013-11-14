Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vgw1e-0000VG-0k
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2013 07:27:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57611)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <m.a.young@durham.ac.uk>) id 1Vgw1U-0000V4-GK
	for grub-devel@gnu.org; Thu, 14 Nov 2013 07:27:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <m.a.young@durham.ac.uk>) id 1Vgw1M-0004mx-ER
	for grub-devel@gnu.org; Thu, 14 Nov 2013 07:27:48 -0500
Received: from hermes2.dur.ac.uk ([129.234.248.2]:35041)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <m.a.young@durham.ac.uk>) id 1Vgw1M-0004mn-1T
	for grub-devel@gnu.org; Thu, 14 Nov 2013 07:27:40 -0500
Received: from smtphost3.dur.ac.uk (smtphost3.dur.ac.uk [129.234.252.3])
	by hermes2.dur.ac.uk (8.14.4/8.14.4) with ESMTP id rAECRRhm005312;
	Thu, 14 Nov 2013 12:27:31 GMT
Received: from procyon.dur.ac.uk (procyon.dur.ac.uk [129.234.250.129])
	by smtphost3.dur.ac.uk (8.14.4/8.14.4) with ESMTP id rAECRN5o007259
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Thu, 14 Nov 2013 12:27:23 GMT
Received: from procyon.dur.ac.uk (localhost [127.0.0.1])
	by procyon.dur.ac.uk (8.14.3/8.11.1) with ESMTP id rAECRNfn023081;
	Thu, 14 Nov 2013 12:27:23 GMT
Received: from localhost (dcl0may@localhost)
	by procyon.dur.ac.uk (8.14.3/8.14.3/Submit) with ESMTP id
	rAECRNPX023077; Thu, 14 Nov 2013 12:27:23 GMT
Date: Thu, 14 Nov 2013 12:27:23 +0000 (GMT)
From: M A Young <m.a.young@durham.ac.uk>
To: "=?ISO-8859-7?Q?Vladimir_'=F6-coder=2Fphcoder'_Serbinenko?="
	<phcoder@gmail.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
In-Reply-To: <5283DD8F.5080103@gmail.com>
Message-ID: <alpine.DEB.2.00.1311141213350.11266@procyon.dur.ac.uk>
References: <527EA084.6000706@gmail.com>
	<20131110084753.540b0107@opensuse.site>
	<alpine.DEB.2.00.1311131848160.27356@procyon.dur.ac.uk>
	<5283DD8F.5080103@gmail.com>
User-Agent: Alpine 2.00 (DEB 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED; BOUNDARY="8323329-1840768149-1384432043=:11266"
X-DurhamAcUk-MailScanner: Found to be clean, Found to be clean
X-DurhamAcUk-MailScanner-ID: rAECRRhm005312
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 129.234.248.2
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Thu, 14 Nov 2013 12:27:56 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1840768149-1384432043=:11266
Content-Type: TEXT/PLAIN; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by hermes2.dur.ac.uk id rAECRRhm005312

On Wed, 13 Nov 2013, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:

> On 13.11.2013 20:06, M A Young wrote:
>> It doesn't seem to understand sub-partitions. I can get it to work if
>> the boot files are in /dev/xvda but not in /dev/xvda1 .
>>
> insmod part_msdos
> insmod part_gpt

Right, if I add those to the embedded grub.cfg file I get to the standard=
=20
grub menu and the boot starts. However the boot doesn't get very far - it=
=20
loads the kernel and the initrd file and starts the kernel but the kernel=
=20
doesn't see the virtual disks so it doesn't get very far.

 	Michael Young
--8323329-1840768149-1384432043=:11266--

