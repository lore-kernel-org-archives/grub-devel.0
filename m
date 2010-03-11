Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NpogM-0007x2-KX
	for mharc-grub-devel@gnu.org; Thu, 11 Mar 2010 15:08:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NpogK-0007se-An
	for grub-devel@gnu.org; Thu, 11 Mar 2010 15:08:32 -0500
Received: from [140.186.70.92] (port=58497 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NpogJ-0007qa-CI
	for grub-devel@gnu.org; Thu, 11 Mar 2010 15:08:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NpogI-0004zv-6d
	for grub-devel@gnu.org; Thu, 11 Mar 2010 15:08:31 -0500
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:45847)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NpogH-0004ze-Ub
	for grub-devel@gnu.org; Thu, 11 Mar 2010 15:08:30 -0500
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	o2BK8RP3022906
	for <grub-devel@gnu.org>; Thu, 11 Mar 2010 12:08:27 -0800 (PST)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KZ400D00VKLNW00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Thu,
	11 Mar 2010 12:08:27 -0800 (PST)
Received: from bergsoft ([unknown] [129.153.3.87])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KZ400F88VXRRBD0@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Thu, 11 Mar 2010 12:08:16 -0800 (PST)
Date: Thu, 11 Mar 2010 12:07:57 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4B994CCA.4010908@isaac.cedarswampstudios.org>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.1003111207110.108853@oretfbsg.ybpny>
References: <3c6a49541003110643y505bb8bdn187e1883c044e23f@mail.gmail.com>
	<4B994CCA.4010908@isaac.cedarswampstudios.org>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Re: [patch] search for partition using GPT GUID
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
X-List-Received-Date: Thu, 11 Mar 2010 20:08:32 -0000


  If this is to be supported, I highly recommend a GRUB2 commands that allows 
the dumping of the current GPT partitions and their GUIDs so that if one needs 
to "look up" the GUID of a partition whose index is known they can do that 
without booting an OS (if one is even bootable!).

  --S

Quoting Isaac Dupree, who wrote the following on Thu, 11 Mar 2010:

> On 03/11/10 09:43, KESHAV P.R. wrote:
>> GPT GUID is one of the best FILESYSTEM-INDEPENDENT way of uniquely
>> identifying a partition.
>
> I am not sure if Linux supports gpt-uuids (I didn't find any hints of it via 
> google!), but this sounds like it could be great news for Linux encrypted 
> swap -- the current enc-swap recommendations destroy the partition contents 
> on every boot, with a new random encryption-key and new `mkswap` inside it, 
> so you have to refer to it like /dev/sda5.  And then "/dev/sda5" partition 
> gets destroyed on every boot, so the failure mode for wrong-partition is even 
> worse than normal.  But with a UUID stored outside the partition, it would be 
> more possible to uniquely identify that partition.  (Or a different 
> encrypted-swap format, but no one seems interested in doing that :-( )
>
>> Maybe even the GPT Disk GUID can be used to reference a
>> GPT disk (instead of confusion over whether it is (hd1) or (hd2) and
>> so on.
>
> oh, interesting, that could perhaps be nice for something
>
> -Isaac
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


