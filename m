Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GfihV-0003fm-67
	for mharc-grub-devel@gnu.org; Thu, 02 Nov 2006 14:58:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GfihS-0003cw-MV
	for grub-devel@gnu.org; Thu, 02 Nov 2006 14:58:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GfihQ-0003av-Ss
	for grub-devel@gnu.org; Thu, 02 Nov 2006 14:58:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GfihQ-0003ae-MX
	for grub-devel@gnu.org; Thu, 02 Nov 2006 14:58:04 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GfihQ-0005sZ-Oc
	for grub-devel@gnu.org; Thu, 02 Nov 2006 14:58:04 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 5C06D3CC8E4F0
	for <grub-devel@gnu.org>; Thu,  2 Nov 2006 23:37:54 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 367163CC8E4EE
	for <grub-devel@gnu.org>; Thu,  2 Nov 2006 23:37:54 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 2 Nov 2006 21:58:00 +0200
User-Agent: KMail/1.8.2
References: <1162344225.8547.81.camel@basalt.austin.ibm.com>
In-Reply-To: <1162344225.8547.81.camel@basalt.austin.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611022058.00253.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.414435, version=0.17.2
Subject: Re: [PATCH] generic ELF loading #3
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
X-List-Received-Date: Thu, 02 Nov 2006 19:58:07 -0000

On Wednesday 01 November 2006 02:23, Hollis Blanchard wrote:
> Here is pass #3 of the ELF loader. Changes from #2:
> - the `load' callback no longer modifies the phdr directly

I still don't understand why you want to pass a hook. Why don't you simply 
pass a load address?

Okuji


