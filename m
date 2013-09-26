Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VPF5m-0003CU-Cr
	for mharc-grub-devel@gnu.org; Thu, 26 Sep 2013 13:11:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34308)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VPF5d-0003Br-3X
	for grub-devel@gnu.org; Thu, 26 Sep 2013 13:11:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VPF5V-0004lp-Cy
	for grub-devel@gnu.org; Thu, 26 Sep 2013 13:10:57 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:18635)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VPF5U-0004lT-SJ
	for grub-devel@gnu.org; Thu, 26 Sep 2013 13:10:49 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.1/Sentrion-MTA-4.3.1) with
	ESMTP id r8QHAkGY020248
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 17:10:47 GMT
Received: from userz7021.oracle.com (userz7021.oracle.com [156.151.31.85])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r8QHAj8p022715
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 17:10:46 GMT
Received: from abhmt101.oracle.com (abhmt101.oracle.com [141.146.116.53])
	by userz7021.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r8QHAjuT001019
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 17:10:45 GMT
Received: from [192.168.1.87] (/64.139.48.92)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 26 Sep 2013 10:10:44 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1085)
Subject: Re: [RFC] grub-install C rewrite
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <20130926133504.GQ13097@csclub.uwaterloo.ca>
Date: Thu, 26 Sep 2013 10:10:42 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <6B80BB20-BE16-4296-9175-CBC0DD12D004@oracle.com>
References: <524431E6.60807@gmail.com>
	<20130926133504.GQ13097@csclub.uwaterloo.ca>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1085)
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Thu, 26 Sep 2013 17:11:04 -0000


 Ditto here.  I'd prefer it stay *sh.

 --S

On Sep 26, 2013, at 6:35 AM, Lennart Sorensen wrote:

> On Thu, Sep 26, 2013 at 03:08:54PM +0200, Vladimir '=CF=86-coder/phcoder=
' Serbinenko wrote:
>> Hello, all. Recently I made some order in hostdisk.c and getroot.c
>> involving splitting in OS-specific parts.
>> In the same time I added WinAPI version of getroot/hostdisk allowing
>> grub-probe to work on windows natively
>> Also on-going is AROS-specific parts.
>> Windows and AROS are not friendly with bash.
>> The attempt to make both multiple files of same type work and =
handling
>> whitespaces/newlines/... in filenames would result in very ugly code
>> with loads of evals.
>> Current code may have subtle assumptions on behaviour of common tools
>> like sed and on locale (E.g. "[a-z]" doesn't cover u if locale is =
Estonian).
>> So to check viability I rewrote grub-install in C. This is mostly =
proof
>> of concept with loads of FIXMEs but I could boot i386-pc install made
>> with it. In many aspects (static variables, some tests, general
>> structure) it's reminiscent of sh version of grub-install it's based =
on.
>> Some functionality is likely to stay OS-specific, e.g. executing
>> compressors or determining firmware.
>>=20
>> I'd like to know the opinion of other people on possible switchover. =
If
>> switched then it'll have to be all grub-install, grub-mkrescue,
>> grub-mknetdir and grub-mkstandalone.
>> I'd like to hear from other people.
>=20
> Given the number of times I have had to edit grub-install in the past =
to
> get it to work right on a powerpc machine (I think it is now working =
OK),
> I would hate to have had that be C code.  After all it really is =
mainly
> a wrapper around other grub tools.
>=20
> I think windows not having bash is a rather low priority to most =
people
> compared to actually be able to work with grub on the platforms where
> it is pretty much the only choice.
>=20
> So personally, based on my experience, I hate this idea.
>=20
> --=20
> Len Sorensen
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


