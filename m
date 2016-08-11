Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bXnO0-0006Gd-6r
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2016 06:38:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41009)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian.ratiu@ni.com>) id 1bXnNx-0006EL-JQ
	for grub-devel@gnu.org; Thu, 11 Aug 2016 06:38:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian.ratiu@ni.com>) id 1bXnNu-00038A-FF
	for grub-devel@gnu.org; Thu, 11 Aug 2016 06:38:49 -0400
Received: from skprod3.natinst.com ([130.164.80.24]:47279 helo=ni.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian.ratiu@ni.com>) id 1bXnNu-00034h-6t
	for grub-devel@gnu.org; Thu, 11 Aug 2016 06:38:46 -0400
Received: from us-aus-mgwout2.amer.corp.natinst.com (nb-snip2-1338.natinst.com
	[130.164.19.135])
	by us-aus-skprod3.natinst.com (8.15.0.59/8.15.0.59) with ESMTP id
	u7BAcZ79022072
	for <grub-devel@gnu.org>; Thu, 11 Aug 2016 05:38:35 -0500
Received: from adi-pc-linux ([130.164.14.198])
	by us-aus-mgwout2.amer.corp.natinst.com (Lotus Domino Release 8.5.3FP6
	HF1218) with ESMTP id 2016081105383555-928504 ;
	Thu, 11 Aug 2016 05:38:35 -0500 
From: Ioan-Adrian Ratiu <adrian.ratiu@ni.com>
To: grub-devel@gnu.org
Subject: State of SMBIOS patches
User-Agent: Notmuch/0.22.1 (https://notmuchmail.org) Emacs/25.1.50.1
	(x86_64-unknown-linux-gnu)
Date: Thu, 11 Aug 2016 13:37:25 +0300
Message-ID: <87h9armw0q.fsf@adirat.com>
MIME-Version: 1.0
X-MIMETrack: Itemize by SMTP Server on US-AUS-MGWOut2/AUS/H/NIC(Release
	8.5.3FP6 HF1218|December 12, 2014) at 08/11/2016 05:38:35 AM,
	Serialize by Router on US-AUS-MGWOut2/AUS/H/NIC(Release 8.5.3FP6
	HF1218|December 12, 2014) at 08/11/2016 05:38:35 AM,
	Serialize complete at 08/11/2016 05:38:35 AM
Content-Type: text/plain
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2016-08-11_07:, , signatures=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 130.164.80.24
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Aug 2016 10:38:50 -0000

Hello

I also have usecases for the SMBIOS grub module posted at [1], mainly
exposing chasis-specific BIOS info to multiple kernels through params.

v6 was posted back in April and since then there's been no activity on
mail/git other than someone also expressing his need for mainlining [2].

What's the status of these patches? Do they need more work? I'd also
love to see them mainlined and am willing to put some work twoards it if
need be.

Thank you,
Ioan-Adrian

[1] http://lists.gnu.org/archive/html/grub-devel/2016-03/msg00119.html
[2] http://lists.gnu.org/archive/html/grub-devel/2016-04/msg00020.html

