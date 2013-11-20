Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjABO-000848-KK
	for mharc-grub-devel@gnu.org; Wed, 20 Nov 2013 10:59:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37728)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <holgerg@hgsys.de>) id 1VjABF-0007uZ-Nx
	for grub-devel@gnu.org; Wed, 20 Nov 2013 10:59:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <holgerg@hgsys.de>) id 1VjAB4-0002ZY-ON
	for grub-devel@gnu.org; Wed, 20 Nov 2013 10:59:05 -0500
Received: from moutng.kundenserver.de ([212.227.126.171]:62408)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <holgerg@hgsys.de>) id 1VjAB4-0002X6-FG
	for grub-devel@gnu.org; Wed, 20 Nov 2013 10:58:54 -0500
Received: from [10.0.0.100] (p4FC27258.dip0.t-ipconnect.de [79.194.114.88])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0M9tU4-1VpmwG1Yi0-00BLfs; Wed, 20 Nov 2013 16:58:52 +0100
Message-ID: <528CDC3B.7020309@hgsys.de>
Date: Wed, 20 Nov 2013 16:58:51 +0100
From: Holger Goetz <holgerg@hgsys.de>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:26.0) Gecko/20100101 Thunderbird/26.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>, phcoder@gmail.com
Subject: Re: Booting to local disk from UEFI_PXE booted grub
References: <5289D0C5.9080108@hgsys.de> <528CDAE2.1060305@gmail.com>
In-Reply-To: <528CDAE2.1060305@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Provags-ID: V02:K0:Uz6dCNF2wPz1Rni1smQTZh7slOrT4F4KmaWM+Q8LWFt
	nEnyAZb1w5ncrQKZ1Fsjq9hRtQ1eGW3szEJU62AWbFn0C2nCDI
	GEU4p9SgOO+nMQ8AQ3TFItHMRn2qdMPP9vSc3+1lhUOEgz7YDd
	CV1yhHoBzzSsbnEyvHELQDchLxBR/EArFYh5AjJSd3Mi3VHoMa
	KSgbRUVJBWCcFonRbWAdbofn/RrN95240jZLUMzVXfuI+KeLM8
	PzSzxr+VLSXoa2dclr/Dc2AFJGsV7T7vyhhR2xcFJ6euZe+XC+
	37l2AxeTKGXaJ1olscIN3zV5YM/D+TyQ2Jju5dTjowAUIhm0w= =
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 212.227.126.171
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
X-List-Received-Date: Wed, 20 Nov 2013 15:59:13 -0000

On 20.11.2013 16:53, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 18.11.2013 09:33, Holger Goetz wrote:
>> Hi all,
>>
>> I'm looking for the equivalent of "Local boot / boot from HD" for BIOS
>> mode when running in grub stared in UEFI-PXE.
>>
>> With (U)EFI it's no longer easy to say, "boot from HD" as there could be
>> multiple bootloaders present on the EFI  System Partition (ESP).
>> Basically only the UEFI boot system knows which one to boot from the
>> "Bootorder" or "Bootnext" EFI Variable(s).
>> Any approach ? Or is there a way to access these EFI variables from the
>> grub config file?
>>
> I would just show menu entries for every available /EFI/*/*.EFI. This
> woud add more flexibility.
Hi Vladimir,

Is there easy way of doing this?
That was one idea in mind which could be done based on the info from the 
(U)EFI EVs to be displayed. Or it means to (1) search for the files and 
(2) dynamically puzzle together a (sub) menu i guess.

Thanks,
Holger

