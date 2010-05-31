Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OIwSg-0002sj-UU
	for mharc-grub-devel@gnu.org; Mon, 31 May 2010 00:18:50 -0400
Received: from [140.186.70.92] (port=52878 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OIwSc-0002pa-UZ
	for grub-devel@gnu.org; Mon, 31 May 2010 00:18:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OIwSa-0006Gq-Mq
	for grub-devel@gnu.org; Mon, 31 May 2010 00:18:46 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:25399)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OIwSa-0006Ga-HA
	for grub-devel@gnu.org; Mon, 31 May 2010 00:18:44 -0400
Received: from rcsinet13.oracle.com (rcsinet13.oracle.com [148.87.113.125])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4V4IdoW007038
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 31 May 2010 04:18:40 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by rcsinet13.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o4V3BAMb029721
	for <grub-devel@gnu.org>; Mon, 31 May 2010 04:18:39 GMT
Received: from abhmt008.oracle.com by acsmt354.oracle.com
	with ESMTP id 281648501275279439; Sun, 30 May 2010 21:17:19 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 30 May 2010 21:17:18 -0700
Date: Sun, 30 May 2010 21:16:26 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C02E60A.3060407@gmail.com>
Message-ID: <alpine.GSO.2.00.1005302114130.640793@oretfbsg.ybpny>
References: <1268605383.2839.26.camel@homenes1> <4BB657BB.60801@gmail.com>
	<1270669741.2732.129.camel@homenes1> <4BBCED68.3080900@gmail.com>
	<1270762038.2730.37.camel@homenes1> <4BC892C3.3090507@gmail.com>
	<1271794445.4221.93.camel@pracovna>
	<1274485618.18038.56.camel@pracovna> <4BF86523.4090509@gmail.com>
	<1274610426.5231.67.camel@pracovna> <4BF93F58.3080307@gmail.com>
	<1274634978.6742.13.camel@pracovna> <4BF9839A.2030704@gmail.com>
	<1274813892.18826.36.camel@pracovna>
	<1275238274.6704.21.camel@pracovna> <4C02E60A.3060407@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="-559023410-1903590565-1275279387=:640793"
X-Auth-Type: Internal IP
X-Source-IP: rcsinet13.oracle.com [148.87.113.125]
X-CT-RefId: str=0001.0A090203.4C0338A1.0084:SCFMA4539811,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [Patch] [bug #26237] multiple problems with usb devices
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 31 May 2010 04:18:48 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---559023410-1903590565-1275279387=:640793
Content-Type: TEXT/PLAIN; charset=UTF-8; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE


  USB devices are notoriously difficult to get right.  During development o=
f=20
USB device support (mainly mass-storage devices), we discovered numerous=20
devices, usually super-cheap devices, that were not spec compliant or that=
=20
didn't implement this-or-that command, etc.  It's truly amazing that they w=
ork=20
at all (they clearly only test on Windows, and that's all they care about).=
=20
So prepare yourself for a LOT of working trying to figure this stuff out (o=
r=20
at least try to use Linux's implementation as a technical guide to avoid=20
rediscovering all of this horribleness.

  --S

Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the following=
 on...:

> Ale=C5=A1 Nesrsta wrote:
> Hello, Ale=C5=A1. I've seen that your assignment was completed. I added y=
ou
> to grub contributors. Feel free to create a branch in branches/usb.
> Right now I'm busy but next week I should be able to assist. Perhaps
> even this week. Right now I send uncommitted changes sitting in my
> yeeloongfw branch. It's largely your rebased changes + few other things
> like shutting the controller down before booting OS to avoid memory used
> by OS to be clobbered by e.g. HCCA.
> Branch usb should contain pci improvements + your usb changes. If you
> have trouble with bzr or are short on time me (or perhaps someone else)
> can give a hand.
> This branch can go into mainline. Since mainline usb is in deplorable
> state there is no need to pass this changes through experimental at all.
> Merging into mainline doesn't mean that no further developpement should
> be done on usb, just that this part is already a huge improvement.
>
>>
>> Remaining problems:
>>
>> 1.
>> Some devices (at least my BUFFALO USB clip drive flash disk, more
>> precisely "ID 0ea0:2168 Ours Technology, Inc. Transcend JetFlash 2.0 /
>> Astone USB Drive") cannot transfer 4KB data blocks independent on
>> controller OHCI/UHCI - my workaround is not good.
>> But it is probably problem with low priority - device is working finally
>> but it is slower than another device.
>>
>>
> Agreed
>> 2.
>> Some devices (at least my APACER cardreader "ID 058f:6366 Alcor Micro
>> Corp. Multi Flash Reader") are not working on UHCI. Such device does not
>> accept any control message and UHCI returns status 0x450007 - it means
>> STALL during sending SETUP packet.
>> It looks to be the same problem as described by Vladimir: "I have
>> somewhat similar issue with Geode OHCI controller right now: devices and
>> speeds are correctly seen but trying to send a message results in a halt
>> in first TD and error code 5.".
>>
> The problem was that the port was plainly off due to Geode reaction on
> incorrect writes differring from that of other controllers.
>> But I have problem on UHCI, not on OHCI - on computer with OHCI is this
>> device working well (it is normal USB Mass Storage Bulk-Only device with
>> SCSI subclass)! Maybe it depends on "combined controllers" UHCI-EHCI,
>> OHCI-EHCI (?) - device is working on computer with OHCI only computer
>> and it is not working on computer with UHCI-EHCI controller. But any
>> other device is working well on both computers... I don't understand, I
>> currently have no idea what can be wrong. Does anybody know...?
>>
>>
> Does this device work under OS on this computer? Some ports are plainly
> underpowered.
>> 3.
>> There is not working USB hub support, GRUB does not see device connected
>> via USB hub - does anybody know some details or have some specification
>> of USB Hub class ? I cannot find it on USB site (maybe I have not
>> sufficient patience...).
>>
>>
>> I will probably focus in OHCI speed-up now, i.e. I try to do some other
>> handling of ED to prevent changes in OHCI registers which are slowing
>> down OHCI performance (OHCI is approx. 3 times slower than UHCI now from
>> this reason).
>>
> How useful would the interrupts be for this matter? If the answer is
> "very useful" I can implement them. Also we need some restructuring of
> code of both ohci and grub in general to decrease the wait time. I think
> specifically all the waits in init sequence. If system has 2 OHCI
> controllers currently you need to wait twice as long as with 1
> controllers while it's possible to init them in parallel and not wait
> longer than in the case of one controller.
>>
>> Best regards
>> Ales
>>
>>
>> ------------------------------------------------------------------------
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
---559023410-1903590565-1275279387=:640793--

