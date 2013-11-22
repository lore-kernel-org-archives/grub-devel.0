Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjsAP-00026S-1L
	for mharc-grub-devel@gnu.org; Fri, 22 Nov 2013 09:57:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35900)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Jackie.Huang@windriver.com>) id 1VjnuU-0000uq-BB
	for grub-devel@gnu.org; Fri, 22 Nov 2013 05:24:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Jackie.Huang@windriver.com>) id 1VjnuN-0005HD-Mm
	for grub-devel@gnu.org; Fri, 22 Nov 2013 05:24:26 -0500
Received: from mail.windriver.com ([147.11.1.11]:47897)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Jackie.Huang@windriver.com>) id 1VjnuN-0005H8-Fl
	for grub-devel@gnu.org; Fri, 22 Nov 2013 05:24:19 -0500
Received: from ALA-HCA.corp.ad.wrs.com (ala-hca.corp.ad.wrs.com
	[147.11.189.40])
	by mail.windriver.com (8.14.5/8.14.5) with ESMTP id rAMAOHl9029579
	(version=TLSv1/SSLv3 cipher=AES128-SHA bits=128 verify=FAIL);
	Fri, 22 Nov 2013 02:24:17 -0800 (PST)
Received: from [128.224.162.200] (128.224.162.200) by ALA-HCA.corp.ad.wrs.com
	(147.11.189.50) with Microsoft SMTP Server id 14.2.347.0;
	Fri, 22 Nov 2013 02:24:16 -0800
Message-ID: <528F30CE.5060409@windriver.com>
Date: Fri, 22 Nov 2013 18:24:14 +0800
From: jhuang0 <jackie.huang@windriver.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64;
	rv:17.0) Gecko/20130801 Thunderbird/17.0.8
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: [PATCH 2/2] grub-efi: allow compilation without large model
	support
References: <cover.1385113330.git.jackie.huang@windriver.com>
	<ad8e0d90b31413651a29270546493a6b3ce32865.1385113330.git.jackie.huang@windriver.com>
	<528F2CA2.6000908@gmail.com>
In-Reply-To: <528F2CA2.6000908@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mail.windriver.com id
	rAMAOHl9029579
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 147.11.1.11
X-Mailman-Approved-At: Fri, 22 Nov 2013 09:57:05 -0500
Cc: The development of GRUB 2 <grub-devel@gnu.org>, dvhart@linux.intel.com,
	openembedded-core@lists.openembedded.org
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
X-List-Received-Date: Fri, 22 Nov 2013 10:24:33 -0000



On 11/22/2013 6:06 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 22.11.2013 11:00, jackie.huang@windriver.com wrote:
>> +Upstream-Status: Inappropriate [compatibility]
> Should be backport as I'm about to commit my patch upstream once I've
> finished xen part and some documentation pertaining to introduced limit=
s
> (2GiB)

Ok, thanks, changed to backport.

Thanks,
Jackie

>

--=20
Jackie Huang
WIND RIVER | China Development Center
MSN:jackielily@hotmail.com
Tel: +86 8477 8594
Mobile: +86 138 1027 4745

