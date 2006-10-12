Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GY01H-0007zN-Pp
	for mharc-grub-devel@gnu.org; Thu, 12 Oct 2006 08:50:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GY01F-0007xd-Cy
	for grub-devel@gnu.org; Thu, 12 Oct 2006 08:50:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GY01C-0007ve-Vs
	for grub-devel@gnu.org; Thu, 12 Oct 2006 08:50:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GY01C-0007vQ-Ee
	for grub-devel@gnu.org; Thu, 12 Oct 2006 08:50:34 -0400
Received: from [192.55.52.88] (helo=mga01.intel.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GY09Q-0007Ya-Ab
	for grub-devel@gnu.org; Thu, 12 Oct 2006 08:59:04 -0400
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by mga01.intel.com with ESMTP; 12 Oct 2006 05:50:32 -0700
Received: from unknown (HELO orsmsx335.jf.intel.com) ([10.22.226.40])
	by fmsmga001.fm.intel.com with ESMTP; 12 Oct 2006 05:50:29 -0700
X-ExtLoop1: 1
X-IronPort-AV: i="4.09,299,1157353200"; 
	d="scan'208"; a="145282356:sNHT1994705013"
Received: from orsmsx312.amr.corp.intel.com ([192.168.65.62]) by
	orsmsx335.jf.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Thu, 12 Oct 2006 05:50:26 -0700
Received: from pdsmsx404.ccr.corp.intel.com ([172.16.12.64]) by
	orsmsx312.amr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.211); 
	Thu, 12 Oct 2006 05:50:26 -0700
Received: from pdsmsx412.ccr.corp.intel.com ([172.16.12.94]) by
	pdsmsx404.ccr.corp.intel.com with Microsoft SMTPSVC(6.0.3790.1830); 
	Thu, 12 Oct 2006 20:50:24 +0800
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: quoted-printable
x-mimeole: Produced By Microsoft Exchange V6.5
Date: Thu, 12 Oct 2006 20:50:24 +0800
Message-ID: <3E68BD4534D7FC4995E20ECE949EA0C72DA678@pdsmsx412.ccr.corp.intel.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: Grub for ia64
Thread-Index: Acbt+92ExLb6PTI3SNSDbcMEvzFsEAAAGr/g
From: "Mao, Bibo" <bibo.mao@intel.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-OriginalArrivalTime: 12 Oct 2006 12:50:24.0176 (UTC)
	FILETIME=[FBFBC300:01C6EDFC]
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
X-List-Received-Date: Thu, 12 Oct 2006 12:50:37 -0000

It is reasonable to write a converter porting from =
util/i386/efi/grub-mkimage.c, I have one patch for x84_64, I am waiting =
for approval for FSF license. IA64 should be much complicated because =
IA64 relocation type is hairy.

Thanks
Bibo,mao

>-----Original Message-----
>From: grub-devel-bounces+bibo.mao=3Dintel.com@gnu.org
>[mailto:grub-devel-bounces+bibo.mao=3Dintel.com@gnu.org] On Behalf Of =
Johan
>Rydberg
>Sent: 2006=C4=EA10=D4=C212=C8=D5 20:12
>To: The development of GRUB 2
>Subject: Re: Grub for ia64
>
>Tristan Gingold <tgingold@free.fr> writes:
>
>>> You're telling me that EFI on your IA-64 system does not relocate =
the
>>> program before start executing it?  That sounds strange.
>>
>> It does relocate EFI PEI images.  Unfortunatly there is no tools to =
create
>> EFI PEI objects on Linux.  The gnu efi tools are kludgy: they use =
standard
>> gcc and ld, create an ELF image and convert it to a PEI image.  But =
the
>> relocations are not converted, they are simply put into the data =
section.
>
>How hard would it be to write a converter ourselves, starting with
>util/i386/efi/grub-mkimage.c?
>
>~j


