Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T915b-0002L3-4U
	for mharc-grub-devel@gnu.org; Tue, 04 Sep 2012 17:55:19 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52577)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arnout.vandecappelle@essensium.com>)
	id 1T8y7K-0004P8-1F
	for grub-devel@gnu.org; Tue, 04 Sep 2012 14:44:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arnout.vandecappelle@essensium.com>)
	id 1T8y7H-0007eJ-Jp
	for grub-devel@gnu.org; Tue, 04 Sep 2012 14:44:53 -0400
Received: from 132.79-246-81.adsl-static.isp.belgacom.be
	([81.246.79.132]:59642 helo=viper.mind.be)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arnout.vandecappelle@essensium.com>)
	id 1T8y7H-0007dR-As
	for grub-devel@gnu.org; Tue, 04 Sep 2012 14:44:51 -0400
Received: from [172.16.2.6] (helo=vandecaa-laptop)
	by viper.mind.be with esmtp (Exim 4.69)
	(envelope-from <arnout.vandecappelle@essensium.com>)
	id 1T8y6x-0001jL-Cv; Tue, 04 Sep 2012 20:44:46 +0200
Received: from localhost ([127.0.0.1])
	by vandecaa-laptop with esmtp (Exim 4.80)
	(envelope-from <arnout.vandecappelle@essensium.com>)
	id 1T8y6w-00011l-V4; Tue, 04 Sep 2012 20:44:31 +0200
Message-ID: <50464C0E.9010707@essensium.com>
Date: Tue, 04 Sep 2012 20:44:30 +0200
From: Arnout Vandecappelle <arnout.vandecappelle@essensium.com>
Organization: Essensium/Mind
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.6esrpre) Gecko/20120817 Icedove/10.0.6
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-setup: make it possible to specify the root device
References: <1346769168-28089-1-git-send-email-arnout@mind.be>
	<50463187.1090303@gmail.com>
In-Reply-To: <50463187.1090303@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 81.246.79.132
X-Mailman-Approved-At: Tue, 04 Sep 2012 17:55:16 -0400
Cc: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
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
X-List-Received-Date: Tue, 04 Sep 2012 18:44:55 -0000

On 09/04/12 18:51, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 04.09.2012 16:32, Arnout Vandecappelle (Essensium/Mind) wrote:
>
>> From: "Arnout Vandecappelle (Essensium/Mind)"<arnout@mind.be>
>>
>> When creating a bootable disk image in a file rather than on a physical
>> device, it is not possible to guess the root partition.  Therefore,
>> allow the root partition to be specified on the command line.
>
>
> Looks like you just do it wrong. Correct way is to create a loopback and
> then use kpartx to discover partitions, not use loopback with offset.
> This "root device" is purely technical information and it should be
> discovered automatically from the information we already have (we have a
> directory)

  I want to create an image file without superuser access.  So I can't mount
a loopback device, so the grub directory is not actually inside the image:
it's the directory from which the target filesystem is created.

  If there's another way to do that, I'd be glad to hear it.


  By the way, I'm also thinking about patching the build infrastructure
to support building a cross-installer (e.g. grub-mkimage as an x86 executable
but cross-compiling lib/grub/powerpc-ieee1275/*).  Is there an interest for
that?


  Regards,
  Arnout

-- 
Arnout Vandecappelle             arnout dot vandecappelle at essensium dot com
Senior Embedded Software Architect . . +32-16-286540 . +32-478-010353 (mobile)
Essensium, Mind division . . . . . . . . . . . . . . . . . http://www.mind.be
G.Geenslaan 9, 3001 Leuven, Belgium . . . . . . . . BE 872 984 063 RPR Leuven
LinkedIn profile: http://www.linkedin.com/in/arnoutvandecappelle
GPG fingerprint: 31BB CF53 8660 6F88 345D 54CC A836 5879 20D7 CF43


