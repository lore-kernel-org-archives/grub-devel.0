Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVZxh-0007he-DM
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 15:00:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVZxZ-0007ew-JL
	for grub-devel@gnu.org; Tue, 10 May 2005 15:00:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVZxU-0007al-2H
	for grub-devel@gnu.org; Tue, 10 May 2005 14:59:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVZxS-0007ZP-Mu
	for grub-devel@gnu.org; Tue, 10 May 2005 14:59:54 -0400
Received: from [66.187.233.31] (helo=mx1.redhat.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DVa0a-0004Y1-KK
	for grub-devel@gnu.org; Tue, 10 May 2005 15:03:08 -0400
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.12.11/8.12.11) with ESMTP id j4AIufLD031795
	for <grub-devel@gnu.org>; Tue, 10 May 2005 14:56:41 -0400
Received: from mail.boston.redhat.com (mail.boston.redhat.com [172.16.76.12])
	by int-mx1.corp.redhat.com (8.11.6/8.11.6) with ESMTP id j4AIueO22349
	for <grub-devel@gnu.org>; Tue, 10 May 2005 14:56:40 -0400
Received: from dhcp83-64.boston.redhat.com (dhcp83-64.boston.redhat.com
	[172.16.83.64])
	by mail.boston.redhat.com (8.12.8/8.12.8) with ESMTP id j4AIueBA008828
	for <grub-devel@gnu.org>; Tue, 10 May 2005 14:56:40 -0400
From: Paul Nasrat <pnasrat@redhat.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87psvzosk2.fsf@student.han.nl>
References: <20050509050526.GA18510@miracle>
	<1115748344.3528.22.camel@enki.eridu> <87psvzosk2.fsf@student.han.nl>
Content-Type: text/plain
Organization: Red Hat, Inc.
Date: Tue, 10 May 2005 14:56:45 -0400
Message-Id: <1115751405.3528.31.camel@enki.eridu>
Mime-Version: 1.0
X-Mailer: Evolution 2.2.2 (2.2.2-3) 
Content-Transfer-Encoding: 7bit
Subject: Re: non boot-device was Re: [ppc] [patch] set environment from
	commandline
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
X-List-Received-Date: Tue, 10 May 2005 19:00:03 -0000

On Tue, 2005-05-10 at 20:16 +0200, Marco Gerards wrote:
> Paul Nasrat <pnasrat@redhat.com> writes:
> 
> > 0 > boot hd:2,\grubof.modules load-size=2e220 adler32=e04b6e6d
> 
> What are load-size and adler32 used for?  Don't you need a `;' here?

They were auto added to console by OF - not me. Hold on let me retry
with just HEAD as it's broken for me with boot-device now without
telnet.

It's an imac DV SE.

Paul



