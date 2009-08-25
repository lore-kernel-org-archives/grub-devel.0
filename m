Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg2mZ-0002R2-UX
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 16:38:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg2mY-0002Qn-0E
	for grub-devel@gnu.org; Tue, 25 Aug 2009 16:38:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg2mT-0002QO-61
	for grub-devel@gnu.org; Tue, 25 Aug 2009 16:38:17 -0400
Received: from [199.232.76.173] (port=60843 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg2mT-0002QL-32
	for grub-devel@gnu.org; Tue, 25 Aug 2009 16:38:13 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:46047)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1Mg2mS-0004Yb-Fw
	for grub-devel@gnu.org; Tue, 25 Aug 2009 16:38:12 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n7PKbtVK001926
	for <grub-devel@gnu.org>; Tue, 25 Aug 2009 13:38:07 -0700 (PDT)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_f1UEJJnMu6Jz41To+HYTpA)"
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KOY00A0097ZQR00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Tue,
	25 Aug 2009 13:37:55 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KOY00BM29B6YGD0@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Tue, 25 Aug 2009 13:37:55 -0700 (PDT)
Date: Tue, 25 Aug 2009 13:35:54 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <d7ead6de0908240639we4c66eeuf6084153f53c7d94@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0908251335390.399388@oretfbsg.Jrfg.Fha.PBZ>
References: <d7ead6de0906110851w2c309341p9f7dc20e9f82228f@mail.gmail.com>
	<20090802220236.GG15139@thorin>
	<d7ead6de0908021509v52a5aae7s34c55f25bbea6b35@mail.gmail.com>
	<20090802222505.GI15139@thorin>
	<d7ead6de0908021544n7f11494aud56ff65b07d2d43e@mail.gmail.com>
	<20090804201512.GA15811@thorin>
	<d7ead6de0908170600p418e4badu885a8245f2c33ce1@mail.gmail.com>
	<20090817140657.GP32551@thorin>
	<d7ead6de0908170734w5d0bd66dqc01fd427bb76c4a@mail.gmail.com>
	<d7ead6de0908231557k4d41cd6dh3aecb6167d4747ba@mail.gmail.com>
	<d7ead6de0908240639we4c66eeuf6084153f53c7d94@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] nested partitions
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
X-List-Received-Date: Tue, 25 Aug 2009 20:38:18 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_f1UEJJnMu6Jz41To+HYTpA)
Content-type: TEXT/PLAIN; format=flowed; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-2.sun.com id n7PKbtVK001926


  Typo:

+               grub_util_error ("Installing on doubly nested partitiond =
is "

  --S


Quoting Vladimir 'phcoder' Serbinenko, who wrote the following on Mon, 24=
...:

> Rediff
>
> On Mon, Aug 24, 2009 at 12:57 AM, Vladimir 'phcoder'
> Serbinenko<phcoder@gmail.com> wrote:
>> Rediff
>> On Mon, Aug 17, 2009 at 4:34 PM, Vladimir 'phcoder'
>> Serbinenko<phcoder@gmail.com> wrote:
>>> On Mon, Aug 17, 2009 at 4:06 PM, Robert Millan<rmh@aybabtu.com> wrote=
:
>>>> On Mon, Aug 17, 2009 at 03:00:52PM +0200, Vladimir 'phcoder' Serbine=
nko wrote:
>>>>> Rediff and few fixes
>>>>
>>>> Please note that after what we discussed on IRC, we need to find a s=
olution
>>>> that wouldn't make boot time increase linearly with the number of fi=
lesystems
>>>> or partmaps GRUB supports.
>>>>
>>> It probe time scales linearly no matter what we do. Fortunately with
>>> disk cache few first sectors are read and checked for different
>>> signatures which is fast. As for module autoload with search patch it
>>> doesn't happen except in the failure to access requested device.
>>>> I really think supporting every sort of combination is too extreme. =
=A0For
>>>> example who would want an msdos/msdos chain? =A0OpenSolaris creates =
one, but
>>>> it's a false positive.
>>>>
>>> minix does it and it's not a false positive.
>>>> The overall idea *is* nice. =A0Some combinations (e.g. msdos/bsd) ar=
e cleaner
>>>> this way, but supporting everything doesn't scale well.
>>> AFAIK no partmap goes beyond first 16K for signature checking. Time
>>> for signature checking can be neglected and 16K would be read for
>>> filesystem probe too. Additionally e.g. (hd0,1) is probed for
>>> subpartitions only if (hd0,1,X) is requested or we're scanning throug=
h
>>> partitions. In last case we're likely to fsprobe partition anyway so
>>> it doesn't create any overhead
>>>>
>>>> Perhaps we can explicitly list which combinations make sense? =A0So =
when an
>>>> msdos label is found, its partitions are probed for bsd labels too, =
but not
>>>> for msdos labels again, etc.
>>>>
>>>> --
>>>> Robert Millan
>>>>
>>>> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide =
when (and
>>>> =A0how) you may access your data; but nobody's threatening your free=
dom: we
>>>> =A0still allow you to remove your data and not access it at all."
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>
>>>
>>>
>>> --
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
>>>
>>> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>>>
>>
>>
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>
>> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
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

--Boundary_(ID_f1UEJJnMu6Jz41To+HYTpA)--


