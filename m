Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OTIDp-0001NJ-0v
	for mharc-grub-devel@gnu.org; Mon, 28 Jun 2010 13:34:17 -0400
Received: from [140.186.70.92] (port=47697 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OTIDn-0001ND-0m
	for grub-devel@gnu.org; Mon, 28 Jun 2010 13:34:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OTIDl-00055q-O7
	for grub-devel@gnu.org; Mon, 28 Jun 2010 13:34:14 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:51996)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OTIDl-00053b-HK
	for grub-devel@gnu.org; Mon, 28 Jun 2010 13:34:13 -0400
Received: from rcsinet13.oracle.com (rcsinet13.oracle.com [148.87.113.125])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o5SHY8uJ026598
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Mon, 28 Jun 2010 17:34:10 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by rcsinet13.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o5SGmw3q025986; Mon, 28 Jun 2010 17:34:07 GMT
Received: from abhmt007.oracle.com by acsmt355.oracle.com
	with ESMTP id 379972761277746392; Mon, 28 Jun 2010 10:33:12 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 28 Jun 2010 10:33:12 -0700
Date: Mon, 28 Jun 2010 10:32:41 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100628094021.77b3667f@svelte>
Message-ID: <alpine.GSO.2.00.1006281028550.823205@oretfbsg.ybpny>
References: <20100625085834.GM21862@riva.ucam.org>
	<20100628094021.77b3667f@svelte>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsmt353.oracle.com [141.146.40.153]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090204.4C28DD10.007A:SCFMA4539814,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: cjwatson@ubuntu.com
Subject: Re: [RFC] Hacky MTRR support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 28 Jun 2010 17:34:16 -0000



Quoting Colin D Bennett, who wrote the following on Mon, 28 Jun 2010:

> On Fri, 25 Jun 2010 09:58:34 +0100
> Colin Watson <cjwatson@ubuntu.com> wrote:
>
>> I recently posted ("Subject: [PATCH] Optimise memset on i386" -
>> sorry, I don't seem to have a route to lists.gnu.org at the moment so
>> I can't post an archive link) about optimising GRUB's video
>> initialisation, and hinted that it might be possible to do better by
>> implementing MTRRs as well in order to allow the system to combine
>> writes to video memory rather than taking a cache stall for every
>> single write.  I can report that, at least on the hardware I was
>> using, it does make a significant difference: filling the screen with
>> solid colour now takes 10 milliseconds rather than 160!  This ended
>> up shaving about a second off the boot time of the project I'm
>> working on.
>
> In addition to the improved startup speed, I see the potential for a
> huge increase in graphical menu responsiveness if caching is enabled.
> Would framebuffer draw and image blitting performance be improved by
> using write-combining with MTRRs?

   Yes, I think it would.  I was thinking about this over the weekend and I 
think if we examine the PCI BARs and ensure that the memory we're adding to 
the variable-length MTRRs is marked prefetchable, that should exclude those 
cards that have registers mapped in that area (besides, I seriously doubt 
there would be registers in the framebuffer section of memory -- that would 
just be counterproductive for any graphics adapter), and should be the safety 
check vladimir's asking for as well.

  --S

