Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VZ9tJ-00017Y-Rd
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2013 21:39:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56276)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VZ9tB-00017P-8f
	for grub-devel@gnu.org; Wed, 23 Oct 2013 21:39:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VZ9t3-0003RQ-Qf
	for grub-devel@gnu.org; Wed, 23 Oct 2013 21:39:05 -0400
Received: from [50.115.112.57] (port=24890 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VZ9t3-0003R5-Ii
	for grub-devel@gnu.org; Wed, 23 Oct 2013 21:38:57 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:60814
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VZ9t0-001C7D-IX
	for grub-devel@gnu.org; Wed, 23 Oct 2013 19:38:54 -0600
From: Chris Murphy <lists@colorremedies.com>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_F05CDBCE-722A-4DDF-81E7-E6DBB8A7A6BC"
Subject: grub mishandles corrupt/missing primary GPT
Message-Id: <9DB3EF6D-6E26-4A9F-BB2D-07CCEF378D7A@colorremedies.com>
Date: Wed, 23 Oct 2013 19:38:52 -0600
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Thu, 24 Oct 2013 01:39:12 -0000


--Apple-Mail=_F05CDBCE-722A-4DDF-81E7-E6DBB8A7A6BC
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii

https://bugzilla.redhat.com/show_bug.cgi?id=3D1022743

Gist is, starting with a disk with valid PMBR, primary GPT, and backup =
GPT, if I zero LBA 2, I can no longer boot from the disk. I get a grub =
rescue prompt.

Instead, if I merely corrupt a portion of the first partitiontypeguid to =
mimic corruption, I can still boot, whereas this primary GPT fails =
checksums with both gdisk and parted.=20

This tells me that GRUB isn't checking for the validity of the primary =
GPT. And GRUB doesn't ever use the backup GPT.

Expected behavior is GRUB should check if the MBR is a PMBR (1st and =
only entry is type 0xEE) and if not then consider the disk MBR. If it is =
PMBR, check validity of the primary GPT header+table, if valid use it. =
If invalid, check validity of backup GPT header+table, if valid use it. =
If invalid, fail.

Chris Murphy=

--Apple-Mail=_F05CDBCE-722A-4DDF-81E7-E6DBB8A7A6BC
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=us-ascii

<html><body style=3D"word-wrap: break-word; -webkit-nbsp-mode: space; =
-webkit-line-break: after-white-space; "><a =
href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D1022743">https://bug=
zilla.redhat.com/show_bug.cgi?id=3D1022743</a><div><br></div><div>Gist =
is, starting with a disk with valid PMBR, primary GPT, and backup GPT, =
if I zero LBA 2, I can no longer boot from the disk. I get a grub rescue =
prompt.</div><div><br></div><div>Instead, if I merely corrupt a portion =
of the first partitiontypeguid to mimic corruption, I can still boot, =
whereas this primary GPT fails checksums with both gdisk and =
parted.&nbsp;</div><div><br></div><div>This tells me that GRUB isn't =
checking for the validity of the primary GPT. And GRUB doesn't ever use =
the backup GPT.</div><div><br></div><div>Expected behavior is GRUB =
should check if the MBR is a PMBR (1st and only entry is type 0xEE) and =
if not then consider the disk MBR. If it is PMBR, check validity of the =
primary GPT header+table, if valid use it. If invalid, check validity of =
backup GPT header+table, if valid use it. If invalid, =
fail.</div><div><br></div><div>Chris Murphy</div></body></html>=

--Apple-Mail=_F05CDBCE-722A-4DDF-81E7-E6DBB8A7A6BC--

