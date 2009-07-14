Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQmHA-0000qX-95
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2009 13:58:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQmH9-0000q7-4t
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:58:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQmH4-0000nj-74
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:58:46 -0400
Received: from [199.232.76.173] (port=39751 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQmH4-0000na-0j
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:58:42 -0400
Received: from aybabtu.com ([69.60.117.155]:59881)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MQmH3-0002oE-En
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:58:41 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MQlC0-0000b9-OF
	for grub-devel@gnu.org; Tue, 14 Jul 2009 18:49:25 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MQmH0-0002m5-EQ
	for grub-devel@gnu.org; Tue, 14 Jul 2009 19:58:38 +0200
Date: Tue, 14 Jul 2009 19:58:38 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090714175838.GD10523@thorin>
References: <4A5C259B.1020706@kofler.cc>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4A5C259B.1020706@kofler.cc>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: search for UUIDs is slow ...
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
X-List-Received-Date: Tue, 14 Jul 2009 17:58:47 -0000

On Tue, Jul 14, 2009 at 08:28:43AM +0200, Michael Kofler wrote:
> ... if you have many partitions. On my test machine, I have 18 regular
> partitions and 5 logical volumes (LVM) on two disks (1.5 TByte total).
>
> (Ubuntu Jaunty, GRUB 1.96+20080724-12ubunut2)
>
> search for UUIDs takes quite long, up to several seconds (depending on  
> where the UUID is found)

This version is very old.  I recall doing a few performance improvements,
please try a recent one.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


