Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nas1k-0001jB-NG
	for mharc-grub-devel@gnu.org; Fri, 29 Jan 2010 09:40:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nas1i-0001j4-Hf
	for grub-devel@gnu.org; Fri, 29 Jan 2010 09:40:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Nas1g-0001ht-Po
	for grub-devel@gnu.org; Fri, 29 Jan 2010 09:40:49 -0500
Received: from [199.232.76.173] (port=48972 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nas1g-0001hm-Lf
	for grub-devel@gnu.org; Fri, 29 Jan 2010 09:40:48 -0500
Received: from edge1.acronis.com ([91.195.23.132]:57431)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_MD5:16)
	(Exim 4.60) (envelope-from <Georgy.Buranov@acronis.com>)
	id 1Nas1g-0001Cs-7d
	for grub-devel@gnu.org; Fri, 29 Jan 2010 09:40:48 -0500
From: Georgy Buranov <Georgy.Buranov@acronis.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Date: Fri, 29 Jan 2010 17:39:40 +0300
Thread-Topic: Grub2 on UEFI
Thread-Index: Acqg2oXioXB4Zl+UQp6ar7iuZYI9hgAFPY2A
Message-ID: <41BA663C8B2F72499F48B0EF991C188E0479378257@RU-EXSTRCL1.ru.corp.acronis.com>
References: <e18fdcb5-b179-44b7-ada5-1b72c4d3a429@edge1.acronis.com>
In-Reply-To: <e18fdcb5-b179-44b7-ada5-1b72c4d3a429@edge1.acronis.com>
Accept-Language: ru-RU, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: ru-RU, en-US
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by monty-python.gnu.org: Windows 2000 SP4, XP SP1+
Subject: Re: Grub2 on UEFI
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
X-List-Received-Date: Fri, 29 Jan 2010 14:40:51 -0000

> ?????????????????? What about chainloading in grub2? Does it support load=
ing another
> EFI loader? Particularly, I want to load Windows Boot Manager (in term of
> EFI that's EFI file) from GRUB?

> On Apple EFI I can chainload just fine, this should be no different on UE=
FI.

What do you mean by chainloading in case of UEFI? For example, I got EFI Sy=
stem Partition and 3 OS Loaders there (eLilo, GRUB2 and Windows Boot Manage=
r).=20

/EFI/Boot/GRUB/bootx64.efi
/EFI/Boot/eLilo/bootx64.efi
/EFI/Boot/Microsoft/bootx64.efi

I need a way to load both Boot Manager and eLilo for grub. Can you please s=
how me the example of config file?

>
>
>
> ?????????????????? If it possible to exit grub with EFI ERROR to process =
loading the
> next loader?
>

> Exiting grub is in itself an error, an OS loader should never end.
> So look for some quit command.

Why? I think it was in old BIOS times. EFI was a boot order concept, in one=
 loader is failed, another one is trying to boot.


