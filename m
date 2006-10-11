Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GXcUo-0001RE-7y
	for mharc-grub-devel@gnu.org; Wed, 11 Oct 2006 07:43:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GXcUn-0001Qk-Cl
	for grub-devel@gnu.org; Wed, 11 Oct 2006 07:43:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GXcUm-0001QU-7H
	for grub-devel@gnu.org; Wed, 11 Oct 2006 07:43:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GXcUm-0001QR-1j
	for grub-devel@gnu.org; Wed, 11 Oct 2006 07:43:32 -0400
Received: from [134.134.136.20] (helo=mga02.intel.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GXccl-000400-Dt
	for grub-devel@gnu.org; Wed, 11 Oct 2006 07:51:47 -0400
Received: from orsmga001.jf.intel.com ([10.7.209.18])
	by mga02.intel.com with ESMTP; 11 Oct 2006 04:43:29 -0700
Received: from orsmsx332.jf.intel.com (HELO orsmsx332.amr.corp.intel.com)
	([192.168.65.60])
	by orsmga001.jf.intel.com with ESMTP; 11 Oct 2006 04:43:29 -0700
X-ExtLoop1: 1
X-IronPort-AV: i="4.09,294,1157353200"; 
	d="scan'208"; a="143277692:sNHT19148605"
Received: from orsmsx311.amr.corp.intel.com ([192.168.65.40]) by
	orsmsx332.amr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.211); 
	Wed, 11 Oct 2006 04:43:28 -0700
Received: from pdsmsx404.ccr.corp.intel.com ([172.16.12.64]) by
	orsmsx311.amr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.211); 
	Wed, 11 Oct 2006 04:43:28 -0700
Received: from pdsmsx412.ccr.corp.intel.com ([172.16.12.94]) by
	pdsmsx404.ccr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Wed, 11 Oct 2006 19:43:26 +0800
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: quoted-printable
x-mimeole: Produced By Microsoft Exchange V6.5
Date: Wed, 11 Oct 2006 19:43:26 +0800
Message-ID: <3E68BD4534D7FC4995E20ECE949EA0C72DA674@pdsmsx412.ccr.corp.intel.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Grub for ia64
Thread-Index: AcbtI3XyxbeJdy9KTOi9KKvaxT84ZQABly1A
From: "Mao, Bibo" <bibo.mao@intel.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-OriginalArrivalTime: 11 Oct 2006 11:43:26.0690 (UTC)
	FILETIME=[76F64C20:01C6ED2A]
Subject: RE: Grub for ia64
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
X-List-Received-Date: Wed, 11 Oct 2006 11:43:33 -0000

On IA64 module supporting is very complicated, I do not know whether
Grub2 can provide configuration file to compile command module with=20
both compile-in mode or module mode.

If commands are compiled with compile-in mode, then there may be only
one image and there is no need to relocate module.

Thanks
Bibo,mao

>-----Original Message-----
>From: grub-devel-bounces+bibo.mao=3Dintel.com@gnu.org
>[mailto:grub-devel-bounces+bibo.mao=3Dintel.com@gnu.org] On Behalf Of =
Johan
>Rydberg
>Sent: 2006=C4=EA10=D4=C211=C8=D5 19:20
>To: The development of GRUB 2
>Subject: Re: Grub for ia64
>
>Jeff Bailey <jbailey@raspberryginger.com> writes:
>
>>> > Anyhow, when I get a few more minutes over I'll try to review your
>>> > patches more in depth.
>>>
>>> A few comments;
>>>
>>>  * Would it be possible for you to rewrite kern/ia64/efi/startup.S,
>>>    so that you hold the copyright for it?
>>>
>>>  * Same goes for kern/ia64/efi/reloc_ia64.S.
>>
>> Who holds the copyright now?  If it's folks at HP, we can probably =
get a
>> disclaimer for it.
>
>Some files are both copyrighted by both HP and Mosberger-Tang:
>
>+  * Copyright (C) 2000 Hewlett-Packard Co
>+  * Copyright (C) 2000 David Mosberger-Tang <davidm@hpl.hp.com>
>
>Files that are from the GNU EFI package seem to be just copyrighted by
>HP:
>
>+    Copyright (C) 1999 Hewlett-Packard Co.
>+ 	Contributed by David Mosberger <davidm@hpl.hp.com>.
>
>How would one go about to get a disclaimer for them?
>
>~j


