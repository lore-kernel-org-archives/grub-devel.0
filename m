Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GVgnM-0001o0-Kw
	for mharc-grub-devel@gnu.org; Thu, 05 Oct 2006 23:54:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GVgnK-0001ka-EZ
	for grub-devel@gnu.org; Thu, 05 Oct 2006 23:54:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GVgnH-0001dq-N4
	for grub-devel@gnu.org; Thu, 05 Oct 2006 23:54:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GVgnH-0001dn-LA
	for grub-devel@gnu.org; Thu, 05 Oct 2006 23:54:39 -0400
Received: from [134.134.136.24] (helo=mga09.intel.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GVgu4-0000H1-Sh
	for grub-devel@gnu.org; Fri, 06 Oct 2006 00:01:41 -0400
Received: from orsmga001.jf.intel.com ([10.7.209.18])
	by mga09.intel.com with ESMTP; 05 Oct 2006 20:54:36 -0700
Received: from fmsmsx332.fm.intel.com (HELO fmsmsx332.amr.corp.intel.com)
	([132.233.42.148])
	by orsmga001.jf.intel.com with ESMTP; 05 Oct 2006 20:54:35 -0700
X-ExtLoop1: 1
X-IronPort-AV: i="4.09,268,1157353200"; 
	d="scan'208"; a="141154635:sNHT21678405"
Received: from fmsmsx312.amr.corp.intel.com ([132.233.42.227]) by
	fmsmsx332.amr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Thu, 5 Oct 2006 20:54:35 -0700
Received: from pdsmsx411.ccr.corp.intel.com ([172.16.12.89]) by
	fmsmsx312.amr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Thu, 5 Oct 2006 20:54:35 -0700
Received: from pdsmsx412.ccr.corp.intel.com ([172.16.12.94]) by
	pdsmsx411.ccr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Fri, 6 Oct 2006 11:54:32 +0800
x-mimeole: Produced By Microsoft Exchange V6.5
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 6 Oct 2006 11:54:31 +0800
Message-ID: <3E68BD4534D7FC4995E20ECE949EA0C72DA66E@pdsmsx412.ccr.corp.intel.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Fix grub_strtoull
Thread-Index: AcboeLG0UuNq8r/cSmaq0ZX1oSk7zAAgfopQ
From: "Mao, Bibo" <bibo.mao@intel.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-OriginalArrivalTime: 06 Oct 2006 03:54:32.0329 (UTC)
	FILETIME=[2182BF90:01C6E8FB]
Subject: RE: Fix grub_strtoull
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
X-List-Received-Date: Fri, 06 Oct 2006 03:54:42 -0000

There are still two pending patch about EFI platform, one is big memory =
map patch, the other is 64-bit compatible patch. Can these two patches =
be applied also?

Thanks
Bibo,mao

>-----Original Message-----
>From: grub-devel-bounces+bibo.mao=3Dintel.com@gnu.org
>[mailto:grub-devel-bounces+bibo.mao=3Dintel.com@gnu.org] On Behalf Of =
Johan
>Rydberg
>Sent: 2006=C4=EA10=D4=C25=C8=D5 20:46
>To: The development of GRUB 2
>Subject: Re: Fix grub_strtoull
>
>tgingold@free.fr writes:
>
>> 2006-09-28  Tristan Gingold  <tristan.gingold@bull.net>
>>
>> 	* kern/misc.c (grub_strtoull): guess the base only if not specified.
>>
>
>Committed.


