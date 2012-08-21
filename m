Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T3qEa-0001kb-BF
	for mharc-grub-devel@gnu.org; Tue, 21 Aug 2012 11:19:12 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42609)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kent.loving@boeing.com>) id 1T3qES-0001k0-PL
	for grub-devel@gnu.org; Tue, 21 Aug 2012 11:19:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kent.loving@boeing.com>) id 1T3qER-000724-MN
	for grub-devel@gnu.org; Tue, 21 Aug 2012 11:19:04 -0400
Received: from slb-mbsout-02.boeing.com ([130.76.64.129]:43083)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kent.loving@boeing.com>) id 1T3qER-00071Y-ET
	for grub-devel@gnu.org; Tue, 21 Aug 2012 11:19:03 -0400
Received: from slb-mbsout-02.boeing.com (localhost.localdomain [127.0.0.1])
	by slb-mbsout-02.boeing.com (8.14.4/8.14.4/DOWNSTREAM_MBSOUT) with
	ESMTP id q7LFIrcs027738
	for <grub-devel@gnu.org>; Tue, 21 Aug 2012 08:18:53 -0700
Received: from XCH-NWHT-08.nw.nos.boeing.com (xch-nwht-08.nw.nos.boeing.com
	[130.247.25.112])
	by slb-mbsout-02.boeing.com (8.14.4/8.14.4/UPSTREAM_MBSOUT) with ESMTP
	id q7LFIqEP027725
	(version=TLSv1/SSLv3 cipher=RC4-MD5 bits=128 verify=OK)
	for <grub-devel@gnu.org>; Tue, 21 Aug 2012 08:18:52 -0700
Received: from XCH-NW-08V.nw.nos.boeing.com ([130.247.25.89]) by
	XCH-NWHT-08.nw.nos.boeing.com ([130.247.25.112]) with mapi;
	Tue, 21 Aug 2012 08:18:58 -0700
From: "Loving, Kent" <kent.loving@boeing.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Date: Tue, 21 Aug 2012 08:18:57 -0700
Subject: grub 'if' expression with 'or' operation
Thread-Topic: grub 'if' expression with 'or' operation
Thread-Index: Ac1/sEioNCax4Ju0TVmdIBcCd14KVQ==
Message-ID: <CDEDD3F85588BD4DA6850F876161950B4C8E3820B3@XCH-NW-08V.nw.nos.boeing.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-TM-AS-MML: No
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 130.76.64.129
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
X-List-Received-Date: Tue, 21 Aug 2012 15:19:10 -0000

Hello,

I'm trying to write an expression that will be true if either one of two fi=
les are present. The expression must return true if either ntldr or bootmgr=
 is present on the first partition of the first drive. If either one is pre=
sent I want to boot to windows on that partition.

So I tried:

if [ -e (hd0,msdos1)/ntldr -o -e (hd0,msdos1)/bootmgr ] ; then
   #do stuff to boot windows

This works great if ntldr is present. But if ntldr is NOT present, and boot=
mgr is present, then the test fails. So I reversed the order:

if [ -e (hd0,msdos1)/bootmgr -o -e (hd0,msdos1)/ntldr ] ; then
   #do stuff to boot windows
=09
Which works if bootmgr is present, but not for ntldr.

In other words, it appears that combining expressions with or operation doe=
s not work. Only the first operand is used. Is the or operation implemented=
?

I guess I can change separate the expression into two separate if statement=
s.

Thanks,
Kent Loving

