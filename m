Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEBDH-0008AO-Cf
	for mharc-grub-devel@gnu.org; Fri, 27 Nov 2009 19:30:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEBDF-00089n-Ua
	for grub-devel@gnu.org; Fri, 27 Nov 2009 19:30:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEBDA-00087j-Vl
	for grub-devel@gnu.org; Fri, 27 Nov 2009 19:30:57 -0500
Received: from [199.232.76.173] (port=48346 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEBDA-00087a-Rl
	for grub-devel@gnu.org; Fri, 27 Nov 2009 19:30:52 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:56203)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NEBDA-0005fe-3q
	for grub-devel@gnu.org; Fri, 27 Nov 2009 19:30:52 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nAS0UnTI004423
	for <grub-devel@gnu.org>; Fri, 27 Nov 2009 16:30:49 -0800 (PST)
MIME-version: 1.0
Content-type: text/plain; delsp=yes; format=flowed; charset=utf-8
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KTS00C00MNGUW00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Fri,
	27 Nov 2009 16:30:49 -0800 (PST)
Received: from [10.136.135.130]
	(166-205-136-003.mobile.mymmode.com [166.205.136.3])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KTS00I2KMRALR50@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Fri, 27 Nov 2009 16:30:49 -0800 (PST)
Date: Fri, 27 Nov 2009 16:30:40 -0800
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4B10681D.5090406@gmail.com>
Sender: Seth.Goldberg@Sun.COM
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <F9CDEA0F-D2F5-4E1C-A6FD-E45640CD6E15@sun.com>
X-Mailer: iPhone Mail (7D11)
Content-transfer-encoding: QUOTED-PRINTABLE
References: <ca0f59980908160020r481bc660k21f10df2279aca7c@mail.gmail.com>
	<20090817134639.GJ32551@thorin>
	<ca0f59980908180626y644dd5b9idc64e0f424fb11ba@mail.gmail.com>
	<20091123112634.GA24427@thorin> <4B10681D.5090406@gmail.com>
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: UGA FB driver (Re: [GITGRUB] FB driver for EFI)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 28 Nov 2009 00:30:58 -0000



On Nov 27, 2009, at 4:00 PM, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko <phcoder@gmail.co=20
m> wrote:

> Robert Millan wrote:
>> I merged this patch, with some adjustments.
>>
>> GOP is intentionally left out.  It depends on missing struct =20
>> definitions
>> not present in the patch, which would be easy to reconstruct based=
 =20
>> reusing
>> UGA ones but I don't have the hardware to test it.
>>
>>
> I reconstructed GOP parts using qemu-tianocore-x64 as test platform=
.
> Already merged.

  Excellent, thanks!

>> And in any case, our future direction are standalone, free drivers=
.
>>
> Agreed but till our free drivers mature (I'm really looking forward=
 =20
> for
> your lib-linux) we'll need this fallback

  +100 :)).

   --S


