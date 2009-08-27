Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgUuf-0003mj-3f
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2009 22:40:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgUuc-0003mF-Rd
	for grub-devel@gnu.org; Wed, 26 Aug 2009 22:40:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgUuY-0003ii-2e
	for grub-devel@gnu.org; Wed, 26 Aug 2009 22:40:30 -0400
Received: from [199.232.76.173] (port=51953 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgUuX-0003if-Vm
	for grub-devel@gnu.org; Wed, 26 Aug 2009 22:40:26 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:62845)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MgUuX-0002pe-Fn
	for grub-devel@gnu.org; Wed, 26 Aug 2009 22:40:25 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n7R2eADD019333
	for <grub-devel@gnu.org>; Wed, 26 Aug 2009 19:40:22 -0700 (PDT)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_wXBHFb0u/rn72fbG8ecpmg)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KP000400KCALH00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Wed,
	26 Aug 2009 19:40:09 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KP000CB8KQXCUF0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Wed, 26 Aug 2009 19:40:09 -0700 (PDT)
Date: Wed, 26 Aug 2009 19:38:06 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <alpine.GSO.2.00.0908261856180.399388@oretfbsg.Jrfg.Fha.PBZ>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0908261937420.399388@oretfbsg.Jrfg.Fha.PBZ>
References: <d7ead6de0908010623v530b0796i40812926456ba996@mail.gmail.com>
	<20090801143415.GD22989@thorin>
	<d7ead6de0908010737x319a647eodb696abd6f6d56a@mail.gmail.com>
	<20090801150529.GD23133@thorin>
	<d7ead6de0908010813j6c39661i573f14aad16b3f56@mail.gmail.com>
	<20090802213836.GD15139@thorin>
	<d7ead6de0908021442p5168a0d7ie641a84e889c02ff@mail.gmail.com>
	<20090802224120.GJ15139@thorin>
	<d7ead6de0908140820i4898ed36v4be0dd2ad7b7c8d8@mail.gmail.com>
	<alpine.GSO.2.00.0908261856180.399388@oretfbsg.Jrfg.Fha.PBZ>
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
X-List-Received-Date: Thu, 27 Aug 2009 02:40:31 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_wXBHFb0u/rn72fbG8ecpmg)
Content-type: TEXT/PLAIN; format=flowed; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id n7R2eADD019333

Hi,

   Any chance of having a 'multiboot1' module that can continue to pass t=
he=20
multiboot filename as arg0 ?

  --S

Quoting Seth Goldberg, who wrote the following on Wed, 26 Aug 2009:

> Hi there,
>
>  Sorry for the delay, but I just discovered this broke booting of Solar=
is,=20
> and here's why:  Solaris depends on knowing the name of the kernel file=
=20
> booted so it can locate the file within the boot archive (so that the k=
ernel=20
> runtime linker can perform its relocations).  Is there any "in-spec" wa=
y we=20
> can pass the name of the file loaded (note that this is a problem for=20
> backward compatibility (with respect to older Solaris kernels that depe=
nd on=20
> this functionality).
>
> Thanks,
> --S
>
> Quoting Vladimir 'phcoder' Serbinenko, who wrote the following on Fri, =
14...:
>
>> On Mon, Aug 3, 2009 at 12:41 AM, Robert Millan<rmh@aybabtu.com> wrote:
>>> On Sun, Aug 02, 2009 at 11:42:43PM +0200, Vladimir 'phcoder' Serbinen=
ko=20
>>> wrote:
>>>>>> No. Now we have an extra element that is always present and we wan=
t to
>>>>>> remove but when we remove command line can be empty and code must
>>>>>> handle it correctly.
>>>>>=20
>>>>> Please try this patch.
>>>> I haven't tried it because I know it will fail if someone does
>>>> multiboot /payload
>>>> Then cmdline_argc =3D 0;
>>>> At the end of the loop p=3Dcmdline;
>>>> and *(--p) =3D 0 will overwrite an unrelated byte and cmdline pointe=
r
>>>> will be the same as boot_loader_name pointer and payload will reciev=
e
>>>> "GRUB 1.96" as command line
>>>=20
>>> You're right. =A0I overlooked that the *(--p) change has a different =
purpose=20
>>> and
>>> is still needed, but that's no reason we need off-by-one loops when=20
>>> parsing
>>> argv. =A0Simply discard the first member by using a separate variable=
 like
>>> in my patch; =A0this results in more readable code.
>>>=20
>> Committed with improvements as ACK'ed by Robert on IRC
>>> --
>>> Robert Millan
>>>=20
>>> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide w=
hen=20
>>> (and
>>> =A0how) you may access your data; but nobody's threatening your freed=
om: we
>>> =A0still allow you to remove your data and not access it at all."
>>>=20
>>>=20
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>=20
>>=20
>>=20
>>=20
>> --=20
>> Regards
>> Vladimir 'phcoder' Serbinenko
>>=20
>> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>>=20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>=20
>

--Boundary_(ID_wXBHFb0u/rn72fbG8ecpmg)--


