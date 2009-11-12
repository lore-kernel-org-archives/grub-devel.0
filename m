Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8OBI-0004dA-KY
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 20:09:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8OBG-0004an-EU
	for grub-devel@gnu.org; Wed, 11 Nov 2009 20:08:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8OBB-0004WL-FV
	for grub-devel@gnu.org; Wed, 11 Nov 2009 20:08:57 -0500
Received: from [199.232.76.173] (port=45197 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8OBB-0004WE-9R
	for grub-devel@gnu.org; Wed, 11 Nov 2009 20:08:53 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:35116)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1N8OBA-00062H-O9
	for grub-devel@gnu.org; Wed, 11 Nov 2009 20:08:53 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nAC18pIP022189
	for <grub-devel@gnu.org>; Wed, 11 Nov 2009 17:08:51 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_NRuZVovOfeZLoyalv3wK3g)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KSZ00B001B40H00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Wed,
	11 Nov 2009 17:08:51 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KSZ008211UQS240@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Wed, 11 Nov 2009 17:08:50 -0800 (PST)
Date: Wed, 11 Nov 2009 17:08:27 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <ca0f59980911102102t3cca9cdx6f58db6115aa8917@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0911111703370.22969@oretfbsg.Jrfg.Fha.PBZ>
References: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>
	<4AF3D2D7.10204@parallels.com>
	<8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>
	<alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>
	<ca0f59980911102102t3cca9cdx6f58db6115aa8917@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Feature request: network devices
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
X-List-Received-Date: Thu, 12 Nov 2009 01:08:59 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_NRuZVovOfeZLoyalv3wK3g)
Content-type: TEXT/PLAIN; format=flowed; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id nAC18pIP022189



Quoting Bean, who wrote the following on Wed, 11 Nov 2009:

> On Wed, Nov 11, 2009 at 12:32 PM, Seth Goldberg <Seth.Goldberg@sun.com>=
 wrote:
>> Hi,
>>
>> =A0Enhancing the TFTP & PXE boot capabilities of GRUB2 is extremely im=
portant
>> to our use of GRUB2, so if you're interested in doing this work, pleas=
e let
>> me know so we can coordinate our efforts.
>
> Hi,
>
> Isn't TFTP and PXE boot support in GRUB2 ready ?

   Very basic support is.  We (Sun) added a number of other things to Leg=
acy=20
GRUB (i.e. the ability to select a configuration file based on informatio=
n in=20
the DHCP ACK without requiring the downloading of a base grub configurati=
on=20
file -- for the simplicity and consistency of our user base, that's what =
I=20
need from GRUB2.  Requiring the users to have a grub.cfg with a bunch of =
if=20
statements is a non-starter, so I'm "backporting" the grub configuration =
file=20
specialization logic to GRUB2.).  We also pass the entire DHCP ACK via a=20
non-compliant method in the multiboot structure -- Vladimir suggested he'=
d be=20
cool with extended the multiboot spec to allow that explicitly.  It preve=
nts=20
the kernel from having to restart DHCP (and for it to know from which=20
interface it was booted).  I need to check again, but i don't know if GRU=
B's=20
TFTP functionality supports different TFTP block sizes (which is importan=
t for=20
us, because the boot archive we load can be quite large and can overflow =
the=20
TFTP packet counter -- I'm not sure if GRUB2 deals with wraparound of tha=
t=20
counter either).  So, to sum up, there are a number of things we need tha=
t=20
don't exist right now.  And, as was mentioned, there's EFI support, which=
 is=20
also essential.  PXE under EFI exists appears to be as widespread as PXE =
on=20
BIOS (modulo Apple hardware, as usual).

  --S

--Boundary_(ID_NRuZVovOfeZLoyalv3wK3g)--


