Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N84sy-0005BD-KU
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2009 23:32:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N84sx-0005AW-8a
	for grub-devel@gnu.org; Tue, 10 Nov 2009 23:32:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N84ss-00053V-Hg
	for grub-devel@gnu.org; Tue, 10 Nov 2009 23:32:46 -0500
Received: from [199.232.76.173] (port=38577 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N84ss-00053E-1m
	for grub-devel@gnu.org; Tue, 10 Nov 2009 23:32:42 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:33588)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1N84sr-0000jI-K8
	for grub-devel@gnu.org; Tue, 10 Nov 2009 23:32:41 -0500
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nAB4WdRt029468
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 20:32:39 -0800 (PST)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KSX00I00GKRT100@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Tue,
	10 Nov 2009 20:32:39 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KSX004NTGMF16B0@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Tue, 10 Nov 2009 20:32:39 -0800 (PST)
Date: Tue, 10 Nov 2009 20:32:15 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>
References: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>
	<4AF3D2D7.10204@parallels.com>
	<8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>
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
X-List-Received-Date: Wed, 11 Nov 2009 04:32:47 -0000

Hi,

   Enhancing the TFTP & PXE boot capabilities of GRUB2 is extremely important 
to our use of GRUB2, so if you're interested in doing this work, please let me 
know so we can coordinate our efforts.

  Thanks,
  --S

Quoting mardok45, who wrote the following on Tue, 10 Nov 2009:

> Are you talking about Grub legacy?  I would like to use Grub2 just for the
> sake of being up-to-date.
>
> What needs to be added to Grub2 to be able to boot via TFTP?  I can't make
> any promises, but I would like to see if I can add the features myself as a
> side project (when I'm not busy with school).
>
> On Fri, Nov 6, 2009 at 2:40 AM, Vasily Averin <vvs@parallels.com> wrote:
>
>> mardok45 wrote:
>>> I'm attempting to load Grub2 off a DHCP server with Macintosh's
>>> (PowerPC) Netboot.
>>>
>>> I am able to boot Grub2, but it gives me the following errors:
>>>
>>> error: no such disk
>>> Unsupported type network for device last-boot
>>> Unsupported type network for device last-boot
>>> error: no such disk
>>
>> I've used grub from bean's git repository and lightly patched it to add
>> memdisk
>> module for efi.
>> Then I've created grub.efi binary with embed grub.cfg and embed disk with
>> kernel
>> image.
>>
>>> I'd like to make a feature request to have network device drivers.  It'd
>>> be nice to be able to boot off the network and be prompted with a menu
>>> that allows you to boot into one of several different Linux environment
>>> contained on a server.  Maintenance and imaging are the main things I
>>> want to use this for.
>>>
>>>
>>> ------------------------------------------------------------------------
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>


