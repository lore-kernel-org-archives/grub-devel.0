Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QgIBS-0005M4-0s
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2011 11:14:06 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52110)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1QgIBO-0005Kz-6E
	for grub-devel@gnu.org; Mon, 11 Jul 2011 11:14:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1QgIBL-0001uQ-LC
	for grub-devel@gnu.org; Mon, 11 Jul 2011 11:14:01 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.121]:57726)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1QgIBL-0001tf-AK
	for grub-devel@gnu.org; Mon, 11 Jul 2011 11:13:59 -0400
Authentication-Results: cdptpa-omtalb.mail.rr.com smtp.user=psusi@cfl.rr.com;
	auth=pass (PLAIN)
X-Authority-Analysis: v=1.1 cv=8mDY8c80ZOa76EOwICuS+E2YRQjxDgO9xqUnRMONc7w=
	c=1 sm=0 a=aAvtD6xXQTUA:10 a=b8JhnR15cDMA:10 a=8nJEP1OIZ-IA:10
	a=pg4Dpxby4z7sZisWVyJ9NA==:17 a=cqozkuooEWBXmp-v_4EA:9
	a=wPNLvfGTeEIA:10 a=pg4Dpxby4z7sZisWVyJ9NA==:117
X-Cloudmark-Score: 0
X-Originating-IP: 72.242.190.170
Received: from [72.242.190.170] ([72.242.190.170:53506] helo=[10.1.1.230])
	by cdptpa-oedge03.mail.rr.com (envelope-from <psusi@cfl.rr.com>)
	(ecelerity 2.2.3.46 r()) with ESMTPA
	id D7/8D-00666-4331B1E4; Mon, 11 Jul 2011 15:13:56 +0000
Message-ID: <4E1B1333.6050505@cfl.rr.com>
Date: Mon, 11 Jul 2011 11:13:55 -0400
From: Phillip Susi <psusi@cfl.rr.com>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 6.1; en-US;
	rv:1.9.2.18) Gecko/20110616 Thunderbird/3.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Skip partitions during OS probing
References: <4E18CB86.8040806@gmx.de>
In-Reply-To: <4E18CB86.8040806@gmx.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.121
Cc: Axel Kellermann <axel.kellermann@gmx.de>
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
X-List-Received-Date: Mon, 11 Jul 2011 15:14:04 -0000

On 7/9/2011 5:43 PM, Axel Kellermann wrote:
> To skip one ore more partitions during OS probing, the user has to add
> the variable GRUB_SKIP_PARTITIONS to the grub config file
> (/etc/default/grub) and provide it with a space delimited list of
> partition names (e.g. GRUB_SKIP_PARTITIONS="sda2 sdb3").

Partition numbers tend to get moved around quite frequently, so this 
would be a fragile configuration, and require manual entry.  It would be 
better to automatically notice that the partition is a Win7 system 
partition, and ignore it.  If you must explicitly exclude manually 
chosen partitions, they should be specified by UUID.


