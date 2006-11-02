Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gfibo-0002rF-CY
	for mharc-grub-devel@gnu.org; Thu, 02 Nov 2006 14:52:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gfibn-0002oU-8p
	for grub-devel@gnu.org; Thu, 02 Nov 2006 14:52:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gfibf-0002Z5-RK
	for grub-devel@gnu.org; Thu, 02 Nov 2006 14:52:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gfibf-0002Yj-NY
	for grub-devel@gnu.org; Thu, 02 Nov 2006 14:52:07 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gfibf-00049M-Na
	for grub-devel@gnu.org; Thu, 02 Nov 2006 14:52:07 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 264A13CC8E4F0
	for <grub-devel@gnu.org>; Thu,  2 Nov 2006 23:31:57 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id F3C893CC8E4EE
	for <grub-devel@gnu.org>; Thu,  2 Nov 2006 23:31:56 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 2 Nov 2006 21:52:02 +0200
User-Agent: KMail/1.8.2
References: <1161892715.17811.33.camel@basalt.austin.ibm.com>
	<200610302020.55320.okuji@enbug.org> <20061030202421.GA2518@saphi>
In-Reply-To: <20061030202421.GA2518@saphi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611022052.02951.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.102092, version=0.17.2
Subject: Re: some multiboot2 comments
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
X-List-Received-Date: Thu, 02 Nov 2006 19:52:15 -0000

On Monday 30 October 2006 21:24, Tristan Gingold wrote:
> The best raison is to have a unified method to identify a module.  IMHO the
> argument line is to be interpreted only by the module.
>
> You know all the parameters can be put into the command line...

So you don't want to mix up arguments to a module itself and arguments to a 
kernel. This makes sense. Can you propose how to pass this information 
exactly?

BTW, raison is French. ;)

Okuji


