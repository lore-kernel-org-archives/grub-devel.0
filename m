Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNw2A-0008VL-3a
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2009 17:19:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNw28-0008Tt-6l
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:19:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNw23-0008PF-Hw
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:19:47 -0500
Received: from [199.232.76.173] (port=58929 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNw22-0008Ol-9e
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:19:42 -0500
Received: from mx20.gnu.org ([199.232.41.8]:12539)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Seth.Goldberg@Sun.COM>)
	id 1NNw21-0006cV-6x
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:19:41 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NNw04-0002x2-GK
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:17:40 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nBOMGTSf006670
	for <grub-devel@gnu.org>; Thu, 24 Dec 2009 14:16:29 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_BSKiziFRUhyNROohEpczzQ)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KV600900GGIXD00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	24 Dec 2009 14:16:29 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KV600JLVGJGARA0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 24 Dec 2009 14:16:29 -0800 (PST)
Date: Thu, 24 Dec 2009 14:16:15 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20091224215011.GP12122@thorin>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0912241415420.12423@oretfbsg.Jrfg.Fha.PBZ>
References: <4B30D3B9.2010705@gmail.com> <20091224215011.GP12122@thorin>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by mx20.gnu.org: Solaris 10 (beta)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] byte-addressable grub_pci_make_address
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
X-List-Received-Date: Thu, 24 Dec 2009 22:19:48 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_BSKiziFRUhyNROohEpczzQ)
Content-type: TEXT/PLAIN; format=flowed; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id nBOMGTSf006670


  What's the basis for these writes, btw?  I askesd a while ago but no on=
e=20
seemed to know.  Feel free to point me to a chipset datasheet, but right =
now=20
this code truly a black box :).

  --S

Quoting Robert Millan, who wrote the following on Thu, 24 Dec 2009:

> On Tue, Dec 22, 2009 at 03:12:09PM +0100, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>> =3D=3D=3D modified file 'commands/efi/loadbios.c'
>> --- commands/efi/loadbios.c	2009-12-21 22:06:04 +0000
>> +++ commands/efi/loadbios.c	2009-12-22 12:03:12 +0000
>> @@ -50,7 +50,7 @@
>>        return 0;
>>      }
>>
>> -  addr =3D grub_pci_make_address (dev, 36);
>> +  addr =3D grub_pci_make_address (dev, 144);
>>    grub_pci_write_byte (addr++, 0x30);
>>    grub_pci_write_byte (addr++, 0x33);
>>    grub_pci_write_byte (addr++, 0x33);
>> @@ -76,7 +76,7 @@
>>    grub_pci_address_t addr;
>>    grub_pci_device_t dev =3D { .bus =3D 0, .device =3D 0, .function =3D=
 0};
>>
>> -  addr =3D grub_pci_make_address (dev, 36);
>> +  addr =3D grub_pci_make_address (dev, 144);
>
> These look like black magic.  Could they be macroified instead?
>
> --=20
> Robert Millan
>
>  "Be the change you want to see in the world" -- Gandhi
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--Boundary_(ID_BSKiziFRUhyNROohEpczzQ)--


