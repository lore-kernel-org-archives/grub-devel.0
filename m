Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THPCP-0000Ym-QS
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2012 21:17:01 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33627)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1THPCM-0000Xa-G5
	for grub-devel@gnu.org; Thu, 27 Sep 2012 21:16:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1THPCL-0004rV-0v
	for grub-devel@gnu.org; Thu, 27 Sep 2012 21:16:58 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:30170)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1THPCK-0004rP-Pl
	for grub-devel@gnu.org; Thu, 27 Sep 2012 21:16:56 -0400
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by rcsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q8S1GtTm003088
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 28 Sep 2012 01:16:56 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q8S1GtNp018780
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 28 Sep 2012 01:16:55 GMT
Received: from abhmt114.oracle.com (abhmt114.oracle.com [141.146.116.66])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q8S1GtVh019551
	for <grub-devel@gnu.org>; Thu, 27 Sep 2012 20:16:55 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 27 Sep 2012 18:16:54 -0700
Date: Thu, 27 Sep 2012 18:16:38 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add testpci command
In-Reply-To: <alpine.GSO.2.00.1209271813320.1611@oretfbsg>
Message-ID: <alpine.GSO.2.00.1209271816270.1611@oretfbsg>
References: <20120927214211.GS2289@earth.li>
	<alpine.GSO.2.00.1209271813320.1611@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Fri, 28 Sep 2012 01:16:59 -0000


  Bah.  Ignore that.  I see your problem now.

  --S

Quoting Seth Goldberg, who wrote the following on Thu, 27 Sep 2012:

>
>  Why don't you just put a file on that virtual disk somewhere, call it 
> _I_AM_A_VIRTUAL_MACHINE_, and just test for its existence using the 
> comprehensive filesystem support of GRUB 2 ?
>
> --S
>
> Quoting Jonathan McDowell, who wrote the following on Thu, 27 Sep 2012:
>
>> I have a machine with both Linux and Windows installed on the hard
>> drive. Linux runs on the bare metal and I occasionally run the Windows
>> install in a VM using KVM pointed at /dev/sda. However if I'm not quick
>> enough, or Windows decides to reboot when I'm not around to notice, the
>> grub running under KVM will decide to boot Linux and much confusion
>> ensues.
>> 
>> I couldn't find an easy way to test what the running environment was, so
>> I knocked up a simple testpci command that allows me to test for the
>> existence of a PCI device and change the default boot option based on
>> that. I have:
>> 
>> | if testpci 8086:1237; then
>> |   set default="2"
>> | fi
>> 
>> in my grub.cfg to correctly select the Windows partition if the qemu
>> provided host bridge is present.
>> 
>> Signed-off-by: Jonathan McDowell <noodles@earth.li>
>> 
>> -----
>> === modified file 'grub-core/Makefile.core.def'
>> --- grub-core/Makefile.core.def	2012-09-08 07:40:24 +0000
>> +++ grub-core/Makefile.core.def	2012-09-27 21:00:31 +0000
>> @@ -837,6 +837,12 @@
>> };
>> 
>> module = {
>> +  name = testpci;
>> +  common = commands/testpci.c;
>> +  enable = pci;
>> +};
>> +
>> +module = {
>>   name = true;
>>   common = commands/true.c;
>> };
>> 
>> === added file 'grub-core/commands/testpci.c'
>> --- grub-core/commands/testpci.c	1970-01-01 00:00:00 +0000
>> +++ grub-core/commands/testpci.c	2012-09-27 21:15:02 +0000
>> @@ -0,0 +1,75 @@
>> +/* testpci.c - Test for PCI device existence.  */
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2012  Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published by
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#include <grub/pci.h>
>> +#include <grub/dl.h>
>> +#include <grub/extcmd.h>
>> +#include <grub/misc.h>
>> +#include <grub/i18n.h>
>> +
>> +GRUB_MOD_LICENSE ("GPLv3+");
>> +
>> +static int pcifound;
>> +static grub_pci_id_t pcisearch;
>> +
>> +static int NESTED_FUNC_ATTR
>> +grub_testpci_iter (grub_pci_device_t dev __attribute__ ((unused)),
>> +                   grub_pci_id_t pciid)
>> +{
>> +  if (pciid == pcisearch) {
>> +    pcifound = 1;
>> +    return 1;
>> +  }
>> +
>> +  return 0;
>> +}
>> +
>> +static grub_err_t
>> +grub_cmd_testpci (grub_command_t ctxt __attribute__ ((unused)),
>> +		  int argc,
>> +		  char **args)
>> +{
>> +  pcifound = 0;
>> +
>> +  if (argc != 1)
>> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Device to search for 
>> required");
>> +
>> +  if ((grub_strlen(args[0]) != 9) || args[0][4] != ':')
>> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Device ID must be 
>> xxxx:yyyy");
>> +
>> +  pcisearch = grub_strtoul(args[0], 0, 16) +
>> +    (grub_strtoul(&args[0][5], 0, 16) << 16);
>> +
>> +  grub_pci_iterate (grub_testpci_iter);
>> +
>> +  return pcifound ? GRUB_ERR_NONE : grub_error (GRUB_ERR_TEST_FAILURE, 
>> "false");
>> +}
>> +
>> +static grub_command_t cmd;
>> +
>> +GRUB_MOD_INIT(testpci)
>> +{
>> +  cmd = grub_register_command ("testpci", grub_cmd_testpci, "xxxx:yyyy",
>> +			       N_("Test for PCI device existence."));
>> +}
>> +
>> +GRUB_MOD_FINI(testpci)
>> +{
>> +  grub_unregister_command (cmd);
>> +}
>> -----
>> 
>> J.
>> 
>> -- 
>> I'm out of bed and dressed.  What more do you want?
>> 
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>> 
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

