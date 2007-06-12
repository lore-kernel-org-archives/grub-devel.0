Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hy5R1-0004h0-6R
	for mharc-grub-devel@gnu.org; Tue, 12 Jun 2007 08:25:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hy5Qz-0004fE-Q6
	for grub-devel@gnu.org; Tue, 12 Jun 2007 08:25:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hy5Qz-0004eQ-90
	for grub-devel@gnu.org; Tue, 12 Jun 2007 08:25:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hy5Qy-0004dx-UT
	for grub-devel@gnu.org; Tue, 12 Jun 2007 08:25:16 -0400
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1Hy5Qy-0000v2-Fu
	for grub-devel@gnu.org; Tue, 12 Jun 2007 08:25:16 -0400
Received: from root by ciao.gmane.org with local (Exim 4.43)
	id 1Hy5Qk-0001zK-9y
	for grub-devel@gnu.org; Tue, 12 Jun 2007 14:25:02 +0200
Received: from cpe-124-177-196-95.sa.bigpond.net.au ([124.177.196.95])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 12 Jun 2007 14:25:02 +0200
Received: from arthur.marsh by cpe-124-177-196-95.sa.bigpond.net.au with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 12 Jun 2007 14:25:02 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Tue, 12 Jun 2007 21:46:14 +0930
Message-ID: <0ef2k4-39p.ln1@CPE-138-217-213-250.sa.bigpond.net.au>
References: <20070611181307.GA31726@aragorn>
	<1181646873.7885.10.camel@localhost.localdomain>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@sea.gmane.org
X-Gmane-NNTP-Posting-Host: cpe-124-177-196-95.sa.bigpond.net.au
User-Agent: Mozilla-Thunderbird 2.0.0.0 (X11/20070601)
In-Reply-To: <1181646873.7885.10.camel@localhost.localdomain>
Sender: news <news@sea.gmane.org>
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Some comments on grub2 on gutsy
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
X-List-Received-Date: Tue, 12 Jun 2007 12:25:18 -0000

Centurion Computer Technology (2005) Ltd wrote, on 2007-06-12 20:44:
> On Mon, 2007-06-11 at 20:13 +0200, Robert Millan wrote:
>>> On the GRUB menu apart from the regular entries there is also a
>>> chainload to GRUB 2. When I enter that I get a menu similar to GRUB
>>> menu but without any entries. Dunno why it is there, can anybody
>>> explain ?
>>>
>>> This is just a comment on how it looks on gutsy, nothing else, sorry
>>> if its out of line of context of the mailing list.
>> If you mean to use the Debian package, please get the official one from
>> debian sid (rebuilding if necessary).  This looks like an update-grub issue,
>> but I can't really tell since I don't know if the package has been modified
>> (or how).
>>
> Apparently if grub2 is installed on a debian system which has
> grub-legacy installed as the default bootloader, if you do and update
> grub, it automagically adds the chainload to grub2. 

Yes, this is the case, and one can run

sh /usr/lib/grub-legacy/update-grub

if one removes some of the kernels installed and want the changes 
reflected in the original menu.

Arthur.



