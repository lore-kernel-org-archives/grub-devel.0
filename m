Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KbImn-0006Ct-6p
	for mharc-grub-devel@gnu.org; Thu, 04 Sep 2008 13:38:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KbIml-0006C9-Di
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:38:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KbImh-0006A2-JX
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:38:22 -0400
Received: from [199.232.76.173] (port=48512 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KbImh-00069m-An
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:38:19 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:50011 helo=kirsi2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KbImf-0006YL-LO
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:38:18 -0400
Received: from [127.0.0.1] (88.193.32.97) by kirsi2.inet.fi (8.5.014)
	id 488DC54E01C16DED for grub-devel@gnu.org;
	Thu, 4 Sep 2008 20:38:14 +0300
Message-ID: <48C01D0C.1000300@nic.fi>
Date: Thu, 04 Sep 2008 20:38:20 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1220530928.4167.49.camel@fz.local> <1220536611.16992.1.camel@dv>
In-Reply-To: <1220536611.16992.1.camel@dv>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [RFC] rename update-grub to update-grubcfg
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
X-List-Received-Date: Thu, 04 Sep 2008 17:38:23 -0000

Pavel Roskin wrote:
> On Thu, 2008-09-04 at 14:22 +0200, Felix Zielcke wrote:
>> There was already the topic to rename update-grub to grub-update[0]
>>
>> On Debian such things are always called update-something not
>> something-update[1]
>>
>> I just told again in a Debian Bugreport to use grub-install to update
>> grub in real.
>>
>> So I suggest to rename update-grub to something like update-grubcfg or
>> update-grub-cfg in the hope this makes it more clear for people that
>> this is mainly for /boot/grub/grub.cfg and not for updating everything
>> else for grub too.
> 
> If you are going to rename it, please use a name starting with "grub",
> not with "update".  Debian is free to provide a wrapper starting with
> "update".

How about grub-update-config ?


