Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gdopa-00077m-H2
	for mharc-grub-devel@gnu.org; Sat, 28 Oct 2006 10:06:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GdopY-00076U-SO
	for grub-devel@gnu.org; Sat, 28 Oct 2006 10:06:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GdopX-00073i-BC
	for grub-devel@gnu.org; Sat, 28 Oct 2006 10:06:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GdopX-000735-3s
	for grub-devel@gnu.org; Sat, 28 Oct 2006 10:06:35 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GdopW-0004Oh-Om
	for grub-devel@gnu.org; Sat, 28 Oct 2006 10:06:34 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id CD5633CC7F4D4
	for <grub-devel@gnu.org>; Sat, 28 Oct 2006 18:44:08 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id A38A33CC7F4D3
	for <grub-devel@gnu.org>; Sat, 28 Oct 2006 18:44:08 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 28 Oct 2006 16:06:35 +0200
User-Agent: KMail/1.8.2
References: <1161892715.17811.33.camel@basalt.austin.ibm.com>
	<20061027040907.GA2485@saphi> <1161927455.10997.2.camel@diesel>
In-Reply-To: <1161927455.10997.2.camel@diesel>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200610281606.35234.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.446993, version=0.17.2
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
X-List-Received-Date: Sat, 28 Oct 2006 14:06:37 -0000

On Friday 27 October 2006 07:37, Hollis Blanchard wrote:
> > Some platform may need it. On EFI the OS can't get the memmap from EFI
> > because it is too late.
>
> OK. In that case we're still keeping with the philosophy of only passing
> information to the kernel that it can't obtain itself.

However, the definition of a memory map varies from architecture to 
architecture, so it might be better to put this tag to architecture-specific 
sections, so that we can redefine the format per architecture.

Okuji


