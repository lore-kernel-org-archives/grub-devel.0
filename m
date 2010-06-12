Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ONVzS-00084j-Hq
	for mharc-grub-devel@gnu.org; Sat, 12 Jun 2010 15:03:34 -0400
Received: from [140.186.70.92] (port=34466 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ONVzP-0007yE-U5
	for grub-devel@gnu.org; Sat, 12 Jun 2010 15:03:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1ONVzO-00013F-Fm
	for grub-devel@gnu.org; Sat, 12 Jun 2010 15:03:31 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:18110)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1ONVzO-00012n-9v
	for grub-devel@gnu.org; Sat, 12 Jun 2010 15:03:30 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o5CJ3ORK023635
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 12 Jun 2010 19:03:25 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o5BNE9gO028629
	for <grub-devel@gnu.org>; Sat, 12 Jun 2010 19:03:23 GMT
Received: from abhmt015.oracle.com by acsmt355.oracle.com
	with ESMTP id 320059761276369364; Sat, 12 Jun 2010 12:02:44 -0700
Received: from [192.168.2.3] (/74.100.131.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sat, 12 Jun 2010 12:02:44 -0700
References: <AANLkTinB16dev8xXl2YKtD3p0WEBuRdg667VB8l7uYIC@mail.gmail.com>
	<4C1364FA.40001@gmail.com>
Message-Id: <DEC045AC-C75A-45B8-AB18-770A1C20EC03@oracle.com>
From: "seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C1364FA.40001@gmail.com>
Content-Type: text/plain;
	charset=utf-8;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: quoted-printable
X-Mailer: iPhone Mail (7D11)
Mime-Version: 1.0 (iPhone Mail 7D11)
Date: Sat, 12 Jun 2010 12:02:38 -0700
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
X-Auth-Type: Internal IP
X-Source-IP: acsinet15.oracle.com [141.146.126.227]
X-CT-RefId: str=0001.0A090206.4C13D9FE.0042:SCFMA922111,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Add /boot/grub/custom.cfg file support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 12 Jun 2010 19:03:33 -0000


   Is thus intended to replace 40_custom, or just supplement it?

   --S

On Jun 12, 2010, at 3:44 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.co=20
m> wrote:

> On 06/12/2010 11:35 AM, BVK Chaitanya wrote:
>> Hi
>>
>>
>> Attached patch adds support for /boot/grub/custom.cfg (or
>> /grub/custom.cfg) file for user customizations.
>>
>>
> This patch is based on the file I provided on the ML some time ago. =20=

> The
> only reason it's not comitted yet is my lack of time which is =20
> hopefully
> ended. In this particular case there is no problem because the base is
> my file but in general you have to aknowledge if you patch is based on
> someone else's submissin even if it's not copyright-significant.
> Failure to do so can lead to disastrous consequences for the project.
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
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
> http://lists.gnu.org/mailman/listinfo/grub-devel

