Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDHLF-0004DJ-29
	for mharc-grub-devel@gnu.org; Mon, 30 Jun 2008 07:14:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDHLD-0004AR-Bt
	for grub-devel@gnu.org; Mon, 30 Jun 2008 07:14:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDHLC-000498-6Y
	for grub-devel@gnu.org; Mon, 30 Jun 2008 07:14:38 -0400
Received: from [199.232.76.173] (port=54940 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDHLC-00048x-3R
	for grub-devel@gnu.org; Mon, 30 Jun 2008 07:14:38 -0400
Received: from mta21.charter.net ([216.33.127.81]:36071)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KDHLB-0007yv-Ke
	for grub-devel@gnu.org; Mon, 30 Jun 2008 07:14:37 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080630111436.GBEV23078.mta21.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Mon, 30 Jun 2008 07:14:36 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080630111436.TASL3194.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Mon, 30 Jun 2008 07:14:36 -0400
Message-ID: <4868C017.8040004@isaac.cedarswampstudios.org>
Date: Mon, 30 Jun 2008 07:14:31 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <889404A5CBB14C15B464EDBB1AE338A8@fz>	<1214765178.6942.2.camel@localhost>	<ca0f59980806291217v7f0315dav2024532f1fd6c232@mail.gmail.com>	<1214769230.6942.11.camel@localhost>
	<20080629211957.GD24784@thorin>
	<1214794971.9353.32.camel@localhost>
In-Reply-To: <1214794971.9353.32.camel@localhost>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Mon, 30 Jun 2008 11:14:39 -0000


> +#define EXT3_FEATURE_INCOMPAT_RECOVER		0x0004 /* Needs recovery */

> +#define EXT2_DRIVER_SUPPORTED_INCOMPAT ( EXT2_FEATURE_INCOMPAT_FILETYPE )

I suspect this will mean that journalled ext3 when the system crashed 
(so the filesystem "needs recovery" from the journal) won't load.  (Of 
course, properly speaking that would load grub's code to replay the 
journal...)  But I think that (without other changes) that would make 
the system unbootable every time there was a power outage?  (Of course 
it was not guaranteed to load correctly when ignoring the journal when 
it needed recovery, but it was likely to work, IIUC.)

-Isaac


