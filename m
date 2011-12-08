Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RYkVU-0005JQ-J0
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2011 15:23:52 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35285)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RYkVS-0005JK-D7
	for grub-devel@gnu.org; Thu, 08 Dec 2011 15:23:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RYkVR-0004ga-5E
	for grub-devel@gnu.org; Thu, 08 Dec 2011 15:23:50 -0500
Received: from rcsinet15.oracle.com ([148.87.113.117]:52076)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RYkVQ-0004gW-Sn
	for grub-devel@gnu.org; Thu, 08 Dec 2011 15:23:49 -0500
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pB8KNhrG026306
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 8 Dec 2011 20:23:44 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pB8KNgW8001351
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Thu, 8 Dec 2011 20:23:43 GMT
Received: from abhmt106.oracle.com (abhmt106.oracle.com [141.146.116.58])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pB8KNa4b016714; Thu, 8 Dec 2011 14:23:37 -0600
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 08 Dec 2011 12:23:36 -0800
Date: Thu, 8 Dec 2011 12:23:22 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: HP root-caues analysis for GRUB "Red screen of death" on
	DL120/DL360 G7 servers
In-Reply-To: <4EE11B19.6000300@gmail.com>
Message-ID: <alpine.GSO.2.00.1112081223150.11118@oretfbsg>
References: <6F28EE1C9AAED6468989841A3FB66CB44980B21C@Mail2.acmepacket.com>
	<4EE11B19.6000300@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED; BOUNDARY="-559023410-15952070-1323375803=:11118"
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-CT-RefId: str=0001.0A090201.4EE11CD0.00C0,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
Cc: Iain Barker <IBarker@acmepacket.com>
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
X-List-Received-Date: Thu, 08 Dec 2011 20:23:51 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-15952070-1323375803=:11118
Content-Type: TEXT/PLAIN; charset=utf-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE


  Is this Legacy GRUB they're talking about maybe?

  --S

Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the following=
 on...:

>
>> 1) Grub installs its own INT13 handler
>> 2) Near the end of the chain loading process, Grub loads an image of the=
=20
> Linux kernel into memory which wipes out their Int13 handler.
>> 3) Right before grub transfers control to the kernel to boot, grub makes=
 a=20
> call to a function to turn off the floppy drive.
>> 4) The call to the floppy code then makes an Int13 call to the handler=
=20
> which has been overwritten by the kernel and thereby results in the red=
=20
> screen.
>>
> This text seems to be contradictory. INT13 handler is installed if=20
> drivemap is useful only with chainload. But then it mentions Linux=20
> loading. Also the call to stop floppy doesn't call BIOS:
> static inline void
> grub_stop_floppy (void)
> {
>   grub_outb (0, GRUB_FLOPPY_REG_DIGITAL_OUTPUT);
> }
> May I see the configfile in question?
> Also GRUB does calculate the safe place based on memory layout, looking=
=20
> at code I see the problem that it's calculated before installing=20
> drivemap hook. While this should be fixed, I see no reason to use=20
> drivemap with Linux.
>> _end quoted text_
>>
>> Regards,
>> Iain Barker - Platform Engineering, Acme Packet.
>> [yoshac@member.fsf.org]
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
---559023410-15952070-1323375803=:11118--

