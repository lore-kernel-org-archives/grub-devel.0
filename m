Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SNaK7-0000HW-Fc
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2012 21:50:15 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39551)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNaK4-0000H6-L0
	for grub-devel@gnu.org; Thu, 26 Apr 2012 21:50:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNaK2-0003dO-4p
	for grub-devel@gnu.org; Thu, 26 Apr 2012 21:50:12 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:60620)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SNaK1-0003d8-Ue
	for grub-devel@gnu.org; Thu, 26 Apr 2012 21:50:10 -0400
Received: by qcsd16 with SMTP id d16so146221qcs.0
	for <grub-devel@gnu.org>; Thu, 26 Apr 2012 18:50:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=DphNcHwruPYAXbkQOEedkqfW+MvAa2uV+YSYHgGXLZQ=;
	b=cz102ZLyrf480p3FuFpLDyBGoyvVE5fwWM/oYiw/ftBxB+UF/gcQkRzcmVh/CF6bhe
	PZNvmhK6bgV7CSn/8QX1RaIXOiyGM/FDXZmU5Q71ZsIU7EidQ6SxyI9fHr5hYCsbxd4n
	9EKSqUTnI7+CEgSIgyEcyT7De8/fb+zCJ1SlnVJK2KGfzMBRll7v7SvczFn29XjZfiIH
	tldd65QApyhDS+DLJPglux2DYk/6zFDhbSxYHZ26L13yc+4voNefKC3XFifoulTR+pre
	yedPIwUusE7Asqd1ettJdWdy77koQMS8duNtLIiCnPVcXx2Brb2LfhCbKkyi03NLOO44
	8tXw==
MIME-Version: 1.0
Received: by 10.229.137.79 with SMTP id v15mr2155239qct.142.1335491408249;
	Thu, 26 Apr 2012 18:50:08 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Thu, 26 Apr 2012 18:50:08 -0700 (PDT)
In-Reply-To: <D41F5B3D-999D-4BE9-B39E-E5FA050A50BB@oracle.com>
References: <CAHonLzhmt8U_H0vk3UPg-5pmsE3TdNQMi1OdaRg+0Qe53gUY7g@mail.gmail.com>
	<CAF-6-Q38QHQ-mZOdcxM1cYo1y9NmoN4hzy1yiODBv-DidmecSw@mail.gmail.com>
	<040FDB2A-4241-48C8-BCE3-D39A1786AE78@oracle.com>
	<CAF-6-Q24uJk2NzDgBuYg+1EuHMroiXxRoWXFTJT=TjMX6ejqtA@mail.gmail.com>
	<4F986102.8070106@gmail.com>
	<CAF-6-Q3zsWawEn_zs0NiGK6BzQYn6q+OPyVFYcRZam2V9MVeGw@mail.gmail.com>
	<BB30CFAB-F476-4C1A-A0B0-1CBDAEE1318A@oracle.com>
	<CAF-6-Q149gKdWBDw5dfMCuUVoQUFLcDQ37b_E667gVuef6Uw-Q@mail.gmail.com>
	<DFF7533A-132F-401D-B888-89EEDC8D55EA@oracle.com>
	<CAF-6-Q2TOoL+L-KCLBTFNFeLPYByegio-Ty5jqy95Uv214HZaQ@mail.gmail.com>
	<D41F5B3D-999D-4BE9-B39E-E5FA050A50BB@oracle.com>
Date: Fri, 27 Apr 2012 09:50:08 +0800
Message-ID: <CAF-6-Q3_vTbbEq4H+avu34RzrEWkK9GYCcHYanw6Ki8cWtx+NQ@mail.gmail.com>
Subject: Re: RFC: UEFI/PXE and emulating grub-legacy-uefi-hacked behaviour
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Fri, 27 Apr 2012 01:50:14 -0000

On Fri, Apr 27, 2012 at 1:10 AM, Seth Goldberg <seth.goldberg@oracle.com> w=
rote:
>
>
> On Apr 26, 2012, at 6:46 AM, Bean <bean123ch@gmail.com> wrote:
>
>> On Thu, Apr 26, 2012 at 12:59 PM, Seth Goldberg
>> <seth.goldberg@oracle.com> wrote:
>>>
>>>
>>> On Apr 25, 2012, at 11:22 PM, Bean <bean123ch@gmail.com> wrote:
>>>
>>>> On Thu, Apr 26, 2012 at 12:10 PM, Seth Goldberg
>>>> <seth.goldberg@oracle.com> wrote:
>>>>> =A0How does this work around the issue? =A0I'm not seeing it -- we ca=
ll SNP directly. =A0We don't go through UDP or any other upper layers in ef=
inet. =A0When I did the investigation, I removed ALL other consumers of SNP=
 manually via the efi shell before loading GRUB 2 and still saw packet loss=
.
>>>>
>>>> Hi,
>>>>
>>>> Normal OS has interrupt handler that removes the packet from nic
>>>> buffer as soon as possible, but grub2 is basically single thread and
>>>> use pull mode. So we should make the pulling loop as short as
>>>> possible. In async mode, if a packet is not found, it has to returned
>>>> to upper layer and retry, while in sync mode, the loop is inside the
>>>> driver which make it more efficient. It's something like reading 100
>>>> bytes from disk is much faster than 100 x 1 byte.
>>>>
>>>
>>> =A0Marginally. =A0We still need to handle that packet inside grub once =
it is received. =A0Besides, modern nic hardware has receive rings and overr=
un is rare especially with non-pipelined tftp (unless there is a ton of bro=
adcast or unicast packets sent to the client while in grub which is unlikel=
y in practice, so I'm not seeing where the real benefit is here. =A0I can d=
efinitely understand your finding inefficiencies in the uefi udp-snp (or in=
 systems I've seen it's more like UDP-MNP-SNP), so no argument there, but f=
or grub 2, it's already using the lowest level interface it can (without ca=
lling undi directly).
>>
>> Hi,
>>
>> Well, it's possible that different uefi implementation has different
>> issues, but at least this method works quite well for the machines I
>> tested. I can send you a test program if you want to give it a try.
>
> =A0Sure! =A0Thanks!

Hi,

I sent it to your email yesterday but it seems the mail server blocks
binary attachment, anyway, i upload it here:

http://download.gna.org/grubutil/efitest.zip

The main program is efiload.efi, I also include edk driver snp, bc and
pxedhcp4 just in case the firmware doesn't contain them.

Loading imagefile using native tftp function:
efiload /imagename 0 1

Loading imagefile using custom tftp function
efiload /imagename 16

The third parameter here is the block size (in KB), you can set it as
large as 60, while native tftp normally support up to 8K.

--=20
Best wishes
Bean

