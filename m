Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NB4TB-00043D-SE
	for mharc-grub-devel@gnu.org; Thu, 19 Nov 2009 05:42:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NB4T9-00040W-7q
	for grub-devel@gnu.org; Thu, 19 Nov 2009 05:42:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NB4T3-0003u7-Rw
	for grub-devel@gnu.org; Thu, 19 Nov 2009 05:42:30 -0500
Received: from [199.232.76.173] (port=58877 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NB4T3-0003tn-Dl
	for grub-devel@gnu.org; Thu, 19 Nov 2009 05:42:25 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:55104 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NB4T3-0008AP-0x
	for grub-devel@gnu.org; Thu, 19 Nov 2009 05:42:25 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NB4T0-00009y-O7
	for grub-devel@gnu.org; Thu, 19 Nov 2009 11:42:22 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NB4T0-0006gN-4A
	for grub-devel@gnu.org; Thu, 19 Nov 2009 11:42:22 +0100
Date: Thu, 19 Nov 2009 11:42:22 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091119104222.GA25264@thorin>
References: <4F38CAFF-C240-46FC-84BA-D3B96872B3E3@gmail.com>
	<1248388931.2661.155.camel@mj>
	<C7A50D1B-F2D2-4459-AC43-F892EA7A0BE3@gmail.com>
	<20090725162115.GG12326@thorin>
	<46548255-1D8F-48F0-BD33-B0C1A0D54CF4@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <46548255-1D8F-48F0-BD33-B0C1A0D54CF4@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH 2/2] Alias cls as clear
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
X-List-Received-Date: Thu, 19 Nov 2009 10:42:31 -0000


Committed with some adjustments to ChangeLog.

On Tue, Jul 28, 2009 at 10:58:55PM -0700, Joe Auricchio wrote:
>
> On 25 Jul, 2009, at 09:21 , Robert Millan wrote:
>> On Thu, Jul 23, 2009 at 04:05:00PM -0700, Joe Auricchio wrote:
>>>
>>>
>>> How's this?
>>
>> The ChangeLog entry is incomplete.  It should be e.g.:
>>
>> 	* commands/minicmd.c (grub_mini_cmd_clear): New function.
>>
>> etc.  See other entries as an example.
>
> Updated patch attached.
>


>

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


