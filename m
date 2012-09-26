Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGuxJ-0002HS-2J
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 12:59:25 -0400
Received: from eggs.gnu.org ([208.118.235.92]:50793)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGuxH-0002Ff-35
	for grub-devel@gnu.org; Wed, 26 Sep 2012 12:59:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGuxD-0006HE-4h
	for grub-devel@gnu.org; Wed, 26 Sep 2012 12:59:23 -0400
Received: from qmta12.emeryville.ca.mail.comcast.net ([76.96.27.227]:46816)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGuxC-0006H8-Rw
	for grub-devel@gnu.org; Wed, 26 Sep 2012 12:59:19 -0400
Received: from omta16.emeryville.ca.mail.comcast.net ([76.96.30.72])
	by qmta12.emeryville.ca.mail.comcast.net with comcast
	id 3skB1k00B1ZMdJ4ACszH2p; Wed, 26 Sep 2012 16:59:17 +0000
Received: from [192.168.1.145] ([24.9.205.42])
	by omta16.emeryville.ca.mail.comcast.net with comcast
	id 3suF1k00o0vQSkg8csuGxo; Wed, 26 Sep 2012 16:54:17 +0000
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1283)
Subject: Re: [2.00] grub-install use on UEFI system?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <5062C6E7.5050603@gmail.com>
Date: Wed, 26 Sep 2012 10:54:16 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <98A9D87A-00D2-4F55-8A1D-ED0B5023F87A@colorremedies.com>
References: <CAHCtW1j=H5WRXSvoCgst5mtYnAcXH_Pa-HWz==T5TCjoUXeTvQ@mail.gmail.com>
	<CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
	<CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
	<2454CB9A-1CA0-4A60-95E8-10CF0A1975EB@colorremedies.com>
	<CAHCtW1goPzO4ZNhazGAi9WfO-gKsXTuXdz6X5U4DnsZHDeWzqw@mail.gmail.com>
	<50629EE1.1080000@gmail.com>
	<CAHCtW1i8RsBuEa3KVmxbxrSYY_BaxW-fQDoh_tQuWH4m1bvFFQ@mail.gmail.com>
	<5062C6E7.5050603@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1283)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 76.96.27.227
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
X-List-Received-Date: Wed, 26 Sep 2012 16:59:24 -0000


On Sep 26, 2012, at 3:12 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:

> grub-install --help

I'll argue --help is not a manual, and the results on this point are =
confusing. The GRUB2 manual is devoid of useful UEFI information, =
actually it doesn't mention UEFI at all, and the parts that mention EFI =
are obscure.


  --boot-directory=3DDIR    install GRUB images under the directory =
DIR/grub2
                          instead of the /boot/grub2 directory

This is clear. What I specify will have /grub2/ (this is Fedora) =
added-on.

  --efi-directory=3DDIR     use DIR as the EFI System Partition root.

This makes no sense. On the one hand it's indicating that grub.efi ends =
up precisely in the location I supply. If I supply =3D/boot/efi then =
grub.efi will end up there, which on linux systems will be free-floating =
at the EFI System partition root, and it won't be found by the firmware. =
If grub-install supplies the /efi/grub/ add-on to whatever I supply, =
this needs to be in the --help results just like it is for =
--boot-directory.

--help implies that if I specify /boot/efi/efi/grub/ that grub.efi ends =
up in a suitable location, but this is not "the EFI System Partition" =
root.

So --help, at the moment, is almost useless. I have to poke it with a =
stick to find out how it's going to work.

Chris Murphy=

