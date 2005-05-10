Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVavR-0001LI-Ah
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 16:01:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVavC-0001Fu-0O
	for grub-devel@gnu.org; Tue, 10 May 2005 16:01:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVav2-0001Ah-7g
	for grub-devel@gnu.org; Tue, 10 May 2005 16:01:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVav2-00019x-2J
	for grub-devel@gnu.org; Tue, 10 May 2005 16:01:28 -0400
Received: from [66.187.233.31] (helo=mx1.redhat.com)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DVaz7-0008Lw-3h
	for grub-devel@gnu.org; Tue, 10 May 2005 16:05:41 -0400
Received: from int-mx1.corp.redhat.com (int-mx1.corp.redhat.com
	[172.16.52.254])
	by mx1.redhat.com (8.12.11/8.12.11) with ESMTP id j4AJxCBq020033
	for <grub-devel@gnu.org>; Tue, 10 May 2005 15:59:12 -0400
Received: from mail.boston.redhat.com (mail.boston.redhat.com [172.16.76.12])
	by int-mx1.corp.redhat.com (8.11.6/8.11.6) with ESMTP id j4AJxCO10612
	for <grub-devel@gnu.org>; Tue, 10 May 2005 15:59:12 -0400
Received: from dhcp83-64.boston.redhat.com (dhcp83-64.boston.redhat.com
	[172.16.83.64])
	by mail.boston.redhat.com (8.12.8/8.12.8) with ESMTP id j4AJxCBA014395
	for <grub-devel@gnu.org>; Tue, 10 May 2005 15:59:12 -0400
From: Paul Nasrat <pnasrat@redhat.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87psvzosk2.fsf@student.han.nl>
References: <20050509050526.GA18510@miracle>
	<1115748344.3528.22.camel@enki.eridu> <87psvzosk2.fsf@student.han.nl>
Content-Type: text/plain
Organization: Red Hat, Inc.
Date: Tue, 10 May 2005 15:59:17 -0400
Message-Id: <1115755157.3528.40.camel@enki.eridu>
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
X-List-Received-Date: Tue, 10 May 2005 20:01:46 -0000

On Tue, 2005-05-10 at 20:16 +0200, Marco Gerards wrote:
> Paul Nasrat <pnasrat@redhat.com> writes:
> 
> > 0 > boot hd:2,\grubof.modules load-size=2e220 adler32=e04b6e6d
> 
> What are load-size and adler32 used for?  Don't you need a `;' here?
> 
> > Loading ELF
> > method <color!> not found; ihandle=ffbc6f80 phandle=ff848300 method
> > <color!> not found; ihandle=ffbc6f80 phandle=ff848300 method <color!>
> > not found; ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> > ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> > ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> > ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
> > ihandle=ffbc6f80 phandle=ff848300
> > Welcome to GRUB!
> 
> What kind of box are you using?  Which modules are added to
> grub.modules?

This happens with a working grub from hollis.  I guess as I'm using
telnet I see it go past:

Loading ELF
method <color!> not found; ihandle=ffbc6f80 phandle=ff848300 method
<color!> not found; ihandle=ffbc6f80 phandle=ff848300 method <color!>
not found; ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
ihandle=ffbc6f80 phandle=ff848300 method <color!> not found;
ihandle=ffbc6f80 phandle=ff848300

This could be as the telnet console doesn't support colour.  We probably
want to be less verbose about this.

Ignore the Default catch that seems to be resolved for me.

Paul



