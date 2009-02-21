Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Laxt6-0004Rd-2f
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 14:51:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Laxt5-0004RV-0u
	for grub-devel@gnu.org; Sat, 21 Feb 2009 14:51:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Laxt3-0004RJ-KW
	for grub-devel@gnu.org; Sat, 21 Feb 2009 14:51:45 -0500
Received: from [199.232.76.173] (port=59947 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Laxt3-0004RG-FG
	for grub-devel@gnu.org; Sat, 21 Feb 2009 14:51:45 -0500
Received: from aybabtu.com ([69.60.117.155]:56044)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Laxt3-00022U-3e
	for grub-devel@gnu.org; Sat, 21 Feb 2009 14:51:45 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LaxmV-00004y-Fy
	for grub-devel@gnu.org; Sat, 21 Feb 2009 20:44:59 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Laxt0-0004qP-9C
	for grub-devel@gnu.org; Sat, 21 Feb 2009 20:51:42 +0100
Date: Sat, 21 Feb 2009 20:51:42 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090221195142.GB18492@thorin>
References: <497B9D35.5010703@t-online.de> <20090207213813.GF6343@thorin>
	<498E0F4F.6000503@t-online.de> <20090207225921.GX6343@thorin>
	<498E1560.7060106@t-online.de> <20090208003247.GA17277@thorin>
	<4994A0FF.5060808@t-online.de> <4996D18B.2060505@t-online.de>
	<20090221130511.GD16068@thorin> <49A04126.3080008@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <49A04126.3080008@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] hdparm.mod - get/set ATA disk parameters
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
X-List-Received-Date: Sat, 21 Feb 2009 19:51:47 -0000

On Sat, Feb 21, 2009 at 07:00:06PM +0100, Christian Franke wrote:
>>
>> Very interesting.  Do you think any of these features could be useful as a
>> default option in grub-mkconfig?
>>
>>   
>
> At least the --health check and --security-freeze are IMO recommended  
> for each disk. Both is also done by a typical PC BIOS. AAM and standby  
> settings are more user specific. The problem is that this relies on  
> native ATA support which is now only available for controllers supported  
> by ata.mod.
>
> At least for the boot disk, such hdparm calls could be added by e.g.  
> extending 'prepare_grub_to_access_device'.

But if the firmware already did, wouldn't this be a waste of boot time?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


