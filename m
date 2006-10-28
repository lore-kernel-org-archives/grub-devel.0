Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gdoyr-0007W3-W3
	for mharc-grub-devel@gnu.org; Sat, 28 Oct 2006 10:16:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gdoyq-0007Vy-Np
	for grub-devel@gnu.org; Sat, 28 Oct 2006 10:16:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gdoyo-0007Vi-QV
	for grub-devel@gnu.org; Sat, 28 Oct 2006 10:16:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gdoyo-0007Vf-JJ
	for grub-devel@gnu.org; Sat, 28 Oct 2006 10:16:10 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gdoyn-0005V8-Ul
	for grub-devel@gnu.org; Sat, 28 Oct 2006 10:16:10 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 187903CC7F4D6
	for <grub-devel@gnu.org>; Sat, 28 Oct 2006 18:53:44 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id EC40A3CC7F4D5
	for <grub-devel@gnu.org>; Sat, 28 Oct 2006 18:53:43 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 28 Oct 2006 16:16:09 +0200
User-Agent: KMail/1.8.2
References: <1161976767.15223.4.camel@basalt.austin.ibm.com>
In-Reply-To: <1161976767.15223.4.camel@basalt.austin.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200610281616.09907.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.499256, version=0.17.2
Subject: Re: [PATCH] generic ELF loading (updated)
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
X-List-Received-Date: Sat, 28 Oct 2006 14:16:13 -0000

On Friday 27 October 2006 21:19, Hollis Blanchard wrote:
> Comments please. Also see next mail to see how the PPC Linux loader uses
> it.

So this still loads an image to paddr directly, right?

I think we need these features:

- an ability to pass an address to load an image

- an ability to pass the size of a loading area

- an ability to get the size of a loaded image

Okuji


