Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RFdOu-0005WS-9N
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2011 22:58:04 -0400
Received: from eggs.gnu.org ([140.186.70.92]:42832)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RFdOo-0005TV-Jh
	for grub-devel@gnu.org; Sun, 16 Oct 2011 22:58:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RFdOd-0003VH-1L
	for grub-devel@gnu.org; Sun, 16 Oct 2011 22:57:56 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:62138)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RFdOc-0003Ru-Kp
	for grub-devel@gnu.org; Sun, 16 Oct 2011 22:57:46 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p9H2vfRw012576
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 17 Oct 2011 02:57:43 GMT
Received: from acsmt358.oracle.com (acsmt358.oracle.com [141.146.40.158])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p9H2veFf022813
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 17 Oct 2011 02:57:41 GMT
Received: from abhmt110.oracle.com (abhmt110.oracle.com [141.146.116.62])
	by acsmt358.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p9H2vZl8031963
	for <grub-devel@gnu.org>; Sun, 16 Oct 2011 21:57:35 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 16 Oct 2011 19:57:35 -0700
Date: Sun, 16 Oct 2011 19:57:04 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: getroot for ZFS without libzfs?
In-Reply-To: <CAOfDtXPoFk7UOBvFBi4iEP1rs3aAQdNRke3Yxkk4EjDCcQB-5Q@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1110161955030.306301@oretfbsg>
References: <624ACA48-86E4-4ECB-A975-A47B1FB7F7E6@gmail.com>
	<CAOfDtXOFuXCsPQ3A4MrYz1+XjgQOECZqs009ackzi4V2r5=SYw@mail.gmail.com>
	<C36D84C7-AF74-4D0F-8EA5-98D761F2C0A1@oracle.com>
	<CAOfDtXPoFk7UOBvFBi4iEP1rs3aAQdNRke3Yxkk4EjDCcQB-5Q@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-1155464158-1318820225=:306301"
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090204.4E9B99A7.00E0:SCFMA922111,ss=1,re=-4.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Mon, 17 Oct 2011 02:58:02 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-1155464158-1318820225=:306301
Content-Type: TEXT/PLAIN; charset=utf-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE



Quoting Robert Millan, who wrote the following on Sun, 16 Oct 2011:

> 2011/10/15 Seth Goldberg <seth.goldberg@oracle.com>:
>> Hi again,
>>
>> =C2=A0Also: can we please retain the libzfs usage for those platforms th=
at actually have it and that would rather use it?
>
> What for?  libzfs is only needed for a single operation (determining
> physical device list).  With my patch that operation is no longer
> required.

   Ah, ok -- I missed that :).

>
>> I can certainly understand the desire to eliminate it for platforms that=
 don't have or don't want to port it, but eliminating it from all platforms=
 is overkill.
>
> It's not a portability problem.  It seems libzfs isn't really meant to
> be used externally.  ABI changes without notice, there's no soname
> update and no versioning information.  See:
> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D645305

   That's true, though in practice there hasn't been much churn.  I like th=
e=20
idea of using the code that will be running at boot time anyway to do all=
=20
operations required.  And I really like the abstraction -- I think that's=
=20
what's been missing as a precursor to mirroring support (or raidzX support)=
,=20
so thanks for doing the work!

  --S


>
> --=20
> Robert Millan
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
---559023410-1155464158-1318820225=:306301--

