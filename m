Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G3QSn-00069F-DP
	for mharc-grub-devel@gnu.org; Thu, 20 Jul 2006 00:48:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G3QSk-00068b-TX
	for grub-devel@gnu.org; Thu, 20 Jul 2006 00:48:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G3QSi-000686-1j
	for grub-devel@gnu.org; Thu, 20 Jul 2006 00:48:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G3QSh-000683-VA
	for grub-devel@gnu.org; Thu, 20 Jul 2006 00:48:35 -0400
Received: from [134.134.136.20] (helo=orsmga101-1.jf.intel.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1G3QSo-0006Vb-Pw
	for grub-devel@gnu.org; Thu, 20 Jul 2006 00:48:42 -0400
Received: from orsmga001.jf.intel.com ([10.7.209.18])
	by orsmga101-1.jf.intel.com with ESMTP; 19 Jul 2006 21:48:33 -0700
Received: from fmsmsx334.fm.intel.com (HELO fmsmsx334.amr.corp.intel.com)
	([132.233.42.1])
	by orsmga001.jf.intel.com with ESMTP; 19 Jul 2006 20:35:06 -0700
X-IronPort-AV: i="4.07,158,1151910000"; 
	d="scan'208"; a="67860360:sNHT1234994803"
Received: from fmsmsx311.amr.corp.intel.com ([132.233.42.214]) by
	fmsmsx334.amr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Wed, 19 Jul 2006 20:35:05 -0700
Received: from pdsmsx411.ccr.corp.intel.com ([172.16.12.89]) by
	fmsmsx311.amr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Wed, 19 Jul 2006 20:35:04 -0700
Received: from pdsmsx412.ccr.corp.intel.com ([172.16.12.94]) by
	pdsmsx411.ccr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Thu, 20 Jul 2006 11:35:00 +0800
X-MimeOLE: Produced By Microsoft Exchange V6.5
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Date: Thu, 20 Jul 2006 11:35:00 +0800
Message-ID: <CA502B3E9EE27B4490C87C12E3C7C85111D01D@pdsmsx412.ccr.corp.intel.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [BUG] grub-efi memeory map size is too small
thread-index: AcarrXqpbKSIHSapRaGE14DL7SwnVw==
From: "Mao, Bibo" <bibo.mao@intel.com>
To: <grub-devel@gnu.org>
X-OriginalArrivalTime: 20 Jul 2006 03:35:00.0689 (UTC)
	FILETIME=[7AF02C10:01C6ABAD]
Subject: [BUG] grub-efi memeory map size is too small
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 Jul 2006 04:48:39 -0000

	In function kern/efi/mm.c, macro MEMORY_MAP_SIZE is defined as
0x1000, on some platform, its memory map size is larger than
MEMORY_MAP_SIZE. And there is another function find_mmap_size which is
defined in loader/i386/efi/linux.c , I do not know whether this function
can be put in file mm.c, and get memory_map_size by find_mmap_size
function.


Thanks
Bibo,mao


