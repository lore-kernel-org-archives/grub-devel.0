Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgUIY-0007CP-OO
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2009 22:01:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgUIW-0007Ax-Im
	for grub-devel@gnu.org; Wed, 26 Aug 2009 22:01:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgUIR-0007Ah-Q3
	for grub-devel@gnu.org; Wed, 26 Aug 2009 22:01:08 -0400
Received: from [199.232.76.173] (port=39510 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgUIR-0007Ae-N7
	for grub-devel@gnu.org; Wed, 26 Aug 2009 22:01:03 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:61979)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MgUIQ-0002YU-Gf
	for grub-devel@gnu.org; Wed, 26 Aug 2009 22:01:03 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n7R20dt1017896
	for <grub-devel@gnu.org>; Wed, 26 Aug 2009 19:00:51 -0700 (PDT)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_bUuK3VWhneVQikeoyv/QJg)"
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KP000200IP24V00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Wed,
	26 Aug 2009 19:00:39 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KP0002OOIX2IR80@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Wed, 26 Aug 2009 19:00:39 -0700 (PDT)
Date: Wed, 26 Aug 2009 18:58:35 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <d7ead6de0908140820i4898ed36v4be0dd2ad7b7c8d8@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0908261856180.399388@oretfbsg.Jrfg.Fha.PBZ>
References: <d7ead6de0908010623v530b0796i40812926456ba996@mail.gmail.com>
	<20090801143415.GD22989@thorin>
	<d7ead6de0908010737x319a647eodb696abd6f6d56a@mail.gmail.com>
	<20090801150529.GD23133@thorin>
	<d7ead6de0908010813j6c39661i573f14aad16b3f56@mail.gmail.com>
	<20090802213836.GD15139@thorin>
	<d7ead6de0908021442p5168a0d7ie641a84e889c02ff@mail.gmail.com>
	<20090802224120.GJ15139@thorin>
	<d7ead6de0908140820i4898ed36v4be0dd2ad7b7c8d8@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [RFC] Don't pass filename in multiboot command line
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
X-List-Received-Date: Thu, 27 Aug 2009 02:01:08 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_bUuK3VWhneVQikeoyv/QJg)
Content-type: TEXT/PLAIN; format=flowed; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id n7R20dt1017896

Hi there,

   Sorry for the delay, but I just discovered this broke booting of Solar=
is,=20
and here's why:  Solaris depends on knowing the name of the kernel file b=
ooted=20
so it can locate the file within the boot archive (so that the kernel run=
time=20
linker can perform its relocations).  Is there any "in-spec" way we can p=
ass=20
the name of the file loaded (note that this is a problem for backward=20
compatibility (with respect to older Solaris kernels that depend on this=20
functionality).

  Thanks,
  --S

Quoting Vladimir 'phcoder' Serbinenko, who wrote the following on Fri, 14=
...:

> On Mon, Aug 3, 2009 at 12:41 AM, Robert Millan<rmh@aybabtu.com> wrote:
>> On Sun, Aug 02, 2009 at 11:42:43PM +0200, Vladimir 'phcoder' Serbinenk=
o wrote:
>>>>> No. Now we have an extra element that is always present and we want=
 to
>>>>> remove but when we remove command line can be empty and code must
>>>>> handle it correctly.
>>>>
>>>> Please try this patch.
>>> I haven't tried it because I know it will fail if someone does
>>> multiboot /payload
>>> Then cmdline_argc =3D 0;
>>> At the end of the loop p=3Dcmdline;
>>> and *(--p) =3D 0 will overwrite an unrelated byte and cmdline pointer
>>> will be the same as boot_loader_name pointer and payload will recieve
>>> "GRUB 1.96" as command line
>>
>> You're right. =A0I overlooked that the *(--p) change has a different p=
urpose and
>> is still needed, but that's no reason we need off-by-one loops when pa=
rsing
>> argv. =A0Simply discard the first member by using a separate variable =
like
>> in my patch; =A0this results in more readable code.
>>
> Committed with improvements as ACK'ed by Robert on IRC
>> --
>> Robert Millan
>>
>> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide wh=
en (and
>> =A0how) you may access your data; but nobody's threatening your freedo=
m: we
>> =A0still allow you to remove your data and not access it at all."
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

--Boundary_(ID_bUuK3VWhneVQikeoyv/QJg)--


