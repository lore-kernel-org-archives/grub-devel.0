Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hSgkC-00058A-So
	for mharc-grub-devel@gnu.org; Mon, 20 May 2019 07:46:16 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55386)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pmenzel@molgen.mpg.de>) id 1hSgkA-000572-Vs
	for grub-devel@gnu.org; Mon, 20 May 2019 07:46:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pmenzel@molgen.mpg.de>) id 1hSgk8-0002vg-Vc
	for grub-devel@gnu.org; Mon, 20 May 2019 07:46:14 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:54513 helo=mx1.molgen.mpg.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
	id 1hSgk7-0002oU-0Y
	for grub-devel@gnu.org; Mon, 20 May 2019 07:46:12 -0400
Received: from [10.215.86.165] (unknown [88.128.80.128])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested) (Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 6CDAB202254E0;
	Mon, 20 May 2019 13:46:00 +0200 (CEST)
Subject: Re: [PATCH v7] probe: Support probing for partition UUID with
	--part-uuid
To: Daniel Kiper <dkiper@net-space.pl>
References: <20190515190443.15702-1-jacob.kroon@gmail.com>
	<20190520113925.cesn6vdum5pa7ek5@tomti.i.net-space.pl>
Cc: grub-devel@gnu.org, Jacob Kroon <jacob.kroon@gmail.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <df916ab3-a6e7-5c5b-e0ed-5ac5dd42acf9@molgen.mpg.de>
Date: Mon, 20 May 2019 13:45:59 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <20190520113925.cesn6vdum5pa7ek5@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: de-DE
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 20 May 2019 11:46:16 -0000

Dear Daniel,


On 20.05.19 13:39, Daniel Kiper wrote:
> CC-ing Paul.
> 
> On Wed, May 15, 2019 at 09:04:43PM +0200, Jacob Kroon wrote:
>> Linux supports root=PARTUUID=<partuuid> boot argument, so add
>> support for probing it. Compared to the fs UUID, the partition
>> UUID does not change when reformatting a partition.
>>
>> For now, only disks using a GPT partition table are supported.
>>
>> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> Paul, is your RB valid for v7?

Yes, it is.


Kind regards,

Paul

