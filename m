Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WbJ7S-0005wM-K5
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2014 20:26:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44941)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJ7K-0005w8-Gw
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:26:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJ7E-0003ME-C0
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:26:50 -0400
Received: from mga11.intel.com ([192.55.52.93]:5019)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <joseph.t.mroczek@intel.com>) id 1WbJ7E-0003Lz-63
	for grub-devel@gnu.org; Fri, 18 Apr 2014 20:26:44 -0400
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by fmsmga102.fm.intel.com with ESMTP; 18 Apr 2014 17:26:39 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.97,886,1389772800"; d="scan'208";a="523150282"
Received: from orsmsx105.amr.corp.intel.com ([10.22.225.132])
	by fmsmga002.fm.intel.com with ESMTP; 18 Apr 2014 17:26:39 -0700
Received: from orsmsx156.amr.corp.intel.com (10.22.240.22) by
	ORSMSX105.amr.corp.intel.com (10.22.225.132) with Microsoft SMTP Server
	(TLS) id 14.3.123.3; Fri, 18 Apr 2014 17:26:39 -0700
Received: from orsmsx109.amr.corp.intel.com ([169.254.2.79]) by
	ORSMSX156.amr.corp.intel.com ([169.254.8.132]) with mapi id
	14.03.0123.003; Fri, 18 Apr 2014 17:26:39 -0700
From: "Mroczek, Joseph T" <joseph.t.mroczek@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RFC Patch [0/2] PXE Add support for proxy DHCP
Thread-Topic: RFC Patch [0/2] PXE Add support for proxy DHCP
Thread-Index: Ac9bZgbK/xJMyQNnTDGT+UDzlA/udg==
Date: Sat, 19 Apr 2014 00:26:39 +0000
Message-ID: <6D165E863E048E4D86C25F15CEA5329797665DF1@ORSMSX109.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.22.254.139]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 192.55.52.93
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
X-List-Received-Date: Sat, 19 Apr 2014 00:26:56 -0000

Hello:

Currently, grub does not support getting boot server information from a pro=
xy DHCP server. This patch set adds this support for EFI. If the approach i=
s good, I will go back and create a i386-pc patch as well.

It works by combining the contents from the two DHCP packets into a single =
source. This seems simpler and cleaner than updating all the DHCP code to w=
ork with multiple packets and juggling precedence across all the options.

Any help in getting this support into grub would be greatly appreciated.

~joe



