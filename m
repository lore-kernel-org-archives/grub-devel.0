Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JsbdN-0008Nn-6W
	for mharc-grub-devel@gnu.org; Sun, 04 May 2008 06:39:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JsbdL-0008NU-K0
	for grub-devel@gnu.org; Sun, 04 May 2008 06:39:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JsbdJ-0008MM-NF
	for grub-devel@gnu.org; Sun, 04 May 2008 06:39:54 -0400
Received: from [199.232.76.173] (port=43260 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JsbdJ-0008MJ-Gs
	for grub-devel@gnu.org; Sun, 04 May 2008 06:39:53 -0400
Received: from [195.156.147.13] (helo=kirsi1.rokki.sonera.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1JsbdJ-00071Q-2v
	for grub-devel@gnu.org; Sun, 04 May 2008 06:39:53 -0400
Received: from [127.0.0.1] (88.193.32.97) by kirsi1.rokki.sonera.fi (8.0.013.9)
	id 481AE2A700138306 for grub-devel@gnu.org;
	Sun, 4 May 2008 13:07:46 +0300
Message-ID: <481D8AFB.8010103@nic.fi>
Date: Sun, 04 May 2008 13:07:55 +0300
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.14 (Windows/20080421)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <07ec306a05bba69def5dfe841f998b94@62.123.21.220>
In-Reply-To: <07ec306a05bba69def5dfe841f998b94@62.123.21.220>
X-Enigmail-Version: 0.95.6
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
X-Greylist: delayed 1923 seconds by postgrey-1.27 at monty-python;
	Sun, 04 May 2008 06:39:50 EDT
Subject: Re: chainloader problem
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
X-List-Received-Date: Sun, 04 May 2008 10:39:55 -0000

Marco Vega Trucillo wrote:
> Hi to all,   
> 
> I'm marco and I'm new to grub-devel maling list. Forgive me for my bad
> English. I have a strange issue with chainloader both with 1.96 and last
> csv version.
> I've compiled grub2 and I installed it on a usb stick with
> 
> dd if=boot.img of=/dev/sdc 
> dd if=mycore.img of=/dev/sdc seek=1

Use grub-setup/grub-install



