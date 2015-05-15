Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YtGXH-0005l9-1C
	for mharc-grub-devel@gnu.org; Fri, 15 May 2015 10:24:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46738)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YtGXE-0005ke-41
	for grub-devel@gnu.org; Fri, 15 May 2015 10:24:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YtGXA-00039u-Up
	for grub-devel@gnu.org; Fri, 15 May 2015 10:24:20 -0400
Received: from mail-wg0-x232.google.com ([2a00:1450:400c:c00::232]:33964)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YtGXA-00039h-Nt
	for grub-devel@gnu.org; Fri, 15 May 2015 10:24:16 -0400
Received: by wguv19 with SMTP id v19so52766907wgu.1
	for <grub-devel@gnu.org>; Fri, 15 May 2015 07:24:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=QXD4xNUaPZ8i/W7oZN6r65WOez97Way3eGAzuHJLTJE=;
	b=TGrFFdH9Hw4Ixer86n410xnmK36M4VlWO5yWD/w2T5nza7soFCTrFjyrveuIebFXG/
	QCjA1GmtQtv3OTdRjEx+IxpiVGQBJLo4VVzV61omIFK45TYlKricLRLOJ2D3iPd6SOdQ
	g79HF/XoqbyPeV1l36pVdYoFgkGyCyYV9wdRYEXXzurvG8cP5HFj2vhlJxM6dXX6e5O5
	KrzjydktusF0Pcci8CF245UvGkUsuxHd4fr/6w4XnO9Ga9KpH2h6Fq3324vfu3SKFqcr
	rL8/5Mn4mK0jVVqC/TibfUvYNmCuDVVJa4qwkamziAhQuxsMyrAp0xglMSuYxB5Mn9Pp
	3eBw==
X-Received: by 10.194.7.97 with SMTP id i1mr19127505wja.107.1431699856126;
	Fri, 15 May 2015 07:24:16 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com (charybdis-ext.suse.de.
	[195.135.221.2])
	by mx.google.com with ESMTPSA id ex5sm3189653wib.2.2015.05.15.07.24.13
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 15 May 2015 07:24:15 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Fri, 15 May 2015 22:15:36 +0800
From: Michael Chang <mchang@suse.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [PATCH v1] Support DHCPv6 and UEFI IPv6 PXE
Message-ID: <20150515141536.GB12860@linux-dsax.tai.apac.novell.com>
References: <1431420590-7245-1-git-send-email-mchang@suse.com>
	<20150515094026.22c4e669@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20150515094026.22c4e669@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::232
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Fri, 15 May 2015 14:24:21 -0000

On Fri, May 15, 2015 at 09:40:26AM +0300, Andrei Borzenkov wrote:
> В Tue, 12 May 2015 16:49:47 +0800
> Michael Chang <mchang@suse.com> пишет:
> 
> > This patch set tries to make support of configuring IPv6 network interface
> > through the DHCPv6 protocol. A new command, net_bootp6, is therefore introduced
> > to serve the purpose. You can think it as DHCPv6/IPv6 version of the existing
> > net_bootp command.
> > 
> 
> Note that spec actually suggests (requires?) that DHCPv6 transaction is
> triggered by receiving Router Advertisement with M/O bits set.

I know that. But UEFI IPv6 PXE booting just works without it. We can
still add it in the future if it is really mandatory. 

> 
> > In addition to that, the UEFI IPv6 PXE support can be easily done by sharing
> > the same routine with net_bootp6 to parse DHCPv6 Reply packet cached in the
> > firmware.
> > 
> 
> Looking in EFI spec I do not see it explaining what content this
> dhcp_ack packet has for IPv6. I mean, DHCPv6 has neither Discover not
> Acknowledge, and full DHCPv6 transaction requires *two* packets - one
> for getting address and one for getting other options (DNS/boot
> server). Let's see how it works in real world :)

Yes, I also noticed the problem. But In real world, it has been tested
for a while, as that's the same with how elilo handles it. That is
treating dhcp_ack packet as a single DHCPv6 reply packet and parse the
options in it.

Thanks,
Michael

> 
> > changes in v1:
> > - Added upper boundary check in find_dhcpv6_option
> > - Fix memory leak and freeing NULL pointer
> > - Improved error message logging to not get lost
> > - Use grub_cpu_to_be16_compile_time for endianess conversion when appropriate
> > - Removed grub_dhcpv6_dns_servers structure and use 16 bytes blocks
> > - Avoud magic numbers and use more descriptive sizeof when populating netbuff
> > - Move include/grub/efi/api.h to UEFI IPv6 PXE support patch
> > - Document the net_bootp6 command
> > 
> > 
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> 

