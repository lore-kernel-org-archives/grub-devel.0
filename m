Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agr2k-0007BL-5T
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 05:50:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49486)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <stanislav.kholmanskikh@oracle.com>)
	id 1agr2h-00077U-4S
	for grub-devel@gnu.org; Fri, 18 Mar 2016 05:50:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <stanislav.kholmanskikh@oracle.com>)
	id 1agr2b-0005wt-BC
	for grub-devel@gnu.org; Fri, 18 Mar 2016 05:50:03 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:45911)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <stanislav.kholmanskikh@oracle.com>)
	id 1agr2b-0005wj-3Q
	for grub-devel@gnu.org; Fri, 18 Mar 2016 05:49:57 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u2I9nqPZ024841
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 09:49:54 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.13.8/8.13.8) with ESMTP id u2I9nqNw017980
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 09:49:52 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u2I9nqtC002808
	for <grub-devel@gnu.org>; Fri, 18 Mar 2016 09:49:52 GMT
Received: from [10.162.81.153] (/10.162.81.153)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 18 Mar 2016 02:49:52 -0700
Subject: Re: sparc64 network autoconfiguration
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <CAA91j0UDbSvAcgdNGPw==cptWuQkhb63RtGB7v2mXbLpgy1aLQ@mail.gmail.com>
	<CAEaD8JO33mKRn0NA-JgrLS6g7_oP9DnVvt-BV9_w8+Dei8XXfw@mail.gmail.com>
	<CAA91j0UZ12ORQi4A-uqBtsZgL6O2d_RAdmhk0WkjtHNuZuFxXw@mail.gmail.com>
From: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>
Message-ID: <56EBCF3E.3000104@oracle.com>
Date: Fri, 18 Mar 2016 12:49:50 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.2.0
MIME-Version: 1.0
In-Reply-To: <CAA91j0UZ12ORQi4A-uqBtsZgL6O2d_RAdmhk0WkjtHNuZuFxXw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp1040.oracle.com id
	u2I9nqPZ024841
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Fri, 18 Mar 2016 09:50:04 -0000

Hi!

On 03/18/2016 11:30 AM, Andrei Borzenkov wrote:
> On Fri, Mar 18, 2016 at 11:07 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>>
>>
>> Le ven. 18 mars 2016 08:30, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=
=A9crit :
>>>
>>> Documentation says
>>>
>>> On sparc64 GRUB is unable to determine which server it was booted fro=
m.
>>>
>>> Could someone clarify what it means here? sparc64 is ieee1275 that
>>> supports auto configuration for network boot - at least, it has code
>>> to do it. So far the only platform where it is not possible seems to
>>> be uboot (which is also missing from Platform limitations section).
>>
>> AFAIR sparc 64 doesn't provide fields code for ieee1275 depends on. Mo=
reover
>> sparc64 doesn't support booting via dhcp and works thorough rarp inste=
ad
>
>
> Strictly speaking they boot via bootparams protocol, RARP is used for
> initial IP auto-configuration. Sun/Oracle servers support DHCP boot
> for quite some time; actually it is mandatory for Solaris 11 AI
> (automated installer). I am not sure whether they export this
> information in OBP though.
>
> Someone from Oracle listening here?

I can't say for Oracle HW in general, but on T4, T5, T7 machines=20
booting via DHCP/TFTP is supported, for example via 'boot net:dhcp'.

In our group we do load grub2 via dhcp/tftp. There were some issues, but=20
in general this scheme works fine. I hope patches for these issues will=20
be sent here soon.

Thanks.


>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

