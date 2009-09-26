Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mrcgy-0004fb-UJ
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 15:12:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mrcgx-0004fT-Ne
	for grub-devel@gnu.org; Sat, 26 Sep 2009 15:12:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mrcgt-0004fF-1j
	for grub-devel@gnu.org; Sat, 26 Sep 2009 15:12:23 -0400
Received: from [199.232.76.173] (port=36620 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mrcgs-0004fC-UI
	for grub-devel@gnu.org; Sat, 26 Sep 2009 15:12:18 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:61311)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1Mrcgs-0004Cd-Fu
	for grub-devel@gnu.org; Sat, 26 Sep 2009 15:12:18 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n8QJCGm3019437
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 12:12:16 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: text/plain; CHARSET=US-ASCII; delsp=yes; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KQL00J00EIMBD00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Sat,
	26 Sep 2009 12:12:16 -0700 (PDT)
Received: from [192.168.2.92]
	(pool-71-254-183-178.lsanca.fios.verizon.net [71.254.183.178])
	by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009)) with ESMTPSA id <0KQL002XOEOE7I50@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Sat, 26 Sep 2009 12:12:16 -0700 (PDT)
Date: Sat, 26 Sep 2009 12:12:13 -0700
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
To: The development of GRUB 2 <grub-devel@gnu.org>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <3A080F71-C508-49BF-A32F-35511040FEB1@sun.com>
X-Mailer: iPhone Mail (7C144)
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>
	<4AB90A90.7000703@zbh.uni-hamburg.de>
	<1253641375.2840.32.camel@fz.local>
	<4AB90F3F.7020904@zbh.uni-hamburg.de>
	<ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>
	<4AB92F99.3020302@zbh.uni-hamburg.de>
	<ca0f59980909222003v3a48c967n6ec8a8f7fb8e4248@mail.gmail.com>
	<4ABBBC1B.7020102@zbh.uni-hamburg.de>
	<4ABE0A5A.7020709@zbh.uni-hamburg.de>
	<ca0f59980909260613q789d8064v1d664f911088d8f1@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sat, 26 Sep 2009 19:12:23 -0000

Hi,

   I think we need better hinting for efi disks.  Since efi supports  
finding a disk based on its pci information and port connection, why  
not pass that information as a hint to reduce the amount of time  
required or to eliminate it completely?

   --S

On Sep 26, 2009, at 6:13 AM, Bean <bean123ch@gmail.com> wrote:

> On Sat, Sep 26, 2009 at 8:34 PM, Stefan Bienert
> <bienert@zbh.uni-hamburg.de> wrote:
>> Hi again,
>>
>> 2 days of booting with grub2 in EFI mode and still happy...
>>
>> Now I have several further questions:
>>
>> - Depending on whether an USB disk is connected, or not, the hd  
>> numbers
>> change. Is there a setup to avoid changing the numbers in the  
>> entries on
>> boot?
>
> Hi,
>
> You can use search command to locate the root device. Something like  
> this:
>
> search --set /vmlinuz
> linux /vmlinuz ...
> initrd /initrd.img
>
>>
>> - The menu is rather small, is it possible to expand the display to
>> 1280x800?
>>
>> - Since I own a Macbook, I want my boot manager nice and shiny. How  
>> do I
>> set the looks? E.g. Background image? Couldn't find helpful info in  
>> the
>> manual-draft.
>
> If you use my repo, you can enable graphic mode for EFI, it even
> allows you to set a background image. Add these lines in grub.cfg:
>
> set gfxmode="0x0"
> loadfont /unifont.pf2
> terminal_output.gfxterm
> background_image /splash.png
>
> You need to include these modules when generating grub.efi: video
> efi_fb gfxterm font png jpeg
>
> unifont.pf2 is the font file, you can generate it using grub-mkfont,
> or just download it here:
>
> http://grub4dos.sourceforge.net/unifont.pf2
>
> -- 
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


