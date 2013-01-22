Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Txjjm-0007Jb-8Q
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2013 14:42:26 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33201)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Txjjj-0007J5-2q
	for grub-devel@gnu.org; Tue, 22 Jan 2013 14:42:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Txjji-000323-22
	for grub-devel@gnu.org; Tue, 22 Jan 2013 14:42:23 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:17956)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Txjjh-00031v-RS
	for grub-devel@gnu.org; Tue, 22 Jan 2013 14:42:21 -0500
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by userp1040.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id r0MJgJXm009295
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Tue, 22 Jan 2013 19:42:20 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r0MJgJxF029550
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Tue, 22 Jan 2013 19:42:19 GMT
Received: from abhmt116.oracle.com (abhmt116.oracle.com [141.146.116.68])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	r0MJgIUd030442; Tue, 22 Jan 2013 13:42:18 -0600
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 22 Jan 2013 11:42:18 -0800
Date: Tue, 22 Jan 2013 11:39:55 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH] Support Openfirmware disks with non-512B sectors
In-Reply-To: <20130122233548.3b7efcc9@opensuse.site>
Message-ID: <alpine.GSO.2.00.1301221138470.5355@oretfbsg>
References: <20130122124416.Horde.fXeeqJir309Q-s-wfJhzDAA@imap.linux.ibm.com>
	<alpine.GSO.2.00.1301221103580.5355@oretfbsg>
	<20130122233548.3b7efcc9@opensuse.site>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-1801211091-1358883596=:5355"
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
Cc: The development of GNU GRUB <grub-devel@gnu.org>, seth.goldberg@oracle.com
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
X-List-Received-Date: Tue, 22 Jan 2013 19:42:25 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-1801211091-1358883596=:5355
Content-Type: TEXT/PLAIN; charset=KOI8-R; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



Quoting Andrey Borzenkov, who wrote the following on Tue, 22 Jan 2013:

> =F7 Tue, 22 Jan 2013 11:04:19 -0800 (PST)
> Seth Goldberg <seth.goldberg@oracle.com> =D0=C9=DB=C5=D4:
>
>> Hi,
>>
>>    Why is this limited to OpenFirmware only?  Can you generate a patch t=
hat
>> supports 4KN disks on ALL platforms?
>>
>
> It already supports 4K sector internally and queries disk sector size
> for SCSI, ATA and EFI (at least). BIOS is always emulating 512 sector.

   That is not true.  True 4k native drives (on i386-pc) will not boot with=
=20
GRUB 2 due to issues in grub-setup (I have a proposal I'll send in a bit to=
=20
fix that).

  --S
---559023410-1801211091-1358883596=:5355--

