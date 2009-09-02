Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MizXB-0000aL-9V
	for mharc-grub-devel@gnu.org; Wed, 02 Sep 2009 19:46:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MizX8-0000Y1-Sj
	for grub-devel@gnu.org; Wed, 02 Sep 2009 19:46:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MizX4-0000Rz-OX
	for grub-devel@gnu.org; Wed, 02 Sep 2009 19:46:34 -0400
Received: from [199.232.76.173] (port=49595 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MizX4-0000Rw-JE
	for grub-devel@gnu.org; Wed, 02 Sep 2009 19:46:30 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:33505)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MizX4-00036o-4g
	for grub-devel@gnu.org; Wed, 02 Sep 2009 19:46:30 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n82NkHII010479
	for <grub-devel@gnu.org>; Wed, 2 Sep 2009 16:46:28 -0700 (PDT)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_SrQ4IIKPjqB4IVkYCb917g)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPD00L00B17PE00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Wed,
	02 Sep 2009 16:46:17 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPD00L0OBD5EX20@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Wed, 02 Sep 2009 16:46:17 -0700 (PDT)
Date: Wed, 02 Sep 2009 16:44:01 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <d7ead6de0909020207i45e725cch3a4a23b7e2f33575@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909021643290.499846@oretfbsg.Jrfg.Fha.PBZ>
References: <20090818175751.GA8971@thorin> <20090823120116.GP4130@thorin>
	<d7ead6de0908231405i64962786s2a152605b3624ce@mail.gmail.com>
	<alpine.GSO.2.00.0909012156230.499846@oretfbsg.Jrfg.Fha.PBZ>
	<d7ead6de0909020207i45e725cch3a4a23b7e2f33575@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Module autoloading?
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
X-List-Received-Date: Wed, 02 Sep 2009 23:46:35 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_SrQ4IIKPjqB4IVkYCb917g)
Content-type: TEXT/PLAIN; format=flowed; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id n82NkHII010479



  Duh. Sorry about that.  I was getting "unknown command" errors.  I'll t=
ry to be a=20
bit more investigative in the future.

  --S


Quoting Vladimir 'phcoder' Serbinenko, who wrote the following on Wed, 2.=
..:

> On Wed, Sep 2, 2009 at 7:04 AM, Seth Goldberg<Seth.Goldberg@sun.com> wr=
ote:
>> Hi,
>>
>> =A0Has the idea come up of having a file that maps commands to module =
names
>> along with the required code to autoload the corresponding module(s) w=
hen
>> the corresponding commands are used (something like:
> Actually it's already implemented. Look a commands.lst and normal/dyncm=
d.c
>>
>> <commandname>: =A0<modulename>.mod [, <modulename>.mod ...]
>>
>> i.e.:
>>
>> multiboot: =A0 =A0 =A0multiboot.mod
>> linux: =A0 =A0 =A0 =A0 =A0linux.mod
>> ...
>> \
>>
>>
>> (Obviously, we could also have the convention of trying to load
>> <commandname>.mod, but having an explicit mapping would remove the ove=
rhead
>> of trying to find a module that doesn't exist, and loading multiple mo=
dules
>> may not be needed as well).
>>
>> =A0--S
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --=20
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--Boundary_(ID_SrQ4IIKPjqB4IVkYCb917g)--


