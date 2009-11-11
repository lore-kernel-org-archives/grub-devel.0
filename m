Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N87tZ-0003Cv-Ql
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2009 02:45:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N87tX-0003Ar-Bk
	for grub-devel@gnu.org; Wed, 11 Nov 2009 02:45:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N87tS-00035x-Bh
	for grub-devel@gnu.org; Wed, 11 Nov 2009 02:45:34 -0500
Received: from [199.232.76.173] (port=38666 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N87tR-00035n-JP
	for grub-devel@gnu.org; Wed, 11 Nov 2009 02:45:29 -0500
Received: from mailhub.sw.ru ([195.214.232.25]:35977 helo=relay.sw.ru)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <vvs@parallels.com>) id 1N87tQ-00047c-G0
	for grub-devel@gnu.org; Wed, 11 Nov 2009 02:45:28 -0500
Received: from [10.30.3.27] ([10.30.3.27])
	by relay.sw.ru (8.13.4/8.13.4) with ESMTP id nAB7jOSJ028820
	for <grub-devel@gnu.org>; Wed, 11 Nov 2009 10:45:26 +0300 (MSK)
Message-ID: <4AFA6B94.3050103@parallels.com>
Date: Wed, 11 Nov 2009 10:45:24 +0300
From: Vasily Averin <vvs@parallels.com>
User-Agent: Thunderbird 1.5.0.10 (X11/20060911)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>	<4AF3D2D7.10204@parallels.com>	<8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>	<alpine.GSO.2.00.0911102031250.22969@oretfbsg.Jrfg.Fha.PBZ>	<ca0f59980911102102t3cca9cdx6f58db6115aa8917@mail.gmail.com>	<4AFA618F.7070000@parallels.com>
	<ca0f59980911102313ud071601td4fb2e6193c879ac@mail.gmail.com>
In-Reply-To: <ca0f59980911102313ud071601td4fb2e6193c879ac@mail.gmail.com>
X-Enigmail-Version: 0.94.2.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: OpenBSD 3.0-3.9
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
X-List-Received-Date: Wed, 11 Nov 2009 07:45:35 -0000

Bean wrote:
> On Wed, Nov 11, 2009 at 3:02 PM, Vasily Averin <vvs@parallels.com> wrote:
>> Bean wrote:
>>> On Wed, Nov 11, 2009 at 12:32 PM, Seth Goldberg <Seth.Goldberg@sun.com> wrote:
>>>> Hi,
>>>>
>>>>  Enhancing the TFTP & PXE boot capabilities of GRUB2 is extremely important
>>>> to our use of GRUB2, so if you're interested in doing this work, please let
>>>> me know so we can coordinate our efforts.
>>> Hi,
>>>
>>> Isn't TFTP and PXE boot support in GRUB2 ready ?
>> IMHO it works well for i386 arch only. For efi it isn't.
> 
> Hi,
> 
> Right, but it shouldn't be difficult to implement if firmware support
> it. BTW, i see that UEFI have PXE header files, but don't know if it's
> available in real hardware.

In firmware on intel based Xserve I do not found PXE drivers. In firmware on
Xserve 3,1 I see:
intel e1000 driver
simple network protocol driver
apple netservices protocol driver
apple net load driver (tftp?)


